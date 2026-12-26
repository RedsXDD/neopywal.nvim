local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.pounce
    local pounce = O.plugins.pounce or {}
    local bg = O.transparent_background and C.none
        or U.blend(C.foreground, C.background, 0.2)

    return {
        PounceMatch = {
            bg = bg,
            fg = C.color5,
            styles = pounce.style or {},
        },
        PounceGap = {
            bg = bg,
            fg = C.color3,
            styles = pounce.style or {},
        },
        PounceAccept = {
            bg = bg,
            fg = C.color2,
            styles = pounce.style or {},
        },
        PounceAcceptBest = {
            bg = bg,
            fg = C.color6,
            styles = pounce.style or {},
        },
    }
end

return M
