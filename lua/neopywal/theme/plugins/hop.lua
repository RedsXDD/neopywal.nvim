local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.hop
    local hop = O.plugins.hop or {}
    local bg = O.transparent_background and C.none
        or U.blend(C.foreground, C.background, 0.2)

    return {
        HopNextKey = { bg = bg, fg = C.color5, styles = hop.style or {} },
        HopNextKey1 = { bg = bg, fg = C.color4, styles = hop.style or {} },
        HopNextKey2 = { bg = bg, fg = C.color2, styles = hop.style or {} },
        HopUnmatched = { bg = bg, fg = C.comment },
    }
end

return M
