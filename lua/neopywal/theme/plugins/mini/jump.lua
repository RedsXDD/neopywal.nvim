local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.jump
    local jump = O.plugins.mini.jump or {}
    local bg = O.transparent_background and C.none
        or U.blend(C.foreground, C.background, 0.2)

    return {
        MiniJump = {
            bg = bg,
            fg = C.color2,
            styles = jump.style or {},
        },
    }
end

return M
