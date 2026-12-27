local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        gitcommitSummary = { fg = C.diff_removed },
        gitcommitUntracked = { fg = C.diff_untracked },
        gitcommitDiscarded = { fg = C.diff_untracked },
        gitcommitSelected = { fg = C.diff_untracked },
        gitcommitUnmerged = { fg = C.diff_untracked },
        gitcommitOnBranch = { fg = C.diff_untracked },
        gitcommitArrow = { fg = C.diff_untracked },
        gitcommitFile = { fg = C.diff_added },
    }
end

return M
