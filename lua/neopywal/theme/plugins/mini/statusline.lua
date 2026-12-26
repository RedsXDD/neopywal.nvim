local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.statusline
    local statusline = O.plugins.mini.statusline or {}
    local mode_colors = statusline.mode_colors or {}
    local default_mode_colors =
        require("neopywal.lib.config").default_options.plugins.mini.statusline.mode_colors

    local m = {}
    for option in pairs(mode_colors) do
        local default_color = C[default_mode_colors[option]]
        local final_color = mode_colors[option] or ""
        if type(final_color) == "function" then final_color = final_color(C) end
        assert(
            type(final_color) == "string",
            string.format(
                'Must return value of type `string` from require("neopywal").setup({ plugins = { mini = { statusline = { mode_colors = { %s = fn(C) } } } } })',
                option
            )
        )

        final_color =
            require("neopywal.utils.color").validate(final_color, default_color) --[[@as NeopywalAlias.valid_color_options]]
        m[option] = final_color
    end

    return {
        MiniStatuslineModeNormal = {
            bg = m.normal,
            fg = C.background,
            styles = { "bold" },
        },
        MiniStatuslineModeVisual = {
            bg = m.visual,
            fg = C.background,
            styles = { "bold" },
        },
        MiniStatuslineModeInsert = {
            bg = m.insert,
            fg = C.background,
            styles = { "bold" },
        },
        MiniStatuslineModeCommand = {
            bg = m.command,
            fg = C.background,
            styles = { "bold" },
        },
        MiniStatuslineModeReplace = {
            bg = m.replace,
            fg = C.background,
            styles = { "bold" },
        },
        MiniStatuslineModeOther = {
            bg = m.other,
            fg = C.background,
            styles = { "bold" },
        },
        MiniStatuslineModeDevInfo = { link = "StatusLine" },
        MiniStatuslineModeFilename = { link = "StatusLineNC" },
        MiniStatuslineModeFileInfo = { link = "StatusLineNC" },
        MiniStatuslineModeInactive = { link = "StatusLineNC" },
    }
end

return M
