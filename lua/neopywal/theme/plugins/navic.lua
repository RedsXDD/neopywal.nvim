local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.navic
    local navic = O.plugins.navic or {}
    local text_color = navic.dim_text and C.color8 or C.foreground
    local fallback_bg = O.transparent_background and C.none or C.background
    local bg_color = navic.bg_color or ""
    if type(bg_color) == "function" then bg_color = bg_color(C) end
    assert(
        type(bg_color) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { navic = { bg_color = fn(C) } } })'
    )

    bg_color = require("neopywal.utils.color").validate(bg_color, fallback_bg)
    local kinds =
        require("neopywal.utils.kinds").get("NavicIcons%s", { bg = bg_color })
    return vim.tbl_deep_extend("force", kinds, {
        NavicText = {
            bg = bg_color,
            fg = text_color,
            styles = navic.text_style or {},
        },
        NavicSeparator = {
            bg = bg_color,
            fg = navic.hide_separator and bg_color or text_color,
        },
    })
end

return M
