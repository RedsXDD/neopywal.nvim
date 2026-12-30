---@class Utils.color
local M = {
    -- Used, for example, to get a dimmer bg for
    -- LSP diagnostic bubbles, in order for fg to be visible
    -- despite bg and fg using the same base color.
    -- E.g.:
    --  bg = U.blend(C.color2, C.background, U.dim_strength),
    --  fg = C.color2,
    dim_strength = 0.2,
}

local modpath = ... --[[@as string]]
local has_hsluv, _hsluv =
    pcall(require, modpath:gsub("[./]init$", ""):match("(.+)%.") .. ".hsluv")
assert(
    has_hsluv,
    string.format(
        "`%s` requires the library module `hsluv.lua` to be located at the same path as itself, make sure to download it from were you originally got `%s`. Recieved error: %s",
        modpath,
        modpath,
        _hsluv
    )
)
local hsluv = _hsluv --[[@as Hsluv]]

---@return number
---@param color number
local function ensureColor(color)
    local result = color

    -- Ensure the blended value is not less than 0.
    -- This prevents the color from being too dark.
    result = math.max(0, result)

    -- Ensure the blended value is not more than 255.
    -- This prevents the color from being too bright.
    result = math.min(result, 255)

    -- Round the blended value to the nearest integer.
    -- This ensures the color value is a whole number.
    result = math.floor(result + 0.5)

    return result
end

---@return { [1]: number?, [2]: number?, [3]: number? }
---@param hex_color? string
function M.hexToRgb(hex_color)
    if not hex_color or hex_color == "" then return { 0, 0, 0 } end
    local hex_chars = "[abcdef0-9][abcdef0-9]"
    local pattern = "^#("
        .. hex_chars
        .. ")("
        .. hex_chars
        .. ")("
        .. hex_chars
        .. ")$"
    hex_color = string.lower(hex_color)

    assert(
        string.find(hex_color, pattern) ~= nil,
        "hex_to_rgb: invalid hex_str: " .. tostring(hex_color)
    )

    local r, g, b = string.match(hex_color, pattern)
    assert(type(r) == "string")
    assert(type(g) == "string")
    assert(type(b) == "string")
    return {
        tonumber(r, 16),
        tonumber(g, 16),
        tonumber(b, 16),
    }
end

---@return string
---@param rgb { [1]: number, [2]: number, [3]: number }
function M.RgbToHex(rgb)
    local hexadecimal = "#"

    for _, value in pairs(rgb) do
        local hex = ""

        while value > 0 do
            local index = math.fmod(value, 16) + 1
            ---@diagnostic disable-next-line: iter-variable-reassign
            value = math.floor(value / 16)
            hex = string.sub(
                hsluv.hexChars,
                index --[[@as integer]],
                index --[[@as integer]]
            ) .. hex
        end

        if string.len(hex) == 0 then
            hex = "00"
        elseif string.len(hex) == 1 then
            hex = "0" .. hex
        end

        hexadecimal = hexadecimal .. hex
    end

    return hexadecimal
end

---@return string
---@param color1? string
---@param color2? string
---@param percentage? number
function M.blend(color1, color2, percentage)
    -- Convert factor to a number if it's a hex string. Making sure it's betwheen 0 and 1.
    if not percentage then percentage = 0 end
    if type(percentage) == "string" then
        percentage = math.abs((tonumber(percentage, 16) or 0 / 0xff))
    else
        percentage = math.abs(percentage)
    end

    -- Convert hex colors to RGB.
    local rgb_color1 = M.hexToRgb(color1)
    local rgb_color2 = M.hexToRgb(color2)

    -- Function to blend a single color channel.
    local blendChannel = function(i)
        local result = (
            percentage * rgb_color1[i] + ((1 - percentage) * rgb_color2[i])
        )
        return ensureColor(result)
    end

    -- Convert the blended RGB color back to hexadecimal and return it.
    return string.format(
        "#%02x%02x%02x",
        blendChannel(1),
        blendChannel(2),
        blendChannel(3)
    )
end

---@return string
---@param color? string
---@param factor? number
function M.darken(color, factor)
    if not factor then factor = 0 end
    factor = math.abs(factor)
    local rgb_color = M.hexToRgb(color)

    -- Function to subtract the factor from each component of the RGB color.
    local blendChannel = function(index)
        local blend = (rgb_color[index] - factor)
        return ensureColor(blend)
    end

    -- Convert the darkened RGB color back to hexadecimal and return it.
    return string.format(
        "#%02x%02x%02x",
        blendChannel(1),
        blendChannel(2),
        blendChannel(3)
    )
end

---@return string
---@param color? string
---@param factor? number
function M.lighten(color, factor)
    if not factor then factor = 0 end
    factor = math.abs(factor)
    local rgb_color = M.hexToRgb(color)

    -- Function to add the factor from each component of the RGB color.
    local blendChannel = function(index)
        local blend = (rgb_color[index] + factor)
        return ensureColor(blend)
    end

    -- Convert the lightened RGB color back to hexadecimal and return it.
    return string.format(
        "#%02x%02x%02x",
        blendChannel(1),
        blendChannel(2),
        blendChannel(3)
    )
end

---@return string
---@param color? string
---@param percentage? number
function M.blacken(color, percentage)
    if not color or color == "" then color = "#000000" end
    local hsl = hsluv.hex_to_hsluv(color)
    local larpSpace = hsl[3]
    if not percentage then percentage = 0 end
    if percentage < 0 then larpSpace = 1000 - hsl[3] end
    hsl[3] = hsl[3] - larpSpace * percentage
    return hsluv.hsluv_to_hex(hsl)
end

---@return string
---@param color? string
---@param percentage? number
function M.brighten(color, percentage)
    if not color or color == "" then color = "#000000" end
    local hsl = hsluv.hex_to_hsluv(color)
    local larpSpace = 100 - hsl[3]
    if not percentage then percentage = 0 end
    if percentage < 0 then larpSpace = hsl[3] end
    hsl[3] = hsl[3] + larpSpace * percentage
    return hsluv.hsluv_to_hex(hsl)
end

---@return string
---@param color? string
function M.invert(color)
    if not color or color == "" then color = "#000000" end
    local day_brightness = 0.3
    local hsl = hsluv.hex_to_hsluv(color)
    hsl[3] = 100 - hsl[3]
    if hsl[3] < 40 then hsl[3] = hsl[3] + (100 - hsl[3]) * day_brightness end
    return hsluv.hsluv_to_hex(hsl)
end

---@return string
---@param color? string
---@param percentage? number
local function saturate(color, percentage)
    local rgb = M.hexToRgb(color)
    if not percentage then percentage = 0 end

    table.sort(rgb)
    assert(rgb[1])
    assert(rgb[2])
    assert(rgb[3])
    local rgb_intensity = {
        min = rgb[1] / 255,
        mid = rgb[2] / 255,
        max = rgb[3] / 255,
    }

    -- All colors have same intensity, which means the
    -- original color is gray, so we can't change saturation.
    if not color or color == "" then color = "#000000" end
    if rgb_intensity.max == rgb_intensity.min then return color end

    local new_intensities = {}
    new_intensities.max = rgb_intensity.max
    new_intensities.min = rgb_intensity.max * (1 - percentage)

    if rgb_intensity.mid == rgb_intensity.min then
        new_intensities.mid = new_intensities.min
    else
        local intensity_proportion = (rgb_intensity.max - rgb_intensity.mid)
            / (rgb_intensity.mid - rgb_intensity.min)
        new_intensities.mid = (
            intensity_proportion * new_intensities.min + rgb_intensity.max
        ) / (intensity_proportion + 1)
    end

    for i, v in pairs(new_intensities) do
        new_intensities[i] = math.floor(v * 255)
    end

    table.sort(new_intensities --[[@as table]])
    return (
        M.RgbToHex({
            new_intensities.max,
            new_intensities.min,
            new_intensities.mid,
        })
    )
end

---@return string
---@param color? string
---@param percentage? number
local function desaturate(color, percentage)
    local rgb = M.hexToRgb(color)
    local r, g, b = rgb[1] or 0, rgb[2] or 0, rgb[3] or 0
    if not percentage then percentage = 0 end

    local gray = (r + g + b) / 3
    local ret_r = r + (gray - r) * percentage
    local ret_g = g + (gray - g) * percentage
    local ret_b = b + (gray - b) * percentage

    ret_r = math.floor(math.min(math.max(ret_r, 0), 255) + 0.5)
    ret_g = math.floor(math.min(math.max(ret_g, 0), 255) + 0.5)
    ret_b = math.floor(math.min(math.max(ret_b, 0), 255) + 0.5)

    return M.RgbToHex({ ret_r, ret_g, ret_b })
end

---@return string
---@param color? string
---@param percentage? number
function M.rgb_saturate(color, percentage)
    if not color then return "" end
    if not percentage then percentage = 0 end
    return percentage > 0 and saturate(color, percentage)
        or desaturate(color, math.abs(percentage))
end

---@return string
---@param color? string
---@param percentage? number
function M.hsluv_saturate(color, percentage)
    if not color then return "" end
    if not percentage then percentage = 0 end
    local hsl = hsluv.hex_to_hsluv(color)
    hsl[2] = hsl[2] --[[@as number]] * (1 + percentage) % 100
    return hsluv.hsluv_to_hex(hsl)
end

---@return boolean
---@param color string
function M.is_white(color)
    local hsl = hsluv.hex_to_hsluv(M.invert(color))
    local bg_lightness = hsl[3]
    return bg_lightness < 50
end

setmetatable(M, {
    __index = function(_, k)
        -- NOTE: for backwards compatability.
        if k == "saturate" then return M.rgb_saturate end
        if k == "validate" then
            ---@return string
            ---@param hex_color? string The color you want to validate as a valid hexadecimal color.
            ---@param fallback_color? string A fallback color in case the first parameter color turns out to be invalid.
            return function(hex_color, fallback_color)
                local C = {}
                local has_C, _C =
                    pcall(require, modpath:match("^([^%.]+)") .. ".lib.palette")
                if has_C then C = _C.get() or {} end

                hex_color = hex_color or ""
                fallback_color = fallback_color or ""

                local hex_chars = "[abcdef0-9][abcdef0-9]"
                local pattern = "^#("
                    .. hex_chars
                    .. ")("
                    .. hex_chars
                    .. ")("
                    .. hex_chars
                    .. ")$"

                hex_color = hex_color ~= "" and hex_color or fallback_color
                hex_color = string.lower(hex_color)

                return (string.find(hex_color, pattern) ~= nil and hex_color)
                    or (C[hex_color] ~= nil and C[hex_color])
                    or fallback_color
            end
        end
    end,
})

return M
