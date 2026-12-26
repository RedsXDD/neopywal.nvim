---@as Neopywal.theme.plugins.clap
local M = {}
local C = require("neopywal.lib.palette").get()
local O = require("neopywal.lib.config").options

M.default_options = {
    colors = {
        indicator = "color8",
        spinner = "color2",
        selected = "color6",
        current_selection = "color4",
    },
    styles = {
        indicator = { "italic" },
        spinner = { "bold" },
        selected = { "bold", "underline" },
        current_selection = { "bold" },
    },
}

local did_setup = false
---@param user_config? Neopywal.theme.plugins.clap.options?
function M.setup(user_config)
    user_config = user_config or {}
    M.options = vim.tbl_deep_extend("keep", user_config, M.default_options)

    for option in pairs(M.options.colors) do
        local default_color = C[M.default_options.colors[option]]
        local final_color = M.options.colors[option]
        if type(final_color) == "function" then final_color = final_color(C) end
        assert(
            type(final_color) == "string",
            string.format(
                'Must return value of type `string` from require("neopywal.theme.plugins.clap").setup({ colors = { %s = fn(C) } })',
                tostring(option)
            )
        )

        final_color =
            require("neopywal.utils.color").validate(final_color, default_color)
        M.options.colors[option] = final_color
    end

    local final_styles = {}
    for section, section_styles in pairs(M.options.styles) do
        local properties = {}

        for _, style in pairs(section_styles) do
            if not O.no_italic and style == "italic" then
                table.insert(properties, style)
            end
            if not O.no_bold and style == "bold" then
                table.insert(properties, style)
            end
            if not O.no_underline and style == "underline" then
                table.insert(properties, style)
            end
            if not O.no_undercurl and style == "undercurl" then
                table.insert(properties, style)
            end
            if not O.no_strikethrough and style == "strikethrough" then
                table.insert(properties, style)
            end
        end

        final_styles[section] = table.concat(properties, ",")
    end
    M.options.styles = final_styles

    did_setup = true
end

function M.get()
    if not did_setup then M.setup() end

    local neopywal = {}
    local bg = (
        O.transparent_background
        and vim.o.winblend == 0
        and vim.o.pumblend == 0
    )
            and C.none
        or C.background
    local colors = M.options.colors
    local styles = M.options.styles

    neopywal.display = {
        guibg = bg,
        guifg = C.foreground,
        gui = "bold",
    }
    neopywal.input = neopywal.display
    neopywal.preview = neopywal.display
    neopywal.search_text = neopywal.display

    neopywal.indicator =
        { guibg = bg, guifg = colors.indicator, gui = styles.indicator or {} }
    neopywal.spinner =
        { guibg = bg, guifg = colors.spinner, gui = styles.spinner or {} }

    neopywal.selected = {
        guibg = C.cursorline,
        guifg = colors.selected,
        gui = styles.selected or {},
    }
    neopywal.selected_sign = neopywal.selected

    neopywal.current_selection = {
        guibg = C.cursorline,
        guifg = colors.current_selection,
        gui = styles.current_selection or {},
    }
    neopywal.current_selection_sign = neopywal.current_selection

    return neopywal
end

setmetatable(M, {
    __index = function(_, k)
        if k == "options" then return M.default_options end
    end,
})

return M
