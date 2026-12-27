local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        TSRainbowRed = { fg = C.color1 },
        TSRainbowYellow = { fg = C.color3 },
        TSRainbowBlue = { fg = C.color4 },
        TSRainbowOrange = { fg = C.base16.base09 },
        TSRainbowGreen = { fg = C.color2 },
        TSRainbowViolet = { fg = C.color5 },
        TSRainbowCyan = { fg = C.color6 },
    }
end

return M
