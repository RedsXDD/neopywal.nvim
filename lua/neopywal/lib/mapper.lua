---@as Neopywal.lib.mapper
local M = {}

local function couldnt_load(type, module)
    local Notify = require("neopywal.utils.notify")
    Notify.error(string.format(
        [[
Unable to load the "%s" %s module.
This could be a problem with your Neopywal configuration.
However if you think this is a bug, kindly open an issue specifying
which %s module couldn't be loaded.
                ]],
        module,
        type,
        type
    ))
end

---@param theme_style? NeopywalAlias.theme_styles
function M.get(theme_style)
    local theme = { fileformats = {}, plugins = {} }
    if not theme_style or theme_style ~= "dark" and theme_style ~= "light" then
        theme_style = vim.o.background
    end

    local _O, _C, _U = O, C, U -- Borrowing global variables (setfenv doesn't work with require)
    C = require("neopywal.lib.palette").get(theme_style)
    O = require("neopywal.lib.config").options
    U = require("neopywal.utils.color")

    local DEF = require("neopywal.lib.config").default_options
    local fileformats = O.fileformats or {}
    local plugins = O.plugins or {}
    local plugins_mini = plugins.mini or {}

    -- Get highlights for enabled fileformats.
    for fileformat, option in pairs(fileformats) do
        if option == true or type(option) == "table" and option.enabled then
            local default_config = DEF.fileformats[fileformat]

            fileformats[fileformat] = type(default_config) == "table"
                    and default_config
                or {}

            fileformats[fileformat].enabled = true
            local has_module, module =
                pcall(require, "neopywal.theme.fileformats." .. fileformat)

            if not has_module then
                couldnt_load("fileformat", fileformat)
            else
                theme.fileformats = vim.tbl_deep_extend(
                    "force",
                    theme.fileformats,
                    module.get()
                ) --[[@as table]]
            end
        end
    end

    -- Get highlights for enabled plugins.
    local function load_plugin(plugin, is_mini)
        local option = is_mini and plugins_mini[plugin] or plugins[plugin]
        local default_config = is_mini and DEF.plugins.mini[plugin]
            or DEF.plugins[plugin]

        local apply = false
        if type(option) == "table" and option.enabled then
            apply = true
        elseif option == true then
            if is_mini == false then
                plugins[plugin] = type(default_config) == "table"
                        and default_config
                    or {}
                plugins[plugin].enabled = true
            else
                plugins_mini[plugin] = type(default_config) == "table"
                        and default_config
                    or {}
                plugins_mini[plugin].enabled = true
            end
            apply = true
        end

        if apply then
            local plugin_name = is_mini and "mini." .. plugin or plugin
            local has_module, module =
                pcall(require, "neopywal.theme.plugins." .. plugin_name)

            if not has_module then
                couldnt_load("plugin", plugin_name)
            else
                theme.plugins =
                    vim.tbl_deep_extend("force", theme.plugins, module.get()) --[[@as table]]
            end
        end
    end

    for plugin in pairs(plugins) do
        if plugin ~= "mini" then
            load_plugin(plugin, false)
            goto continue
        end

        for mini_plugin in pairs(plugins_mini) do
            load_plugin(mini_plugin, true)
        end
        ::continue::
    end

    -- Get user-defined highlights.
    local custom_highlights = O.custom_highlights
    if type(custom_highlights) == "function" then
        custom_highlights = custom_highlights(C)
    end
    if custom_highlights == nil then custom_highlights = {} end

    -- This section MUST happen AFTER all the manipulation on the "O" table has been done.
    theme.editor = require("neopywal.theme.editor").get()
    theme.syntax = require("neopywal.theme.syntax").get()
    theme.terminal = require("neopywal.theme.terminal").get()
    theme.custom_highlights = vim.tbl_deep_extend(
        "keep",

        ---@return table
        (function()
            if type(custom_highlights[theme_style]) == "function" then
                return custom_highlights[theme_style](C)
            elseif custom_highlights[theme_style] ~= nil then
                return custom_highlights[theme_style]
            else
                return {}
            end
        end)(),

        ---@return table
        (function()
            if type(custom_highlights.all) == "function" then
                return custom_highlights.all(C)
            elseif custom_highlights.all ~= nil then
                return custom_highlights.all
            else
                return {}
            end
        end)()
    )

    O, C, U = _O, _C, _U -- Returning global variables

    return theme
end

return M
