local M = {}

---@return table<string, Neopywal.valid_highlights>
function M.get()
    ---@type Neopywal.lib.config.options.plugins.mini.trailspace
    local trailspace = O.plugins.mini.trailspace
    local color_opts = trailspace.color or {}
    if type(color_opts) == "function" then color_opts = color_opts(C) end
    assert(
        (type(color_opts) == "string" or type(color_opts) == "table"),
        'Must return value of type `string` or type `table` from require("neopywal").setup({ plugins = { mini = { trailspace = { color = fn(C) } } } })'
    )

    if type(color_opts) == "string" then
        return {
            MiniTrailspace = {
                styles = trailspace.style or {},
                bg = require("neopywal.utils.color").validate(
                    color_opts,
                    C.warn
                ),
            },
        }
    end

    local bg = color_opts.bg or ""
    if type(bg) == "function" then bg = bg(C) end
    assert(
        type(bg) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { mini = { trailspace = { color = { bg = fn(C) } } } } })'
    )
    bg = require("neopywal.utils.color").validate(bg, C.warn)

    local fg = color_opts.fg or ""
    if type(fg) == "function" then fg = fg(C) end
    assert(
        type(fg) == "string",
        'Must return value of type `string` from require("neopywal").setup({ plugins = { mini = { trailspace = { color = { fg = fn(C) } } } } })'
    )
    fg = require("neopywal.utils.color").validate(fg, C.warn)

    return {
        MiniTrailspace = {
            bg = bg,
            fg = fg,
            styles = trailspace.style or {},
        },
    }
end

return M
