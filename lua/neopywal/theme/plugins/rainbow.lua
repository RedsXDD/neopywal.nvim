local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        RainbowDelimiterRed = { fg = C.color1 },
        RainbowDelimiterYellow = { fg = C.color3 },
        RainbowDelimiterBlue = { fg = C.color4 },
        RainbowDelimiterOrange = { fg = C.base16.base09 },
        RainbowDelimiterGreen = { fg = C.color2 },
        RainbowDelimiterViolet = { fg = C.color5 },
        RainbowDelimiterCyan = { fg = C.color6 },
    }
end

return M
