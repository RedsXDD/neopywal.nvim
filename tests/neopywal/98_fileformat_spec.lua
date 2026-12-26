---@diagnostic disable: global-in-non-module
-- vim:fileencoding=utf-8:foldmethod=marker:foldenable

---@diagnostic disable: undefined-global, undefined-field
vim.g.neopywal_debug = true
local Neopywal = require("neopywal")
local Config = require("neopywal.lib.config")
local Palette = require("neopywal.lib.palette")
local Utils = require("neopywal.utils.color")

local function reset()
    for name, _ in pairs(package.loaded) do
        if name:match("^neopywal.") and not name:match("^neopywal.lib.") then
            package.loaded[name] = nil
        end
    end

    for i = 0, 15 do
        vim.g["terminal_color_" .. i] = nil
    end

    vim.o.background = "dark"
    vim.cmd.colorscheme("default")
    vim.cmd.highlight("clear")
    _G.C, _G.O, _G.U = nil, nil, nil
    Neopywal.setup({
        use_palette = "catppuccin-mocha",
        no_italic = false,
        no_bold = false,
        no_underline = false,
        no_undercurl = false,
        no_strikethrough = false,
        default_fileformats = false,
        fileformats = {},
    })
end

---@return function
---@param fileformat string
---@param theme_style "dark" | "light"
local function define_test(theme_style, fileformat)
    return it(
        string.format(
            '"%s" is properly exported from neopywal.setup() on %s theme variant',
            fileformat,
            theme_style
        ),
        function()
            vim.o.background = theme_style
            _G.C = Palette.get(theme_style)
            _G.O = Config.options
            _G.U = Utils

            local f = require("neopywal.theme.fileformats." .. fileformat)
            local hls = f.get() --[[@as table]]
            for _, properties in pairs(hls) do
                if properties.styles then
                    for _, style in pairs(properties.styles) do
                        properties[style] = true
                        if O.no_italic and style == "italic" then
                            properties[style] = false
                        end
                        if O.no_bold and style == "bold" then
                            properties[style] = false
                        end
                        if O.no_underline and style == "underline" then
                            properties[style] = false
                        end
                        if O.no_undercurl and style == "undercurl" then
                            properties[style] = false
                        end
                        if O.no_strikethrough and style == "strikethrough" then
                            properties[style] = false
                        end
                    end
                    properties.styles = nil
                end
            end

            Neopywal.setup({
                use_palette = "catppuccin-mocha",
                no_italic = false,
                no_bold = false,
                no_underline = false,
                no_undercurl = false,
                no_strikethrough = false,
                default_fileformats = false,
                fileformats = { [tostring(fileformat)] = true },
            })
            vim.cmd.colorscheme("neopywal-" .. theme_style)

            for group, properties in pairs(hls) do
                local current_hl_def =
                    vim.api.nvim_get_hl(0, { name = group, link = false })

                local temp_group = "NeopywalTestTemp_XXXXXXXXXX_" .. group
                vim.api.nvim_set_hl(0, temp_group, properties)

                local expected_hl_def =
                    vim.api.nvim_get_hl(0, { name = temp_group, link = false })

                vim.api.nvim_set_hl(0, temp_group, {})
                assert.same(current_hl_def, expected_hl_def)
            end
        end
    )
end

describe("fileformat", function()
    before_each(reset)
    local fs = Config.all_fileformats_enabled --[[@as table]]
    for fileformat in pairs(fs) do
        define_test("dark", tostring(fileformat))
        define_test("light", tostring(fileformat))
    end
end)
