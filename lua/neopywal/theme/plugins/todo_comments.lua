local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.todo_comments
    local todo_comments = O.plugins.todo_comments or {}
    local style = todo_comments.style or {}
    return {
        TodoSignFIX = { fg = C.error },
        TodoFgFIX = {
            fg = C.error,
            styles = style.fix or {},
        },
        TodoBgFIX = {
            bg = C.error,
            fg = C.background,
            styles = style.fix or {},
        },

        TodoSignHACK = { fg = C.hint },
        TodoFgHACK = {
            fg = C.hint,
            styles = style.hack or {},
        },
        TodoBgHACK = {
            bg = C.hint,
            fg = C.background,
            styles = style.hack or {},
        },

        TodoSignTODO = { fg = C.color4 },
        TodoFgTODO = {
            fg = C.color4,
            styles = style.todo or {},
        },
        TodoBgTODO = {
            bg = C.color4,
            fg = C.background,
            styles = style.todo or {},
        },

        TodoSignNOTE = { fg = C.info },
        TodoFgNOTE = {
            fg = C.info,
            styles = style.note or {},
        },
        TodoBgNOTE = {
            bg = C.info,
            fg = C.background,
            styles = style.note or {},
        },

        TodoSignPERF = { fg = C.ok },
        TodoFgPERF = {
            fg = C.ok,
            styles = style.perf or {},
        },
        TodoBgPERF = {
            bg = C.ok,
            fg = C.background,
            styles = style.perf or {},
        },

        TodoSignTEST = { fg = C.unnecessary },
        TodoFgTEST = {
            fg = C.unnecessary,
            styles = style.test or {},
        },
        TodoBgTEST = {
            bg = C.unnecessary,
            fg = C.background,
            styles = style.test or {},
        },

        TodoSignWARN = { fg = C.warn },
        TodoFgWARN = {
            fg = C.warn,
            styles = style.warn or {},
        },
        TodoBgWARN = {
            bg = C.warn,
            fg = C.background,
            styles = style.warn or {},
        },
    }
end

return M
