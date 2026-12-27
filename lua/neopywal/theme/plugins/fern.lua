local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        FernMarkedLine = { fg = C.warn, styles = { "bold" } },
        FernMarkedText = { link = "FernMarkedLine" },
    }
end

return M
