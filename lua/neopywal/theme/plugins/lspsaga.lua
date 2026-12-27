local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.lspsaga
    local lspsaga = O.plugins.lspsaga or {}
    local lsp_kinds = require("neopywal.utils.kinds").get("LspKind%s")
    local saga_kinds = require("neopywal.utils.kinds").get("Saga%s", {
        styles = lspsaga.winbar_style ~= nil and lspsaga.winbar_style or {},
    })

    return vim.tbl_deep_extend("force", saga_kinds, lsp_kinds, {
        -- General.
        SagaBeacon = { bg = U.blend(C.color4, C.background, U.dim_strength) },
        RenameNormal = { fg = C.foreground },
        SagaActionTitle = {
            bg = C.color6,
            fg = C.background,
            styles = { "bold", "italic" },
        },
        SagaImpIcon = { fg = C.color1 },
        SagaButton = { link = "SagaActionTitle" },
        SagaLightBulb = { link = "DiagnosticHint" },
        SagaToggle = { link = "SagaInCurrent" },

        -- Winbar.
        SagaFolderName = {
            fg = lspsaga.dim_folder and C.comment or C.foreground,
            styles = lspsaga.winbar_style or {},
        },
        SagaFileName = {
            fg = lspsaga.dim_filename and C.comment or C.foreground,
            styles = lspsaga.winbar_style or {},
        },
        SagaSep = {
            fg = lspsaga.dim_separator and C.comment or C.foreground,
            styles = lspsaga.winbar_style or {},
        },
        SagaWinbarSep = { link = "SagaSep" },

        -- Finder.
        SagaText = { fg = C.comment },
        SagaFinderFname = { fg = C.func },
        SagaCount = { fg = C.color6 },
        SagaInCurrent = { fg = C.comment },
        SagaSpinner = { fg = C.color4 },
        SagaSpinnerTitle = { link = "SagaSpinner" },

        -- Code actions.
        SagaSelect = { fg = C.color4, styles = { "bold", "italic" } },
        CodeActionText = { fg = C.comment },
        SagaVirtLine = { fg = C.comment },
    })
end

---@return table<string, string[]>
function M.get_kinds()
    return {
        Array = { " ", "LspKindArray" },
        Boolean = { "󰨙 ", "LspKindBoolean" },
        Class = { " ", "LspKindClass" },
        Constant = { "󰏿 ", "LspKindConstant" },
        Constructor = { " ", "LspKindConstructor" },
        Enum = { " ", "LspKindEnum" },
        EnumMember = { " ", "LspKindEnumMember" },
        Event = { " ", "LspKindEvent" },
        Field = { " ", "LspKindField" },
        File = { "󰈙 ", "LspKindFile" },
        Folder = { " ", "LspKindFolder" },
        Function = { "󰊕 ", "LspKindFunction" },
        Interface = { " ", "LspKindInterface" },
        Key = { "󰌋 ", "LspKindKey" },
        Macro = { " ", "LspKindMacro" },
        Method = { "󰊕 ", "LspKindMethod" },
        Module = { " ", "LspKindModule" },
        Namespace = { "󰦮 ", "LspKindNamespace" },
        Null = { " ", "LspKindNull" },
        Number = { "󰎠 ", "LspKindNumber" },
        Object = { " ", "LspKindObject" },
        Operator = { "󰆕 ", "LspKindOperator" },
        Package = { "󰏖 ", "LspKindPackage" },
        Parameter = { " ", "LspKindParameter" },
        Property = { "󰜢 ", "LspKindProperty" },
        Snippet = { " ", "LspKindSnippet" },
        StaticMethod = { "󰠄 ", "LspKindStaticMethod" },
        String = { "󰀬 ", "LspKindString" },
        Struct = { "󰆼 ", "LspKindStruct" },
        Text = { "󰉿 ", "LspKindText" },
        TypeAlias = { " ", "LspKindTypeAlias" },
        TypeParameter = { "󰊄 ", "LspKindTypeParameter" },
        Unit = { "󰑭 ", "LspKindUnit" },
        Value = { " ", "LspKindValue" },
        Variable = { "󰀫 ", "LspKindVariable" },
    }
end

return M
