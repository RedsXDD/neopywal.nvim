local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.ts_context
    local ts_context = O.plugins.ts_context or {}
    local fg = O.transparent_background and C.foreground or C.comment
    local bg = O.transparent_background and C.none
        or ts_context.dim_background and C.dim_bg
        or C.background

    return {
        TreesitterContext = { bg = bg },
        TreesitterContextLineNumber = { bg = bg, fg = fg },
        TreesitterContextBottom = {
            bg = bg,
            sp = fg,
            styles = ts_context.style or {},
        },
        TreesitterContextLineNumberBottom = { link = "TreesitterContextBottom" },
        TreesitterContextSeparator = { bg = bg, fg = fg },
    }
end

return M
