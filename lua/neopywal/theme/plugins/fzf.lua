local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        FzfLuaNormal = { link = "NormalFloat" },
        FzfLuaBorder = { link = "FloatBorder" },
        FzfLuaTitle = { link = "FloatTitle" },
        FzfLuaHeaderBind = { fg = C.color3 },
        FzfLuaHeaderText = { fg = C.base16.base09 },
        FzfLuaPathColNr = { fg = C.color4 },
        FzfLuaPathLineNr = { fg = C.color2 },
        FzfLuaBufName = { fg = U.blend(C.color5, C.foreground, 0.8) },
        FzfLuaBufNr = { fg = C.color3 },
        FzfLuaBufFlagCur = { fg = C.base16.base09 },
        FzfLuaBufFlagAlt = { fg = C.color4 },
        FzfLuaTabTitle = { fg = C.color6, styles = { "bold" } },
        FzfLuaTabMarker = { fg = C.color3, styles = { "bold" } },
        FzfLuaLiveSym = { fg = C.base16.base09 },
    }
end

return M
