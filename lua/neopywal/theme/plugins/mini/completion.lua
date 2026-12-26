local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.completion
    local completion = O.plugins.mini.completion or {}
    return {
        MiniCompletionActiveParameter = {
            styles = completion.parameter_style or {},
        },
    }
end

return M
