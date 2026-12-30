--[[
    Lua implementation of HSLuv and HPLuv color spaces
    Homepage: http://www.hsluv.org/

    Copyright (C) 2019 Alexei Boronine

    Permission is hereby granted, free of charge, to any person obtaining a copy of this software and
    associated documentation files (the "Software"), to deal in the Software without restriction, including
    without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the
    following conditions:

    The above copyright notice and this permission notice shall be included in all copies or substantial
    portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT
    LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN
    NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
    WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
    SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
]]
---@alias Hsluv.color { [1]: number, [2]: number, [3]: number }
---@class Hsluv
---@field hexChars string The string of hexadecimal characters used for hex conversion.
---@field m Hsluv.color[] The RGB to XYZ conversion matrix.
---@field minv Hsluv.color[] The XYZ to RGB conversion matrix (inverse of m).
---@field refY number The reference Y value for CIE XYZ.
---@field refU number The reference U value for CIE L*u*v*.
---@field refV number The reference V value for CIE L*u*v*.
---@field kappa number The kappa constant used in CIE L* calculation.
---@field epsilon number The epsilon constant used in CIE L* calculation.
---@field get_bounds fun(l: number): { slope: number, intercept: number }[] Calculates the RGB gamut bounds for a given lightness.
---@field max_safe_chroma_for_l fun(l: number): number Calculates the maximum safe chroma for a given lightness across all hues (used for HPLuv).
---@field max_safe_chroma_for_lh fun(l: number, h: number): number Calculates the maximum safe chroma for a given lightness and hue (used for HSLuv).
---@field dot_product fun(a: Hsluv.color, b: Hsluv.color): number Calculates the dot product of two 3-element vectors.
---@field from_linear fun(c: number): number Converts a linear RGB component to gamma-corrected sRGB.
---@field to_linear fun(c: number): number Converts a gamma-corrected sRGB component to linear RGB.
---@field xyz_to_rgb fun(tuple: Hsluv.color): Hsluv.color Converts CIE XYZ to linear RGB.
---@field rgb_to_xyz fun(tuple: Hsluv.color): Hsluv.color Converts linear RGB to CIE XYZ.
---@field y_to_l fun(Y: number): number Converts CIE Y (luminance) to CIE L* (lightness).
---@field l_to_y fun(L: number): number Converts CIE L* (lightness) to CIE Y (luminance).
---@field xyz_to_luv fun(tuple: Hsluv.color): Hsluv.color Converts CIE XYZ to CIE L*u*v*.
---@field luv_to_xyz fun(tuple: Hsluv.color): Hsluv.color Converts CIE L*u*v* to CIE XYZ.
---@field luv_to_lch fun(tuple: Hsluv.color): Hsluv.color Converts CIE L*u*v* to CIE L*C*h° (Lightness, Chroma, Hue).
---@field lch_to_luv fun(tuple: Hsluv.color): Hsluv.color Converts CIE L*C*h° to CIE L*u*v*.
---@field hsluv_to_lch fun(tuple: Hsluv.color): Hsluv.color Converts HSLuv to CIE L*C*h°.
---@field lch_to_hsluv fun(tuple: Hsluv.color): Hsluv.color Converts CIE L*C*h° to HSLuv.
---@field hpluv_to_lch fun(tuple: Hsluv.color): Hsluv.color Converts HPLuv to CIE L*C*h°.
---@field lch_to_hpluv fun(tuple: Hsluv.color): Hsluv.color Converts CIE L*C*h° to HPLuv.
---@field rgb_to_hex fun(tuple: Hsluv.color): string Converts an RGB array [0-1] to a hexadecimal color string.
---@field hex_to_rgb fun(hex: string): Hsluv.color Converts a hexadecimal color string to an RGB array [0-1].
---@field lch_to_rgb fun(tuple: Hsluv.color): Hsluv.color Converts CIE L*C*h° to RGB.
---@field rgb_to_lch fun(tuple: Hsluv.color): Hsluv.color Converts RGB to CIE L*C*h°.
---@field hsluv_to_rgb fun(tuple: Hsluv.color): Hsluv.color Converts HSLuv to RGB.
---@field rgb_to_hsluv fun(tuple: Hsluv.color): Hsluv.color Converts RGB to HSLuv.
---@field hpluv_to_rgb fun(tuple: Hsluv.color): Hsluv.color Converts HPLuv to RGB.
---@field rgb_to_hpluv fun(tuple: Hsluv.color): Hsluv.color Converts RGB to HPLuv.
---@field hsluv_to_hex fun(tuple: Hsluv.color): string Converts HSLuv to a hexadecimal color string.
---@field hpluv_to_hex fun(tuple: Hsluv.color): string Converts HPLuv to a hexadecimal color string.
---@field hex_to_hsluv fun(s: string): Hsluv.color Converts a hexadecimal color string to HSLuv.
---@field hex_to_hpluv fun(s: string): Hsluv.color Converts a hexadecimal color string to HPLuv.
local hsluv = {}

---@type fun(y: number, x: number): number
local math_atan2
if _VERSION <= "Lua 5.2" then
    math_atan2 = math.atan2 -- Lua 5.1, 5.2, LuaJIT (Native 2-arg function).
else
    math_atan2 = math.atan -- Lua 5.3, 5.4 (math.atan was updated to accept 2 args).
end

---@type string
hsluv.hexChars = "0123456789abcdef"

--- Calculates the distance of a line from the origin.
---@return number
---@param line { slope: number, intercept: number }
local distance_line_from_origin = function(line)
    return math.abs(line.intercept) / math.sqrt((line.slope ^ 2) + 1)
end

--- Calculates the length of a ray until it intersects with a line.
---@return number
---@param theta number
---@param line { slope: number, intercept: number }
local length_of_ray_until_intersect = function(theta, line)
    return line.intercept / (math.sin(theta) - line.slope * math.cos(theta))
end

--- Calculates the RGB gamut bounds for a given lightness in CIE L*u*v* space.
---@return { slope: number, intercept: number }[]
---@param l number Lightness value (0-100).
hsluv.get_bounds = function(l)
    local result = {}
    local sub2
    local sub1 = ((l + 16) ^ 3) / 1560896
    if sub1 > hsluv.epsilon then
        sub2 = sub1
    else
        sub2 = l / hsluv.kappa
    end

    for i = 1, 3 do
        local m1 = (hsluv.m[i] ~= nil and hsluv.m[i][1]) or 0
        local m2 = (hsluv.m[i] ~= nil and hsluv.m[i][2]) or 0
        local m3 = (hsluv.m[i] ~= nil and hsluv.m[i][3]) or 0

        for t = 0, 1 do
            local top1 = (284517 * m1 - 94839 * m3) * sub2
            local top2 = (838422 * m3 + 769860 * m2 + 731718 * m1) * l * sub2
                - 769860 * t * l
            local bottom = (632260 * m3 - 126452 * m2) * sub2 + 126452 * t
            table.insert(
                result,
                { slope = top1 / bottom, intercept = top2 / bottom }
            )
        end
    end
    return result
end

--- Calculates the maximum safe chroma for a given lightness across all hues (used for HPLuv).
---@return number
---@param l number Lightness value (0-100).
hsluv.max_safe_chroma_for_l = function(l)
    local bounds = hsluv.get_bounds(l)
    local min = 1.7976931348623157e+308

    for i = 1, 6 do
        local length = distance_line_from_origin(bounds[i] --[[@as { intercept: number, slope: number }]])
        if length >= 0 then min = math.min(min, length) end
    end
    return min
end

--- Calculates the maximum safe chroma for a given lightness and hue (used for HSLuv).
---@return number
---@param l number Lightness value (0-100).
---@param h number Hue value (0-360).
hsluv.max_safe_chroma_for_lh = function(l, h)
    local hrad = h / 360 * math.pi * 2
    local bounds = hsluv.get_bounds(l)
    local min = 1.7976931348623157e+308

    for i = 1, 6 do
        local bound = bounds[i]
        local length = length_of_ray_until_intersect(hrad, bound --[[@as { intercept: number, slope: number }]])
        if length >= 0 then min = math.min(min, length) end
    end
    return min
end

--- Calculates the dot product of two 3-element vectors.
---@return number
---@param a Hsluv.color
---@param b Hsluv.color
hsluv.dot_product = function(a, b)
    local sum = 0
    for i = 1, 3 do
        sum = (sum + a[i] * b[i]) --[[@as integer]]
    end
    return sum
end

--- Converts a linear RGB component to gamma-corrected sRGB.
---@return number
---@param c number Linear RGB component.
hsluv.from_linear = function(c)
    if c <= 0.0031308 then
        return 12.92 * c
    else
        return 1.055 * (c ^ 0.416666666666666685) - 0.055
    end
end

--- Converts a gamma-corrected sRGB component to linear RGB.
---@return number
---@param c number Gamma-corrected sRGB component.
hsluv.to_linear = function(c)
    if c > 0.04045 then
        return ((c + 0.055) / 1.055) ^ 2.4
    else
        return c / 12.92
    end
end

--- Converts CIE XYZ to linear RGB.
---@return Hsluv.color
---@param tuple Hsluv.color CIE XYZ values.
hsluv.xyz_to_rgb = function(tuple)
    return {
        hsluv.from_linear(hsluv.dot_product(hsluv.m[1] --[[@as Hsluv.color ]], tuple)),
        hsluv.from_linear(hsluv.dot_product(hsluv.m[2] --[[@as Hsluv.color ]], tuple)),
        hsluv.from_linear(hsluv.dot_product(hsluv.m[3] --[[@as Hsluv.color ]], tuple)),
    }
end

--- Converts linear RGB to CIE XYZ.
---@return Hsluv.color
---@param tuple Hsluv.color Linear RGB values.
hsluv.rgb_to_xyz = function(tuple)
    local rgbl = {
        hsluv.to_linear(tuple[1]),
        hsluv.to_linear(tuple[2]),
        hsluv.to_linear(tuple[3]),
    }
    return {
        hsluv.dot_product(hsluv.minv[1] --[[@as Hsluv.color ]], rgbl),
        hsluv.dot_product(hsluv.minv[2] --[[@as Hsluv.color ]], rgbl),
        hsluv.dot_product(hsluv.minv[3] --[[@as Hsluv.color ]], rgbl),
    }
end

--- Converts CIE Y (luminance) to CIE L* (lightness).
---@return number
---@param Y number CIE Y value.
hsluv.y_to_l = function(Y)
    if Y <= hsluv.epsilon then
        return Y / hsluv.refY * hsluv.kappa
    else
        return 116 * ((Y / hsluv.refY) ^ 0.333333333333333315) - 16
    end
end

--- Converts CIE L* (lightness) to CIE Y (luminance).
---@return number
---@param L number CIE L* value.
hsluv.l_to_y = function(L)
    if L <= 8 then
        return hsluv.refY * L / hsluv.kappa
    else
        return hsluv.refY * (((L + 16) / 116) ^ 3)
    end
end

--- Converts CIE XYZ to CIE L*u*v*.
---@return Hsluv.color
---@param tuple Hsluv.color CIE XYZ values.
hsluv.xyz_to_luv = function(tuple)
    local X = tuple[1]
    local Y = tuple[2]
    local divider = X + 15 * Y + 3 * tuple[3]
    local varU = 4 * X
    local varV = 9 * Y
    if divider ~= 0 then
        varU = varU / divider
        varV = varV / divider
    else
        varU = 0
        varV = 0
    end
    local L = hsluv.y_to_l(Y)
    if L == 0 then return { 0, 0, 0 } end
    return { L, 13 * L * (varU - hsluv.refU), 13 * L * (varV - hsluv.refV) }
end

--- Converts CIE L*u*v* to CIE XYZ.
---@return Hsluv.color
---@param tuple Hsluv.color CIE L*u*v* values.
hsluv.luv_to_xyz = function(tuple)
    local L = tuple[1]
    local U = tuple[2]
    local V = tuple[3]
    if L == 0 then return { 0, 0, 0 } end
    local varU = U / (13 * L) + hsluv.refU
    local varV = V / (13 * L) + hsluv.refV
    local Y = hsluv.l_to_y(L)
    local X = 0 - (9 * Y * varU) / (((varU - 4) * varV) - varU * varV)
    return { X, Y, (9 * Y - 15 * varV * Y - varV * X) / (3 * varV) }
end

--- Converts CIE L*u*v* to CIE L*C*h° (Lightness, Chroma, Hue).
---@return Hsluv.color
---@param tuple Hsluv.color CIE L*u*v* values.
hsluv.luv_to_lch = function(tuple)
    local L = tuple[1]
    local U = tuple[2]
    local V = tuple[3]
    local C = math.sqrt(U * U + V * V)
    local H
    if C < 0.00000001 then
        H = 0
    else
        H = math_atan2(V, U) * 180.0 / 3.1415926535897932
        if H < 0 then H = 360 + H end
    end
    return { L, C, H }
end

--- Converts CIE L*C*h° to CIE L*u*v*.
---@return Hsluv.color
---@param tuple Hsluv.color CIE L*C*h° values.
hsluv.lch_to_luv = function(tuple)
    local L = tuple[1]
    local C = tuple[2]
    local Hrad = tuple[3] / 360.0 * 2 * math.pi
    return { L, math.cos(Hrad) * C, math.sin(Hrad) * C }
end

--- Converts HSLuv (Hue, Saturation, Lightness) to CIE L*C*h°.
---@return Hsluv.color
---@param tuple Hsluv.color HSLuv values.
hsluv.hsluv_to_lch = function(tuple)
    local H = tuple[1]
    local S = tuple[2]
    local L = tuple[3]
    if L > 99.9999999 then return { 100, 0, H } end
    if L < 0.00000001 then return { 0, 0, H } end
    return { L, hsluv.max_safe_chroma_for_lh(L, H) / 100 * S, H }
end

--- Converts CIE L*C*h° to HSLuv (Hue, Saturation, Lightness).
---@return Hsluv.color
---@param tuple Hsluv.color CIE L*C*h° values.
hsluv.lch_to_hsluv = function(tuple)
    local L = tuple[1]
    local C = tuple[2]
    local H = tuple[3]
    local max_chroma = hsluv.max_safe_chroma_for_lh(L, H)
    if L > 99.9999999 then return { H, 0, 100 } end
    if L < 0.00000001 then return { H, 0, 0 } end

    return { H, C / max_chroma * 100, L }
end

--- Converts HPLuv (Hue, Pastel Saturation, Lightness) to CIE L*C*h°.
---@return Hsluv.color
---@param tuple Hsluv.color HPLuv values.
hsluv.hpluv_to_lch = function(tuple)
    local H = tuple[1]
    local S = tuple[2] --[[@as number]]
    local L = tuple[3]
    if L > 99.9999999 then return { 100, 0, H } end
    if L < 0.00000001 then return { 0, 0, H } end
    return { L, hsluv.max_safe_chroma_for_l(L --[[@as number]]) / 100 * S, H }
end

--- Converts CIE L*C*h° to HPLuv (Hue, Pastel Saturation, Lightness).
---@return Hsluv.color
---@param tuple Hsluv.color CIE L*C*h° values.
hsluv.lch_to_hpluv = function(tuple)
    local L = tuple[1]
    local C = tuple[2]
    local H = tuple[3]
    if L > 99.9999999 then return { H, 0, 100 } end
    if L < 0.00000001 then return { H, 0, 0 } end
    return { H, C / hsluv.max_safe_chroma_for_l(L) * 100, L }
end

--- Converts an RGB array [0-1] to a hexadecimal color string.
---@return string
---@param tuple Hsluv.color RGB values.
hsluv.rgb_to_hex = function(tuple)
    local h = "#"
    for i = 1, 3 do
        local c = math.floor(tuple[i] * 255 + 0.5)
        local digit2 = math.fmod(c, 16)
        local x = (c - digit2) / 16
        local digit1 = math.floor(x)
        h = h
            .. string.sub(
                hsluv.hexChars,
                (digit1 + 1) --[[@as integer]],
                (digit1 + 1) --[[@as integer]]
            )
        h = h
            .. string.sub(
                hsluv.hexChars,
                (digit2 + 1) --[[@as integer]],
                (digit2 + 1) --[[@as integer]]
            )
    end
    return h
end

--- Converts a hexadecimal color string to an RGB array [0-1].
---@return Hsluv.color
---@param hex string Hexadecimal color string.
hsluv.hex_to_rgb = function(hex)
    hex = string.lower(hex)
    local ret = {}
    for i = 0, 2 do
        local char1 = string.sub(hex, i * 2 + 2, i * 2 + 2)
        local char2 = string.sub(hex, i * 2 + 3, i * 2 + 3)
        local digit1 = (string.find(hsluv.hexChars, char1) or 1) - 1
        local digit2 = (string.find(hsluv.hexChars, char2) or 1) - 1
        ret[i + 1] = (digit1 * 16 + digit2) / 255.0
    end
    return ret --[[@as Hsluv.color]]
end

--- Converts CIE L*C*h° to RGB.
---@return Hsluv.color
---@param tuple Hsluv.color CIE L*C*h° values.
hsluv.lch_to_rgb = function(tuple)
    return hsluv.xyz_to_rgb(hsluv.luv_to_xyz(hsluv.lch_to_luv(tuple)))
end

--- Converts RGB to CIE L*C*h°.
---@return Hsluv.color
---@param tuple Hsluv.color RGB values.
hsluv.rgb_to_lch = function(tuple)
    return hsluv.luv_to_lch(hsluv.xyz_to_luv(hsluv.rgb_to_xyz(tuple)))
end

--- Converts HSLuv to RGB.
---@return Hsluv.color
---@param tuple Hsluv.color HSLuv values.
hsluv.hsluv_to_rgb = function(tuple)
    return hsluv.lch_to_rgb(hsluv.hsluv_to_lch(tuple))
end

--- Converts RGB to HSLuv.
---@return Hsluv.color
---@param tuple Hsluv.color RGB values.
hsluv.rgb_to_hsluv = function(tuple)
    return hsluv.lch_to_hsluv(hsluv.rgb_to_lch(tuple))
end

--- Converts HPLuv to RGB.
---@return Hsluv.color
---@param tuple Hsluv.color HPLuv values.
hsluv.hpluv_to_rgb = function(tuple)
    return hsluv.lch_to_rgb(hsluv.hpluv_to_lch(tuple))
end

--- Converts RGB to HPLuv.
---@return Hsluv.color
---@param tuple Hsluv.color RGB values.
hsluv.rgb_to_hpluv = function(tuple)
    return hsluv.lch_to_hpluv(hsluv.rgb_to_lch(tuple))
end

--- Converts HSLuv to a hexadecimal color string.
---@return string
---@param tuple Hsluv.color HSLuv values.
hsluv.hsluv_to_hex = function(tuple)
    return hsluv.rgb_to_hex(hsluv.hsluv_to_rgb(tuple))
end

--- Converts HPLuv to a hexadecimal color string.
---@return string
---@param tuple Hsluv.color HPLuv values.
hsluv.hpluv_to_hex = function(tuple)
    return hsluv.rgb_to_hex(hsluv.hpluv_to_rgb(tuple))
end

--- Converts a hexadecimal color string to HSLuv.
---@return Hsluv.color
---@param s string Hexadecimal color string.
hsluv.hex_to_hsluv = function(s) return hsluv.rgb_to_hsluv(hsluv.hex_to_rgb(s)) end

--- Converts a hexadecimal color string to HPLuv.
---@return Hsluv.color
---@param s string Hexadecimal color string.
hsluv.hex_to_hpluv = function(s) return hsluv.rgb_to_hpluv(hsluv.hex_to_rgb(s)) end

---@type Hsluv.color[]
hsluv.m = {
    { 3.240969941904521, -1.537383177570093, -0.498610760293 },
    { -0.96924363628087, 1.87596750150772, 0.041555057407175 },
    { 0.055630079696993, -0.20397695888897, 1.056971514242878 },
}
---@type Hsluv.color[]
hsluv.minv = {
    { 0.41239079926595, 0.35758433938387, 0.18048078840183 },
    { 0.21263900587151, 0.71516867876775, 0.072192315360733 },
    { 0.019330818715591, 0.11919477979462, 0.95053215224966 },
}
---@type number
hsluv.refY = 1.0
---@type number
hsluv.refU = 0.19783000664283
---@type number
hsluv.refV = 0.46831999493879
---@type number
hsluv.kappa = 903.2962962
---@type number
hsluv.epsilon = 0.0088564516

return hsluv
