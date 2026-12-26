local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.colorful_winsep
    local winsep = O.plugins.colorful_winsep or {}
    local winsep_color = winsep.color or ""
    if type(winsep_color) == "function" then winsep_color = winsep_color(C) end
    assert(
        type(winsep_color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { colorful_winsep = { color = fn(C) } } })'
    )

    winsep_color =
        require("neopywal.utils.color").validate(winsep_color, C.color4)
    return {
        NvimSeparator = {
            bg = O.transparent_background and C.none
                or O.dim_inactive and C.dim_bg
                or C.background,
            fg = winsep_color,
        },
    }
end

return M
