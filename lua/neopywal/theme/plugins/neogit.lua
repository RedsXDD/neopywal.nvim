local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    return {
        -- General:
        NeogitBranch = { fg = C.color1, styles = { "bold" } },
        NeogitBranchHead = { fg = C.color1, styles = { "bold", "underline" } },
        NeogitCommitViewHeader = {
            bg = C.color4,
            fg = C.background,
            styles = { "bold" },
        },
        NeogitFilePath = { link = "Directory" },
        NeogitFloatHeader = {
            bg = C.background,
            fg = C.color5,
            styles = { "bold" },
        },
        NeogitFloatHeaderHighlight = { link = "NeogitFloatHeader" },
        NeogitObjectId = { fg = U.blend(C.color1, C.color3, 0.3) },
        NeogitRemote = { fg = C.color2, styles = { "bold" } },
        NeogitSectionHeader = { link = "Title" },
        NeogitTagDistance = { fg = U.blend(C.color1, C.color3, 0.2) },
        NeogitTagName = { fg = C.color3 },
        NeogitUnpulledFrom = { fg = C.color2 },
        NeogitUnpushedTo = { fg = C.color6 },

        -- Change.
        NeogitChangeAdded = { fg = C.diff_added, styles = { "bold", "italic" } },
        NeogitChangeCopied = { link = "NeogitChangeModified" },
        NeogitChangeDeleted = {
            fg = C.diff_removed,
            styles = { "bold", "italic" },
        },
        NeogitChangeModified = {
            fg = C.diff_changed,
            styles = { "bold", "italic" },
        },
        NeogitChangeNewFile = { link = "NeogitChangeAdded" },
        NeogitChangeRenamed = { link = "NeogitChangeModified" },
        NeogitChangeUnmerged = { fg = C.warn, styles = { "bold", "italic" } },
        NeogitChangeUpdated = { link = "NeogitChangeModified" },

        -- Diff.
        NeogitDiffAddCursor = {
            bg = C.background,
            fg = C.diff_added,
            styles = { "bold" },
        },
        NeogitDiffAdd = {
            bg = U.blend(C.diff_added, C.background, U.dim_strength),
            fg = C.diff_added,
            styles = { "bold" },
        },
        NeogitDiffAddHighlight = { link = "NeogitDiffAdd" },
        NeogitDiffAdditions = { fg = C.diff_added, styles = { "bold" } },
        NeogitDiffContextCursor = { link = "NeogitDiffContext" },
        NeogitDiffContext = { bg = C.background },
        NeogitDiffContextHighlight = { link = "Cursorline" },
        NeogitDiffDeleteCursor = {
            bg = C.background,
            fg = C.diff_removed,
            styles = { "bold" },
        },
        NeogitDiffDelete = {
            bg = U.blend(C.diff_removed, C.background, U.dim_strength),
            fg = C.diff_removed,
            styles = { "bold" },
        },
        NeogitDiffDeleteHighlight = { link = "NeogitDiffDelete" },
        NeogitDiffDeletions = { fg = C.diff_removed, styles = { "bold" } },
        NeogitDiffHeader = { link = "Title" },
        NeogitDiffHeaderHighlight = { link = "NeogitDiffHeader" },

        -- Graph.
        NeogitGraphAuthor = { fg = C.color1 },
        NeogitGraphBlue = { fg = C.color4 },
        NeogitGraphCyan = { fg = C.color6 },
        NeogitGraphGray = { fg = C.color8 },
        NeogitGraphGreen = { fg = C.color2 },
        NeogitGraphOrange = { fg = C.base16.base09 },
        NeogitGraphPurple = { fg = C.color5 },
        NeogitGraphRed = { fg = C.color1 },
        NeogitGraphWhite = { fg = C.foreground },
        NeogitGraphYellow = { fg = C.color3 },
        NeogitGraphBoldBlue = { fg = C.color4, styles = { "bold" } },
        NeogitGraphBoldCyan = { fg = C.color6, styles = { "bold" } },
        NeogitGraphBoldGray = { fg = C.color8, styles = { "bold" } },
        NeogitGraphBoldGreen = { fg = C.color2, styles = { "bold" } },
        NeogitGraphBoldOrange = {
            fg = C.base16.base09,
            styles = { "bold" },
        },
        NeogitGraphBoldPurple = { fg = C.color5, styles = { "bold" } },
        NeogitGraphBoldRed = { fg = C.color1, styles = { "bold" } },
        NeogitGraphBoldWhite = { fg = C.foreground, styles = { "bold" } },
        NeogitGraphBoldYellow = { fg = C.color3, styles = { "bold" } },

        -- Hunk.
        NeogitHunkHeader = {
            bg = U.blend(C.color4, C.background, U.dim_strength),
            fg = C.color4,
            styles = { "bold" },
        },
        NeogitHunkHeaderCursor = {
            bg = C.background,
            fg = C.color4,
            styles = { "bold" },
        },
        NeogitHunkHeaderHighlight = { link = "NeogitHunkHeader" },
        NeogitHunkMergeHeader = {
            bg = U.blend(C.color2, C.background, U.dim_strength),
            fg = C.color2,
            styles = { "bold" },
        },
        NeogitHunkMergeHeaderCursor = {
            bg = C.background,
            fg = C.color2,
            styles = { "bold" },
        },
        NeogitHunkMergeHeaderHighlight = { link = "NeogitHunkMergeHeader" },

        -- Popup.
        NeogitPopupActionKey = { fg = C.color5 },
        NeogitPopupBold = { styles = { "bold" } },
        NeogitPopupConfigKey = { link = "NeogitPopupActionKey" },
        NeogitPopupOptionKey = { link = "NeogitPopupActionKey" },
        NeogitPopupSwitchKey = { link = "NeogitPopupActionKey" },
        NeogitPopupBranchName = { link = "NeogitBranch" },
        NeogitPopupConfigEnabled = { fg = C.ok },
        NeogitPopupOptionEnabled = { fg = C.ok },
        NeogitPopupSectionTitle = { fg = C.color4 },
        NeogitPopupSwitchEnabled = { fg = C.ok },
    }
end

return M
