local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    local hl = {
        Headline = { bg = C.base16.base01 },
        Dash = { fg = C.base16.base09 },
        Quote = { link = "Identifier" }, -- Links to "@markup.quote" => "Identifier".
        CodeBlock = { bg = C.base16.base01 },
    }

    for i, color in ipairs(require("neopywal.utils.rainbow").get()) do
        hl["Headline" .. i] = { bg = color }
    end

    return hl
end

return M
