local M = {}

---@return string[]
function M.get()
    local U = require("neopywal.utils.color")
    local C = require("neopywal.lib.palette").get()

    return {
        C.color1,
        C.base16.base09,
        C.color3,
        C.color2,
        C.color6,
        C.color4,
        C.color5,
    }
end

return M
