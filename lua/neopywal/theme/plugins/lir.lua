local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.lir
    local lir = O.plugins.lir or {}
    local ret = {
        LirFloatNormal = { link = "NormalFloat" },
        LirDir = { link = "Directory" },
        LirSymLink = { fg = C.color6 },
        LirEmptyDirText = { link = "Directory" },
        LirFloatCurdirWindowNormal = { fg = C.foreground },
        LirFloatCurdirWindowDirName = { fg = C.color5, styles = { "bold" } },
        LirFloatBorder = { link = "FloatBorder" },
        LirFloatCursorLine = { link = "CursorLine" },
        DevIconLirFolderNode = { link = "Directory" },
    }

    if lir.git_status then
        ret = vim.tbl_deep_extend("keep", ret, {
            LirGitStatusBracket = { fg = C.special },
            LirGitStatusIndex = { fg = C.color6 },
            LirGitStatusWorktree = { fg = C.color3 },
            LirGitStatusUnmerged = { fg = C.warn },
            LirGitStatusUntracked = { fg = C.diff_untracked },
            LirGitStatusIgnored = { fg = C.unnecessary },
        }) --[[@as NeopywalAlias.basic_module.get]]
    end

    return ret
end

return M
