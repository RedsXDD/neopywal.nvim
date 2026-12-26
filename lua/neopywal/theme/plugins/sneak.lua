local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.sneak
    local sneak = O.plugins.sneak or {}
    local sneak_color = sneak.sneak_color or ""
    if type(sneak_color) == "function" then sneak_color = sneak_color(C) end
    assert(
        type(sneak_color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { sneak = { sneak_color = fn(C) } } })'
    )

    sneak_color =
        require("neopywal.utils.color").validate(sneak_color, C.color5)

    return {
        Sneak = {
            bg = sneak_color,
            fg = C.background,
            styles = sneak.style or {},
        },
        SneakScope = {
            bg = U.blend(sneak_color, C.background, 0.2),
            styles = sneak.style or {},
        },
        SneakLabel = {
            bg = sneak_color,
            fg = C.background,
            styles = sneak.style or {},
        },
        SneakLabelMast = { bg = sneak_color, fg = sneak_color },
    }
end

return M
