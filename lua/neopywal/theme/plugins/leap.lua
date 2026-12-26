local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.leap
    local leap = O.plugins.leap or {}
    local bg = O.transparent_background and C.none
        or U.blend(C.foreground, C.background, 0.2)

    return {
        LeapBackdrop = { fg = C.comment },
        LeapMatch = {
            bg = bg,
            fg = C.color5,
            styles = leap.style or {},
        },
        LeapLabel = {
            bg = bg,
            fg = C.color2,
            styles = leap.style or {},
        },
    }
end

return M
