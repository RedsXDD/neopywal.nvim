local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.indentscope
    local indentscope = O.plugins.mini.indentscope or {}
    local scope_color = indentscope.scope_color or ""
    if type(scope_color) == "function" then scope_color = scope_color(C) end
    assert(
        type(scope_color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { mini = { indentscope = { scope_color = fn(C) } } } })'
    )

    scope_color =
        require("neopywal.utils.color").validate(scope_color, C.comment)
    return {
        MiniIndentscopeSymbol = { fg = scope_color },
        MiniIndentscopePrefix = { styles = { "nocombine" } }, -- Make it invisible
    }
end

return M
