local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        LazyProgressDone = { fg = C.variable },
        LazySpecial = { fg = C.specialchar },
        LazyDir = { link = "Directory" },
        LazyValue = { fg = C.string },
        LazyUrl = { link = "URLlink" },
        LazyDimmed = { link = (O.dim_inactive and "NormalNC" or "Conceal") },
        LazyCommit = { fg = C.identifier },
        LazyH1 = {
            bg = C.base16.base02,
            styles = { "bold" },
        }, -- Non-selected buttons.
        LazyH2 = { styles = { "bold" } },
        LazyButton = {
            bg = C.base16.base01,
            styles = { "bold" },
        }, -- Selected buttons.
        LazyReasonRuntime = { fg = C.macro },
        LazyReasonRequire = { fg = C.include },
        LazyButtonActive = { link = "LazyH1" },
        LazyReasonStart = { fg = C.color2 },
    }
end

return M
