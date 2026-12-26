local M = {}

---@return NeopywalAlias.basic_module.get
local function semantic_tokens()
    return {
        ["@lsp.type.boolean"] = { link = "@boolean" },
        ["@lsp.type.builtinType"] = { link = "@type.builtin" },
        ["@lsp.type.comment"] = { link = "@comment" },
        ["@lsp.type.decorator"] = { link = "@attribute" },
        ["@lsp.type.deriveHelper"] = { link = "@attribute" },
        ["@lsp.type.enum"] = { link = "@type" },
        ["@lsp.type.enumMember"] = { link = "@constant" },
        ["@lsp.type.escapeSequence"] = { link = "@string.escape" },
        ["@lsp.type.formatSpecifier"] = { link = "@markup.list" },
        ["@lsp.type.generic"] = { link = "@variable" },
        ["@lsp.type.interface"] = { fg = C.color4 },
        ["@lsp.type.keyword"] = { link = "@keyword" },
        ["@lsp.type.lifetime"] = { link = "@keyword.storage" },
        ["@lsp.type.namespace"] = { link = "@module" },
        ["@lsp.type.number"] = { link = "@number" },
        ["@lsp.type.operator"] = { link = "@operator" },
        ["@lsp.type.parameter"] = { link = "@variable.parameter" },
        ["@lsp.type.property"] = { link = "@property" },
        ["@lsp.type.selfKeyword"] = { link = "@variable.builtin" },
        ["@lsp.type.selfTypeKeyword"] = { link = "@variable.builtin" },
        ["@lsp.type.string"] = { link = "@string" },
        ["@lsp.type.typeAlias"] = { link = "@type.definition" },
        ["@lsp.type.unresolvedReference"] = {
            link = "Error",
            styles = { "undercurl" },
        },
        ["@lsp.type.variable"] = {}, -- use treesitter styles for regular variables
        ["@lsp.typemod.class.defaultLibrary"] = { link = "@type.builtin" },
        ["@lsp.typemod.enum.defaultLibrary"] = { link = "@type.builtin" },
        ["@lsp.typemod.enumMember.defaultLibrary"] = {
            link = "@constant.builtin",
        },
        ["@lsp.typemod.function.defaultLibrary"] = {
            link = "@function.builtin",
        },
        ["@lsp.typemod.keyword.async"] = { link = "@keyword.coroutine" },
        ["@lsp.typemod.keyword.injected"] = { link = "@keyword" },
        ["@lsp.typemod.macro.defaultLibrary"] = { link = "@function.builtin" },
        ["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" },
        ["@lsp.typemod.operator.injected"] = { link = "@operator" },
        ["@lsp.typemod.string.injected"] = { link = "@string" },
        ["@lsp.typemod.struct.defaultLibrary"] = { link = "@type.builtin" },
        ["@lsp.typemod.type.defaultLibrary"] = { fg = C.color4 },
        ["@lsp.typemod.typeAlias.defaultLibrary"] = { fg = C.color4 },
        ["@lsp.typemod.variable.callable"] = { link = "@function" },
        ["@lsp.typemod.variable.defaultLibrary"] = {
            link = "@variable.builtin",
        },
        ["@lsp.typemod.variable.injected"] = { link = "@variable" },
        ["@lsp.typemod.variable.static"] = { link = "@constant" },

        -- NOTE: maybe add these with distinct highlights?
        -- ["@lsp.typemod.variable.globalScope"] (global variables)

        -- C/CPP
        ["@lsp.typemod.type.defaultLibrary.c"] = { link = "@type.builtin.c" },
        ["@lsp.typemod.type.defaultLibrary.cpp"] = { link = "@type.builtin.c" },

        -- FIX: #if and #elif preprocessor directives having commented out code blocks.
        -- REF: https://www.reddit.com/r/neovim/comments/13tzjz7/neovim_c_highlighting_define_from_other_file_issue/
        ["@lsp.type.comment.c"] = {},
        ["@lsp.type.comment.cpp"] = {},
    }
end

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.lsp
    local lsp = O.plugins.lsp or {}
    local virtual_text = lsp.virtual_text or {}
    local underlines = lsp.underlines or {}
    local inlay_hints = lsp.inlay_hints or {}

    local darkening_percentage = 0.2
    local tokens = semantic_tokens()

    local ret = {
        -- These groups are for the native LSP client. Some other LSP clients may
        -- use these groups, or use their own. Consult your LSP client's documentation.

        LspInfoBorder = { link = "FloatBorder" }, -- LspInfo border
        LspCodeLens = { fg = C.comment }, -- virtual text of the codelens
        LspCodeLensSeparator = { link = "LspCodeLens" }, -- virtual text of the codelens separators
        LspInlayHint = {
            bg = (O.transparent_background or not inlay_hints.background)
                    and C.none
                or U.blend(C.inlay_hints, C.background, darkening_percentage),
            fg = U.blend(C.inlay_hints, C.foreground, 0.7),
            styles = inlay_hints.style or {},
        }, -- Virtual text of the inlay hints.

        LspReferenceText = {
            bg = U.blend(C.foreground, C.background, darkening_percentage),
            styles = { "bold" },
        }, -- used for highlighting "text" references
        LspReferenceRead = {
            bg = U.blend(C.foreground, C.background, darkening_percentage),
            styles = { "bold" },
        }, -- used for highlighting "read" references
        LspReferenceWrite = {
            bg = U.blend(C.foreground, C.background, darkening_percentage),
            styles = { "bold" },
        }, -- used for highlighting "write" references

        LspDiagnosticsDefaultError = { link = "DiagnosticError" }, -- Used as the base highlight group. Other LspDiagnostic highlights link to this by default (except Underline)
        LspDiagnosticsDefaultWarning = { link = "DiagnosticWarn" }, -- Used as the base highlight group. Other LspDiagnostic highlights link to this by default (except Underline)
        LspDiagnosticsDefaultInformation = { link = "DiagnosticInfo" }, -- Used as the base highlight group. Other LspDiagnostic highlights link to this by default (except Underline)
        LspDiagnosticsDefaultHint = { link = "DiagnosticHint" }, -- Used as the base highlight group. Other LspDiagnostic highlights link to this by default (except Underline)

        LspDiagnosticsHint = { link = "DiagnosticHint" },
        LspDiagnosticsInformation = { link = "DiagnosticInfo" },
        LspDiagnosticsWarning = { link = "DiagnosticWarn" },
        LspDiagnosticsError = { link = "DiagnosticError" },

        -- LspDiagnosticsFloatingError         = { }, -- Used to color "Error" diagnostic messages in diagnostics float
        -- LspDiagnosticsFloatingWarning       = { }, -- Used to color "Warning" diagnostic messages in diagnostics float
        -- LspDiagnosticsFloatingInformation   = { }, -- Used to color "Information" diagnostic messages in diagnostics float
        -- LspDiagnosticsFloatingHint          = { }, -- Used to color "Hint" diagnostic messages in diagnostics float

        LspDiagnosticsVirtualTextError = { link = "DiagnosticError" }, -- Used for "Error" diagnostic virtual text
        LspDiagnosticsVirtualTextWarning = { link = "DiagnosticWarn" }, -- Used for "Warning" diagnostic virtual text
        LspDiagnosticsVirtualTextInformation = { link = "DiagnosticInfo" }, -- Used for "Information" diagnostic virtual text
        LspDiagnosticsVirtualTextHint = { link = "DiagnosticHint" }, -- Used for "Hint" diagnostic virtual text

        LspDiagnosticsUnderlineError = {
            sp = C.error,
            styles = underlines.errors or {},
        }, -- Used to underline "Error" diagnostics
        LspDiagnosticsUnderlineWarning = {
            sp = C.warn,
            styles = underlines.warnings or {},
        }, -- Used to underline "Warning" diagnostics
        LspDiagnosticsUnderlineInformation = {
            sp = C.info,
            styles = underlines.information or {},
        }, -- Used to underline "Information" diagnostics
        LspDiagnosticsUnderlineHint = {
            sp = C.hint,
            styles = underlines.hints or {},
        }, -- Used to underline "Hint" diagnostics

        DiagnosticUnderlineOk = { sp = C.ok, styles = underlines.ok or {} }, -- Used to underline "Ok" diagnostics
        DiagnosticUnderlineError = {
            sp = C.error,
            styles = underlines.errors or {},
        }, -- Used to underline "Error" diagnostics
        DiagnosticUnderlineWarn = {
            sp = C.warn,
            styles = underlines.warnings or {},
        }, -- Used to underline "Warning" diagnostics
        DiagnosticUnderlineInfo = {
            sp = C.info,
            styles = underlines.information or {},
        }, -- Used to underline "Information" diagnostics
        DiagnosticUnderlineHint = {
            sp = C.hint,
            styles = underlines.hints or {},
        }, -- Used to underline "Hint" diagnostics

        DiagnosticFloatingOk = { link = "DiagnosticOk" }, -- Used to color "Ok" diagnostic messages in diagnostics float
        DiagnosticFloatingError = { link = "DiagnosticError" }, -- Used to color "Error" diagnostic messages in diagnostics float
        DiagnosticFloatingWarn = { link = "DiagnosticWarn" }, -- Used to color "Warn" diagnostic messages in diagnostics float
        DiagnosticFloatingInfo = { link = "DiagnosticInfo" }, -- Used to color "Info" diagnostic messages in diagnostics float
        DiagnosticFloatingHint = { link = "DiagnosticHint" }, -- Used to color "Hint" diagnostic messages in diagnostics float

        DiagnosticSignOk = { link = "DiagnosticOk" }, -- Used for "Ok" signs in sign column
        DiagnosticSignError = { link = "DiagnosticError" }, -- Used for "Error" signs in sign column
        DiagnosticSignWarn = { link = "DiagnosticWarn" }, -- Used for "Warn" signs in sign column
        DiagnosticSignInfo = { link = "DiagnosticInfo" }, -- Used for "Info" signs in sign column
        DiagnosticSignHint = { link = "DiagnosticHint" }, -- Used for "Hint" signs in sign column

        DiagnosticVirtualTextOk = {
            bg = U.blend(C.ok, C.background, darkening_percentage),
            fg = C.ok,
            styles = virtual_text.ok or {},
        }, -- Used for "Ok" diagnostic virtual text
        DiagnosticVirtualTextError = {
            bg = U.blend(C.error, C.background, darkening_percentage),
            fg = C.error,
            styles = virtual_text.errors or {},
        }, -- Used for "Error" diagnostic virtual text
        DiagnosticVirtualTextWarn = {
            bg = U.blend(C.warn, C.background, darkening_percentage),
            fg = C.warn,
            styles = virtual_text.warnings or {},
        }, -- Used for "Warning" diagnostic virtual text
        DiagnosticVirtualTextInfo = {
            bg = U.blend(C.info, C.background, darkening_percentage),
            fg = C.info,
            styles = virtual_text.information or {},
        }, -- Used for "Information" diagnostic virtual text
        DiagnosticVirtualTextHint = {
            bg = U.blend(C.hint, C.background, darkening_percentage),
            fg = C.hint,
            styles = virtual_text.hints or {},
        }, -- Used for "Hint" diagnostic virtual text
    }

    for k, v in pairs(tokens) do
        ret[tostring(k)] = v
    end

    return ret
end

return M
