local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.hipatterns
    local hipatterns = O.plugins.mini.hipatterns or {}
    local style = hipatterns.style or {}
    return {
        MiniHipatternsFixme = {
            bg = C.error,
            fg = C.background,
            styles = style.fixme or {},
        },
        MiniHipatternsHack = {
            bg = C.hint,
            fg = C.background,
            styles = style.hack or {},
        },
        MiniHipatternsTodo = {
            bg = C.color4,
            fg = C.background,
            styles = style.todo or {},
        },
        MiniHipatternsNote = {
            bg = C.info,
            fg = C.background,
            styles = style.note or {},
        },
    }
end

return M
