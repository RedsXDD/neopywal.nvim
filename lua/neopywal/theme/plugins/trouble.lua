local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    local kinds = require("neopywal.utils.kinds").get("TroubleIcon%s")
    return vim.tbl_deep_extend("force", kinds, {
        TroubleSource = { fg = C.comment },
        TroubleIndent = { fg = C.comment },
        TroubleIndentFoldClosed = { link = "TroubleIndent" },
        TroubleCount = { fg = C.color6, styles = { "bold" } },
        TroubleIconDirectory = { link = "TroubleFilename" },
        TroubleCode = { fg = C.warn, styles = { "bold" } },
        TroubleNormal = { bg = O.transparent_background and C.none or C.dim_bg },
        TroubleText = { fg = C.color2 },
        TroubleNormalNC = { link = "NormalNC" },
    })
end

return M
