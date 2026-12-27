local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        tkLink = { fg = C.color4 }, -- Links to "@text.uri" => "URLlink".
        tkAliasedLink = { fg = C.color8 },
        tkBrackets = { fg = C.special }, --  Links to "@punctuation.bracket" => "Special".
        tkHighlight = { bg = U.blend(C.warn, C.background, U.dim_strength), fg = C.warn },
        tkTag = { fg = C.tag },
    }
end

return M
