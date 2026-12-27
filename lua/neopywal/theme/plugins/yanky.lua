local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        YankyPut = { bg = U.blend(C.ok, C.background, U.dim_strength), fg = C.ok },
        YankyYanked = { bg = U.blend(C.warn, C.background, U.dim_strength), fg = C.warn },
    }
end

return M
