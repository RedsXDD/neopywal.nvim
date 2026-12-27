local M = {
    palette_metadata = { dark = {}, light = {} },
    default_options = {
        use_palette = {
            dark = "pywal",
            light = "pywal",
        },
        custom_colors = {} --[[@as Neopywal.lib.config.options.custom_colors]],
    },
}

local is_kitty = vim.env.KITTY_WINDOW_ID and true or false
local path_sep = jit and (jit.os == "Windows" and "\\" or "/")
    or package.config:sub(1, 1)

-- Reference: https://github.com/catppuccin/catppuccin
local fallback_p = {
    background = "#1e1e2e",
    foreground = "#cdd6f4",
    cursor = "#cdd6f4",
    color0 = "#45475a",
    color1 = "#f38ba8",
    color2 = "#a6e3a1",
    color3 = "#f9e2af",
    color4 = "#89b4fa",
    color5 = "#f5c2e7",
    color6 = "#94e2d5",
    color7 = "#bac2de",
    color8 = "#585b70",
    color9 = "#f38ba8",
    color10 = "#a6e3a1",
    color11 = "#f9e2af",
    color12 = "#89b4fa",
    color13 = "#f5c2e7",
    color14 = "#94e2d5",
    color15 = "#a6adc8",
}

---@return Neopywal.lib.palette.getftime
function M.getftime()
    local ftime = { dark = 0, light = 0 }

    for _, theme_style in ipairs({ "dark", "light" }) do
        local metadata = M.palette_metadata[theme_style] --[[@as Neopywal.lib.palette.palette_metadata-fields]]
        if metadata.file_exists and not metadata.is_requireable then
            ftime[theme_style] = vim.fn.getftime(metadata.filepath or "")
        end
    end

    return ftime
end

---@return Neopywal.minimal_palette
---@param theme_style? NeopywalAlias.theme_styles
local function get_minpalette(theme_style)
    if not theme_style or theme_style ~= "dark" and theme_style ~= "light" then
        theme_style = vim.o.background
    end

    -- The gotos statements require me to declare the variables first, weird ...
    local is_sourceable, error_msg
    local metadata = M.palette_metadata[theme_style] --[[@as Neopywal.lib.palette.palette_metadata-fields]]
    if not metadata.file_exists then
        local Notify = require("neopywal.utils.notify")
        Notify.error(
            string.format(
                "Colorscheme file '%s' could not be found, falling back to the builtin colorscheme.",
                metadata.filepath
            )
        )
        goto return_palette
    end

    if metadata.is_requireable then
        local could_require, file = pcall(require, metadata.filepath or "")
        if could_require and file.get and type(file.get) == "function" then
            file.get()
        end
        goto return_palette
    end

    ---@diagnostic disable-next-line: param-type-mismatch
    is_sourceable, error_msg = pcall(vim.cmd, "source " .. metadata.filepath)
    if not is_sourceable then
        local Notify = require("neopywal.utils.notify")
        Notify.error(string.format(
            [[
Unable to load the colorscheme file '%s', falling back to the builtin colorscheme.
Below is the error message that we captured:
%s]],
            metadata.filepath,
            error_msg
        ))
    end

    -- Use fallback colors if template file couldn't be loaded.
    ::return_palette::
    local ret = {}
    local is_hellwal = metadata.is_hellwal or vim.g.hellwal_background ~= nil
    for name, fallback in pairs(fallback_p) do
        local source_name = name
        if is_hellwal then source_name = name:match("^color(%d+)$") or name end
        local value =
            vim.g[is_hellwal and "hellwal_" .. source_name or source_name]
        ret[name] = value ~= nil and value or fallback
    end

    -- Reset all global variables that have been used.
    -- Also string.lower() all color variables.
    local var_patterns = { "background", "foreground", "cursor" }
    for i = 0, 15 do
        table.insert(var_patterns, "color" .. i)
    end

    for _, var in ipairs(var_patterns) do
        vim.g[var] = nil
        if is_hellwal then
            local source_name = var:match("^color(%d+)$") or var
            vim.g["hellwal_" .. source_name] = nil
        end
        ret[var] = string.lower(ret[var])
    end
    if is_hellwal then vim.g.hellwal_border = nil end

    --[[
	    Kitty makes Neovim transparent if its own terminal background matches Neovim,
	    so we need to adjust the color channels to make sure people don't suddenly
	    have a transparent background if they haven't specified it.

	    Unfortunately, this currently means all users on Kitty will have all their
	    palette colors slightly offset.

	    REF: https://github.com/kovidgoyal/kitty/issues/2917
        REF: https://github.com/catppuccin/nvim/blob/main/lua/catppuccin/palettes/init.lua
	--]]
    ---@param color NeopywalAlias.valid_colors
    local function fix_kitty_color(color)
        local hex = ret[color] or nil
        if not hex then return "" end

        -- Slightly increase or decrease brightness of the blue channel
        local red_green_string = hex:sub(1, 5)
        local blue_value = tonumber(hex:sub(6, 7), 16)
        if blue_value then
            blue_value = blue_value == 255 and blue_value - 1 or blue_value + 1
            ret[color] = string.format("%s%.2x", red_green_string, blue_value)
        end
    end

    if is_kitty then
        for _, color in pairs({ "background", "foreground" }) do
            fix_kitty_color(color)
        end
    end

    return ret --[[@as Neopywal.minimal_palette]]
end

M.did_setup = false
---@param config? Neopywal.lib.palette.options
function M.setup(config)
    config = config or {} --[[@as Neopywal.lib.palette.options]]
    M.options = vim.tbl_deep_extend("keep", config, M.default_options) --[[@as Neopywal.lib.palette.options]]

    if type(M.options.use_palette) == "function" then
        M.options.use_palette = M.options.use_palette()
    end
    if type(M.options.use_palette) == "string" then
        M.options.use_palette = {
            dark = M.options.use_palette --[[@as string]],
            light = M.options.use_palette --[[@as string]],
        }
    end

    local cache_dir
    if path_sep == "\\" then
        cache_dir = os.getenv("USERPROFILE") .. "\\.cache" -- Windows
    else
        cache_dir = os.getenv("HOME") .. "/.cache" -- Linux/MacOS
    end

    local program_palette_map = {
        wal = cache_dir .. "/wal/colors-wal.vim",
        pywal = cache_dir .. "/wal/colors-wal.vim",
        wallust = cache_dir .. "/wallust/colors_neopywal.vim",
        hellwal = cache_dir .. "/hellwal/colors.vim",
        matugen = cache_dir .. "/matugen/colors.vim",
    }

    -- List of supported builting palettes.
    local builtin_palette_map = {
        ["catppuccin-frappe"] = true,
        ["catppuccin-macchiato"] = true,
        ["catppuccin-mocha"] = true,
        ["doomone"] = true,
        ["everforest-hard"] = true,
        ["everforest-medium"] = true,
        ["everforest-soft"] = true,
        ["gruvbox-dark"] = true,
        ["gruvbox-hard"] = true,
        ["gruvbox-soft"] = true,
        ["material"] = true,
        ["material-darker"] = true,
        ["material-ocean"] = true,
        ["material-palenight"] = true,
        ["monokaipro"] = true,
        ["nord"] = true,
        ["oceanic-next"] = true,
        ["onedark"] = true,
        ["onedark-darker"] = true,
        ["onedark-vivid"] = true,
        ["palenight"] = true,
        ["solarized"] = true,
        ["sonokai"] = true,
        ["tokyonight"] = true,
        ["tokyonight-storm"] = true,
        ["tomorrow-night"] = true,
    }

    local metadata = { dark = {}, light = {} } --[[@as Neopywal.lib.palette.palette_metadata]]
    for theme_style, value in
        pairs(M.options.use_palette --[[@as table]])
    do
        if theme_style == "dark" or theme_style == "light" then
            local filepath = program_palette_map[value]
                or builtin_palette_map[value] and "neopywal.palettes." .. value
                or value

            filepath = path_sep == "\\" and filepath:gsub("/", "\\") or filepath
            metadata[theme_style].filepath = filepath
            metadata[theme_style].is_requireable = builtin_palette_map[value]
                ~= nil
            metadata[theme_style].is_hellwal = value == "hellwal"

            if metadata[theme_style].is_requireable then
                metadata[theme_style].file_exists = true
            else
                metadata[theme_style].file_exists = vim.fn.filereadable(
                    filepath
                ) ~= 0
            end

            M.palette_metadata[theme_style] = metadata[theme_style]
            M.options.use_palette[theme_style] = metadata[theme_style].filepath
        end
    end

    M.did_setup = true
end

---@return Neopywal.palette | Neopywal.minimal_palette
---@param theme_style? NeopywalAlias.theme_styles
---@param minimal_palette? boolean
---@param extra_colors? NeopywalAlias.get_colors.extra_colors
function M.get(theme_style, minimal_palette, extra_colors)
    if not theme_style or theme_style ~= "dark" and theme_style ~= "light" then
        theme_style = vim.o.background
    end

    local LightTheme = require("neopywal.utils.light")
    local minpalette = get_minpalette(theme_style)
    local palette = {
        dark = minpalette,
        light = LightTheme.convert_dark2light_theme(minpalette),
    }

    -- Return palette early if `minimal_palette` is enabled.
    palette.dark.none, palette.light.none = "NONE", "NONE"
    local C = palette[theme_style]
    minimal_palette = minimal_palette or false
    if minimal_palette then return C end

    -- Setup user colors.
    extra_colors = extra_colors or {}
    ---@diagnostic disable-next-line: cast-local-type
    if type(extra_colors) == "function" then extra_colors = extra_colors(C) end
    local U = require("neopywal.utils.color")

    -- Import from require("neopywal").setup({ custom_colors = {} })
    local custom_colors = M.options.custom_colors
    if type(custom_colors) == "function" then
        custom_colors = custom_colors(C)
    end

    extra_colors = vim.tbl_deep_extend(
        "keep",

        -- Handle extra_colors function paramater.
        ---@return table
        (function()
            if type(extra_colors[theme_style]) == "function" then
                return extra_colors[theme_style](C)
            elseif extra_colors[theme_style] ~= nil then
                return extra_colors[theme_style] --[[@as table]]
            else
                return {}
            end
        end)(),

        ---@return table
        (function()
            if type(extra_colors.all) == "function" then
                return extra_colors.all(C)
            elseif extra_colors.all ~= nil then
                return extra_colors.all --[[@as table]]
            else
                return {}
            end
        end)(),

        -- Handle M.options.custom_colors table
        ---@return table
        (function()
            if type(custom_colors[theme_style]) == "function" then
                return custom_colors[theme_style](C)
            elseif custom_colors[theme_style] ~= nil then
                return custom_colors[theme_style]
            else
                return {}
            end
        end)(),

        ---@return table
        (function()
            if type(custom_colors.all) == "function" then
                return custom_colors.all(C)
            elseif custom_colors.all ~= nil then
                return custom_colors.all
            else
                return {}
            end
        end)()
    )

    --[[
        NOTE:
            base00 = blend_f(< 0 | 0) = 1
            base01 = blend_f(1)       = 0.9286
            base02 = blend_f(2)       = 0.78575714285714
            base03 = blend_f(3)       = 0.64291428571428
            base04 = blend_f(5)       = 0.50007142857142
            base05 = blend_f(6)       = 0.35722857142856
            base06 = blend_f(7)       = 0.2143857142857
            base07 = blend_f(7)       = 0.07154285714284
                     blend_f(> 7)     = 0
    ]]
    ---@return number
    ---@param factor number
    local function blend_f(factor)
        if factor <= 0 then return 1 end
        if factor >= 7 then return 0 end
        factor = factor - 1

        -- Original fg target mixture from grey-650 on colloid.scss wallust template.
        local x0 = 0.0714

        -- Roughly the average blend step needed to go from one color
        -- from base16 to the next, considering the start is base00 and the end is base07
        -- and considering each "next" color is precisely the same 'blend delta diff' away
        -- from the previous color.
        local avg_delta = 0.14284285714286
        return (1 - (x0 + factor * avg_delta))
    end

    --[[
        NOTE:
            Internal colors only, the comments for each base16 color
            may not match the reality of the actual
            color variables used by Neopywal.nvim.
    ]]
    ---@class Neopywal.base16_palette
    local base16 = {
        base00 = U.blend(C.background, C.foreground, blend_f(0)), -- bg.
        base01 = U.blend(C.background, C.foreground, blend_f(1)), -- statusline.
        base02 = U.blend(C.background, C.foreground, blend_f(2)), -- selection bg.
        base03 = U.blend(C.background, C.foreground, blend_f(3)), -- comment.
        base04 = U.blend(C.background, C.foreground, blend_f(4)), -- dark fg.
        base05 = U.blend(C.background, C.foreground, blend_f(5)), -- fg (as per base16 spec, not actually Neopywal's fg).
        base06 = U.blend(C.background, C.foreground, blend_f(6)), -- cursor / color7 / light fg (generally unused in base16 spec).
        base07 = C.foreground, -- color15 / light bg (generally unused in base16 spec).
        base08 = C.color1, -- red.
        base09 = U.blend(C.color1, C.color3, 0.5), -- orange.
        base0A = C.color3, -- yellow.
        base0B = C.color2, -- green.
        base0C = C.color6, -- cyan.
        base0D = C.color4, -- blue.
        base0E = C.color5, -- pink.
        base0F = U.blacken(U.blend(C.color5, C.color4, 0.5), 0.15), -- ("deprecated" / grey as per base16 spec, used `purple`, could've tried `brown`).
    }

    local extra_palette = {
        -- Misc:
        dim_bg = U.darken(C.background, 5),
        comment = base16.base03,
        lualine_b = U.blend(C.color8, C.background, 0.5),
        lualine_c = U.blend(C.color8, C.background, 0.3),
        statusline = U.blend(C.color8, C.background, 0.3),
        cursorline = base16.base01,
        directory = C.color4,

        -- Diffs:
        diff_added = C.color2,
        diff_changed = C.color6,
        diff_removed = C.color1,
        diff_untracked = C.color5,

        -- LSP/Diagnostics:
        error = C.color1,
        hint = C.color6,
        info = C.foreground,
        unnecessary = C.color8,
        warn = base16.base09,
        ok = C.color2,
        inlay_hints = C.color8,

        -- Variable types:
        variable = C.color4, -- (preferred) any variable.
        constant = C.color3, -- (preferred) any constant.
        string = C.foreground, -- a string constant: "this is a string".
        character = C.color3, -- a character constant: 'c', '\n'.
        number = C.color5, -- a number constant: 234, 0xff.
        boolean = C.color5, -- a boolean constant: TRUE, FALSE.
        float = C.color5, -- a floating point constant: 2.3e10.
        identifier = base16.base09, -- (preferred) any variable name.
        func = C.color2, -- function name (also: methods for classes).

        -- Statements:
        statement = C.color1, -- (preferred) any statement.
        conditional = C.color1, -- if, then, else, endif, switch, etc.
        loop = C.color1, -- for, do, while, etc.
        label = C.color1, -- case, default, etc.
        exception = C.color1, -- try, catch, throw.
        operator = C.color1, -- "sizeof", "+", "*", etc.
        keyword = C.color1, -- any other keyword.
        debug = C.color3, -- debugging statements.

        -- Preprocessors:
        preproc = C.color5, -- (preferred) generic Preprocessor.
        include = C.color5, -- preprocessor #include.
        define = C.color5, -- preprocessor #define.
        macro = C.color5, -- same as Define.
        precondit = C.color5, -- preprocessor #if, #else, #endif, etc.

        -- Type definitions:
        type = C.color6, -- (preferred) int, long, char, etc.
        structure = C.color6, -- struct, union, enum, etc.
        storageclass = C.color6, -- static, register, volatile, etc.
        typedef = C.color6, -- A typedef.

        -- Special:
        special = C.color5, -- (preferred) any special symbol.
        specialchar = C.color5, -- special character in a constant.
        tag = base16.base09, -- you can use CTRL-] on this.
        delimiter = C.foreground, -- character that needs attention.
        specialcomment = C.color8, -- special things inside a comment.
    }

    local ret = vim.tbl_deep_extend(
        "keep",
        extra_colors --[[@as table]],
        extra_palette,
        C --[[@as Neopywal.minimal_palette]]
    ) --[[@as Neopywal.palette]]

    setmetatable(ret, {
        __index = function(_, k)
            if k == "base16" then return base16 end
        end,
    })

    return ret
end

setmetatable(M, {
    __index = function(_, k)
        if k == "options" then return M.default_options end
    end,
})

return M
