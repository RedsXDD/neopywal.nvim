local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.beacon
    local beacon = O.plugins.beacon or {}
    local beacon_color = beacon.color or ""
    if type(beacon_color) == "function" then beacon_color = beacon_color(C) end
    assert(
        type(beacon_color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { beacon = { color = fn(C) } } })'
    )

    beacon_color =
        require("neopywal.utils.color").validate(beacon_color, C.color4)
    return {
        Beacon = { bg = beacon_color },
    }
end

return M
