local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    local bg = C.cursorline
    return {
        ScrollbarError = { fg = C.error },
        ScrollbarErrorHandle = { bg = bg, fg = C.error },
        ScrollbarHandle = { bg = bg, fg = C.none },
        ScrollbarHint = { fg = C.hint },
        ScrollbarHintHandle = { bg = bg, fg = C.hint },
        ScrollbarInfo = { fg = C.info },
        ScrollbarInfoHandle = { bg = bg, fg = C.info },
        ScrollbarMisc = { fg = C.color5 },
        ScrollbarMiscHandle = { bg = bg, fg = C.color5 },
        ScrollbarSearch = { fg = C.base16.base09 },
        ScrollbarSearchHandle = {
            bg = bg,
            fg = C.base16.base09,
        },
        ScrollbarWarn = { fg = C.warn },
        ScrollbarWarnHandle = { bg = bg, fg = C.warn },
    }
end

return M
