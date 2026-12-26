local M = {}

---@return NeopywalAlias.basic_module.get
function M.get()
    ---@type Neopywal.lib.config.options.plugins.flash
    local flash = O.plugins.flash or {}
    local bg = O.transparent_background and C.none
        or U.blend(C.foreground, C.background, 0.2)

    return {
        FlashBackdrop = { fg = C.comment },
        FlashMatch = {
            bg = bg,
            fg = C.color5,
            styles = flash.style or {},
        },
        FlashLabel = {
            bg = bg,
            fg = C.color2,
            styles = flash.style or {},
        },
        FlashPrompt = { link = "NormalFloat" },
        FlashPromptIcon = { fg = C.special },
        FlashCurrent = {
            bg = bg,
            fg = C.color4,
            styles = flash.style or {},
        },
    }
end

return M
