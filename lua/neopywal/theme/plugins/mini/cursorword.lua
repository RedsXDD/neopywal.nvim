local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.cursorword
    local cursorword = O.plugins.mini.cursorword or {}
    return {
        MiniCursorword = { styles = cursorword.style or {} },
        MiniCursorwordCurrent = { link = "MiniCursorword" },
    }
end

return M
