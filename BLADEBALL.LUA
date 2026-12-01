--
-- Protected with Roblox Script Obfuscator
-- Generated: 2026-12-01
-- This script has been obfuscated for distribution.
--

local _dzgafTable = {["A"] = 0, ["B"] = 1, ["C"] = 2, ["D"] = 3, ["E"] = 4, ["F"] = 5, ["G"] = 6, ["H"] = 7, ["I"] = 8, ["J"] = 9, ["K"] = 10, ["L"] = 11, ["M"] = 12, ["N"] = 13, ["O"] = 14, ["P"] = 15, ["Q"] = 16, ["R"] = 17, ["S"] = 18, ["T"] = 19, ["U"] = 20, ["V"] = 21, ["W"] = 22, ["X"] = 23, ["Y"] = 24, ["Z"] = 25, ["a"] = 26, ["b"] = 27, ["c"] = 28, ["d"] = 29, ["e"] = 30, ["f"] = 31, ["g"] = 32, ["h"] = 33, ["i"] = 34, ["j"] = 35, ["k"] = 36, ["l"] = 37, ["m"] = 38, ["n"] = 39, ["o"] = 40, ["p"] = 41, ["q"] = 42, ["r"] = 43, ["s"] = 44, ["t"] = 45, ["u"] = 46, ["v"] = 47, ["w"] = 48, ["x"] = 49, ["y"] = 50, ["z"] = 51, ["0"] = 52, ["1"] = 53, ["2"] = 54, ["3"] = 55, ["4"] = 56, ["5"] = 57, ["6"] = 58, ["7"] = 59, ["8"] = 60, ["9"] = 61, ["+"] = 62, ["/"] = 63}
local function _dzgaf(s)
    local bytes = {}
    local buffer, bits = 0, 0
    for i = 1, #s do
        local ch = s:sub(i, i)
        if ch == "=" then break end
        local val = _dzgafTable[ch]
        if val ~= nil then
            buffer = bit32.bor(bit32.lshift(buffer, 6), val)
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                bytes[#bytes + 1] = bit32.band(bit32.rshift(buffer, bits), 0xFF)
            end
        end
    end
    local key = "kavkuzcctqje"
    local out = {}
    for i = 1, #bytes do
        local k = key:byte(((i - 1) % #key) + 1)
        out[i] = string.char(bit32.bxor(bytes[i], k))
    end
    return table.concat(out)
end
local Players = game:GetService(_dzgaf("Ow0XEhAIEA=="))
local UserInputService = game:GetService(_dzgaf("PhITGTwUExYAIg8XHQgVDg=="))
local TweenService = game:GetService(_dzgaf("PxYTDhspBhECGAkA"))
local RunService = game:GetService(_dzgaf("ORQYOBAIFQoXFA=="))
local Stats = game:GetService(_dzgaf("OBUXHwY="))
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then return end
local PlayerGui = LocalPlayer:WaitForChild(_dzgaf("Ow0XEhAIJBYd"))
for _, guiObject in ipairs(PlayerGui:GetChildren()) do
if guiObject.Name == _dzgaf("MSk5KjslLwwVFQ8X") or guiObject.Name == _dzgaf("MSk5KjslKxYW") then
guiObject:Destroy()
end
end



local Theme = {
BG = Color3.fromRGB((10 - 2), (14 - 6), (17 - 7)),
Sidebar = Color3.fromRGB((23 - 11), (20 - 8), (28 - 14)),
Panel = Color3.fromRGB((25 - 7), (30 - 12), (29 - 7)),
PanelHover = Color3.fromRGB((28 - 3), (42 - 17), (37 - 7)),
Track = Color3.fromRGB((36 - 6), (49 - 19), (67 - 32)),
Accent = Color3.fromRGB((399 - 187), (331 - 156), (177 - 87)),
AccentBright = Color3.fromRGB((442 - 197), (333 - 118), (270 - 130)),
Text = Color3.fromRGB((354 - 114), (357 - 117), (434 - 189)),
TextDim = Color3.fromRGB((219 - 79), (268 - 128), (225 - 75)),
Stroke = Color3.fromRGB((66 - 21), (83 - 38), (96 - 41)),
Red = Color3.fromRGB((270 - 50), (102 - 32), (135 - 65)),
Green = Color3.fromRGB((169 - 74), (302 - 97), (202 - 57)),
}
local function new(_v1, _v2)
local _v3 = Instance.new(_v1)
for _v4, _v5 in pairs(_v2 or {}) do
if _v4 ~= _dzgaf("OwAEDhsO") then
pcall(function() _v3[_v4] = _v5 end)
end
end
if _v2 and _v2.Parent then _v3.Parent = _v2.Parent end
return _v3
end
local function corner(_v6, _v7)
return new(_dzgaf("Pig1BAcUBhE="), { CornerRadius = UDim.new(0, _v7 or (9 - 1)), Parent = _v6 })
end
local function stroke(_v8, color, _v9, _va)
return new(_dzgaf("PiglHwcVCAY="), {
Color = color or Theme.Stroke,
Thickness = _v9 or 1,
Transparency = _va == nil and 0.5 or _va,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
Parent = _v8,
})
end
local function tween(_vb, _vc, _vd)
if not _vb or not _vb.Parent then return end
local _ve = TweenService:Create(
_vb,
TweenInfo.new(_vc or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
_vd
)
_ve:Play()
return _ve
end
local function getThumbnail()
local _vf = ""
pcall(function()
_vf = Players:GetUserThumbnailAsync(
LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size150x150
)
end)
return _vf
end



local RealUI = {}
function RealUI:Window(_vg, _vh)
local _vi = new(_dzgaf("OAIEDhAUJBYd"), {
Name = _dzgaf("MSk5KjslKxYW"),
IgnoreGuiInset = true,
DisplayOrder = (1195 - 196),
ZIndexBehavior = Enum.ZIndexBehavior.Global,
ResetOnSpawn = false,
Parent = PlayerGui,
})
local _vj = new(_dzgaf("LRMXBhA="), {
Name = _dzgaf("PAgYDxoN"),
Size = UDim2.fromOffset((958 - 258), (731 - 311)),
Position = UDim2.new(0.5, 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundColor3 = Theme.BG,
BorderSizePixel = 0,
ClipsDescendants = true,
Parent = _vi,
})
corner(_vj, (15 - 1))
stroke(_vj, Theme.Accent, 1, 0.7)
local _vk = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(1, 0, 0, (86 - 36)),
BackgroundTransparency = 1,
Parent = _vj,
})
new(_dzgaf("PwQOHzkbAQYY"), {
Text = string.format(_dzgaf("VwcZBQFaAAwYHhhYSUIyXzQ8ViJWT08WV04QBBsOXUNIFwULH0EVBBkVEV5WUixXLVMwXldERhBIXgwKBRVI"), _vg, _vh),
RichText = true,
Font = Enum.Font.GothamBold,
TextSize = (23 - 7),
TextColor3 = Theme.Text,
TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1,
Size = UDim2.new(0, (423 - 203), 1, 0),
Position = UDim2.new(0, (33 - 13), 0, 0),
Parent = _vk,
})
local _vl = new(_dzgaf("PwQOHzkbAQYY"), {
Text = _dzgaf("LTElUVVKU0NUDUpFJjJMS0VKTVM="),
Font = Enum.Font.GothamMedium, TextSize = (16 - 5), TextColor3 = Theme.Accent,
TextXAlignment = Enum.TextXAlignment.Center, BackgroundTransparency = 1,
Size = UDim2.new(0, (351 - 161), 1, 0),
Position = UDim2.new(0.5, -(136 - 41), 0, 0),
Parent = _vk,
})
local _vm = new(_dzgaf("PwQOHzkbAQYY"), {
Text = _dzgaf("W1FMW0VAU1M="), Font = Enum.Font.GothamMedium, TextSize = (18 - 7),
TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Right,
BackgroundTransparency = 1, Size = UDim2.new(0, (196 - 96), 1, 0),
Position = UDim2.new(1, -(254 - 99), 0, 0), Parent = _vk,
})
local _vn = new(_dzgaf("PwQOHzcPFxcbHw=="), {
Text = _dzgaf("vA=="), Font = Enum.Font.GothamBold, TextSize = (33 - 13),
TextColor3 = Theme.TextDim, BackgroundTransparency = 1, BorderSizePixel = 0,
Size = UDim2.fromOffset((31 - 3), (32 - 4)),
Position = UDim2.new(1, -(23 - 8), 0, (15 - 4)),
AnchorPoint = Vector2.new(1, 0),
AutoButtonColor = false, Parent = _vk,
})
_vn.MouseEnter:Connect(function() tween(_vn, 0.15, {TextColor3 = Theme.Red}) end)
_vn.MouseLeave:Connect(function() tween(_vn, 0.15, {TextColor3 = Theme.TextDim}) end)
_vn.MouseButton1Click:Connect(function()
tween(_vj, 0.18, {Size = UDim2.fromOffset(0, 0)})
task.delay(0.2, function() if _vi.Parent then _vi:Destroy() end end)
end)
local _vo = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(0, (313 - 133), 1, -(105 - 30)),
Position = UDim2.new(0, (27 - 12), 0, (87 - 27)),
BackgroundTransparency = 1, Parent = _vj,
})
local _vp = new(_dzgaf("LRMXBhA="), {
Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Parent = _vo,
})
new(_dzgaf("Pig6AgYOLwINHh8R"), { Padding = UDim.new(0, (11 - 5)), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _vp })
local _vq = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(1, -(260 - 45), 1, -(106 - 31)),
Position = UDim2.new(0, (232 - 32), 0, (81 - 21)),
BackgroundTransparency = 1, Parent = _vj,
})
local function _vr(_v2y, color)
print(_dzgaf("MDs+JDQ0QyshMzdF") .. tostring(_v2y))
end

local _vs, _vt, _vu, _vv = false, nil, nil, nil
_vk.InputBegan:Connect(function(_v2z)
if _v2z.UserInputType == Enum.UserInputType.MouseButton1
or _v2z.UserInputType == Enum.UserInputType.Touch then
_vs = true
_vu = _v2z.Position
_vv = _vj.Position
_v2z.Changed:Connect(function()
if _v2z.UserInputState == Enum.UserInputState.End then _vs = false end
end)
end
end)
_vk.InputChanged:Connect(function(_v30)
if _v30.UserInputType == Enum.UserInputType.MouseMovement
or _v30.UserInputType == Enum.UserInputType.Touch then
_vt = _v30
end
end)
local _vw = UserInputService.InputChanged:Connect(function(_v31)
if _vs and _v31 == _vt then
local _v32 = _v31.Position - _vu
_vj.Position = UDim2.new(
_vv.X.Scale, _vv.X.Offset + _v32.X,
_vv.Y.Scale, _vv.Y.Offset + _v32.Y
)
end
end)
local _vy = {}
local _vz
local function _v10(_v33)
local _v34 = new(_dzgaf("PwQOHzcPFxcbHw=="), {
Text = "", BackgroundColor3 = Theme.Panel, BackgroundTransparency = 1,
BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, (57 - 19)),
AutoButtonColor = false, Parent = _vp,
})
corner(_v34, (15 - 7))
local _v35 = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(0, (4 - 1), 0, (22 - 6)),
Position = UDim2.new(0, 0, 0.5, 0),
AnchorPoint = Vector2.new(0, 0.5),
BackgroundColor3 = Theme.Accent, BorderSizePixel = 0,
Visible = false, Parent = _v34,
})
corner(_v35, (4 - 2))
local _v36 = new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v33:upper(), Font = Enum.Font.GothamMedium, TextSize = (15 - 3),
TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, -(27 - 7), 1, 0),
Position = UDim2.new(0, (24 - 9), 0, 0), Parent = _v34,
})
local _v37 = new(_dzgaf("OAIEBBkWCg0TNxgEBgQ="), {
Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
Visible = false, ScrollBarThickness = (3 - 1), ScrollBarImageColor3 = Theme.Stroke,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0, Parent = _vq,
})
new(_dzgaf("Pig6AgYOLwINHh8R"), { Padding = UDim.new(0, (13 - 5)), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _v37 })
new(_dzgaf("PigmChEeCg0T"), {
PaddingRight = UDim.new(0, (13 - 3)),
PaddingBottom = UDim.new(0, (14 - 6)), Parent = _v37,
})
local _v38 = {button = _v34, label = _v36, indicator = _v35, page = _v37}
local function _v39()
if _vz then
tween(_vz.button, 0.18, {BackgroundTransparency = 1})
tween(_vz.label, 0.18, {TextColor3 = Theme.TextDim})
_vz.indicator.Visible = false
_vz.page.Visible = false
end
_vz = _v38
tween(_v34, 0.18, {BackgroundTransparency = 0.35, BackgroundColor3 = Theme.Panel})
tween(_v36, 0.18, {TextColor3 = Theme.Text})
_v35.Visible = true
_v37.Visible = true
end
_v34.MouseEnter:Connect(function()
if _vz ~= _v38 then
tween(_v34, 0.15, {BackgroundTransparency = 0.65, BackgroundColor3 = Theme.Panel})
end
end)
_v34.MouseLeave:Connect(function()
if _vz ~= _v38 then tween(_v34, 0.15, {BackgroundTransparency = 1}) end
end)
_v34.MouseButton1Click:Connect(_v39)
_vy[_v33] = _v38
if not _vz then _v39() end
return _v38
end
local _v17 = {ScreenGui = _vi, Window = _vj, Tabs = _vy, Notify = _vr}
local function _v18(_v3a, _v3b)
local _v3c = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(1, 0, 0, _v3b),
BackgroundColor3 = Theme.Panel, BackgroundTransparency = 0.35,
BorderSizePixel = 0, Parent = _v3a,
})
corner(_v3c, (10 - 2))
stroke(_v3c, Theme.Stroke, 1, 0.78)
return _v3c
end
function _v17:AddTab(_v3d) return _v10(_v3d) end
function _v17:AddSection(_v3e, _v3f, _v3g)
local _v3h = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(1, 0, 0, (45 - 3)), BackgroundTransparency = 1,
BorderSizePixel = 0, Parent = _v3e,
})
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v3f, Font = Enum.Font.GothamBold, TextSize = (21 - 7),
TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, (25 - 5)), Parent = _v3h,
})
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v3g or "", Font = Enum.Font.GothamMedium, TextSize = (11 - 1),
TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, (20 - 5)),
Position = UDim2.new(0, 0, 0, (28 - 7)), Parent = _v3h,
})
return _v3h
end
function _v17:AddToggle(_v3i, _v3j, _v3k, _v3l)
local _v3m = _v18(_v3i, (62 - 22))
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v3j, Font = Enum.Font.GothamMedium, TextSize = (23 - 11),
TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, -(104 - 34), 1, 0),
Position = UDim2.new(0, (25 - 10), 0, 0), Parent = _v3m,
})
local _v3n = new(_dzgaf("LRMXBhA="), {
Size = UDim2.fromOffset((71 - 35), (25 - 5)),
Position = UDim2.new(1, -(17 - 2), 0.5, 0),
AnchorPoint = Vector2.new(1, 0.5),
BackgroundColor3 = Theme.Track, BorderSizePixel = 0, Parent = _v3m,
})
corner(_v3n, (12 - 2))
local _v3o = stroke(_v3n, Theme.Stroke, 1, 0.6)
local _v3p = new(_dzgaf("LRMXBhA="), {
Size = UDim2.fromOffset((19 - 5), (23 - 9)),
Position = UDim2.new(0, (4 - 1), 0.5, 0),
AnchorPoint = Vector2.new(0, 0.5),
BackgroundColor3 = Theme.TextDim, BorderSizePixel = 0, Parent = _v3n,
})
corner(_v3p, (13 - 6))
local _v3q = _v3k and true or false
local function _v3r()
if _v3q then
tween(_v3n, 0.18, {BackgroundColor3 = Theme.Accent})
tween(_v3p, 0.18, {Position = UDim2.new(1, -(31 - 14), 0.5, 0), BackgroundColor3 = Theme.Text})
_v3o.Color = Theme.AccentBright
else
tween(_v3n, 0.18, {BackgroundColor3 = Theme.Track})
tween(_v3p, 0.18, {Position = UDim2.new(0, (4 - 1), 0.5, 0), BackgroundColor3 = Theme.TextDim})
_v3o.Color = Theme.Stroke
end
end
_v3r()
new(_dzgaf("PwQOHzcPFxcbHw=="), { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = _v3m })
.MouseButton1Click:Connect(function()
_v3q = not _v3q
_v3r()
if _v3l then _v3l(_v3q) end
end)
return {
Set = function(_, _v3s)
_v3q = _v3s and true or false
_v3r()
if _v3l then _v3l(_v3q) end
end,
Get = function() return _v3q end,
}
end
function _v17:AddSlider(_v3t, _v3u, _v3v, _v3w, _v3x, _v3y, _v3z)
local _v40 = _v18(_v3t, (71 - 15))
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v3u, Font = Enum.Font.GothamMedium, TextSize = (15 - 3),
TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, -(100 - 20), 0, (30 - 10)),
Position = UDim2.new(0, (20 - 5), 0, (8 - 2)), Parent = _v40,
})
local _v41 = new(_dzgaf("PwQOHzkbAQYY"), {
Text = tostring(_v3x), Font = Enum.Font.GothamMedium, TextSize = (14 - 3),
TextColor3 = Theme.Accent, TextXAlignment = Enum.TextXAlignment.Right,
BackgroundTransparency = 1, Size = UDim2.new(0, (80 - 30), 0, (29 - 9)),
Position = UDim2.new(1, -(22 - 7), 0, (8 - 2)), AnchorPoint = Vector2.new(1, 0), Parent = _v40,
})
local _v42 = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(1, -(47 - 17), 0, (7 - 3)), Position = UDim2.new(0, (29 - 14), 0, (58 - 20)),
BackgroundColor3 = Theme.Track, BorderSizePixel = 0, Parent = _v40,
})
corner(_v42, (3 - 1))
local _v43 = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Theme.Accent,
BorderSizePixel = 0, Parent = _v42,
})
corner(_v43, (3 - 1))
new(_dzgaf("PigxGRQeCgYaBQ=="), { Color = ColorSequence.new(Theme.Accent, Theme.AccentBright), Parent = _v43 })
local _v44 = new(_dzgaf("LRMXBhA="), {
Size = UDim2.fromOffset((22 - 10), (20 - 8)), AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = Theme.Text,
BorderSizePixel = 0, Parent = _v42,
})
corner(_v44, (11 - 5))
stroke(_v44, Theme.Accent, 1.5, 0.2)
local _v45 = _v3x
local function _v46(_v4d, _v4e)
_v4d = math.clamp(_v4d, _v3v, _v3w)
if _v3z and _v3z > 0 then
_v4d = math.floor((_v4d - _v3v) / _v3z + 0.5) * _v3z + _v3v
_v4d = math.clamp(_v4d, _v3v, _v3w)
end
_v45 = _v4d
local _v4f = (_v4d - _v3v) / (_v3w - _v3v)
tween(_v43, 0.08, {Size = UDim2.new(_v4f, 0, 1, 0)})
tween(_v44, 0.08, {Position = UDim2.new(_v4f, 0, 0.5, 0)})
if _v3z and _v3z >= 1 then
_v41.Text = tostring(math.floor(_v4d + 0.5))
else
_v41.Text = tostring(math.floor(_v4d * (12 - 2)) / (13 - 3))
end
if _v4e ~= false and _v3y then _v3y(_v45) end
end
_v46(_v3x, false)
local _v48 = false
local function _v49(_v4g)
if _v42.AbsoluteSize.X <= 0 then return end
local _v4h = (_v4g - _v42.AbsolutePosition.X) / _v42.AbsoluteSize.X
_v46(_v3v + (_v3w - _v3v) * math.clamp(_v4h, 0, 1), true)
end
_v42.InputBegan:Connect(function(_v4i)
if _v4i.UserInputType == Enum.UserInputType.MouseButton1
or _v4i.UserInputType == Enum.UserInputType.Touch then
_v48 = true
_v49(_v4i.Position.X)
end
end)
local _v4b = UserInputService.InputChanged:Connect(function(_v4j)
if _v48 and (_v4j.UserInputType == Enum.UserInputType.MouseMovement
or _v4j.UserInputType == Enum.UserInputType.Touch) then
_v49(_v4j.Position.X)
end
end)
local _v4c = UserInputService.InputEnded:Connect(function(_v4k)
if _v4k.UserInputType == Enum.UserInputType.MouseButton1
or _v4k.UserInputType == Enum.UserInputType.Touch then
_v48 = false
end
end)
_vi.Destroying:Connect(function()
_v4b:Disconnect()
_v4c:Disconnect()
end)
return {
Set = function(_, _v4l) _v46(_v4l, true) end,
Get = function() return _v45 end,
}
end
function _v17:AddButton(_v4m, _v4n, _v4o)
local _v4p = _v18(_v4m, (46 - 6))
_v4p.BackgroundTransparency = 0.45
local _v4q = new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v4n, Font = Enum.Font.GothamBold, TextSize = (17 - 5),
TextColor3 = Theme.Accent, BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1), Parent = _v4p,
})
local _v4r = new(_dzgaf("PwQOHzcPFxcbHw=="), {
Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = _v4p,
})
_v4r.MouseEnter:Connect(function()
tween(_v4p, 0.15, {BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.1})
tween(_v4q, 0.15, {TextColor3 = Theme.BG})
end)
_v4r.MouseLeave:Connect(function()
tween(_v4p, 0.15, {BackgroundColor3 = Theme.Panel, BackgroundTransparency = 0.45})
tween(_v4q, 0.15, {TextColor3 = Theme.Accent})
end)
_v4r.MouseButton1Click:Connect(function() if _v4o then _v4o() end end)
return _v4p
end
function _v17:AddTextbox(_v4s, _v4t, _v4u, _v4v)
local _v4w = _v18(_v4s, (75 - 35))
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v4t, Font = Enum.Font.GothamMedium, TextSize = (18 - 6),
TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(0.35, 0, 1, 0),
Position = UDim2.new(0, (26 - 11), 0, 0), Parent = _v4w,
})
local _v4x = new(_dzgaf("PwQOHzcVGw=="), {
Text = "", PlaceholderText = _v4u or "",
PlaceholderColor3 = Theme.TextDim, Font = Enum.Font.GothamMedium,
TextSize = (17 - 6), TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundColor3 = Theme.Track, BorderSizePixel = 0, ClearTextOnFocus = false,
Size = UDim2.new(0.6, -(28 - 13), 0, (51 - 25)), Position = UDim2.new(1, -(20 - 5), 0.5, 0),
AnchorPoint = Vector2.new(1, 0.5), Parent = _v4w,
})
corner(_v4x, (9 - 3))
local _v4y = stroke(_v4x, Theme.Stroke, 1, 0.6)
new(_dzgaf("PigmChEeCg0T"), { PaddingLeft = UDim.new(0, (14 - 6)), PaddingRight = UDim.new(0, (13 - 5)), Parent = _v4x })
_v4x.Focused:Connect(function()
tween(_v4x, 0.15, {BackgroundColor3 = Theme.Panel})
_v4y.Color = Theme.Accent
end)
_v4x.FocusLost:Connect(function(_v4z)
tween(_v4x, 0.15, {BackgroundColor3 = Theme.Track})
_v4y.Color = Theme.Stroke
if _v4v then _v4v(_v4x.Text, _v4z) end
end)
return {
Get = function() return _v4x.Text end,
Set = function(_, _v50) _v4x.Text = tostring(_v50) end, Box = _v4x,
}
end
function _v17:AddDropdown(_v51, _v52, _v53, _v54, _v55)
local _v56 = _v18(_v51, (71 - 31))
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v52, Font = Enum.Font.GothamMedium, TextSize = (15 - 3),
TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, -(196 - 46), 1, 0),
Position = UDim2.new(0, (17 - 2), 0, 0), Parent = _v56,
})
local _v57 = new(_dzgaf("PwQOHzcPFxcbHw=="), {
Text = tostring(_v54 or ""), Font = Enum.Font.GothamMedium, TextSize = (14 - 3),
TextColor3 = Theme.Text, BackgroundColor3 = Theme.Track, BorderSizePixel = 0,
Size = UDim2.new(0, (227 - 107), 0, (39 - 13)), Position = UDim2.new(1, -(19 - 4), 0.5, 0),
AnchorPoint = Vector2.new(1, 0.5), AutoButtonColor = false, Parent = _v56,
})
corner(_v57, (12 - 6))
stroke(_v57, Theme.Stroke, 1, 0.6)
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _dzgaf("ie3y"), Font = Enum.Font.GothamBold, TextSize = (18 - 4),
TextColor3 = Theme.TextDim, BackgroundTransparency = 1,
Size = UDim2.new(0, (30 - 10), 1, 0), Position = UDim2.new(1, -(26 - 6), 0, 0), Parent = _v57,
})
local _v58 = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(0, (122 - 2), 0, 0), Position = UDim2.new(1, -(27 - 12), 0, (60 - 18)),
AnchorPoint = Vector2.new(1, 0), BackgroundColor3 = Theme.Panel,
BorderSizePixel = 0, Visible = false, ZIndex = (26 - 6), Parent = _v56,
})
corner(_v58, (8 - 2))
stroke(_v58, Theme.Stroke, 1, 0.3)
new(_dzgaf("Pig6AgYOLwINHh8R"), { Padding = UDim.new(0, (4 - 2)), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _v58 })
new(_dzgaf("PigmChEeCg0T"), {
PaddingTop = UDim.new(0, (6 - 2)), PaddingBottom = UDim.new(0, (6 - 2)),
PaddingLeft = UDim.new(0, (8 - 4)), PaddingRight = UDim.new(0, (6 - 2)), Parent = _v58,
})
local _v59 = _v54
local _v5a = false
local function _v5b()
_v5a = false
tween(_v58, 0.13, {Size = UDim2.new(0, (136 - 16), 0, 0)})
task.delay(0.14, function() if _v58.Parent and not _v5a then _v58.Visible = false end end)
end
local function _v5c()
_v5a = true
_v58.Visible = true
_v58.Size = UDim2.new(0, (228 - 108), 0, 0)
tween(_v58, 0.13, {Size = UDim2.new(0, (148 - 28), 0, #_v53 * (40 - 14) + (15 - 7))})
end
_v57.MouseButton1Click:Connect(function()
if _v5a then _v5b() else _v5c() end
end)
for _, _v5d in ipairs(_v53) do
local _v5e = new(_dzgaf("PwQOHzcPFxcbHw=="), {
Text = tostring(_v5d), Font = Enum.Font.GothamMedium, TextSize = (18 - 7),
TextColor3 = Theme.TextDim, BackgroundColor3 = Theme.Panel,
BackgroundTransparency = 0.5, BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, (28 - 4)), AutoButtonColor = false,
ZIndex = (35 - 14), Parent = _v58,
})
corner(_v5e, (7 - 3))
_v5e.MouseEnter:Connect(function()
tween(_v5e, 0.1, {BackgroundTransparency = 0.15, TextColor3 = Theme.Text})
end)
_v5e.MouseLeave:Connect(function()
tween(_v5e, 0.1, {BackgroundTransparency = 0.5, TextColor3 = Theme.TextDim})
end)
_v5e.MouseButton1Click:Connect(function()
_v59 = _v5d
_v57.Text = tostring(_v5d)
if _v55 then _v55(_v5d) end
_v5b()
end)
end
return {
Get = function() return _v59 end,
Set = function(_, _v5f)
_v59 = _v5f
_v57.Text = tostring(_v5f)
if _v55 then _v55(_v5f) end
end,
}
end





function _v17:AddKeybind(_v5g, _v5h, _v5i, _v5j, _v5k)
local _v5l = _v18(_v5g, (42 - 2))
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v5h, Font = Enum.Font.GothamMedium, TextSize = (20 - 8),
TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, -(279 - 129), 1, 0),
Position = UDim2.new(0, (25 - 10), 0, 0), Parent = _v5l,
})
local _v5m = _v5i or Enum.KeyCode.G
local _v5n = _v5j or Enum.UserInputType.Keyboard
local function _v5o(_v5r, _v5s)
if _v5r == Enum.UserInputType.Keyboard then
return _v5s.Name
elseif _v5r == Enum.UserInputType.MouseButton1 then
return _dzgaf("Jg4DGBBaUg==")
elseif _v5r == Enum.UserInputType.MouseButton2 then
return _dzgaf("Jg4DGBBaUQ==")
elseif _v5r == Enum.UserInputType.MouseButton3 then
return _dzgaf("Jg4DGBBaUA==")
else
return _v5r.Name
end
end
local _v5p = new(_dzgaf("PwQOHzcPFxcbHw=="), {
Text = _v5o(_v5n, _v5m),
Font = Enum.Font.GothamBold, TextSize = (21 - 10),
TextColor3 = Theme.Accent, BackgroundColor3 = Theme.Track, BorderSizePixel = 0,
Size = UDim2.new(0, (188 - 68), 0, (46 - 20)), Position = UDim2.new(1, -(19 - 4), 0.5, 0),
AnchorPoint = Vector2.new(1, 0.5), AutoButtonColor = false, Parent = _v5l,
})
corner(_v5p, (9 - 3))
stroke(_v5p, Theme.Stroke, 1, 0.6)
local _v5q = false
_v5p.MouseButton1Click:Connect(function()
if _v5q then return end
_v5q = true
getgenv().ZHOAN_Rebinding = true
_v5p.Text = _dzgaf("RU9Y")
tween(_v5p, 0.15, {BackgroundColor3 = Theme.Accent, TextColor3 = Theme.BG})
end)
UserInputService.InputBegan:Connect(function(_v5t, _v5u)
if not _v5q then return end

if _v5t.UserInputType == Enum.UserInputType.Keyboard then
if _v5t.KeyCode == Enum.KeyCode.Unknown then return end
if _v5t.KeyCode == Enum.KeyCode.RightControl or _v5t.KeyCode == Enum.KeyCode.Escape then
_v5q = false
getgenv().ZHOAN_Rebinding = false
_v5p.Text = _v5o(_v5n, _v5m)
tween(_v5p, 0.15, {BackgroundColor3 = Theme.Track, TextColor3 = Theme.Accent})
return
end
_v5q = false
getgenv().ZHOAN_Rebinding = false
_v5m = _v5t.KeyCode
_v5n = Enum.UserInputType.Keyboard
_v5p.Text = _v5o(_v5n, _v5m)
tween(_v5p, 0.15, {BackgroundColor3 = Theme.Track, TextColor3 = Theme.Accent})
if _v5k then _v5k(_v5m, _v5n) end
return
end

if _v5t.UserInputType == Enum.UserInputType.MouseButton1
or _v5t.UserInputType == Enum.UserInputType.MouseButton2
or _v5t.UserInputType == Enum.UserInputType.MouseButton3 then
_v5q = false
getgenv().ZHOAN_Rebinding = false
_v5m = Enum.KeyCode.Unknown
_v5n = _v5t.UserInputType
_v5p.Text = _v5o(_v5n, _v5m)
tween(_v5p, 0.15, {BackgroundColor3 = Theme.Track, TextColor3 = Theme.Accent})
if _v5k then _v5k(_v5m, _v5n) end
return
end
end)
return {
Get = function() return _v5m, _v5n end,
Set = function(_, _v5v, _v5w)
_v5m = _v5v
_v5n = _v5w or Enum.UserInputType.Keyboard
_v5p.Text = _v5o(_v5n, _v5m)
if _v5k then _v5k(_v5m, _v5n) end
end,
}
end
function _v17:AddColorPicker(_v5x, _v5y, _v5z, _v60)
local _v61 = _v18(_v5x, (50 - 10))
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v5y, Font = Enum.Font.GothamMedium, TextSize = (16 - 4),
TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
BackgroundTransparency = 1, Size = UDim2.new(1, -(75 - 5), 1, 0),
Position = UDim2.new(0, (25 - 10), 0, 0), Parent = _v61,
})
local _v62 = _v5z or Color3.fromRGB((355 - 100), (442 - 187), (463 - 208))
local _v63 = new(_dzgaf("PwQOHzcPFxcbHw=="), {
Text = "", BackgroundColor3 = _v62, BorderSizePixel = 0,
Size = UDim2.fromOffset((80 - 32), (21 - 1)), Position = UDim2.new(1, -(27 - 12), 0.5, 0),
AnchorPoint = Vector2.new(1, 0.5), AutoButtonColor = false, Parent = _v61,
})
corner(_v63, (12 - 6))
stroke(_v63, Theme.Accent, 1, 0.4)
local _v64 = new(_dzgaf("LRMXBhA="), {
Size = UDim2.fromOffset((460 - 220), (276 - 76)), BackgroundColor3 = Theme.Panel,
BorderSizePixel = 0, Visible = false, ZIndex = (144 - 44), Parent = _vi,
})
corner(_v64, (11 - 3))
stroke(_v64, Theme.Stroke, 1, 0.2)
local _v65 = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(1, -(40 - 20), 0, (55 - 27)),
Position = UDim2.new(0, (20 - 10), 0, (14 - 4)),
BackgroundColor3 = _v62, BorderSizePixel = 0, ZIndex = (118 - 17), Parent = _v64,
})
corner(_v65, (9 - 3))
stroke(_v65, Theme.Stroke, 1, 0.5)
local _v66 = {_v62.R * (499 - 244), _v62.G * (259 - 4), _v62.B * (290 - 35)}
local _v67 = {}
local _v68 = {
{label = _dzgaf("OQ=="), color = Color3.fromRGB((306 - 86), (83 - 13), (111 - 41))},
{label = _dzgaf("LA=="), color = Color3.fromRGB((103 - 8), (345 - 140), (162 - 17))},
{label = _dzgaf("KQ=="), color = Color3.fromRGB((112 - 32), (172 - 42), (379 - 159))},
}
local function _v69()
_v62 = Color3.fromRGB(
math.floor(_v66[1] + 0.5),
math.floor(_v66[(3 - 1)] + 0.5),
math.floor(_v66[(4 - 1)] + 0.5)
)
_v65.BackgroundColor3 = _v62
_v63.BackgroundColor3 = _v62
if _v60 then _v60(_v62) end
end
for _v6a, info in ipairs(_v68) do
local _v6b = _v6a
local _v6c = info
local _v6d = (93 - 45) + (_v6b - 1) * (79 - 31)
new(_dzgaf("PwQOHzkbAQYY"), {
Text = _v6c.label, Font = Enum.Font.GothamBold, TextSize = (17 - 5),
TextColor3 = _v6c.color, BackgroundTransparency = 1,
Size = UDim2.fromOffset((40 - 20), (31 - 11)), TextXAlignment = Enum.TextXAlignment.Left,
Position = UDim2.fromOffset((18 - 6), _v6d), ZIndex = (196 - 95), Parent = _v64,
})
local _v6e = new(_dzgaf("PwQOHzkbAQYY"), {
Text = tostring(math.floor(_v66[_v6b] + 0.5)),
Font = Enum.Font.GothamMedium, TextSize = (12 - 1), TextColor3 = Theme.Text,
TextXAlignment = Enum.TextXAlignment.Right, BackgroundTransparency = 1,
Size = UDim2.fromOffset((57 - 22), (34 - 14)), Position = UDim2.fromOffset((297 - 104), _v6d),
ZIndex = (131 - 30), Parent = _v64,
})
local _v6f = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(1, -(91 - 41), 0, (6 - 2)), Position = UDim2.fromOffset((47 - 12), _v6d + (14 - 6)),
BackgroundColor3 = Theme.Track, BorderSizePixel = 0,
ZIndex = (124 - 23), Parent = _v64,
})
corner(_v6f, (4 - 2))
local _v6g = new(_dzgaf("LRMXBhA="), {
Size = UDim2.new(_v66[_v6b] / (300 - 45), 0, 1, 0),
BackgroundColor3 = _v6c.color, BorderSizePixel = 0,
ZIndex = (137 - 35), Parent = _v6f,
})
corner(_v6g, (4 - 2))
local _v6h = new(_dzgaf("LRMXBhA="), {
Size = UDim2.fromOffset((14 - 2), (18 - 6)),
Position = UDim2.new(_v66[_v6b] / (479 - 224), 0, 0.5, 0),
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundColor3 = Theme.Text, BorderSizePixel = 0,
ZIndex = (172 - 69), Parent = _v6f,
})
corner(_v6h, (8 - 2))
stroke(_v6h, Theme.Accent, 1, 0.2)
local _v6i = false
local function _v6j(_v73)
if _v6f.AbsoluteSize.X <= 0 then return end
local _v74 = math.clamp((_v73 - _v6f.AbsolutePosition.X) / _v6f.AbsoluteSize.X, 0, 1)
_v66[_v6b] = _v74 * (480 - 225)
_v6g.Size = UDim2.new(_v74, 0, 1, 0)
_v6h.Position = UDim2.new(_v74, 0, 0.5, 0)
_v6e.Text = tostring(math.floor(_v74 * (490 - 235) + 0.5))
_v69()
end
_v67[_v6b] = function(_v75)
_v66[_v6b] = _v75
local _v76 = _v75 / (314 - 59)
_v6g.Size = UDim2.new(_v76, 0, 1, 0)
_v6h.Position = UDim2.new(_v76, 0, 0.5, 0)
_v6e.Text = tostring(math.floor(_v75 + 0.5))
end
_v6f.InputBegan:Connect(function(_v77)
if _v77.UserInputType == Enum.UserInputType.MouseButton1
or _v77.UserInputType == Enum.UserInputType.Touch then
_v6i = true
_v6j(_v77.Position.X)
end
end)
local _v6l = UserInputService.InputChanged:Connect(function(_v78)
if _v6i and (_v78.UserInputType == Enum.UserInputType.MouseMovement
or _v78.UserInputType == Enum.UserInputType.Touch) then
_v6j(_v78.Position.X)
end
end)
local _v6m = UserInputService.InputEnded:Connect(function(_v79)
if _v79.UserInputType == Enum.UserInputType.MouseButton1
or _v79.UserInputType == Enum.UserInputType.Touch then
_v6i = false
end
end)
_vi.Destroying:Connect(function()
_v6l:Disconnect()
_v6m:Disconnect()
end)
end
local _v6n = false
local _v6o
local function _v6p()
_v6n = false
_v64.Visible = false
if _v6o then _v6o:Disconnect() _v6o = nil end
end
_v63.MouseButton1Click:Connect(function()
if _v6n then _v6p() return end
_v6n = true
_v64.Visible = true
local _v7a = _vi.AbsoluteSize
local _v7b = _v63.AbsolutePosition
local _v7c = _v63.AbsoluteSize
local _v7d = _v64.AbsoluteSize
local _v7e = math.clamp(_v7b.X - (395 - 195), (10 - 5), _v7a.X - _v7d.X - (8 - 3))
local _v7f = _v7b.Y + _v7c.Y + (6 - 2)
if _v7f + _v7d.Y > _v7a.Y - (10 - 5) then _v7f = _v7b.Y - _v7d.Y - (6 - 2) end
_v64.Position = UDim2.fromOffset(_v7e, _v7f)
_v6o = UserInputService.InputBegan:Connect(function(_v7l)
if not _v6n then return end
if _v7l.UserInputType == Enum.UserInputType.MouseButton1
or _v7l.UserInputType == Enum.UserInputType.Touch then
local _v7m = _v7l.Position
local _v7n, _v7o = _v64.AbsolutePosition, _v64.AbsoluteSize
if _v7m.X < _v7n.X or _v7m.X > _v7n.X + _v7o.X
or _v7m.Y < _v7n.Y or _v7m.Y > _v7n.Y + _v7o.Y then
local _v7p, _v7q = _v63.AbsolutePosition, _v63.AbsoluteSize
if _v7m.X < _v7p.X or _v7m.X > _v7p.X + _v7q.X
or _v7m.Y < _v7p.Y or _v7m.Y > _v7p.Y + _v7q.Y then
_v6p()
end
end
end
end)
end)
_vi.Destroying:Connect(function()
if _v6o then _v6o:Disconnect() end
end)
return {
Get = function() return _v62 end,
Set = function(_, _v7r)
_v62 = _v7r
local _v7s = math.floor(_v7r.R * (359 - 104) + 0.5)
local _v7t = math.floor(_v7r.G * (264 - 9) + 0.5)
local _v7u = math.floor(_v7r.B * (276 - 21) + 0.5)
_v67[1](_v7s) _v67[(3 - 1)](_v7t) _v67[(5 - 2)](_v7u)
_v65.BackgroundColor3 = _v7r
_v63.BackgroundColor3 = _v7r
if _v60 then _v60(_v7r) end
end,
}
end
return _v17, {
Performance = _vl, Clock = _vm, Screen = _vi,
Window = _vj, DragConnection = _vw,
}
end



local BB_Players = cloneref(game:GetService(_dzgaf("Ow0XEhAIEA==")))
local BB_LocalPlayer = BB_Players.LocalPlayer
local BB_RunService = cloneref(game:GetService(_dzgaf("ORQYOBAIFQoXFA==")))
local BB_UserInputService = cloneref(game:GetService(_dzgaf("PhITGTwUExYAIg8XHQgVDg==")))
local BB_Workspace = cloneref(game:GetService(_dzgaf("PA4EAAYKAgAR")))
local BB_TeleportService = cloneref(game:GetService(_dzgaf("PwQaDgUVERcnFBgTAgIT")))
local BB_HttpService = cloneref(game:GetService(_dzgaf("IxUCGyYfERUdEg8=")))
local BB_ReplicatedStorage = cloneref(game:GetService(_dzgaf("OQQGBxwZAhcRFTkRBBMXDBA=")))
local BB_Stats = cloneref(game:GetService(_dzgaf("OBUXHwY=")))

local BB_NotifyHandlers = {}
local function BB_Notify(_v7v, color)
if BB_NotifyHandlers.fn then
BB_NotifyHandlers.fn(tostring(_v7v), color or Theme.Accent)
end
end
local BB_Alive = BB_Workspace:FindFirstChild(_dzgaf("Kg0fHRA=")) or BB_Workspace:WaitForChild(_dzgaf("Kg0fHRA="), (26 - 11))
local BB_Runtime = BB_Workspace:FindFirstChild(_dzgaf("ORQYHxwXBg=="))
local BB_Config = {
MovementMods = false, WalkSpeed = (52 - 16), JumpPower = (69 - 19),
Fly = false, FlySpeed = (74 - 14),
PlayerESP = false, PlayerESPNames = true, PlayerESPDistance = true,
PlayerESPColor = Color3.fromRGB((420 - 204), (267 - 107), (261 - 6)),
AbilityESP = false, AbilityESPColor = Color3.fromRGB(0, (340 - 85), (259 - 59)),
Headless = false, Korblox = false,
ManualSpam = false, ManualSpamMode = _dzgaf("Iw4aDw=="), ManualSpamDelay = 0.05,
ManualSpamKeyCode = Enum.KeyCode.G,
ManualSpamKeyType = Enum.UserInputType.Keyboard,
}
local BB_SwordsModule, BB_AnimationController, BB_SwordApi
pcall(function()
BB_SwordsModule = require(BB_ReplicatedStorage.Shared.ReplicatedInstances.Swords)
BB_AnimationController = require(BB_ReplicatedStorage.Controllers.AnimationController)
BB_SwordApi = require(BB_ReplicatedStorage.Shared.SwordAPI)
end)
local BB_DataAbilities = BB_ReplicatedStorage:FindFirstChild(_dzgaf("JggFCA==")) and BB_ReplicatedStorage.Misc:FindFirstChild(_dzgaf("LwACCjQYCg8dBQMAGA=="))
if not BB_DataAbilities then
task.spawn(function()
local _v7w, _v7x = pcall(function() return BB_ReplicatedStorage:WaitForChild(_dzgaf("JggFCA=="), (22 - 7)) end)
if _v7w and _v7x then
local _v7y, da = pcall(function() return _v7x:WaitForChild(_dzgaf("LwACCjQYCg8dBQMAGA=="), (16 - 1)) end)
if _v7y then BB_DataAbilities = da end
end
end)
end
local BB_AbilityTranslations = {
[_dzgaf("OA4EHxA=")]=_dzgaf("JxQVAA=="),[_dzgaf("KQ4aClUeBkM7BBgK")]=_dzgaf("LA4aDxAUQyEVHQY="),[_dzgaf("JoAEHxwI")]=_dzgaf("JgAEHwwIBwwZ"),[_dzgaf("JgAaDxydgAw=")]=_dzgaf("JggFDRoIFxYaFA=="),
[_dzgaf("KAQfDRQeDBE=")]=_dzgaf("OQQXGxAI"),[_dzgaf("PwACBA==")]=_dzgaf("PwAVHw=="),[_dzgaf("LhIVBAUVBQwWGAs=")]=_dzgaf("OAIZGxoKCwwWGAs="),[_dzgaf("OQQVBBgKBg0HEA==")]=_dzgaf("KQ4DBQED"),
[_dzgaf("KAAEDBRaMgo=")]=_dzgaf("OghbKB0bEQQR"),[_dzgaf("Kg8cBFUeAkMzBAsXDwA=")]=_dzgaf("LBQXGRETAg1UMAQCDg0="),[_dzgaf("PYwEHgY=")]=_dzgaf("PQgEHgY="),[_dzgaf("OAAaHxpaMhaVFRgQGw0Z")]=_dzgaf("OhQXD1UwFg4E"),
[_dzgaf("LwQQBxACgAxUMgsJBgA=")]=_dzgaf("KAAaBhwUBEMwFAwJDgICAhoU"),[_dzgaf("LwQQBxACgAxUNx8XAg4FCg==")]=_dzgaf("OQARAhsdQycRFwYACBUfBBs="),[_dzgaf("KhMEDhcbFwIZFAQRBA==")]=_dzgaf("OQAGHwAIBg=="),
[_dzgaf("KA4EHxBaIgYGHg4MBYMbAhYV")]=_dzgaf("KgQEBBEDDQIZGAlFOA0XGB0="),[_dzgaf("KAAbGxpaBwZUNwUXjAA=")]=_dzgaf("LQ4ECBAcCgYYFQ=="),[_dzgaf("Ig8QAhsTFww=")]=_dzgaf("Ig8QAhsTFxo="),
[_dzgaf("LRMXHwAIAg==")]=_dzgaf("LRMXCAEPEQY="),[_dzgaf("KA4EHxBaBwJUPAUXHwQ=")]=_dzgaf("LwQXHx1aMA8VAgI="),[_dzgaf("KA4EHxAJQwcVUSyfGQgX")]=_dzgaf("OA0XGB0fEEMbF0ojHhMP"),[_dzgaf("LQAYHxQJDgI=")]=_dzgaf("OwkXBQEVDg=="),
[_dzgaf("JQQVGRoXAg0AFA==")]=_dzgaf("JQQVGRoXAg0XFBg="),[_dzgaf("KhMTBRRaMhaWHx4MCAA=")]=_dzgaf("OhQXBQEPDkM1Aw8LCg=="),[_dzgaf("LhIGhgcTFwxUFQVFLxMXDJYV")]=_dzgaf("LxMXDBoUQzAEGBgMHw=="),
[_dzgaf("LxMfCRkf")]=_dzgaf("LxMfCRcWBg=="),[_dzgaf("KA4bCRo=")]=_dzgaf("KA4bCRo="),[_dzgaf("LAAYiRsZCgI=")]=_dzgaf("LBMTDhE="),[_dzgaf("PxMZCBQ=")]=_dzgaf("OBYXGw=="),[_dzgaf("LhIVHhEV")]=_dzgaf("OAkfDhke"),
[_dzgaf("OAgYDAAWAhEdFQsBDg==")]=_dzgaf("OAgYDAAWAhEdBRM="),[_dzgaf("OhQTDxQ=")]=_dzgaf("LQAaBw=="),[_dzgaf("JwAFDgc=")]=_dzgaf("JwAFDgc="),[_dzgaf("OxQOiBo=")]=_dzgaf("OxQaBw=="),[_dzgaf("LgwGHgcIgAw=")]=_dzgaf("OxQFAw=="),
[_dzgaf("PwQaDgEIAg0HAQUXHwQ=")]=_dzgaf("PwQaDgUVERc="),[_dzgaf("KA4EGRweAkM6GAQPCg==")]=_dzgaf("JQgYARRaMRYa"),[_dzgaf("KA4YDBAWAhE=")]=_dzgaf("LRMTDg8f"),[_dzgaf("IAAbAh4bGQY=")]=_dzgaf("IAAbAh4bGQY="),
[_dzgaf("KQ4aClUeBkMyHg0K")]=_dzgaf("LQgEDhcbDw8="),[_dzgaf("JgQCDhoIDA==")]=_dzgaf("JgQCDhoI"),[_dzgaf("KhMEDhgfEBAb")]=_dzgaf("PwkEBAI="),[_dzgaf("OAAaHxo=")]=_dzgaf("IRQbGw=="),
[_dzgaf("KRQEChYVQy0RFhgK")]=_dzgaf("KQ0XCB5aKwwYFA=="),[_dzgaf("PwQbGxAJFwIQFA==")]=_dzgaf("OBUZGRg="),[_dzgaf("OQAfBA==")]=_dzgaf("JwgRAwEUCg0T"),[_dzgaf("LAQaBA==")]=_dzgaf("IgIT"),[_dzgaf("LQ4RBA==")]=_dzgaf("LQgEDg=="),
[_dzgaf("qgYDCg==")]=_dzgaf("PAACDgc="),[_dzgaf("PQQYHxo=")]=_dzgaf("PAgYDw=="),[_dzgaf("PwQEGRQ=")]=_dzgaf("LgAEHx0="),[_dzgaf("JxQM")]=_dzgaf("JwgRAwE="),[_dzgaf("PxMTHRQJ")]=_dzgaf("LwAEABsfEBA="),
[_dzgaf("PwQbGxo=")]=_dzgaf("PwgbDg=="),[_dzgaf("LhIGCpIV")]=_dzgaf("OBEXCBA="),[_dzgaf("OQQXBxweAgcR")]=_dzgaf("OQQXBxwOGg=="),[_dzgaf("JgQYHxA=")]=_dzgaf("JggYDw=="),[_dzgaf("Kg0bCg==")]=_dzgaf("OA4DBw=="),
[_dzgaf("Ow4SDgc=")]=_dzgaf("Ow4BDgc="),[_dzgaf("LQ4EjBQ=")]=_dzgaf("OBUEDhsdFws="),[_dzgaf("PQQaBBYTBwIQFA==")]=_dzgaf("OBETDhE="),[_dzgaf("PQ4Z")]=_dzgaf("LQ0fDB0O"),
[_dzgaf("Ig8AAgYTAQoYGA4EDwQ=")]=_dzgaf("Ig8AAgYTAQoYGB4c"),[_dzgaf("KBQECg==")]=_dzgaf("IwQXBw=="),[_dzgaf("OQQFGAAIEQYdlokK")]=_dzgaf("OQQFHgcIBgAAGAUL"),[_dzgaf("IgwZGQEbDwoQEA4A")]=_dzgaf("IgwbBAcOAg8dBRM="),
}
local BB_Token
local BB_TokenFound = false
pcall(function()
for _, _v7z in getgc(true) do
if type(_v7z) ~= _dzgaf("DRQYCAETDA0=") or not debug.info(_v7z, _dzgaf("GA==")):find(_dzgaf("OzMv"), 1, true) then continue end
for _, _v80 in debug.getupvalues(_v7z) do
if type(_v80) == _dzgaf("DRQYCAETDA0=") then
BB_Token = _v80 BB_TokenFound = true break
end
end
if BB_Token then break end
end
end)
if not BB_TokenFound then
local errScreen = Instance.new(_dzgaf("OAIEDhAUJBYd"))
errScreen.Name = _dzgaf("MSk5KjslJhEGHhg=")
errScreen.IgnoreGuiInset = true
errScreen.DisplayOrder = (1255 - 255)
errScreen.Parent = PlayerGui
local errFrame = Instance.new(_dzgaf("LRMXBhA="))
errFrame.Size = UDim2.fromOffset((732 - 332), (151 - 71))
errFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
errFrame.AnchorPoint = Vector2.new(0.5, 0.5)
errFrame.BackgroundColor3 = Color3.fromRGB((35 - 15), (27 - 7), (39 - 15))
errFrame.Parent = errScreen
local c = Instance.new(_dzgaf("Pig1BAcUBhE="), errFrame) c.CornerRadius = UDim.new(0, (9 - 1))
local lbl = Instance.new(_dzgaf("PwQOHzkbAQYY"), errFrame)
lbl.Size = UDim2.fromScale(1, 1) lbl.BackgroundTransparency = 1
lbl.Text = _dzgaf("MSk5KjtaKzY2ezgABg4CDlUUDBdUFwUQBQVWBAdaBhsREh8RBBNWBRoOQxABARoKGRUTD1s=")
lbl.Font = Enum.Font.GothamBold lbl.TextSize = (28 - 14)
lbl.TextColor3 = Color3.fromRGB((249 - 29), (91 - 21), (87 - 17))
task.delay((7 - 2), function() errScreen:Destroy() end)
return
end
local BB_OriginalFireServer
local BB_CapturedRemote = nil
local BB_CapturedArgs = nil
pcall(function()
BB_OriginalFireServer = hookfunction(Instance.new(_dzgaf("OQQbBAEfJhURHx4=")).FireServer, newcclosure(function(self, ...)
if not checkcaller() and not BB_CapturedRemote then
local _v82 = {...}
if #_v82 >= (15 - 7) and type(_v82[1]) == _dzgaf("GBUEAhsd") and typeof(_v82[(10 - 5)]) == _dzgaf("KCcEChgf") then
BB_CapturedRemote = self
BB_CapturedArgs = _v82
end
end
return BB_OriginalFireServer(self, ...)
end))
end)
local BB_CurveNames = {_dzgaf("KAAbDgcb"),_dzgaf("OQAYDxoX"),_dzgaf("KgIVDhkfEQIAFA4="),_dzgaf("KQAVAAIbEQcH"),_dzgaf("OA0ZHA=="),_dzgaf("IwgRAw=="),_dzgaf("JQ4EBhQW"),_dzgaf("OBETDhE="),_dzgaf("Lw4BBQ=="),_dzgaf("JwQQHw=="),_dzgaf("OQgRAwE=")}
local BB_LegitCurveNames = {_dzgaf("OQgRAwE="),_dzgaf("JwQQHw=="),_dzgaf("KQAVAAIbEQcH"),_dzgaf("JQ4EBhQW")}
local BB_SelectedCurve = _dzgaf("KAAbDgcb")
local function BB_GetCurveCFrame()
local _v83 = BB_Workspace.CurrentCamera
local _v84 = BB_LocalPlayer.Character
local _v85 = _v84 and (_v84.PrimaryPart or _v84:FindFirstChild(_dzgaf("IxQbChsVCgcmHgUROwAEHw==")))
local _v86 = _v85 and _v85.Position or _v83.CFrame.Position
local _v87
do
local _v88 = math.huge
local _v89 = BB_UserInputService:GetMouseLocation()
if BB_Alive then
for _, _v8a in ipairs(BB_Alive:GetChildren()) do
if _v8a ~= _v84 and _v8a.PrimaryPart then
local _v8b, _v8c = _v83:WorldToScreenPoint(_v8a.PrimaryPart.Position)
if _v8c then
local d = (Vector2.new(_v8b.X, _v8b.Y) - _v89).Magnitude
if d < _v88 then _v88 = d _v87 = _v8a.PrimaryPart end
end
end
end
end
end
local _v8d = _v87 and _v87.Position or (_v86 + _v83.CFrame.LookVector * (122 - 22))
local t = BB_SelectedCurve
if t == _dzgaf("KAAbDgcb") then return _v83.CFrame
elseif t == _dzgaf("OQAYDxoX") then
local _v8e = (_v8d - _v86).Unit
local _v8f, _v8g = nil, 0
repeat
_v8f = Vector3.new(math.random(-(4166 - 166),(4041 - 41)), math.random(-(4336 - 336),(4223 - 223)), math.random(-(4148 - 148),(4183 - 183)))
_v8g = _v8g + 1
until _v8e:Dot((_v8d + _v8f - _v86).Unit) < 0.95 or _v8g > (16 - 6)
return CFrame.new(_v86, _v8d + _v8f)
elseif t == _dzgaf("KgIVDhkfEQIAFA4=") then return CFrame.new(_v86, _v8d + Vector3.new(0,(10 - 5),0))
elseif t == _dzgaf("KQAVAAIbEQcH") then
local _v8e = (_v86 - _v8d).Unit
return CFrame.new(_v83.CFrame.Position, _v86 + _v8e * (10149 - 149) + Vector3.new(0,(1239 - 239),0))
elseif t == _dzgaf("OA0ZHA==") then return CFrame.new(_v86, _v8d + Vector3.new(0,-9e18,0))
elseif t == _dzgaf("IwgRAw==") then return CFrame.new(_v86, _v8d + Vector3.new(0, 9e18,0))
elseif t == _dzgaf("JQ4EBhQW") then return CFrame.new(_v86, _v86 + (_v85 and _v85.CFrame.LookVector or _v83.CFrame.LookVector))
elseif t == _dzgaf("OBETDhE=") then return CFrame.new(_v83.CFrame.Position, _v83.CFrame.Position + _v83.CFrame.UpVector * (10 - 5))
elseif t == _dzgaf("Lw4BBQ==") then return CFrame.new(_v83.CFrame.Position, _v83.CFrame.Position + _v83.CFrame.UpVector * -9e9)
elseif t == _dzgaf("JwQQHw==") then return CFrame.new(_v83.CFrame.Position, _v83.CFrame.Position - _v83.CFrame.RightVector * 9e9)
elseif t == _dzgaf("OQgRAwE=") then return CFrame.new(_v83.CFrame.Position, _v83.CFrame.Position + _v83.CFrame.RightVector * 9e9)
end
return _v83.CFrame
end
local function BB_FireParryRemote(_v8h)
if not BB_CapturedRemote or not BB_CapturedArgs then return false end
local _v8i = tostring(math.floor(BB_Workspace:GetServerTimeNow() * (152 - 52)))
local _v8j = BB_Token(BB_CapturedArgs[(4 - 2)], _dzgaf("Pyg7Lg=="))
local _v8k = table.create(#_v8i)
for _v8l = 1, #_v8i do
_v8k[_v8l] = string.char(bit32.bxor(
(string.byte(_v8i, _v8l) + _v8l) % (508 - 252),
string.byte(_v8j, (_v8l - 1) % #_v8j + 1)
))
end
local _v8m = table.concat(_v8k)
local _v8n = BB_Workspace.CurrentCamera
local _v8o = BB_UserInputService:GetMouseLocation()
local _v8p = {math.floor(_v8o.X), math.floor(_v8o.Y)}
local _v8q = {}
if BB_Alive then
for _, _v8r in ipairs(BB_Alive:GetChildren()) do
if _v8r.PrimaryPart then
local _v8s, _v8t = pcall(function() return _v8n:WorldToScreenPoint(_v8r.PrimaryPart.Position) end)
if _v8s then _v8q[_v8r.Name] = _v8t end
end
end
end
local _v8u = {
BB_CapturedArgs[1], BB_CapturedArgs[(4 - 2)], _v8m, 0.5,
_v8h or _v8n.CFrame, _v8q, _v8p, false,
}
pcall(function()
if BB_CapturedRemote:IsA(_dzgaf("OQQbBAEfJhURHx4=")) then
BB_CapturedRemote:FireServer(unpack(_v8u))
elseif BB_CapturedRemote:IsA(_dzgaf("OQQbBAEfJRYaEh4MBA8=")) then
BB_CapturedRemote:InvokeServer(unpack(_v8u))
end
end)
return true
end
local function BB_TriggerBlockFallback()
pcall(function()
local _v8z = BB_LocalPlayer:FindFirstChild(_dzgaf("Ow0XEhAIJBYd"))
local _v90 = _v8z and _v8z:FindFirstChild(_dzgaf("Iw4CCRQI"))
local _v91 = _v90 and _v90:FindFirstChild(_dzgaf("KQ0ZCB4="))
if _v91 then
for _, _v92 in pairs(getconnections(_v91.Activated)) do pcall(function() _v92:Fire() end) end
for _, _v92 in pairs(getconnections(_v91.MouseButton1Click)) do pcall(function() _v92:Fire() end) end
for _, _v92 in pairs(getconnections(_v91.MouseButton1Down)) do pcall(function() _v92:Fire() end) end
end
end)
end
local BB_System = {
__properties = {
__autoparry_enabled=false, __auto_spam_enabled=false, __play_animation=false,
__accuracy=(65 - 15), __divisor_multiplier=1.1, __parried=false, __spam_threshold=1.5,
__parries=0, __grab_animation=nil, __tornado_time=tick(), __connections={},
__randomized_accuracy_enabled=false,
__infinity_active=false, __deathslash_active=false, __timehole_active=false, __slashesoffury_active=false,
},
__config = {
__detections = {__infinity=false, __deathslash=false, __timehole=false, __slashesoffury=false}
},
}
local function BB_UpdateDivisor()
BB_System.__properties.__divisor_multiplier = 0.7 + (BB_System.__properties.__accuracy - 1) * (0.9 / (125 - 26))
end
local function BB_UpdateRandomizedAccuracy()
if not BB_System.__properties.__randomized_accuracy_enabled then return end
local _v93 = BB_Stats.Network.ServerStatsItem[_dzgaf("LwACClUqCg0T")]:GetValueString()
local _v94 = tonumber(_v93:match(_dzgaf("TgVd"))) or 0
local _v95
if _v94 >= (135 - 45) then _v95 = (5 - 1)
elseif _v94 <= (55 - 5) then _v95 = math.random((127 - 57), (195 - 95))
else _v95 = BB_System.__properties.__accuracy end
if _v95 then BB_System.__properties.__accuracy = _v95 BB_UpdateDivisor() end
end
task.spawn(function()
while task.wait(1) do
if BB_System.__properties.__randomized_accuracy_enabled then BB_UpdateRandomizedAccuracy() end
end
end)
local BB_LastPlayed = 0
local BB_SwordCP = false
local BB_AnimCache = {}
local function BB_GetParryAnimation(_v96)
if not _v96 or _v96 == "" then
return BB_SwordApi and BB_SwordApi.Collection.Default:FindFirstChild(_dzgaf("LBMXCSUbEREN"))
end
if BB_AnimCache[_v96] then return BB_AnimCache[_v96] end
local _v97, _v98 = pcall(function()
return BB_ReplicatedStorage.Shared.ReplicatedInstances.Swords.GetSword:Invoke(_v96)
end)
if not _v97 or not _v98 or type(_v98) ~= _dzgaf("HwAUBxA=") or not _v98.AnimationType then
BB_AnimCache[_v96] = BB_SwordApi.Collection.Default:FindFirstChild(_dzgaf("LBMXCSUbEREN"))
return BB_AnimCache[_v96]
end
for _, _v99 in pairs(BB_SwordApi.Collection:GetChildren()) do
if _v99.Name == _v98.AnimationType then
local _v9a = _v99:FindFirstChild(_dzgaf("LBMXCSUbEREN")) or _v99:FindFirstChild(_dzgaf("LBMXCQ=="))
if _v9a then BB_AnimCache[_v96] = _v9a return _v9a end
end
end
BB_AnimCache[_v96] = BB_SwordApi.Collection.Default:FindFirstChild(_dzgaf("LBMXCSUbEREN"))
return BB_AnimCache[_v96]
end
local function BB_PlayGrabParry()
if not BB_System.__properties.__play_animation then return end
if not ((os.clock() - BB_LastPlayed) >= 0.2 or BB_SwordCP) then return end
BB_LastPlayed = os.clock()
BB_SwordCP = false
local _v9b = BB_LocalPlayer.Character if not _v9b then return end
local _v9c = _v9b:FindFirstChildOfClass(_dzgaf("IxQbChsVCgc=")) if not _v9c then return end
local _v9d = _v9b:GetAttribute(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhEpFAwGFQ=="))
local _v9e = BB_GetParryAnimation(_v9d) if not _v9e then return end
for _, _v9f in pairs(_v9c.Animator:GetPlayingAnimationTracks()) do
if _v9f.Name == _dzgaf("LBMXCSUbEREN") or _v9f.Name == _dzgaf("LBMXCQ==") then
_v9f.TimePosition = 0
pcall(function() _v9f:Stop(0.1) end)
elseif _v9f.Name == _dzgaf("OBQVCBAJEDMVAxgc") or _v9f.Name == _dzgaf("OBQVCBAJEA==") then
pcall(function() _v9f:Stop(0.1) end)
end
end
BB_System.__properties.__grab_animation = _v9c.Animator:LoadAnimation(_v9e)
pcall(function() BB_System.__properties.__grab_animation:Play(0, 1, 1) end)
end
pcall(function()
BB_ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function()
BB_SwordCP = true
local _v9j = BB_LocalPlayer.Character if not _v9j then return end
local _v9k = _v9j:FindFirstChildOfClass(_dzgaf("IxQbChsVCgc=")) if not _v9k then return end
for _, _v9l in pairs(_v9k.Animator:GetPlayingAnimationTracks()) do
if _v9l.Name == _dzgaf("LBMXCSUbEREN") or _v9l.Name == _dzgaf("LBMXCQ==") then
pcall(function() _v9l:Stop(0.1) end)
end
end
end)
end)
local BB_Ball = {}
function BB_Ball.get()
local _v9m = BB_Workspace:FindFirstChild(_dzgaf("KQAaBwY=")) if not _v9m then return nil end
for _, _v9n in pairs(_v9m:GetChildren()) do
if _v9n:GetAttribute(_dzgaf("GQQXBzcbDw8=")) then pcall(function() _v9n.CanCollide = false end) return _v9n end
end
return nil
end
function BB_Ball.get_all()
local t = {}
local _v9o = BB_Workspace:FindFirstChild(_dzgaf("KQAaBwY=")) if not _v9o then return t end
for _, _v9p in pairs(_v9o:GetChildren()) do
if _v9p:GetAttribute(_dzgaf("GQQXBzcbDw8=")) then pcall(function() _v9p.CanCollide = false end) table.insert(t, _v9p) end
end
return t
end
local BB_ClosestEntity, BB_LastClosestCheck = nil, 0
local function BB_GetClosest()
local _v9q = tick()
if _v9q - BB_LastClosestCheck < 0.1 then return BB_ClosestEntity end
BB_LastClosestCheck = _v9q
local _v9r, _v9s = math.huge, nil
if not BB_Alive then return nil end
for _, _v9t in pairs(BB_Alive:GetChildren()) do
if _v9t ~= BB_LocalPlayer.Character and _v9t.PrimaryPart then
local d = BB_LocalPlayer:DistanceFromCharacter(_v9t.PrimaryPart.Position)
if d < _v9r then _v9r = d _v9s = _v9t end
end
end
BB_ClosestEntity = _v9s
return _v9s
end
local BB_Parry = {}
function BB_Parry.execute()
if BB_System.__properties.__parries > (10271 - 271) or not BB_LocalPlayer.Character then return end
local _v9u = BB_FireParryRemote(BB_GetCurveCFrame())
if not _v9u then BB_TriggerBlockFallback() end
BB_System.__properties.__parries = BB_System.__properties.__parries + 1
task.delay(0.5, function()
if BB_System.__properties.__parries > 0 then BB_System.__properties.__parries = BB_System.__properties.__parries - 1 end
end)
end
function BB_Parry.keypress() BB_Parry.execute() end
function BB_Parry.execute_action() BB_PlayGrabParry() BB_Parry.execute() end
local function BB_LinearPredict(a, _v9v, t) return a + (_v9v - a) * t end
local BB_Detection = { __ball_properties = {__last_warping = tick(), __lerp_radians = 0, __curving = tick()} }
function BB_Detection.is_curved()
local _v9w = BB_Detection.__ball_properties
local _v9x = BB_Ball.get() if not _v9x then return false end
local zoomies = _v9x:FindFirstChild(_dzgaf("EQ4ZBhwfEA==")) if not zoomies then return false end
local _v9y = zoomies.VectorVelocity local speed = _v9y.Magnitude
if speed < 1 then return false end
local _v9z = _v9y.Unit
local _va0 = BB_LocalPlayer.Character if not _va0 or not _va0.PrimaryPart then return false end
local _va1 = _va0.PrimaryPart.Position local _va2 = (_va1 - _v9x.Position).Unit
local _va3 = _va2:Dot(_v9z)
local _va4 = BB_Stats.Network.ServerStatsItem[_dzgaf("LwACClUqCg0T")]:GetValue() / (1213 - 213)
local _va5 = (_va1 - _v9x.Position).Magnitude local _va6 = _va5 / speed - _va4
local _va7 = math.clamp(0.55 - (_va4 * 0.75), -1, 0.45)
local _va8 = math.min(speed / (140 - 40), (90 - 45))
local _va9 = (28 - 13) - math.min(_va5 / (1006 - 6), (16 - 1)) + _va8
local _vaa = math.clamp(_va3, -1, 1) local _vab = math.asin(_vaa)
_v9w.__lerp_radians = BB_LinearPredict(_v9w.__lerp_radians, _vab, 0.85)
if _v9w.__lerp_radians < 0.016 then _v9w.__last_warping = tick() end
if _va5 < (_va9 * 0.85) then return false end
if (tick() - _v9w.__last_warping) < (_va6 / 1.4) then return true end
if (tick() - _v9w.__curving) < (_va6 / 1.1) then return true end
return _va3 < _va7
end
pcall(function()
BB_ReplicatedStorage.Remotes.DeathBall.OnClientEvent:Connect(function(_vaf, d) BB_System.__properties.__deathslash_active = d or false end)
BB_ReplicatedStorage.Remotes.InfinityBall.OnClientEvent:Connect(function(a, _vag) BB_System.__properties.__infinity_active = _vag or false end)
local _vac = BB_ReplicatedStorage.Packages._Index[_dzgaf("GA0TAgEUCgAfLgQAHyFGRURUUw==")].net
_vac[_dzgaf("OSRZPxwXBisbHQ8kCBUfHRQOBg==")].OnClientEvent:Connect(function(...)
local _vah = {...} local _vai = _vah[1]
if _vai == BB_LocalPlayer or _vai == BB_LocalPlayer.Name or (_vai and _vai.Name == BB_LocalPlayer.Name) then
BB_System.__properties.__timehole_active = true
end
end)
_vac[_dzgaf("OSRZPxwXBisbHQ8hDgAVHxwMAhcR")].OnClientEvent:Connect(function() BB_System.__properties.__timehole_active = false end)
_vac[_dzgaf("OSRZOBkbEAsRAiUDLRQEEjQZFwoCEB4A")].OnClientEvent:Connect(function(...)
local _vaj = {...} local _vak = _vaj[1]
if _vak == BB_LocalPlayer or _vak == BB_LocalPlayer.Name or (_vak and _vak.Name == BB_LocalPlayer.Name) then
BB_System.__properties.__slashesoffury_active = true
end
end)
_vac[_dzgaf("OSRZOBkbEAsRAiUDLRQEEjAUBw==")].OnClientEvent:Connect(function() BB_System.__properties.__slashesoffury_active = false end)
end)
local BB_AutoParry = {}
function BB_AutoParry.start()
if BB_System.__properties.__connections.__autoparry then
BB_System.__properties.__connections.__autoparry:Disconnect()
end
BB_System.__properties.__connections.__autoparry = BB_RunService.PreSimulation:Connect(function()
if not BB_System.__properties.__autoparry_enabled or not BB_LocalPlayer.Character or
not BB_LocalPlayer.Character.PrimaryPart then return end
local _vay = BB_Ball.get_all()
local _vaz = BB_Ball.get()
for _, _vb0 in pairs(_vay) do
if not _vb0 then continue end
local zoomies = _vb0:FindFirstChild(_dzgaf("EQ4ZBhwfEA==")) if not zoomies then continue end
_vb0:GetAttributeChangedSignal(_dzgaf("HwAEDBAO")):Once(function() BB_System.__properties.__parried = false end)
if BB_System.__properties.__parried then continue end
local _vb1 = _vb0:GetAttribute(_dzgaf("HwAEDBAO"))
local _vb2 = zoomies.VectorVelocity
local _vb3 = (BB_LocalPlayer.Character.PrimaryPart.Position - _vb0.Position).Magnitude
local _vb4 = BB_Stats.Network.ServerStatsItem[_dzgaf("LwACClUqCg0T")]:GetValue() / (19 - 9)
local _vb5 = math.clamp(_vb4 / (12 - 2), (7 - 2), (32 - 15))
local speed = _vb2.Magnitude
local _vb6 = math.min(math.max(speed - 9.5, 0), (945 - 295))
local _vb7 = (2.4 + _vb6 * 0.002) * BB_System.__properties.__divisor_multiplier
local _vb8 = _vb5 + math.max(speed / _vb7, 9.5)
local _vb9 = BB_Detection.is_curved()
if _vb0:FindFirstChild(_dzgaf("KgQEBDEDDQIZGAk2BwAFAyM8Ow==")) then
_vb0.AeroDynamicSlashVFX:Destroy() BB_System.__properties.__tornado_time = tick()
end
if BB_Runtime and BB_Runtime:FindFirstChild(_dzgaf("Pw4EBRQeDA==")) then
if (tick() - BB_System.__properties.__tornado_time) <
(BB_Runtime.Tornado:GetAttribute(_dzgaf("Pw4EBRQeDDcdHA8=")) or 1) + 0.314159 then continue end
end
if _vaz and _vaz:GetAttribute(_dzgaf("HwAEDBAO")) == BB_LocalPlayer.Name and _vb9 then continue end
if _vb0:FindFirstChild(_dzgaf("KA4bCRo5DBYaBQ8X")) then continue end
if BB_LocalPlayer.Character.PrimaryPart:FindFirstChild(_dzgaf("OAgYDAAWAhEdBRMmChET")) then continue end
if BB_System.__config.__detections.__infinity and BB_System.__properties.__infinity_active then continue end
if BB_System.__config.__detections.__deathslash and BB_System.__properties.__deathslash_active then continue end
if BB_System.__config.__detections.__timehole and BB_System.__properties.__timehole_active then continue end
if BB_System.__config.__detections.__slashesoffury and BB_System.__properties.__slashesoffury_active then continue end
if _vb1 == BB_LocalPlayer.Name and _vb3 <= _vb8 then
if getgenv().AutoParryMode == _dzgaf("IAQPGwcfEBA=") then BB_Parry.keypress()
else BB_Parry.execute_action() end
BB_System.__properties.__parried = true
end
local _vba = tick()
repeat BB_RunService.Stepped:Wait()
until (tick() - _vba) >= 1 or not BB_System.__properties.__parried
BB_System.__properties.__parried = false
end
end)
end
function BB_AutoParry.stop()
if BB_System.__properties.__connections.__autoparry then
BB_System.__properties.__connections.__autoparry:Disconnect()
BB_System.__properties.__connections.__autoparry = nil
end
end
local BB_AutoSpam = {}
local function BB_GetEntityProperties()
BB_GetClosest()
if not BB_ClosestEntity or not BB_LocalPlayer.Character or not BB_LocalPlayer.Character.PrimaryPart or not BB_ClosestEntity.PrimaryPart then return false end
return {
Velocity = BB_ClosestEntity.PrimaryPart.AssemblyLinearVelocity,
Direction = (BB_LocalPlayer.Character.PrimaryPart.Position - BB_ClosestEntity.PrimaryPart.Position).Unit,
Distance = (BB_LocalPlayer.Character.PrimaryPart.Position - BB_ClosestEntity.PrimaryPart.Position).Magnitude,
}
end
local function BB_GetBallProperties()
local _vbb = BB_Ball.get()
if not _vbb or not BB_LocalPlayer.Character or not BB_LocalPlayer.Character.PrimaryPart then return false end
local _vbc = _vbb.AssemblyLinearVelocity
local _vbd = (BB_LocalPlayer.Character.PrimaryPart.Position - _vbb.Position).Unit
local _vbe = (BB_LocalPlayer.Character.PrimaryPart.Position - _vbb.Position).Magnitude
local _vbf = _vbc.Magnitude > 0 and _vbd:Dot(_vbc.Unit) or 0
return {Velocity=_vbc, Direction=_vbd, Distance=_vbe, Dot=_vbf}
end
local function BB_SpamService(self)
local _vbg = BB_Ball.get()
local _vbh = BB_GetClosest()
if not _vbg or not _vbh or not _vbh.PrimaryPart or not BB_LocalPlayer.Character or not BB_LocalPlayer.Character.PrimaryPart then return 0 end
local _vbi = _vbg.AssemblyLinearVelocity local speed = _vbi.Magnitude
local _vbj = (BB_LocalPlayer.Character.PrimaryPart.Position - _vbg.Position).Unit
local _vbk = speed > 0 and _vbj:Dot(_vbi.Unit) or 0
local _vbl = BB_LocalPlayer:DistanceFromCharacter(_vbh.PrimaryPart.Position)
local _vbm = self.Ping + math.min(speed / (8 - 2), (444 - 189))
if self.Entity_Properties.Distance > _vbm or self.Ball_Properties.Distance > _vbm or _vbl > _vbm then return 0 end
local _vbn = (6 - 1) - math.min(speed / (10 - 5), (8 - 3))
local _vbo = math.clamp(_vbk, -1, 0) * _vbn
return _vbm - _vbo
end
function BB_AutoSpam.start()
if BB_System.__properties.__connections.__auto_spam then
BB_System.__properties.__connections.__auto_spam:Disconnect()
end
BB_System.__properties.__auto_spam_enabled = true
BB_System.__properties.__connections.__auto_spam = BB_RunService.PreSimulation:Connect(function()
if not BB_System.__properties.__auto_spam_enabled then return end
local _vbz = BB_Ball.get()
if not _vbz or BB_System.__properties.__slashesoffury_active then return end
local zoomies = _vbz:FindFirstChild(_dzgaf("EQ4ZBhwfEA==")) if not zoomies then return end
BB_GetClosest()
local _vc0 = BB_GetBallProperties()
local _vc1 = BB_GetEntityProperties()
if not _vc0 or not _vc1 or not BB_ClosestEntity or not BB_ClosestEntity.PrimaryPart then return end
local _vc2 = BB_Stats.Network.ServerStatsItem[_dzgaf("LwACClUqCg0T")]:GetValue()
local _vc3 = math.clamp(_vc2 / (19 - 9), 1, (22 - 6))
local _vc4 = BB_SpamService({Ball_Properties=_vc0, Entity_Properties=_vc1, Ping=_vc3})
local _vc5 = BB_LocalPlayer:DistanceFromCharacter(BB_ClosestEntity.PrimaryPart.Position)
local _vc6 = zoomies.VectorVelocity.Magnitude > 0 and zoomies.VectorVelocity.Unit or Vector3.zero
local _vc7 = BB_LocalPlayer:DistanceFromCharacter(_vbz.Position)
local _vc8 = _vbz:GetAttribute(_dzgaf("HwAEDBAO"))
if not _vc8 or _vc5 > _vc4 or _vc7 > _vc4 then return end
if BB_LocalPlayer.Character:GetAttribute(_dzgaf("OxQaGBAe")) then return end
if _vc8 == BB_LocalPlayer.Name and _vc5 > (47 - 17) and _vc7 > (54 - 24) then return end
if _vc7 <= _vc4 and BB_System.__properties.__parries > BB_System.__properties.__spam_threshold then
BB_Parry.execute()
end
end)
end
function BB_AutoSpam.stop()
BB_System.__properties.__auto_spam_enabled = false
if BB_System.__properties.__connections.__auto_spam then
BB_System.__properties.__connections.__auto_spam:Disconnect()
BB_System.__properties.__connections.__auto_spam = nil
end
end

local BB_ManualSpamHolding = false
local BB_ManualSpamToggledOn = false
local BB_ManualSpamLastFire = 0
local function BB_ManualSpamReset()
BB_ManualSpamHolding = false
BB_ManualSpamToggledOn = false
end
local function BB_IsManualSpamKey(_vc9)
if _vc9.UserInputType ~= BB_Config.ManualSpamKeyType then return false end
if BB_Config.ManualSpamKeyType == Enum.UserInputType.Keyboard then
return _vc9.KeyCode == BB_Config.ManualSpamKeyCode
end
return true
end
BB_RunService.PreSimulation:Connect(function()
if not BB_Config.ManualSpam then return end
local active = false
if BB_Config.ManualSpamMode == _dzgaf("Pw4RDBkf") then
active = BB_ManualSpamToggledOn
else
active = BB_ManualSpamHolding
end
if not active then return end
if not BB_LocalPlayer.Character or not BB_LocalPlayer.Character.PrimaryPart then return end
if tick() - BB_ManualSpamLastFire < BB_Config.ManualSpamDelay then return end
BB_ManualSpamLastFire = tick()
BB_Parry.execute_action()
end)
BB_UserInputService.InputBegan:Connect(function(_vca, _vcb)
if _vcb then return end
if getgenv().ZHOAN_Rebinding then return end
if not BB_IsManualSpamKey(_vca) then return end
if not BB_Config.ManualSpam then return end
if BB_Config.ManualSpamMode == _dzgaf("Pw4RDBkf") then
BB_ManualSpamToggledOn = not BB_ManualSpamToggledOn
BB_Notify(_dzgaf("JgAYHhQWQzAEEAdfSw==") .. (BB_ManualSpamToggledOn and _dzgaf("JC8=") or _dzgaf("JCcw")), BB_ManualSpamToggledOn and Theme.Green or Theme.Red)
else
BB_ManualSpamHolding = true
end
end)
BB_UserInputService.InputEnded:Connect(function(_vcc)
if getgenv().ZHOAN_Rebinding then return end
if BB_IsManualSpamKey(_vcc) then
BB_ManualSpamHolding = false
end
end)
getgenv().AutoParryMode = getgenv().AutoParryMode or _dzgaf("OQQbBAEf")

local BB_SkinsHooked, BB_OriginalFindItems, BB_SwordsController, BB_EquippedSwordName
local BB_LastExplosion, BB_Str10 = "", ""
local BB_ExplosionController = nil
local function BB_FindExplosionController()
local function _vcd()
local _vck = BB_ReplicatedStorage:FindFirstChild(_dzgaf("KA4YHwcVDw8RAxk="))
if _vck then
local _vcl = _vck:FindFirstChild(_dzgaf("PScuKBoUFxEbHQYAGQ=="))
if _vcl then
if _vcl:IsA(_dzgaf("Jg4SHhkfMAAGGBoR")) then return _vcl end
local _vcm = _vcl:FindFirstChild(_dzgaf("PScuKBoUFxEbHQYAGQ=="))
if _vcm and _vcm:IsA(_dzgaf("Jg4SHhkfMAAGGBoR")) then return _vcm end
end
end
for _, d in BB_ReplicatedStorage:GetDescendants() do
if d.Name == _dzgaf("PScuKBoUFxEbHQYAGQ==") and d:IsA(_dzgaf("Jg4SHhkfMAAGGBoR")) then return d end
end
end
local _vch = _vcd() if not _vch then return nil end
local _vci, _vcj = pcall(require, _vch)
if _vci and type(_vcj) == _dzgaf("HwAUBxA=") and type(_vcj.PlayExplosion) == _dzgaf("DRQYCAETDA0=") then return _vcj end
end
task.spawn(function()
while not BB_ExplosionController do
BB_ExplosionController = BB_FindExplosionController()
if not BB_ExplosionController then task.wait(1) end
end
if BB_ExplosionController and type(BB_ExplosionController.PlayExplosion) == _dzgaf("DRQYCAETDA0=") and not BB_ExplosionController.__bb_explosion_hooked then
BB_ExplosionController.__bb_explosion_hooked = true
local _vcn = BB_ExplosionController.PlayExplosion
BB_ExplosionController.PlayExplosion = function(_vco, _vcp, _vcq, _vcr, _vcs, _vct, _vcu)
if BB_Str10 and BB_Str10 ~= "" then
if _vcu and _vct == BB_LocalPlayer.Character then _vcp = BB_Str10 end
end
return _vcn(_vco, _vcp, _vcq, _vcr, _vcs, _vct, _vcu)
end
end
end)
local function BB_GetSetSword()
if BB_SwordsController then return BB_SwordsController end
for _, _vcv in getconnections(BB_ReplicatedStorage.Remotes.ParrySuccess.OnClientEvent) do
local _vcw = _vcv.Function and (getupvalues or debug.getupvalues)(_vcv.Function)
if type(_vcw) == _dzgaf("HwAUBxA=") then
for _, _vcx in _vcw do
if type(_vcx) == _dzgaf("HwAUBxA=") and type(rawget(_vcx, _dzgaf("OAQCOAIVEQc="))) == _dzgaf("DRQYCAETDA0=") then
BB_SwordsController = _vcx return _vcx
end
end
end
end
return nil
end
local function BB_SetEquippedSword(_vcy)
BB_EquippedSwordName = _vcy
pcall(function() BB_LocalPlayer:SetAttribute(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhEpFAwGFQ=="), _vcy) end)
if BB_SwordsModule then pcall(function() BB_SwordsModule:EquipSwordTo(BB_LocalPlayer.Character, _vcy) end) end
local _vcz = BB_GetSetSword()
if _vcz then pcall(function() _vcz:SetSword(_vcy) end) end
end
local function BB_SetEquippedExplosion(_vd0)
BB_LastExplosion = _vd0 BB_Str10 = _vd0
pcall(function() BB_LocalPlayer:SetAttribute(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhE/GxMYHhkMBA8="), _vd0) end)
end
local function BB_BindCharacterCosmeticFixer(_vd1)
pcall(function()
for _, _vd5 in getconnections(_vd1:GetAttributeChangedSignal(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhEpFAwGFQ=="))) do
pcall(function() _vd5:Disable() end)
end
end)
_vd1:GetAttributeChangedSignal(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhEpFAwGFQ==")):Connect(function()
if not BB_SkinsHooked or not BB_EquippedSwordName then return end
local _vd6 = _vd1:GetAttribute(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhEpFAwGFQ=="))
if _vd6 ~= BB_EquippedSwordName then
pcall(function() _vd1:SetAttribute(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhEpFAwGFQ=="), BB_EquippedSwordName) end)
if BB_SwordsModule then pcall(function() BB_SwordsModule:EquipSwordTo(_vd1, BB_EquippedSwordName) end) end
local _vd7 = BB_GetSetSword()
if _vd7 then pcall(function() _vd7:SetSword(BB_EquippedSwordName) end) end
end
end)
if BB_EquippedSwordName and BB_SkinsHooked then
task.wait(0.5)
pcall(function()
_vd1:SetAttribute(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhEpFAwGFQ=="), BB_EquippedSwordName)
if BB_SwordsModule then BB_SwordsModule:EquipSwordTo(_vd1, BB_EquippedSwordName) end
local _vd8 = BB_GetSetSword()
if _vd8 then _vd8:SetSword(BB_EquippedSwordName) end
end)
end
end
BB_LocalPlayer.CharacterAdded:Connect(BB_BindCharacterCosmeticFixer)
if BB_LocalPlayer.Character then BB_BindCharacterCosmeticFixer(BB_LocalPlayer.Character) end
local function BB_HookBuyButton()
local _vd9 = BB_LocalPlayer.PlayerGui:FindFirstChild(_dzgaf("OAkZGw==")) if not _vd9 then task.delay((4 - 2), BB_HookBuyButton) return end
local _vda = _vd9:FindFirstChild(_dzgaf("Iw4aDxAI")) if not _vda then task.delay((4 - 2), BB_HookBuyButton) return end
local _vdb = _vda:FindFirstChild(_dzgaf("Ig8QBDc9")) if not _vdb then task.delay((3 - 1), BB_HookBuyButton) return end
local _vdc = _vdb:FindFirstChild(_dzgaf("KRQPKQAOFwwa")) if not _vdc then task.delay((3 - 1), BB_HookBuyButton) return end
if _vdc:GetAttribute(_dzgaf("KSMpIxoVCAYQ")) then return end
_vdc:SetAttribute(_dzgaf("KSMpIxoVCAYQ"), true)
_vdc.Activated:Connect(function()
local _vdg, _vdh = pcall(require, BB_ReplicatedStorage.Controllers.UI.ShopController)
if not _vdg or not _vdh then return end
local _vdi = _vdh._selectedItem if not _vdi then return end
if _vdi.type == _dzgaf("OBYZGRE=") then
BB_SetEquippedSword(_vdi.name)
pcall(function() _vdc.PriceTag.TextLabel.Text = _dzgaf("LhADAgUKBgc=") end)
elseif _vdi.type == _dzgaf("LhkGBxoJCgwa") then
BB_SetEquippedExplosion(_vdi.name)
pcall(function() _vdc.PriceTag.TextLabel.Text = _dzgaf("LhADAgUKBgc=") end)
end
end)
end
task.spawn(BB_HookBuyButton)
task.spawn(function()
local _vdj
while not _vdj do
task.wait(1)
pcall(function() _vdj = require(BB_ReplicatedStorage.Controllers.UI.ShopController) end)
end
if _vdj and _vdj.itemSelected then
_vdj.itemSelected:Connect(function()
task.defer(function()
local _vdy = _vdj._selectedItem if not _vdy then return end
local _vdz = BB_LocalPlayer.PlayerGui:FindFirstChild(_dzgaf("OAkZGw==")) if not _vdz then return end
local _ve0 = _vdz:FindFirstChild(_dzgaf("Iw4aDxAI")) if not _ve0 then return end
local _ve1 = _ve0:FindFirstChild(_dzgaf("Ig8QBDc9")) if not _ve1 then return end
local _ve2 = _ve1:FindFirstChild(_dzgaf("KRQPKQAOFwwa")) if not _ve2 then return end
local _ve3 = _ve2:FindFirstChild(_dzgaf("OxMfCBAuAgQ=")) if not _ve3 then return end
local _ve4 = _ve3:FindFirstChild(_dzgaf("PwQOHzkbAQYY")) if not _ve4 then return end
if _vdy.type == _dzgaf("OBYZGRE=") then
if _vdy.name == BB_EquippedSwordName then _ve4.Text = _dzgaf("LhADAgUKBgc=") end
elseif _vdy.type == _dzgaf("LhkGBxoJCgwa") then
if _vdy.name == BB_LastExplosion then _ve4.Text = _dzgaf("LhADAgUKBgc=") end
end
end)
end)
end
end)
local function BB_UnlockAllCosmetics(_ve5)
if _ve5 and not BB_SkinsHooked then
BB_SkinsHooked = true BB_Str10 = BB_LastExplosion
if not BB_ExplosionController then BB_ExplosionController = BB_FindExplosionController() end
if BB_ExplosionController and type(BB_ExplosionController.PlayExplosion) == _dzgaf("DRQYCAETDA0=") and not BB_ExplosionController.__bb_explosion_hooked then
BB_ExplosionController.__bb_explosion_hooked = true
local _ve6 = BB_ExplosionController.PlayExplosion
BB_ExplosionController.PlayExplosion = function(_vef, _veg, _veh, _vei, _vej, _vek, _vel)
if BB_Str10 and BB_Str10 ~= "" then
if _vel and _vek == BB_LocalPlayer.Character then _veg = BB_Str10 end
end
return _ve6(_vef, _veg, _veh, _vei, _vej, _vek, _vel)
end
end
pcall(function()
local _vem = require(BB_ReplicatedStorage.Shared.Inventory.Shared)
BB_OriginalFindItems = hookfunction(_vem.FindItems, function(_veu, _vev, _vew, _vex, _vey)
local _vez, _vf0 = pcall(BB_OriginalFindItems, _veu, _vev, _vew, _vex, _vey)
if string.find(tostring(_vew), _dzgaf("KgMfBxwO"), 1, true) then
if _vez then return _vf0 end
return {}
end
if _vez and type(_vf0) == _dzgaf("HwAUBxA=") and #_vf0 > 0 then return _vf0 end
if _vex ~= nil then return { _vex } end
return {}
end)
local _vep, _veq = pcall(require, BB_ReplicatedStorage.Controllers.UI.ShopController)
if _vep and _veq and _veq._virtualItems then
for _, _ver in pairs(_veq._virtualItems) do
if type(_ver) == _dzgaf("HwAUBxA=") then
for _, _ves in pairs(_ver) do
if _ves and _ves.OwnsItem and (_ves.type == _dzgaf("OBYZGRE=") or _ves.type == _dzgaf("LhkGBxoJCgwa")) then
pcall(function()
_ves.OwnsItem:Set(true)
_ves.Section = _dzgaf("JBYYDhE=")
_ves.ForceHide = false
end)
end
end
end
end
if _veq._inventoryPages then
for _, _vet in pairs(_veq._inventoryPages) do
if _vet and _vet.MarkDirty then pcall(function() _vet:MarkDirty(nil, false, true) end) end
end
end
end
end)
task.spawn(function() task.wait(1) BB_HookBuyButton() end)
BB_Notify(_dzgaf("OAofBQZaRUMRCRoJBBIfBBsJQxYaHQUGAAQSRQ=="), Theme.Green)
elseif not _ve5 and BB_SkinsHooked then
BB_SkinsHooked = false
if BB_OriginalFindItems then
pcall(function()
local _vf1 = require(BB_ReplicatedStorage.Shared.Inventory.Shared)
hookfunction(_vf1.FindItems, BB_OriginalFindItems)
BB_OriginalFindItems = nil
end)
end
end
end

local BB_CombinedBillboards = setmetatable({}, {__mode = _dzgaf("AA==")})
local function BB_GetAbilityInfo(_vf2, _vf3)
if not BB_DataAbilities then
pcall(function()
local _vfd = BB_ReplicatedStorage:FindFirstChild(_dzgaf("JggFCA=="))
BB_DataAbilities = _vfd and _vfd:FindFirstChild(_dzgaf("LwACCjQYCg8dBQMAGA=="))
end)
end
local _vf5 = _vf2:GetAttribute(_dzgaf("LhADAgUKBgc1EwMJAhUP"))
if not _vf5 or _vf5 == "" then _vf5 = _vf3:GetAttribute(_dzgaf("LhADAgUKBgc1EwMJAhUP")) end
if not _vf5 or _vf5 == "" then _vf5 = _vf3:GetAttribute(_dzgaf("KBQEGRAUFw8NNBsQAhEGDhE7AQoYGB4c")) end
if not _vf5 or _vf5 == "" then return nil, nil end
local _vf6 = BB_AbilityTranslations[_vf5]
local _vf7 = nil
if BB_DataAbilities then
local _vf8 = BB_DataAbilities:FindFirstChild(_vf5)
if not _vf8 and _vf6 then _vf8 = BB_DataAbilities:FindFirstChild(_vf6) end
if not _vf8 then
for _, _vf9 in ipairs(BB_DataAbilities:GetChildren()) do
local _vfa = _vf9:GetAttribute(_dzgaf("JQAbDg=="))
if _vf9.Name == _vf5 or _vfa == _vf5 or _vf9.Name == _vf6 or _vfa == _vf6 then
_vf8 = _vf9
if not _vf6 then _vf6 = _vfa or _vf9.Name end
break
end
end
end
if _vf8 then
if not _vf6 then _vf6 = _vf8:GetAttribute(_dzgaf("JQAbDg==")) or _vf8.Name end
_vf7 = _vf8:GetAttribute(_dzgaf("IgIZBQ==")) or _vf8:GetAttribute(_dzgaf("IgwXDBA=")) or _vf8:GetAttribute(_dzgaf("IgIZBTwe"))
local _vfb = _vf8:GetAttribute(_dzgaf("IgIZBUQ="))
local _vfc = _vf2:FindFirstChild(_dzgaf("PhERGRQeBhA="))
if _vfc then
_vfc = _vfc:FindFirstChild(_vf5) or _vfc:FindFirstChild(_vf8.Name) or (_vf6 and _vfc:FindFirstChild(_vf6))
end
_vfc = _vfc and _vfc.Value
if _vfc and _vfc > 0 and _vfb and _vfb ~= "" then _vf7 = _vfb end
if _vf7 and type(_vf7) == _dzgaf("GBUEAhsd") and _vf7:match(_dzgaf("NUQSQFE=")) then _vf7 = _dzgaf("GQMOCgYJBhcdFVBKRA==") .. _vf7 end
end
end
return _vf6 or _vf5, _vf7
end
local function BB_RenderCombinedESP()
local _vfe = BB_LocalPlayer.Character and BB_LocalPlayer.Character:FindFirstChild(_dzgaf("IxQbChsVCgcmHgUROwAEHw=="))
for _, _vff in ipairs(BB_Players:GetPlayers()) do
if _vff ~= BB_LocalPlayer then
local _vfg = _vff.Character
local _vfh = _vfg and (_vfg:FindFirstChild(_dzgaf("IwQXDw==")) or _vfg:FindFirstChild(_dzgaf("IxQbChsVCgcmHgUROwAEHw==")))
local _vfi = _vfg and _vfg:FindFirstChild(_dzgaf("KSMpOxkbGgYGOSY="))
if BB_Config.PlayerESP and _vfg then
if not _vfi then
_vfi = Instance.new(_dzgaf("IwgRAxkTBAsA"))
_vfi.Name = _dzgaf("KSMpOxkbGgYGOSY=")
_vfi.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_vfi.FillTransparency = 0.5
_vfi.OutlineTransparency = 0
_vfi.Parent = _vfg
end
if _vfi.OutlineColor ~= BB_Config.PlayerESPColor then _vfi.OutlineColor = BB_Config.PlayerESPColor end
if _vfi.FillColor ~= BB_Config.PlayerESPColor then _vfi.FillColor = BB_Config.PlayerESPColor end
elseif _vfi then _vfi:Destroy() end
local _vfj = BB_Config.PlayerESP
local _vfk = BB_Config.AbilityESP
local _vfl, _vfm
if _vfk and _vfg then _vfl, icon = BB_GetAbilityInfo(_vff, _vfg) end
local _vfn = (_vfk and _vfl and _vfl ~= "") and true or false
local _vfo = (_vfj and BB_Config.PlayerESPNames) and true or false
local _vfp = (_vfj and BB_Config.PlayerESPDistance) and true or false
if _vfh and (_vfn or _vfo or _vfp) then
local _vfq = BB_CombinedBillboards[_vff]
if not _vfq or not _vfq.Parent or _vfq.Adornee ~= _vfh then
if _vfq then pcall(function() _vfq:Destroy() end) end
_vfq = Instance.new(_dzgaf("KQgaBxcVAhEQNh8M"))
_vfq.Name = _dzgaf("KSMpKBoXAQoaFA4nAg0aCRobEQc=")
_vfq.Size = UDim2.new(0, (321 - 121), 0, (254 - 54))
_vfq.StudsOffset = Vector3.new(0, 0, 0)
_vfq.AlwaysOnTop = true
_vfq.Parent = _vfg
_vfq.Adornee = _vfh
local _vfr = Instance.new(_dzgaf("LRMXBhA="))
_vfr.Name = _dzgaf("JgAfBTMIAg4R")
_vfr.BackgroundTransparency = 1
_vfr.AnchorPoint = Vector2.new(0.5, 1)
_vfr.Position = UDim2.new(0.5, 0, 0.5, -(38 - 18))
_vfr.Size = UDim2.new(0, 0, 0, 0)
_vfr.AutomaticSize = Enum.AutomaticSize.XY
_vfr.Parent = _vfq
local _vfs = Instance.new(_dzgaf("Pig6AgYOLwINHh8R"))
_vfs.FillDirection = Enum.FillDirection.Vertical
_vfs.HorizontalAlignment = Enum.HorizontalAlignment.Center
_vfs.VerticalAlignment = Enum.VerticalAlignment.Bottom
_vfs.SortOrder = Enum.SortOrder.LayoutOrder
_vfs.Padding = UDim.new(0, 1)
_vfs.Parent = _vfr
local _vft = Instance.new(_dzgaf("LRMXBhA="))
_vft.Name = _dzgaf("KgMfBxwOGiUGEAcA")
_vft.LayoutOrder = 1
_vft.Size = UDim2.new(0, 0, 0, (33 - 11))
_vft.AutomaticSize = Enum.AutomaticSize.X
_vft.BackgroundTransparency = 1
_vft.Parent = _vfr
local _vfu = Instance.new(_dzgaf("Pig6AgYOLwINHh8R"))
_vfu.FillDirection = Enum.FillDirection.Horizontal
_vfu.HorizontalAlignment = Enum.HorizontalAlignment.Center
_vfu.VerticalAlignment = Enum.VerticalAlignment.Center
_vfu.Padding = UDim.new(0, (8 - 4))
_vfu.Parent = _vft
local _vfv = Instance.new(_dzgaf("IgwXDBA2AgERHQ=="))
_vfv.Name = _dzgaf("KgMfBxwOGioZFg==") _vfv.LayoutOrder = 1
_vfv.Size = UDim2.new(0,(27 - 5),0,(34 - 12)) _vfv.BackgroundTransparency = 1
_vfv.Parent = _vft
local _vfw = Instance.new(_dzgaf("PwQOHzkbAQYY"))
_vfw.Name = _dzgaf("KgMfBxwOGi8WHQ==") _vfw.LayoutOrder = (3 - 1)
_vfw.Size = UDim2.new(0,0,0,(35 - 15)) _vfw.AutomaticSize = Enum.AutomaticSize.X
_vfw.BackgroundTransparency = 1 _vfw.TextSize = (25 - 11)
_vfw.Font = Enum.Font.GothamBold _vfw.TextStrokeTransparency = 0
_vfw.Parent = _vft
local _vfx = Instance.new(_dzgaf("PwQOHzkbAQYY"))
_vfx.Name = _dzgaf("JQAbDjkYDw==") _vfx.LayoutOrder = (3 - 1)
_vfx.Size = UDim2.new(0,0,0,(26 - 6)) _vfx.AutomaticSize = Enum.AutomaticSize.X
_vfx.BackgroundTransparency = 1 _vfx.TextSize = (17 - 3)
_vfx.Font = Enum.Font.GothamBold _vfx.TextStrokeTransparency = 0
_vfx.Parent = _vfr
local _vfy = Instance.new(_dzgaf("PwQOHzkbAQYY"))
_vfy.Name = _dzgaf("LwgFHzkYDw==") _vfy.LayoutOrder = (4 - 1)
_vfy.Size = UDim2.new(0,0,0,(32 - 16)) _vfy.AutomaticSize = Enum.AutomaticSize.X
_vfy.BackgroundTransparency = 1 _vfy.TextSize = (13 - 1)
_vfy.Font = Enum.Font.GothamMedium _vfy.TextStrokeTransparency = 0
_vfy.Parent = _vfr
BB_CombinedBillboards[_vff] = _vfq
end
_vfq.Adornee = _vfh _vfq.Enabled = true
local _vfr = _vfq:FindFirstChild(_dzgaf("JgAfBTMIAg4R"))
local _vft = _vfr and _vfr:FindFirstChild(_dzgaf("KgMfBxwOGiUGEAcA"))
local _vfx = _vfr and _vfr:FindFirstChild(_dzgaf("JQAbDjkYDw=="))
local _vfy = _vfr and _vfr:FindFirstChild(_dzgaf("LwgFHzkYDw=="))
if _vft then
_vft.Visible = _vfn
if _vfn then
local _vfv = _vft:FindFirstChild(_dzgaf("KgMfBxwOGioZFg=="))
local _vfw = _vft:FindFirstChild(_dzgaf("KgMfBxwOGi8WHQ=="))
if _vfw then
if _vfw.Text ~= _vfl then _vfw.Text = _vfl end
if _vfw.TextColor3 ~= BB_Config.AbilityESPColor then _vfw.TextColor3 = BB_Config.AbilityESPColor end
end
if _vfv then
if _vfm and _vfm ~= "" then
if _vfv.Image ~= _vfm then _vfv.Image = _vfm end
if _vfv.Size ~= UDim2.new(0,(40 - 18),0,(38 - 16)) then _vfv.Size = UDim2.new(0,(30 - 8),0,(33 - 11)) end
if not _vfv.Visible then _vfv.Visible = true end
else
if _vfv.Visible then _vfv.Visible = false end
end
end
end
end
if _vfx then
_vfx.Visible = _vfo
if _vfo then
if _vfx.Text ~= _vff.DisplayName then _vfx.Text = _vff.DisplayName end
if _vfx.TextColor3 ~= BB_Config.PlayerESPColor then _vfx.TextColor3 = BB_Config.PlayerESPColor end
end
end
if _vfy then
_vfy.Visible = _vfp
if _vfp then
local _vfz = _vfe and math.floor((_vfe.Position - _vfh.Position).Magnitude) or 0
local _vg0 = _vfz .. _dzgaf("Bg==")
if _vfy.Text ~= _vg0 then _vfy.Text = _vg0 end
if _vfy.TextColor3 ~= BB_Config.PlayerESPColor then _vfy.TextColor3 = BB_Config.PlayerESPColor end
end
end
else
if BB_CombinedBillboards[_vff] then
pcall(function() BB_CombinedBillboards[_vff]:Destroy() end)
BB_CombinedBillboards[_vff] = nil
end
end
end
end
end
BB_Players.PlayerAdded:Connect(function(_vg1)
_vg1.CharacterAdded:Connect(function()
if BB_CombinedBillboards[_vg1] then pcall(function() BB_CombinedBillboards[_vg1]:Destroy() end) BB_CombinedBillboards[_vg1] = nil end
end)
end)
for _, plr in ipairs(BB_Players:GetPlayers()) do
plr.CharacterAdded:Connect(function()
if BB_CombinedBillboards[plr] then pcall(function() BB_CombinedBillboards[plr]:Destroy() end) BB_CombinedBillboards[plr] = nil end
end)
end
local BB_LastESPUpdate = 0
BB_RunService.Heartbeat:Connect(function()
local _vg2 = os.clock()
if _vg2 - BB_LastESPUpdate >= 0.1 then
BB_LastESPUpdate = _vg2
pcall(function()
if BB_Config.PlayerESP or BB_Config.AbilityESP then
BB_RenderCombinedESP()
else
if next(BB_CombinedBillboards) then
for _vg6, _vg7 in pairs(BB_CombinedBillboards) do
if _vg7 and _vg7.Parent then _vg7:Destroy() end
end
BB_CombinedBillboards = setmetatable({}, {__mode = _dzgaf("AA==")})
end
for _, _vg6 in ipairs(BB_Players:GetPlayers()) do
if _vg6 ~= BB_LocalPlayer then
local _vg8 = _vg6.Character and _vg6.Character:FindFirstChild(_dzgaf("KSMpOxkbGgYGOSY="))
if _vg8 then _vg8:Destroy() end
end
end
end
end)
end
end)

local BB_DefaultWS = (68 - 32)
local BB_DefaultJP = (99 - 49)
local BB_FlyBV, BB_FlyBG, BB_FlyConn
local function BB_GetHRP() local _vg9 = BB_LocalPlayer.Character return _vg9 and _vg9:FindFirstChild(_dzgaf("IxQbChsVCgcmHgUROwAEHw==")) end
local function BB_GetHum() local _vga = BB_LocalPlayer.Character return _vga and _vga:FindFirstChildOfClass(_dzgaf("IxQbChsVCgc=")) end
local function BB_ToggleFly(_vgb)
BB_Config.Fly = _vgb
local _vgc, _vgd = BB_GetHRP(), BB_GetHum()
if _vgb then
if not _vgc or not _vgd then return end
_vgd.PlatformStand = true
BB_FlyBV = Instance.new(_dzgaf("KQ4SEiMfDwwXGB4c"))
BB_FlyBV.MaxForce = Vector3.new(1e5,1e5,1e5) BB_FlyBV.Parent = _vgc
BB_FlyBG = Instance.new(_dzgaf("KQ4SEjIDEQw="))
BB_FlyBG.MaxTorque = Vector3.new(1e5,1e5,1e5) BB_FlyBG.P = 1e4 BB_FlyBG.Parent = _vgc
BB_FlyConn = BB_RunService.Heartbeat:Connect(function()
if not BB_Config.Fly or not BB_FlyBV or not BB_FlyBV.Parent then return end
local _vgi = Vector3.zero
local _vgj = BB_Workspace.CurrentCamera
if BB_UserInputService:IsKeyDown(Enum.KeyCode.W) then _vgi = _vgi + _vgj.CFrame.LookVector end
if BB_UserInputService:IsKeyDown(Enum.KeyCode.S) then _vgi = _vgi - _vgj.CFrame.LookVector end
if BB_UserInputService:IsKeyDown(Enum.KeyCode.A) then _vgi = _vgi - _vgj.CFrame.RightVector end
if BB_UserInputService:IsKeyDown(Enum.KeyCode.D) then _vgi = _vgi + _vgj.CFrame.RightVector end
if BB_UserInputService:IsKeyDown(Enum.KeyCode.Space) then _vgi = _vgi + Vector3.yAxis end
if BB_UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then _vgi = _vgi - Vector3.yAxis end
BB_FlyBV.Velocity = _vgi.Magnitude > 0 and _vgi.Unit * BB_Config.FlySpeed or Vector3.zero
BB_FlyBG.CFrame = _vgj.CFrame
end)
else
if BB_FlyConn then BB_FlyConn:Disconnect() BB_FlyConn = nil end
if _vgc then
local _vgg = _vgc:FindFirstChild(_dzgaf("KQ4SEiMfDwwXGB4c")) if _vgg then _vgg:Destroy() end
local _vgh = _vgc:FindFirstChild(_dzgaf("KQ4SEjIDEQw=")) if _vgh then _vgh:Destroy() end
end
if _vgd then _vgd.PlatformStand = false end
end
end
BB_RunService.Heartbeat:Connect(function()
local _vgk = BB_GetHum() if not _vgk then return end
if BB_Config.MovementMods then
_vgk.WalkSpeed = BB_Config.WalkSpeed
_vgk.JumpPower = BB_Config.JumpPower
_vgk.UseJumpPower = true
else
_vgk.WalkSpeed = BB_DefaultWS
_vgk.JumpPower = BB_DefaultJP
end
end)
local BB_LastVisualUpdate = 0
BB_RunService.Heartbeat:Connect(function()
local _vgl = tick()
if _vgl - BB_LastVisualUpdate >= 0.5 then
BB_LastVisualUpdate = _vgl
local _vgm = BB_LocalPlayer.Character if not _vgm then return end
local _vgn = _vgm:FindFirstChild(_dzgaf("IwQXDw=="))
if _vgn then
local face = _vgn:FindFirstChild(_dzgaf("DQAVDg=="))
local _vgo = _vgn:FindFirstChild(_dzgaf("KSMpIxAbBw8RAhkoDhIe"))
if BB_Config.Headless then
if _vgn.Transparency ~= 1 then _vgn.Transparency = 1 end
if face then face:Destroy() end
if not _vgo then
_vgo = Instance.new(_dzgaf("OBETCBwbDy4RAgI="))
_vgo.Name = _dzgaf("KSMpIxAbBw8RAhkoDhIe") _vgo.MeshType = Enum.MeshType.FileMesh
_vgo.MeshId = _dzgaf("GQMOCgYJBhcdFVBKRFBGUkBNU1s=")
_vgo.Scale = Vector3.new(0.001, 0.001, 0.001)
_vgo.Parent = _vgn
end
else
if _vgn.Transparency ~= 0 then _vgn.Transparency = 0 end
if _vgo then _vgo:Destroy() end
end
end
local _vgp = _vgm:FindFirstChild(_dzgaf("OQgRAwFaLwYT")) or _vgm:FindFirstChild(_dzgaf("OQgRAwEvExMRAyYADA=="))
if _vgp then
local _vgo = _vgp:FindFirstChild(_dzgaf("KSMpIBoIAQ8bCScAGAk="))
if BB_Config.Korblox then
if _vgp.Color ~= Color3.fromRGB((121 - 57),(108 - 44),(99 - 35)) then _vgp.Color = Color3.fromRGB((75 - 11),(65 - 1),(89 - 25)) end
if not _vgo then
_vgo = Instance.new(_dzgaf("OBETCBwbDy4RAgI="))
_vgo.Name = _dzgaf("KSMpIBoIAQ8bCScAGAk=") _vgo.MeshType = Enum.MeshType.FileMesh
_vgo.MeshId = _dzgaf("GQMOCgYJBhcdFVBKRFBGWk1PUlVNRw==")
_vgo.Scale = Vector3.new(1.05, 1.05, 1.05)
_vgo.Parent = _vgp
end
else
if _vgp.Color ~= Color3.fromRGB((398 - 143),(443 - 188),0) then _vgp.Color = Color3.fromRGB((301 - 46),(372 - 117),0) end
if _vgo then _vgo:Destroy() end
end
end
end
end)



local gui, internal = RealUI:Window(_dzgaf("MSk5Kjs="), _dzgaf("KQ0XDxAYAg8Y"))
BB_NotifyHandlers.fn = function(_vgq, color) gui.Notify(_vgq, color) end
local mainTab = gui:AddTab(_dzgaf("JgAfBQ=="))
local curveTab = gui:AddTab(_dzgaf("KBQEHRA="))
local visualTab = gui:AddTab(_dzgaf("PQgFHhQW"))
local playerTab = gui:AddTab(_dzgaf("Ow0XEhAI"))
local serverTab = gui:AddTab(_dzgaf("OAQEHRAI"))

gui:AddSection(mainTab.page, _dzgaf("KC47KTQu"), _dzgaf("KhQCBFUKAhEGCEpDSwADHxpaEBMVHA=="))
gui:AddToggle(mainTab.page, _dzgaf("KhQCBFUqAhEGCA=="), true, function(_vgr)
BB_System.__properties.__autoparry_enabled = _vgr
BB_System.__properties.__play_animation = _vgr
if _vgr then BB_AutoParry.start() else BB_AutoParry.stop() end
end)
gui:AddDropdown(mainTab.page, _dzgaf("OwAEGQxaLgwQFA=="), {_dzgaf("OQQbBAEf"), _dzgaf("IAQPGwcfEBA=")}, _dzgaf("OQQbBAEf"), function(_vgs)
getgenv().AutoParryMode = _vgs
end)
gui:AddSlider(mainTab.page, _dzgaf("KgIVHgcbABo="), 1, (128 - 28), (100 - 50), function(_vgt)
BB_System.__properties.__accuracy = _vgt
BB_UpdateDivisor()
end, 1)
gui:AddToggle(mainTab.page, _dzgaf("OQAYDxoXQyIXEh8XCgIP"), false, function(_vgu)
BB_System.__properties.__randomized_accuracy_enabled = _vgu
if _vgu then BB_UpdateRandomizedAccuracy() end
end)
gui:AddToggle(mainTab.page, _dzgaf("KhQCBFUpEwIZ"), true, function(_vgv)
if _vgv then BB_AutoSpam.start() else BB_AutoSpam.stop() end
end)

gui:AddSection(mainTab.page, _dzgaf("JiA4PjQ2QzAkMCc="), _dzgaf("OBEXBlUKAhEGCEoICg8DChkfQwAbH0oNBBUdDgw="))
gui:AddToggle(mainTab.page, _dzgaf("JgAYHhQWQzAEEAc="), false, function(_vgw)
BB_Config.ManualSpam = _vgw
if not _vgw then BB_ManualSpamReset() end
end)
gui:AddDropdown(mainTab.page, _dzgaf("JgAYHhQWQzAEEAdFJg4SDg=="), {_dzgaf("Iw4aDw=="), _dzgaf("Pw4RDBkf")}, _dzgaf("Iw4aDw=="), function(_vgx)
BB_Config.ManualSpamMode = _vgx
BB_ManualSpamReset()
end)
gui:AddSlider(mainTab.page, _dzgaf("JgAYHhQWQzAEEAdFLwQaCgw="), 1, (22 - 2), (8 - 3), function(_vgy)
BB_Config.ManualSpamDelay = _vgy / (197 - 97)
end, 1)
gui:AddKeybind(mainTab.page, _dzgaf("JgAYHhQWQzAEEAdFIAQP"), Enum.KeyCode.G, Enum.UserInputType.Keyboard, function(_vgz, _vh0)
BB_Config.ManualSpamKeyCode = _vgz
BB_Config.ManualSpamKeyType = _vh0
end)

gui:AddSection(curveTab.page, _dzgaf("OyAkOSxaIDYmJy8="), _dzgaf("KBQEHRBaEAYaBUoRBAYTHx0fEUMDGB4NSxUeDlUKAhEGCEoXDgwZHxA="))
gui:AddDropdown(curveTab.page, _dzgaf("KBQEHRBaNxoEFA=="), BB_CurveNames, _dzgaf("KAAbDgcb"), function(_vh1)
BB_SelectedCurve = _vh1
end)
gui:AddToggle(curveTab.page, _dzgaf("OQAYDxoXQyABAxwA"), false, function(_vh2)
if _vh2 then
if not BB_System.__properties.__connections.__random_curve then
BB_System.__properties.__connections.__random_curve = BB_RunService.PreSimulation:Connect(function()
BB_SelectedCurve = BB_CurveNames[math.random(1, #BB_CurveNames)]
end)
end
elseif BB_System.__properties.__connections.__random_curve then
BB_System.__properties.__connections.__random_curve:Disconnect()
BB_System.__properties.__connections.__random_curve = nil
BB_SelectedCurve = _dzgaf("KAAbDgcb")
end
end)
gui:AddToggle(curveTab.page, _dzgaf("JwQRAgFaMQIaFQUISyIDGQMf"), false, function(_vh3)
if _vh3 then
if not BB_System.__properties.__connections.__legit_curve then
BB_System.__properties.__connections.__legit_curve = BB_RunService.PreSimulation:Connect(function()
BB_SelectedCurve = BB_LegitCurveNames[math.random(1, #BB_LegitCurveNames)]
end)
end
elseif BB_System.__properties.__connections.__legit_curve then
BB_System.__properties.__connections.__legit_curve:Disconnect()
BB_System.__properties.__connections.__legit_curve = nil
BB_SelectedCurve = _dzgaf("KAAbDgcb")
end
end)
gui:AddSection(curveTab.page, _dzgaf("LyQiLjYuKiw6Ig=="), _dzgaf("OAofG1UKAhEGCEoSAwQYSxQYCg8dBRNFAhJWChYOChUR"))
gui:AddToggle(curveTab.page, _dzgaf("Ig8QAhsTFxpUNQ8RDgICAhoU"), false, function(_vh4) BB_System.__config.__detections.__infinity = _vh4 end)
gui:AddToggle(curveTab.page, _dzgaf("LwQXHx1aMA8VAgJFLwQCDhYOCgwa"), false, function(_vh5) BB_System.__config.__detections.__deathslash = _vh5 end)
gui:AddToggle(curveTab.page, _dzgaf("PwgbDlUyDA8RUS4AHwQVHxwVDQ=="), false, function(_vh6) BB_System.__config.__detections.__timehole = _vh6 end)
gui:AddToggle(curveTab.page, _dzgaf("OA0XGB0fEEM7F0ojHhMPSzEfFwYXBQMKBQ=="), false, function(_vh7) BB_System.__config.__detections.__slashesoffury = _vh7 end)

gui:AddSection(visualTab.page, _dzgaf("Pi86JDYxQyI4PQ=="), _dzgaf("JBYYSxAMBhENURkSBBMSS1NaBhsEHQUWAg4YSwYRCg0="))
gui:AddToggle(visualTab.page, _dzgaf("Pg8aBBYRQyIYHUomBBIbDgETABA="), false, function(_vh8)
BB_UnlockAllCosmetics(_vh8)
end)
gui:AddSection(visualTab.page, _dzgaf("Oy03MjAoQyYnIQ=="), _dzgaf("IwgRAxkTBAsAUQsLD0EfBRMVQwwaUQURAwQESwUWAhoRAxk="))
gui:AddToggle(visualTab.page, _dzgaf("Ow0XEhAIQyYnIQ=="), false, function(_vh9) BB_Config.PlayerESP = _vh9 end)
gui:AddToggle(visualTab.page, _dzgaf("OAkZHFU0Ag4RAg=="), true, function(_vha) BB_Config.PlayerESPNames = _vha end)
gui:AddToggle(visualTab.page, _dzgaf("OAkZHFU+ChAAEAQGDg=="), true, function(_vhb) BB_Config.PlayerESPDistance = _vhb end)
gui:AddColorPicker(visualTab.page, _dzgaf("Ow0XEhAIQyYnIUomBA0ZGQ=="), Color3.fromRGB((227 - 11),(270 - 110),(339 - 84)), function(_vhc)
BB_Config.PlayerESPColor = _vhc
end)
gui:AddSection(visualTab.page, _dzgaf("KiM/JzwuOkMxIjo="), _dzgaf("OAkZHFUfEhYdARoAD0EXCRwWChcNUQULSw4CAxAIQxMYEBMAGRI="))
gui:AddToggle(visualTab.page, _dzgaf("KgMfBxwOGkMxIjo="), false, function(_vhd) BB_Config.AbilityESP = _vhd end)
gui:AddColorPicker(visualTab.page, _dzgaf("KgMfBxwOGkMxIjpFKA4aBAc="), Color3.fromRGB(0,(433 - 178),(293 - 93)), function(_vhe)
BB_Config.AbilityESPColor = _vhe
end)
gui:AddSection(visualTab.page, _dzgaf("Oy03MjAoQzU9Ij8kJw=="), _dzgaf("Jw4VChlaAAwHHA8RAgJWHwIfAggH"))
gui:AddToggle(visualTab.page, _dzgaf("IwQXDxkfEBA="), false, function(_vhf) BB_Config.Headless = _vhf end)
gui:AddToggle(visualTab.page, _dzgaf("IA4ECRkVGw=="), false, function(_vhg) BB_Config.Korblox = _vhg end)

gui:AddSection(playerTab.page, _dzgaf("Ji4gLjg/LTc="), _dzgaf("PAAaAFUJEwYRFUZFARQbG1laBQ8N"))
gui:AddToggle(playerTab.page, _dzgaf("Jg4ADhgfDRdUPAUBAgcfDgcJ"), false, function(_vhh)
BB_Config.MovementMods = _vhh
if not _vhh then
local _vhi = BB_GetHum()
if _vhi then _vhi.WalkSpeed = BB_DefaultWS _vhi.JumpPower = BB_DefaultJP end
end
end)
gui:AddSlider(playerTab.page, _dzgaf("PAAaAFUpEwYRFQ=="), (22 - 6), (159 - 39), (52 - 16), function(_vhj) BB_Config.WalkSpeed = _vhj end, 1)
gui:AddSlider(playerTab.page, _dzgaf("IRQbG1UqDBQRAw=="), (72 - 22), (268 - 68), (81 - 31), function(_vhk) BB_Config.JumpPower = _vhk end, 1)
gui:AddToggle(playerTab.page, _dzgaf("LQ0P"), false, function(_vhl) BB_ToggleFly(_vhl) end)
gui:AddSlider(playerTab.page, _dzgaf("LQ0PSyYKBgYQ"), (34 - 14), (598 - 298), (98 - 38), function(_vhm) BB_Config.FlySpeed = _vhm end, (7 - 2))

gui:AddSection(serverTab.page, _dzgaf("OCQkPTAoQyI3JSMqJTI="), _dzgaf("PhUfBxwOCgYH"))
gui:AddButton(serverTab.page, _dzgaf("OSQ8JDw0QzAxIzwgOQ=="), function()
pcall(function() BB_TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, BB_LocalPlayer) end)
end)
gui:AddButton(serverTab.page, _dzgaf("OCQkPTAoQys7IQ=="), function()
local _vhn, _vho = pcall(function()
return BB_HttpService:JSONDecode(game:HttpGet(_dzgaf("AxUCGwZATEwTEAcAGE8EBBcWDBtaEgUIRBdHRBIbDgYHXg==") .. game.PlaceId .. _dzgaf("RBITGQMfERBbIR8HBwgVVAYVERc7Aw4AGVwyDgYZRQ8dHAMRVlBGWw==")))
end)
if not _vhn or not _vho or not _vho.data then
BB_Notify(_dzgaf("JQ5WGBAIFQYGAkoDBBQYD1s="), Theme.Red)
return
end
for _, _vhp in ipairs(_vho.data) do
if _vhp.playing < _vhp.maxPlayers and _vhp.id ~= game.JobId then
BB_TeleportService:TeleportToPlaceInstance(game.PlaceId, _vhp.id, BB_LocalPlayer)
return
end
end
BB_Notify(_dzgaf("JQ5WGBAIFQYGAkoDBBQYD1s="), Theme.Red)
end)



BB_System.__properties.__autoparry_enabled = true
BB_System.__properties.__play_animation = true
BB_AutoParry.start()
BB_AutoSpam.start()
BB_Notify(_dzgaf("Jw4XDxAe"), Theme.Green)



local frameCount, fps, lastFpsUpdate = 0, (108 - 48), os.clock()
local fpsConnection = RunService.RenderStepped:Connect(function()
frameCount += 1
local _vhq = os.clock()
if _vhq - lastFpsUpdate >= 0.25 then
fps = math.floor(frameCount / (_vhq - lastFpsUpdate) + 0.5)
frameCount = 0
lastFpsUpdate = _vhq
end
end)
local alive = true
task.spawn(function()
while alive and internal.Screen.Parent do
local _vhr = _dzgaf("W1FYWw==")
pcall(function()
_vhr = string.format(_dzgaf("Tk9HDQ=="), Stats.Network.ServerStatsItem[_dzgaf("LwACClUqCg0T")]:GetValue())
end)
internal.Performance.Text = string.format(_dzgaf("LTElUVVfU1EQUUoZS0E7OE9aRhA="), fps, _vhr)
local t = os.date(_dzgaf("QRU="))
internal.Clock.Text = string.format(_dzgaf("TlFED09fU1EQS09VWQU="), t.hour, t.min, t.sec)
task.wait(0.25)
end
end)
local keyConnection = UserInputService.InputBegan:Connect(function(_vhs, _vht)
if not _vht and _vhs.KeyCode == Enum.KeyCode.RightControl and internal.Screen.Parent then
internal.Window.Visible = not internal.Window.Visible
end
end)
internal.Screen.Destroying:Connect(function()
alive = false
pcall(function()
fpsConnection:Disconnect()
keyConnection:Disconnect()
internal.DragConnection:Disconnect()
end)
end)
return {loaded = true, name = _dzgaf("MSk5KjtaKzY2")}
