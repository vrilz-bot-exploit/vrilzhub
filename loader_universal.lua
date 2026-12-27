-- VRILZHUB: badge loader pindah (ID / EN)
local INVITE = "https://discord.gg/v6VyrnEdkH"

-- ikon Discord yang sama dengan key system
local LOGO_ID = "rbxassetid://83278450537116"
local LOGO_URL = "https://raw.githubusercontent.com/Cobruhehe/expert-octo-doodle/main/Icons/qlementine-icons--discord-16.png"

local TEXT = {
    id = {
        head = "LOADER PINDAH",
        body = "Loader lama sudah tidak bisa dipakai.\nMasuk Discord untuk dapat loader baru.",
        button = "MASUK DISCORD",
        copied = "LINK DISALIN!",
    },
    en = {
        head = "LOADER MOVED",
        body = "The old loader no longer works.\nJoin Discord to get the new loader.",
        button = "JOIN DISCORD",
        copied = "LINK COPIED!",
    },
}

local Players = game:GetService("Players")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local player = Players.LocalPlayer

local host
local ok, hui = pcall(function() return gethui and gethui() end)
if ok and hui then
    host = hui
else
    local okC, cg = pcall(function() return game:GetService("CoreGui") end)
    host = okC and cg or player:WaitForChild("PlayerGui")
end

local old = host:FindFirstChild("VRILZHUB_Moved")
if old then old:Destroy() end

local WHITE   = Color3.fromRGB(255, 255, 255)
local PINK    = Color3.fromRGB(255, 179, 186)
local RED     = Color3.fromRGB(255, 42, 61)
local BG      = Color3.fromRGB(18, 7, 10)
local BG2     = Color3.fromRGB(38, 13, 20)
local MUTED   = Color3.fromRGB(184, 156, 160)
local BLURPLE = Color3.fromRGB(88, 101, 242)
local HOVER   = Color3.fromRGB(114, 137, 218)

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function round(obj, r)
    make("UICorner", { CornerRadius = UDim.new(0, r) }, obj)
end

local gui = make("ScreenGui", {
    Name = "VRILZHUB_Moved",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 2147483647,
}, nil)
local okP = pcall(function() gui.Parent = host end)
if not okP then gui.Parent = player:WaitForChild("PlayerGui") end

-- ===== UKURAN: HP dan PC dibedakan =====
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
local mobile = UIS.TouchEnabled and math.min(vp.X, vp.Y) < 600
local SCALE = mobile and 0.7 or 0.85

-- HP: atas tengah (tidak menutupi tombol lompat), PC: kanan bawah
local anchor = mobile and Vector2.new(0.5, 0) or Vector2.new(1, 1)
local shown = mobile and UDim2.new(0.5, 0, 0, 8) or UDim2.new(1, -14, 1, -14)
local hidden = mobile and UDim2.new(0.5, 0, 0, -180) or UDim2.new(1, 320, 1, -14)

-- ===== KARTU =====
local card = make("Frame", {
    AnchorPoint = anchor,
    Position = hidden,
    Size = UDim2.fromOffset(300, 164),
    BackgroundColor3 = WHITE,
    BorderSizePixel = 0,
}, gui)
local scale = make("UIScale", { Scale = SCALE * 0.8 }, card)
round(card, 16)
make("UIGradient", { Rotation = 90, Color = ColorSequence.new(BG2, BG) }, card)
local border = make("UIStroke", { Color = WHITE, Thickness = 1.6 }, card)
local borderGrad = make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, RED),
        ColorSequenceKeypoint.new(0.5, PINK),
        ColorSequenceKeypoint.new(1, RED),
    }),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.5, 0.8),
        NumberSequenceKeypoint.new(1, 0),
    }),
}, border)

-- percikan api naik di belakang teks
for i = 1, 10 do
    local size = math.random(2, 4)
    local x = math.random(5, 95) / 100
    local dot = make("Frame", {
        Position = UDim2.new(x, 0, 1, -8),
        Size = UDim2.fromOffset(size, size),
        BackgroundColor3 = i % 2 == 0 and RED or PINK,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
    }, card)
    round(dot, 4)
    TS:Create(dot, TweenInfo.new(math.random(20, 40) / 10, Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out, -1, false, i * 0.25),
        { Position = UDim2.new(x, math.random(-15, 15), 0, 10), BackgroundTransparency = 1 }):Play()
end

local function label(x, y, w, h, size, font, color, text)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        Font = font,
        TextSize = size,
        TextColor3 = color,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = text,
    }, card)
end

local function button(x, y, w, h, color, text)
    local b = make("TextButton", {
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        BackgroundColor3 = color,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = WHITE,
        Text = text,
    }, card)
    round(b, 7)
    return b
end

-- judul bergradasi
local brand = label(16, 10, 130, 24, 20, Enum.Font.GothamBlack, WHITE, "VRILZHUB")
local brandGrad = make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, WHITE),
        ColorSequenceKeypoint.new(0.45, PINK),
        ColorSequenceKeypoint.new(1, RED),
    }),
}, brand)
local head = label(16, 34, 180, 14, 10, Enum.Font.GothamBold, RED, "")

local btnID = button(188, 14, 30, 22, RED, "ID")
local btnEN = button(222, 14, 30, 22, BG2, "EN")
local close = button(262, 14, 24, 22, BG2, "X")

make("Frame", {
    Position = UDim2.fromOffset(16, 54),
    Size = UDim2.fromOffset(268, 1),
    BackgroundColor3 = RED,
    BackgroundTransparency = 0.7,
    BorderSizePixel = 0,
}, card)

local body = label(16, 62, 268, 38, 12, Enum.Font.GothamMedium, MUTED, "")

-- ===== TOMBOL DISCORD (ikon + teks di tengah) =====
local join = button(150, 129, 268, 42, BLURPLE, "")
join.AnchorPoint = Vector2.new(0.5, 0.5)
round(join, 10)

local row = make("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
}, join)
make("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 8),
}, row)

local logo = make("ImageLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.fromOffset(22, 22),
    ScaleType = Enum.ScaleType.Fit,
    Image = LOGO_ID,
    LayoutOrder = 1,
}, row)

local joinText = make("TextLabel", {
    BackgroundTransparency = 1,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 22),
    Font = Enum.Font.GothamBlack,
    TextSize = 14,
    TextColor3 = WHITE,
    Text = "",
    LayoutOrder = 2,
}, row)

-- kilau menyapu tombol
local shine = make("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = WHITE,
    BorderSizePixel = 0,
}, join)
round(shine, 10)
local shineGrad = make("UIGradient", {
    Rotation = 20,
    Offset = Vector2.new(-1, 0),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.4, 1),
        NumberSequenceKeypoint.new(0.5, 0.65),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, shine)
TS:Create(shineGrad, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 1),
    { Offset = Vector2.new(1, 0) }):Play()

local press = make("UIScale", {}, join)
join.MouseButton1Down:Connect(function()
    TS:Create(press, TweenInfo.new(0.08), { Scale = 0.95 }):Play()
end)
local function release()
    TS:Create(press, TweenInfo.new(0.2, Enum.EasingStyle.Back), { Scale = 1 }):Play()
end
join.MouseButton1Up:Connect(release)
join.MouseLeave:Connect(release)

-- ambil file ikon yang sama seperti key system (kalau executor mendukung)
if writefile and getcustomasset then
    task.spawn(function()
        local okL, err = pcall(function()
            writefile("vrilzhub_dc.png", game:HttpGet(LOGO_URL))
            logo.Image = getcustomasset("vrilzhub_dc.png")
        end)
        if not okL then warn("[VRILZHUB] logo gagal:", err) end
    end)
end

-- ===== LOGIKA =====
local lang = "id"
local function setLang(code)
    lang = code
    head.Text = TEXT[code].head
    body.Text = TEXT[code].body
    joinText.Text = TEXT[code].button
    btnID.BackgroundColor3 = code == "id" and RED or BG2
    btnEN.BackgroundColor3 = code == "en" and RED or BG2
end

local function fade(obj, color)
    TS:Create(obj, TweenInfo.new(0.15), { BackgroundColor3 = color }):Play()
end

join.MouseEnter:Connect(function() fade(join, HOVER) end)
join.MouseLeave:Connect(function() fade(join, BLURPLE) end)

local clicks = 0
join.Activated:Connect(function()
    clicks = clicks + 1
    local mine = clicks
    local copy = setclipboard or toclipboard
    local done = copy ~= nil and pcall(copy, INVITE)
    joinText.Text = done and TEXT[lang].copied or "discord.gg/v6VyrnEdkH"
    task.delay(2.5, function()
        if mine == clicks then joinText.Text = TEXT[lang].button end
    end)
end)

btnID.Activated:Connect(function() setLang("id") end)
btnEN.Activated:Connect(function() setLang("en") end)
local conn
conn = RS.Heartbeat:Connect(function()
    if not gui.Parent then
        conn:Disconnect()
        return
    end
    local t = os.clock()
    borderGrad.Rotation = (t * 90) % 360
    brandGrad.Offset = Vector2.new(math.sin(t * 1.6) * 0.35, 0)
end)

close.Activated:Connect(function()
    local info = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    TS:Create(scale, info, { Scale = SCALE * 0.8 }):Play()
    TS:Create(card, info, { Position = hidden }):Play()
    task.delay(0.4, function() gui:Destroy() end)
end)

setLang("id")

-- animasi masuk: geser + membesar
local enter = TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
TS:Create(card, enter, { Position = shown }):Play()
TS:Create(scale, enter, { Scale = SCALE }):Play()
