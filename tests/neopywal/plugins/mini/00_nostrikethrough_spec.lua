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
        default_plugins = false,
        plugins = {},
    })
end

---@return function
---@param plug string
---@param theme_style "dark" | "light"
local function define_test(theme_style, plug)
    local style = "strikethrough"
    return it(
        string.format(
            '"%s" respects O.no_%s on %s theme variant',
            plug,
            style,
            theme_style
        ),
        function()
            vim.o.background = theme_style
            _G.C = Palette.get(theme_style)
            _G.O = Config.options
            _G.U = Utils
            O["no_" .. style] = true

            local p = require("neopywal.theme.plugins." .. plug)
            local hls = p.get()
            local opts = {
                use_palette = "catppuccin-mocha",
                no_italic = false,
                no_bold = false,
                no_underline = false,
                no_undercurl = false,
                no_strikethrough = false,
                default_plugins = false,
                plugins = { [tostring(plug)] = true },
            }
            opts["no_" .. style] = true
            Neopywal.setup(opts)
            vim.cmd.colorscheme("neopywal-" .. theme_style)

            for group, _ in pairs(hls) do
                local hl_def =
                    vim.api.nvim_get_hl(0, { name = group, link = false })

                assert.is_not_true(
                    hl_def[style],
                    string.format(
                        "Group '%s' has %s enabled, but no_%s is true",
                        group,
                        style,
                        style
                    )
                )
            end
        end
    )
end

describe("plugin", function()
    before_each(reset)
    local ps = Config.all_plugins_enabled --[[@as table]]
    for plugin in pairs(ps) do
        if plugin ~= "mini" then goto continue end
        local plugins_mini = ps.mini or {}
        for mini_plugin in pairs(plugins_mini) do
            define_test("dark", "mini." .. tostring(mini_plugin))
            define_test("light", "mini." .. tostring(mini_plugin))
        end
        ::continue::
    end
end)
