local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.window_picker
    local window_picker = O.plugins.window_picker
    local color = window_picker.color or ""
    if type(color) == "function" then color = color(C) end
    assert(
        type(color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { window_picker = { color = fn(C) } } })'
    )

    color = require("neopywal.utils.color").validate(color, C.color4)
    return {
        WindowPickerStatusLine = { fg = color, styles = { "bold", "italic" } },
        WindowPickerStatusLineNC = { fg = color, styles = { "bold", "italic" } },
        WindowPickerWinBar = { fg = color, styles = { "bold", "italic" } },
        WindowPickerWinBarNC = { fg = color, styles = { "bold", "italic" } },
    }
end

return M
