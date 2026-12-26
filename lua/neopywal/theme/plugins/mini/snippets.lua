local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.snippets
    local snippets = O.plugins.mini.snippets or {}
    return {
        MiniSnippetsCurrent = {
            sp = C.warn,
            styles = snippets.style or {},
        },
        MiniSnippetsCurrentReplace = {
            sp = C.color1,
            styles = snippets.style or {},
        },
        MiniSnippetsFinal = {
            sp = C.color2,
            styles = snippets.style or {},
        },
        MiniSnippetsUnvisited = {
            sp = C.color6,
            styles = snippets.style or {},
        },
        MiniSnippetsVisited = {
            sp = C.color4,
            styles = snippets.style or {},
        },
    }
end

return M
