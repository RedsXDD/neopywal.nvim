local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        AlphaShortcut = { fg = C.base16.base09 },
        AlphaHeader = { fg = C.color4, styles = { "bold" } },
        AlphaFooter = { fg = C.color5, styles = { "bold" } },
        AlphaButtons = { fg = C.color6 },
    }
end

return M
