local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.indentmini
    local indentmini = O.plugins.indentmini or {}
    local scope_color = indentmini.scope_color or ""
    if type(scope_color) == "function" then scope_color = scope_color(C) end
    assert(
        type(scope_color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { indentmini = { scope_color = fn(C) } } })'
    )

    scope_color =
        require("neopywal.utils.color").validate(scope_color, C.comment)

    local current_scope_color = indentmini.current_scope_color or ""
    if type(current_scope_color) == "function" then
        current_scope_color = current_scope_color(C)
    end
    assert(
        type(current_scope_color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { indentmini = { current_scope_color = fn(C) } } })'
    )

    current_scope_color =
        require("neopywal.utils.color").validate(current_scope_color, C.color4)

    return {
        IndentLine = { fg = scope_color, nocombine = true },
        IndentLineCurrent = { fg = current_scope_color, nocombine = true },
    }
end

return M
