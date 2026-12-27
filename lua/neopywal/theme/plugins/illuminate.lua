local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.illuminate
    local illuminate = O.plugins.illuminate or {}
    return {
        IlluminatedWordText = {
            bg = C.base16.base02,
            styles = illuminate.style or {},
        },
        IlluminatedWordRead = {
            bg = C.base16.base02,
            styles = illuminate.style or {},
        },
        IlluminatedWordWrite = {
            bg = C.base16.base02,
            styles = vim.tbl_deep_extend(
                "keep",
                illuminate.lsp and { "standout" } or {},
                illuminate.style or {}
            ),
        },
    }
end

return M
