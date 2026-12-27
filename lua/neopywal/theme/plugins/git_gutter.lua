local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        GitGutterAdd = { fg = C.diff_added },
        GitGutterChange = { fg = C.diff_changed },
        GitGutterDelete = { fg = C.diff_removed },
        GitGutterChangeDelete = { fg = C.base16.base09 },
    }
end

return M
