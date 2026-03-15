-- CENTRAL PERCS — PREMIUM (Full Merged Build)
-- Made by Perc (Percolization)
-- Discord: https://discord.gg/EaSnuqU3
-- IMPORTANT: Do NOT enable ALLOW_DEV_FEATURES in public games.

local ALLOW_DEV_FEATURES = false

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then return end

-- Utility
local function tween(inst, props, t, style, dir)
    return TweenService:Create(inst, TweenInfo.new(t or 0.25, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
end
local function clamp(v, a, b) if v < a then return a end if v > b then return b end return v end

-- Feature state table
local Features = {
    Aimbot = false,
    SilentAim = false,
    TriggerBot = false,
    InfiniteAmmo = false,
    NoRecoil = false,
    RapidFire = false,
    Wallbang = false,
    ESPEnabled = false,
    BoxESP = false,
    NameESP = false,
    HealthESP = false,
    Tracers = false,
    Chams = false,
    FullBright = false,
    XRay = false,
    SpeedHack = false,
    InfiniteJump = false,
    FlyEnabled = false,
    NoClip = false,
    GodMode = false,
    AntiAFK = false,
    SpinBot = false,
    Rainbow = false,
    AutoClicker = false,
    AntiCheatBypass = false,
}

-- Root GUI
local gui = Instance.new("ScreenGui")
gui.Name = "CentralPercsPremium"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Optional blur
local blur = Instance.new("BlurEffect")
blur.Size = 12
blur.Enabled = false
blur.Parent = Lighting

-- Intro animation
local intro = Instance.new("Frame")
intro.Name = "Intro"
intro.Size = UDim2.new(1, 0, 1, 0)
intro.BackgroundColor3 = Color3.fromRGB(6, 6, 12)
intro.BorderSizePixel = 0
intro.Parent = gui

local introLabel = Instance.new("TextLabel")
introLabel.Size = UDim2.new(1, 0, 0, 120)
introLabel.Position = UDim2.new(0, 0, 0.42, 0)
introLabel.BackgroundTransparency = 1
introLabel.Font = Enum.Font.GothamBlack
introLabel.TextScaled = true
introLabel.Text = "CENTRAL PERCS"
introLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
introLabel.Parent = intro

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, 0, 0, 30)
sub.Position = UDim2.new(0, 0, 0.55, 0)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.Gotham
sub.TextScaled = true
sub.Text = "Initializing UI..."
sub.TextColor3 = Color3.fromRGB(180, 180, 255)
sub.Parent = intro

local introConn = RunService.RenderStepped:Connect(function()
    introLabel.TextColor3 = Color3.fromHSV((tick() % 5) / 5, 0.9, 1)
end)
task.delay(1.4, function()
    tween(intro, {BackgroundTransparency = 1}, 0.9):Play()
    task.wait(0.95)
    introConn:Disconnect()
    intro:Destroy()
end)

-- Main window
local Main = Instance.new("Frame")
Main.Name = "MainWindow"
Main.Size = UDim2.new(0, 820, 0, 720)
Main.Position = UDim2.new(0.5, -410, 0.5, -360)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
Main.BackgroundTransparency = 0.1
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Draggable = true
Main.Parent = gui

local stroke = Instance.new("UIStroke")
stroke.Thickness = 2.4
stroke.Color = Color3.fromRGB(0, 210, 255)
stroke.Parent = Main

-- Nav panel
local Nav = Instance.new("Frame")
Nav.Size = UDim2.new(0, 200, 1, -50)
Nav.Position = UDim2.new(0, 10, 0, 40)
Nav.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
Nav.BorderSizePixel = 0
Nav.Parent = Main

-- Content area
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -230, 1, -56)
Content.Position = UDim2.new(0, 218, 0, 44)
Content.BackgroundTransparency = 1
Content.ClipsDescendants = true
Content.Parent = Main

-- Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -24, 0, 30)
titleLabel.Position = UDim2.new(0, 12, 0, 6)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 21
titleLabel.Text = "CENTRAL PERCS  •  Premium"
titleLabel.TextColor3 = Color3.fromRGB(0, 240, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = Main

local subtitleLabel = Instance.new("TextLabel")
subtitleLabel.Size = UDim2.new(1, -24, 0, 18)
subtitleLabel.Position = UDim2.new(0, 12, 0, 32)
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.Font = Enum.Font.Gotham
subtitleLabel.TextSize = 13
subtitleLabel.Text = "Made by Perc — Percolization  |  RightControl = Toggle UI"
subtitleLabel.TextColor3 = Color3.fromRGB(160, 190, 255)
subtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
subtitleLabel.Parent = Main

-- Notification function
local function Notify(msg)
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 340, 0, 52)
    notif.Position = UDim2.new(1, -360, 0, 20)
    notif.BackgroundColor3 = Color3.fromRGB(12, 12, 20)
    notif.BorderSizePixel = 0
    notif.ZIndex = 10
    notif.Parent = gui

    local nstroke = Instance.new("UIStroke")
    nstroke.Color = Color3.fromRGB(0, 200, 255)
    nstroke.Thickness = 1.5
    nstroke.Parent = notif

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, -12, 1, -8)
    txt.Position = UDim2.new(0, 6, 0, 4)
    txt.BackgroundTransparency = 1
    txt.Font = Enum.Font.GothamBold
    txt.TextScaled = true
    txt.Text = msg
    txt.TextColor3 = Color3.fromRGB(180, 255, 255)
    txt.ZIndex = 11
    txt.Parent = notif

    tween(notif, {Position = UDim2.new(1, -360, 0, 40)}, 0.28):Play()
    task.delay(2.8, function()
        tween(notif, {Position = UDim2.new(1, -360, 0, 8)}, 0.28):Play()
        task.wait(0.35)
        notif:Destroy()
    end)
end

-- Pages setup
local pageNames = {"Player", "Combat", "Visuals", "Teleports", "Radar", "AutoFarm", "Misc", "Diagnostics", "Settings", "Credits"}
local pageFrames = {}
local navButtons = {}

local function makeNavButton(name, yPos)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 40)
    b.Position = UDim2.new(0, 10, 0, yPos)
    b.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    b.BorderSizePixel = 0
    b.Font = Enum.Font.GothamBold
    b.TextColor3 = Color3.fromRGB(200, 240, 255)
    b.TextSize = 14
    b.Text = "  " .. name
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Parent = Nav

    local gs = Instance.new("UIStroke")
    gs.Color = Color3.fromRGB(0, 180, 255)
    gs.Thickness = 1.4
    gs.Parent = b

    b.MouseEnter:Connect(function()
        tween(gs, {Color = Color3.fromHSV((tick() % 5) / 5, 1, 1)}, 0.15):Play()
        tween(b, {BackgroundColor3 = Color3.fromRGB(28, 28, 44)}, 0.15):Play()
    end)
    b.MouseLeave:Connect(function()
        tween(gs, {Color = Color3.fromRGB(0, 180, 255)}, 0.15):Play()
        tween(b, {BackgroundColor3 = Color3.fromRGB(20, 20, 30)}, 0.15):Play()
    end)
    return b
end

for i, name in ipairs(pageNames) do
    local nb = makeNavButton(name, 10 + (i - 1) * 48)
    navButtons[name] = nb

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 5
    page.CanvasSize = UDim2.new(0, 0, 0, 1200)
    page.Visible = false
    page.Parent = Content
    pageFrames[name] = page

    nb.MouseButton1Click:Connect(function()
        for _, v in pairs(pageFrames) do v.Visible = false end
        for _, btn in pairs(navButtons) do
            btn.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
        end
        page.Visible = true
        nb.BackgroundColor3 = Color3.fromRGB(10, 80, 160)
    end)
end

pageFrames["Player"].Visible = true
navButtons["Player"].BackgroundColor3 = Color3.fromRGB(10, 80, 160)

-- Helper: section header
local function makeSectionHeader(parent, text, yPos)
    local hdr = Instance.new("TextLabel")
    hdr.Size = UDim2.new(1, -20, 0, 22)
    hdr.Position = UDim2.new(0, 10, 0, yPos)
    hdr.BackgroundColor3 = Color3.fromRGB(0, 140, 210)
    hdr.BackgroundTransparency = 0.6
    hdr.BorderSizePixel = 0
    hdr.Font = Enum.Font.GothamBlack
    hdr.TextSize = 13
    hdr.Text = "  " .. string.upper(text)
    hdr.TextColor3 = Color3.fromRGB(220, 255, 255)
    hdr.TextXAlignment = Enum.TextXAlignment.Left
    hdr.Parent = parent
    return hdr
end

-- Helper: toggle row
local function makeToggle(parent, labelText, yPos, defaultOn, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -20, 0, 34)
    row.Position = UDim2.new(0, 10, 0, yPos)
    row.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    row.BorderSizePixel = 0
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -72, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 13
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(200, 230, 255)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 54, 0, 24)
    btn.Position = UDim2.new(1, -62, 0.5, -12)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BackgroundColor3 = defaultOn and Color3.fromRGB(0, 160, 255) or Color3.fromRGB(40, 40, 54)
    btn.TextColor3 = Color3.fromRGB(230, 240, 255)
    btn.Text = defaultOn and "ON" or "OFF"
    btn.BorderSizePixel = 0
    btn.Parent = row

    local on = defaultOn or false
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.Text = on and "ON" or "OFF"
        tween(btn, {BackgroundColor3 = on and Color3.fromRGB(0, 160, 255) or Color3.fromRGB(40, 40, 54)}, 0.15):Play()
        if callback then callback(on) end
    end)

    return {frame = row, getState = function() return on end}
end

-- Helper: slider row
local function makeSlider(parent, labelText, min, max, default, yPos, callback)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, -20, 0, 52)
    wrap.Position = UDim2.new(0, 10, 0, yPos)
    wrap.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    wrap.BorderSizePixel = 0
    wrap.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, 20)
    lbl.Position = UDim2.new(0, 8, 0, 4)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 13
    lbl.Text = labelText .. " : " .. tostring(default)
    lbl.TextColor3 = Color3.fromRGB(200, 230, 255)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = wrap

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -16, 0, 8)
    bar.Position = UDim2.new(0, 8, 0, 30)
    bar.BackgroundColor3 = Color3.fromRGB(30, 30, 44)
    bar.BorderSizePixel = 0
    bar.Parent = wrap

    local fill = Instance.new("Frame")
    local pct = (default - min) / (max - min)
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    fill.BorderSizePixel = 0
    fill.Parent = bar

    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 14, 0, 14)
    thumb.AnchorPoint = Vector2.new(0.5, 0.5)
    thumb.Position = UDim2.new(pct, 0, 0.5, 0)
    thumb.BackgroundColor3 = Color3.fromRGB(230, 240, 255)
    thumb.BorderSizePixel = 0
    thumb.Parent = bar

    local currentVal = default
    local dragging = false

    local function setFromX(x)
        local pos = (x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X
        pos = clamp(pos, 0, 1)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        thumb.Position = UDim2.new(pos, 0, 0.5, 0)
        local val = math.floor(min + (max - min) * pos)
        lbl.Text = labelText .. " : " .. val
        currentVal = val
        if callback then callback(val) end
        return val
    end

    bar.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            setFromX(inp.Position.X)
            dragging = true
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
            setFromX(inp.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)

    return {
        frame = wrap,
        getValue = function() return currentVal end,
        setValue = function(v)
            v = clamp(v, min, max)
            local pos = (v - min) / (max - min)
            fill.Size = UDim2.new(pos, 0, 1, 0)
            thumb.Position = UDim2.new(pos, 0, 0.5, 0)
            lbl.Text = labelText .. " : " .. math.floor(v)
            currentVal = v
        end
    }
end

-- ============================================================
-- PAGE: PLAYER
-- ============================================================
do
    local page = pageFrames["Player"]
    local y = 8

    makeSectionHeader(page, "Movement", y) y = y + 28

    -- Track slider value separately so toggle can always read it
    Features.WalkSpeedValue = 16

    local walkSlider = makeSlider(page, "WalkSpeed", 16, 300, 16, y, function(v)
        Features.WalkSpeedValue = v
        if Features.SpeedHack then
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = v end
        end
    end) y = y + 58

    local jumpSlider = makeSlider(page, "JumpPower", 30, 300, 50, y, function(v)
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = v end
    end) y = y + 58

    makeToggle(page, "Speed Hack", y, false, function(v)
        Features.SpeedHack = v
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = v and Features.WalkSpeedValue or 16
        end
        Notify("Speed Hack " .. (v and ("ON — " .. Features.WalkSpeedValue .. " st/s") or "OFF"))
    end) y = y + 40

    -- Heartbeat enforcer: re-applies speed every frame so the server can't reset it
    RunService.Heartbeat:Connect(function()
        if Features.SpeedHack then
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed ~= Features.WalkSpeedValue then
                hum.WalkSpeed = Features.WalkSpeedValue
            end
        end
    end)

    makeToggle(page, "Infinite Jump", y, false, function(v)
        Features.InfiniteJump = v
    end) y = y + 40

    makeToggle(page, "NoClip", y, false, function(v)
        Features.NoClip = v
        Notify("NoClip " .. (v and "enabled" or "disabled"))
    end) y = y + 40

    y = y + 8
    makeSectionHeader(page, "Flight", y) y = y + 28
    local flySlider = makeSlider(page, "Fly Speed", 20, 300, 60, y) y = y + 58

    local BV, BG
    makeToggle(page, "Fly", y, false, function(v)
        Features.FlyEnabled = v
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if v then
            BV = Instance.new("BodyVelocity", root)
            BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            BG = Instance.new("BodyGyro", root)
            BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            Notify("Fly enabled")
        else
            if BV then BV:Destroy(); BV = nil end
            if BG then BG:Destroy(); BG = nil end
            Notify("Fly disabled")
        end
    end) y = y + 40

    y = y + 8
    makeSectionHeader(page, "Player Modifications", y) y = y + 28
    makeToggle(page, "God Mode", y, false, function(v)
        Features.GodMode = v
        Notify("God Mode " .. (v and "ON" or "OFF"))
    end) y = y + 40

    makeToggle(page, "Anti AFK", y, false, function(v)
        Features.AntiAFK = v
        if v then
            LocalPlayer.Idled:Connect(function()
                if Features.AntiAFK then
                    local vjs = game:GetService("VirtualUser")
                    vjs:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    task.wait(0.1)
                    vjs:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                end
            end)
        end
        Notify("Anti-AFK " .. (v and "ON" or "OFF"))
    end) y = y + 40

    -- Fly live update
    RunService:BindToRenderStep("CentralPercsPlayerFly", Enum.RenderPriority.Camera.Value + 1, function()
        if Features.FlyEnabled and BV and BG then
            local cam = workspace.CurrentCamera
            BG.CFrame = cam.CFrame
            BV.Velocity = cam.CFrame.LookVector * flySlider.getValue()
        end
    end)

    -- NoClip loop
    RunService.Stepped:Connect(function()
        if Features.NoClip then
            local char = LocalPlayer.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then
                        p.CanCollide = false
                    end
                end
            end
        end
    end)

    -- Infinite jump
    UserInputService.JumpRequest:Connect(function()
        if Features.InfiniteJump then
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end
    end)
end

-- ============================================================
-- PAGE: COMBAT
-- ============================================================
do
    local page = pageFrames["Combat"]
    local y = 8

    makeSectionHeader(page, "Aimbot Features", y) y = y + 28
    makeToggle(page, "Aimbot", y, false, function(v) Features.Aimbot = v; Notify("Aimbot " .. (v and "ON" or "OFF")) end) y = y + 40
    makeToggle(page, "Silent Aim", y, false, function(v) Features.SilentAim = v; Notify("Silent Aim " .. (v and "ON" or "OFF")) end) y = y + 40
    makeToggle(page, "Trigger Bot", y, false, function(v) Features.TriggerBot = v; Notify("Trigger Bot " .. (v and "ON" or "OFF")) end) y = y + 40

    makeSlider(page, "FOV Circle Size", 10, 300, 80, y, function(v)
        Features.AimbotFOV = v
    end) y = y + 58

    makeSlider(page, "Aimbot Smoothness", 1, 20, 5, y, function(v)
        Features.AimbotSmooth = v
    end) y = y + 58

    y = y + 8
    makeSectionHeader(page, "Weapon Modifications", y) y = y + 28
    makeToggle(page, "Infinite Ammo", y, false, function(v) Features.InfiniteAmmo = v; Notify("Infinite Ammo " .. (v and "ON" or "OFF")) end) y = y + 40
    makeToggle(page, "No Recoil", y, false, function(v) Features.NoRecoil = v; Notify("No Recoil " .. (v and "ON" or "OFF")) end) y = y + 40
    makeToggle(page, "Rapid Fire", y, false, function(v) Features.RapidFire = v; Notify("Rapid Fire " .. (v and "ON" or "OFF")) end) y = y + 40
    makeToggle(page, "Wall Bang", y, false, function(v) Features.Wallbang = v; Notify("Wall Bang " .. (v and "ON" or "OFF")) end) y = y + 40

    makeSlider(page, "Hitbox Size", 1, 50, 1, y, function(v)
        Features.HitboxSize = v
    end) y = y + 58
end

-- ============================================================
-- PAGE: VISUALS
-- ============================================================
do
    local page = pageFrames["Visuals"]
    local y = 8

    makeSectionHeader(page, "ESP Features", y) y = y + 28
    makeToggle(page, "ESP Master", y, false, function(v) Features.ESPEnabled = v end) y = y + 40
    makeToggle(page, "Box ESP", y, false, function(v) Features.BoxESP = v end) y = y + 40
    makeToggle(page, "Name ESP", y, false, function(v) Features.NameESP = v end) y = y + 40
    makeToggle(page, "Health ESP", y, false, function(v) Features.HealthESP = v end) y = y + 40
    makeToggle(page, "Tracers", y, false, function(v) Features.Tracers = v end) y = y + 40
    makeToggle(page, "Chams", y, false, function(v) Features.Chams = v end) y = y + 40

    y = y + 8
    makeSectionHeader(page, "Visual Modifications", y) y = y + 28
    makeToggle(page, "Full Bright", y, false, function(v)
        Features.FullBright = v
        if v then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
        else
            Lighting.Brightness = 1
            Lighting.FogEnd = 10000
            Lighting.GlobalShadows = true
        end
        Notify("Full Bright " .. (v and "ON" or "OFF"))
    end) y = y + 40

    makeToggle(page, "X-Ray Vision", y, false, function(v) Features.XRay = v; Notify("X-Ray " .. (v and "ON" or "OFF")) end) y = y + 40
    makeToggle(page, "Spin Bot", y, false, function(v) Features.SpinBot = v end) y = y + 40
    makeToggle(page, "Rainbow Character", y, false, function(v) Features.Rainbow = v end) y = y + 40

    makeSlider(page, "FOV Changer", 70, 120, 70, y, function(v)
        Features.FOVChanger = v
        workspace.CurrentCamera.FieldOfView = v
    end) y = y + 58

    -- Spin bot loop
    RunService.RenderStepped:Connect(function()
        if Features.SpinBot then
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame * CFrame.fromEulerAnglesXYZ(0, 0.15, 0)
            end
        end
        if Features.Rainbow then
            local hue = (tick() % 5) / 5
            local char = LocalPlayer.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                        pcall(function() p.Color = Color3.fromHSV(hue, 1, 1) end)
                    end
                end
            end
        end
    end)
end

-- ============================================================
-- PAGE: TELEPORTS
-- ============================================================
do
    local page = pageFrames["Teleports"]

    -- Location teleports: scan workspace for matching BaseParts,
    -- lay them out in vertical columns of 13 (exactly as original)
    local function FindTeleports()
        local tps = {}
        for _, p in pairs(workspace:GetDescendants()) do
            if p:IsA("BasePart") and (
                p.Name:find("Bank") or p.Name:find("Shop") or
                p.Name:find("Spawn") or p.Name:find("Teleport") or
                p.Name:find("Park")
            ) then
                tps[p.Name] = p
            end
        end
        return tps
    end

    local btnWidth, btnHeight = 150, 30
    local paddingX, paddingY = 10, 10
    local maxPerColumn = 13

    local teleports = FindTeleports()
    local index = 0
    for name, part in pairs(teleports) do
        local col = math.floor(index / maxPerColumn)
        local row = index % maxPerColumn

        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, btnWidth, 0, btnHeight)
        btn.Position = UDim2.new(0, 10 + col * (btnWidth + paddingX), 0, 10 + row * (btnHeight + paddingY))
        btn.Text = name
        btn.Font = Enum.Font.GothamBold
        btn.TextColor3 = Color3.fromRGB(0, 255, 255)
        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        btn.BorderSizePixel = 0
        btn.Parent = page

        btn.MouseEnter:Connect(function() tween(btn, {BackgroundColor3 = Color3.fromRGB(26, 26, 34)}, 0.12):Play() end)
        btn.MouseLeave:Connect(function() tween(btn, {BackgroundColor3 = Color3.fromRGB(20, 20, 25)}, 0.12):Play() end)

        btn.MouseButton1Click:Connect(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = part.CFrame + Vector3.new(0, 5, 0)
                Notify("Teleported to " .. name)
            end
        end)

        index = index + 1
    end

    -- Calculate y offset below the location buttons for the player section
    local totalCols = math.max(1, math.ceil(index / maxPerColumn))
    local usedRows = math.min(index, maxPerColumn)
    local y = 10 + usedRows * (btnHeight + paddingY) + 16

    -- ── Player Follow / Teleport ─────────────────────────────
    makeSectionHeader(page, "Teleport to Player", y) y = y + 28

    -- Selected player label
    local tpStatusFrame = Instance.new("Frame")
    tpStatusFrame.Size = UDim2.new(1, -20, 0, 32)
    tpStatusFrame.Position = UDim2.new(0, 10, 0, y)
    tpStatusFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
    tpStatusFrame.BorderSizePixel = 0
    tpStatusFrame.Parent = page
    local _tpsc = Instance.new("UICorner"); _tpsc.CornerRadius = UDim.new(0,5); _tpsc.Parent = tpStatusFrame

    local selectedPlayerLabel = Instance.new("TextLabel")
    selectedPlayerLabel.Size = UDim2.new(1, -10, 1, 0)
    selectedPlayerLabel.Position = UDim2.new(0, 8, 0, 0)
    selectedPlayerLabel.BackgroundTransparency = 1
    selectedPlayerLabel.Font = Enum.Font.GothamSemibold
    selectedPlayerLabel.TextSize = 13
    selectedPlayerLabel.Text = "Select a player below..."
    selectedPlayerLabel.TextColor3 = Color3.fromRGB(180, 210, 255)
    selectedPlayerLabel.TextXAlignment = Enum.TextXAlignment.Left
    selectedPlayerLabel.TextYAlignment = Enum.TextYAlignment.Center
    selectedPlayerLabel.Parent = tpStatusFrame
    y = y + 38

    -- Player list
    local playerListFrame = Instance.new("Frame")
    playerListFrame.Size = UDim2.new(1, -20, 0, 160)
    playerListFrame.Position = UDim2.new(0, 10, 0, y)
    playerListFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 24)
    playerListFrame.BorderSizePixel = 0
    playerListFrame.ClipsDescendants = true
    playerListFrame.Parent = page
    local _plfc = Instance.new("UICorner"); _plfc.CornerRadius = UDim.new(0,5); _plfc.Parent = playerListFrame
    local _plfs = Instance.new("UIStroke"); _plfs.Color = Color3.fromRGB(40,40,80); _plfs.Thickness = 1; _plfs.Parent = playerListFrame
    y = y + 166

    local selectedPlayer = nil
    local playerBtns = {}

    local function refreshPlayerHighlights()
        for _, pb in pairs(playerBtns) do
            if pb and pb.Parent then
                pb.BackgroundColor3 = (selectedPlayer and pb:GetAttribute("pname") == selectedPlayer.Name)
                    and Color3.fromRGB(10, 80, 160)
                    or  Color3.fromRGB(24, 24, 36)
            end
        end
    end

    local function refreshPlayerList()
        for _, c in pairs(playerListFrame:GetChildren()) do c:Destroy() end
        playerBtns = {}
        local py = 4
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local pb = Instance.new("TextButton")
                pb.Size = UDim2.new(1, -8, 0, 28)
                pb.Position = UDim2.new(0, 4, 0, py)
                pb.BorderSizePixel = 0
                pb.Font = Enum.Font.GothamSemibold
                pb.TextSize = 13
                pb.TextColor3 = Color3.fromRGB(180, 230, 255)
                pb.Text = "  " .. p.Name
                pb.TextXAlignment = Enum.TextXAlignment.Left
                pb.BackgroundColor3 = Color3.fromRGB(24, 24, 36)
                pb:SetAttribute("pname", p.Name)
                pb.Parent = playerListFrame
                table.insert(playerBtns, pb)
                pb.MouseButton1Click:Connect(function()
                    selectedPlayer = p
                    selectedPlayerLabel.Text = "Selected: " .. p.Name
                    refreshPlayerHighlights()
                end)
                py = py + 32
            end
        end
    end

    refreshPlayerList()

    task.spawn(function()
        while task.wait(5) do
            refreshPlayerList()
            refreshPlayerHighlights()
        end
    end)

    -- Buttons row: Teleport + Refresh
    local btnRow = Instance.new("Frame")
    btnRow.Size = UDim2.new(1, -20, 0, 34)
    btnRow.Position = UDim2.new(0, 10, 0, y)
    btnRow.BackgroundTransparency = 1
    btnRow.Parent = page
    y = y + 40

    local tpBtn = Instance.new("TextButton")
    tpBtn.Size = UDim2.new(0, 160, 0, 30)
    tpBtn.Position = UDim2.new(0, 0, 0, 2)
    tpBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
    tpBtn.BorderSizePixel = 0
    tpBtn.Font = Enum.Font.GothamBlack
    tpBtn.TextSize = 12
    tpBtn.TextColor3 = Color3.fromRGB(220, 240, 255)
    tpBtn.Text = "Teleport to Player"
    tpBtn.Parent = btnRow
    local _tpbc = Instance.new("UICorner"); _tpbc.CornerRadius = UDim.new(0,6); _tpbc.Parent = tpBtn

    local refreshBtn = Instance.new("TextButton")
    refreshBtn.Size = UDim2.new(0, 90, 0, 30)
    refreshBtn.Position = UDim2.new(0, 168, 0, 2)
    refreshBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 44)
    refreshBtn.BorderSizePixel = 0
    refreshBtn.Font = Enum.Font.GothamBold
    refreshBtn.TextSize = 11
    refreshBtn.TextColor3 = Color3.fromRGB(180, 210, 255)
    refreshBtn.Text = "Refresh List"
    refreshBtn.Parent = btnRow
    local _rfbc = Instance.new("UICorner"); _rfbc.CornerRadius = UDim.new(0,6); _rfbc.Parent = refreshBtn

    -- Single teleport — no loop, no return, no noclip changes
    tpBtn.MouseButton1Click:Connect(function()
        if not selectedPlayer then
            Notify("Select a player first!")
            return
        end
        local myChar = LocalPlayer.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end

        local targetChar = selectedPlayer.Character
        local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
        if not targetRoot then
            Notify(selectedPlayer.Name .. " has no character")
            return
        end

        myRoot.CFrame = targetRoot.CFrame + Vector3.new(2, 0, 2)
        Notify("Teleported to " .. selectedPlayer.Name)
    end)

    refreshBtn.MouseButton1Click:Connect(function()
        refreshPlayerList()
        refreshPlayerHighlights()
        Notify("Player list refreshed")
    end)

    -- Clean up selection if player leaves
    Players.PlayerRemoving:Connect(function(p)
        if selectedPlayer == p then
            selectedPlayer = nil
            selectedPlayerLabel.Text = "Select a player below..."
            refreshPlayerHighlights()
            Notify(p.Name .. " left the game")
        end
    end)

    -- ── Auto Pick Up Dropped Tools ────────────────────────────
    makeSectionHeader(page, "Auto Pick Up Dropped Tools", y) y = y + 28

    local pickupInfo = Instance.new("TextLabel")
    pickupInfo.Size = UDim2.new(1, -20, 0, 22)
    pickupInfo.Position = UDim2.new(0, 10, 0, y)
    pickupInfo.BackgroundTransparency = 1
    pickupInfo.Font = Enum.Font.Gotham
    pickupInfo.TextSize = 11
    pickupInfo.TextColor3 = Color3.fromRGB(130, 160, 130)
    pickupInfo.Text = "Scans workspace for dropped Tools — teleports to collect"
    pickupInfo.TextXAlignment = Enum.TextXAlignment.Left
    pickupInfo.Parent = page
    y = y + 26

    -- Live counter label
    local pickupCountLabel = Instance.new("TextLabel")
    pickupCountLabel.Size = UDim2.new(1, -20, 0, 20)
    pickupCountLabel.Position = UDim2.new(0, 10, 0, y)
    pickupCountLabel.BackgroundTransparency = 1
    pickupCountLabel.Font = Enum.Font.GothamBold
    pickupCountLabel.TextSize = 11
    pickupCountLabel.TextColor3 = Color3.fromRGB(100, 220, 120)
    pickupCountLabel.Text = "Collected: 0 tools this session"
    pickupCountLabel.TextXAlignment = Enum.TextXAlignment.Left
    pickupCountLabel.Parent = page
    y = y + 24

    local pickupActive    = false
    local pickupLoop      = nil
    local collectedCount  = 0
    local pickedThisTick  = {}  -- debounce: set of tool names/positions we just grabbed

    makeToggle(page, "Auto Pick Up Dropped Tools", y, false, function(v)
        pickupActive = v
        if v then
            pickupLoop = task.spawn(function()
                while pickupActive do
                    local char  = LocalPlayer.Character
                    local root  = char and char:FindFirstChild("HumanoidRootPart")
                    if not root then task.wait(0.5); continue end

                    local droppedTools = {}
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if obj:IsA("Tool") then
                            local parent = obj.Parent
                            local isInPlayer = false
                            for _, pl in ipairs(Players:GetPlayers()) do
                                if parent == pl.Backpack
                                or parent == pl.Character then
                                    isInPlayer = true
                                    break
                                end
                            end
                            if not isInPlayer then
                                local handle = obj:FindFirstChild("Handle")
                                    or obj:FindFirstChildOfClass("BasePart")
                                if handle then
                                    table.insert(droppedTools, {tool = obj, handle = handle})
                                end
                            end
                        end
                    end

                    table.sort(droppedTools, function(a, b)
                        local da = (a.handle.Position - root.Position).Magnitude
                        local db = (b.handle.Position - root.Position).Magnitude
                        return da < db
                    end)

                    for _, entry in ipairs(droppedTools) do
                        if not pickupActive then break end
                        local tool   = entry.tool
                        local handle = entry.handle

                        if not tool or not tool.Parent or tool.Parent == LocalPlayer.Backpack then
                            continue
                        end

                        char = LocalPlayer.Character
                        root = char and char:FindFirstChild("HumanoidRootPart")
                        if not root then break end

                        root.CFrame = CFrame.new(handle.Position + Vector3.new(0, 3, 0))
                        task.wait(0.1)

                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            pcall(function() hum:EquipTool(tool) end)
                            task.wait(0.05)
                        end

                        if tool.Parent ~= LocalPlayer.Backpack and tool.Parent ~= char then
                            root.CFrame = CFrame.new(handle.Position + Vector3.new(0, 1, 0))
                            task.wait(0.1)
                        end

                        if tool.Parent == LocalPlayer.Backpack or tool.Parent == char then
                            collectedCount = collectedCount + 1
                            pickupCountLabel.Text = "Collected: " .. collectedCount .. " tool(s) this session"
                        end

                        task.wait(0.2)
                    end

                    task.wait(0.8)
                end
            end)
            Notify("Auto pickup started")
        else
            if pickupLoop then
                pcall(function() task.cancel(pickupLoop) end)
                pickupLoop = nil
            end
            Notify("Auto pickup stopped")
        end
    end) y = y + 40

    -- Reset pickup counter
    local resetPickupBtn = Instance.new("TextButton")
    resetPickupBtn.Size = UDim2.new(0, 150, 0, 26)
    resetPickupBtn.Position = UDim2.new(0, 10, 0, y)
    resetPickupBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 36)
    resetPickupBtn.BorderSizePixel = 0
    resetPickupBtn.Font = Enum.Font.GothamBold
    resetPickupBtn.TextSize = 11
    resetPickupBtn.TextColor3 = Color3.fromRGB(160, 200, 255)
    resetPickupBtn.Text = "Reset Pickup Counter"
    resetPickupBtn.Parent = page
    local _rpc = Instance.new("UICorner"); _rpc.CornerRadius = UDim.new(0,5); _rpc.Parent = resetPickupBtn
    resetPickupBtn.MouseButton1Click:Connect(function()
        collectedCount = 0
        pickupCountLabel.Text = "Collected: 0 tools this session"
    end)
end

-- ============================================================
-- PAGE: RADAR
-- ============================================================
do
    local page = pageFrames["Radar"]
    local y = 8

    makeSectionHeader(page, "Map Object Radar", y) y = y + 28

    local refreshBtn = Instance.new("TextButton")
    refreshBtn.Size = UDim2.new(0, 130, 0, 28)
    refreshBtn.Position = UDim2.new(1, -140, 0, y - 26)
    refreshBtn.Text = "↻ Refresh"
    refreshBtn.Font = Enum.Font.GothamBold
    refreshBtn.TextSize = 12
    refreshBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 34)
    refreshBtn.TextColor3 = Color3.fromRGB(200, 240, 255)
    refreshBtn.BorderSizePixel = 0
    refreshBtn.Parent = page

    local objectsList = Instance.new("ScrollingFrame")
    objectsList.Size = UDim2.new(1, -20, 0, 260)
    objectsList.Position = UDim2.new(0, 10, 0, y)
    objectsList.CanvasSize = UDim2.new(0, 0, 1, 0)
    objectsList.ScrollBarThickness = 5
    objectsList.BackgroundColor3 = Color3.fromRGB(14, 14, 20)
    objectsList.BorderSizePixel = 0
    objectsList.Parent = page
    y = y + 270

    local function scanAndFill()
        objectsList:ClearAllChildren()
        local oy = 4
        for _, part in pairs(workspace:GetDescendants()) do
            if part:IsA("BasePart") and (
                part.Name:find("Bank") or part.Name:find("Shop") or
                part.Name:find("Door") or part.Name:find("Heist") or
                part.Name:find("Spawn")
            ) then
                local dist = 0
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    dist = math.floor((part.Position - char.HumanoidRootPart.Position).Magnitude)
                end
                local e = Instance.new("TextLabel")
                e.Size = UDim2.new(1, -12, 0, 26)
                e.Position = UDim2.new(0, 6, 0, oy)
                e.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
                e.BackgroundTransparency = 0.1
                e.BorderSizePixel = 0
                e.Text = part.Name .. "  •  " .. dist .. " studs"
                e.TextColor3 = Color3.fromRGB(180, 240, 255)
                e.Font = Enum.Font.Gotham
                e.TextSize = 12
                e.Parent = objectsList
                oy = oy + 30
            end
        end
        objectsList.CanvasSize = UDim2.new(0, 0, 0, oy)
    end

    refreshBtn.MouseButton1Click:Connect(scanAndFill)
    scanAndFill()

    -- NPC ESP
    makeSectionHeader(page, "NPC / Player ESP", y) y = y + 28
    local espBoxes = {}

    local function clearESP()
        for _, b in pairs(espBoxes) do if b and b.Parent then b:Destroy() end end
        espBoxes = {}
    end

    local npcEspOn = false
    local playerEspOn = false

    makeToggle(page, "NPC Box ESP", y, false, function(v)
        npcEspOn = v
        if not v then clearESP() end
    end) y = y + 40

    makeToggle(page, "Player ESP (Dev Only)", y, false, function(v)
        if not ALLOW_DEV_FEATURES and v then
            Notify("Player ESP requires ALLOW_DEV_FEATURES = true")
            return
        end
        playerEspOn = v
        if not v then clearESP() end
    end) y = y + 40

    task.spawn(function()
        while task.wait(0.08) do
            clearESP()
            if npcEspOn then
                local folder = workspace:FindFirstChild("NPCs")
                if folder then
                    for _, m in pairs(folder:GetChildren()) do
                        if m:IsA("Model") and m:FindFirstChild("HumanoidRootPart") then
                            local box = Instance.new("SelectionBox")
                            box.Adornee = m
                            box.Color3 = Color3.fromRGB(0, 255, 100)
                            box.LineThickness = 0.05
                            box.SurfaceTransparency = 0.7
                            box.SurfaceColor3 = Color3.fromRGB(0, 255, 100)
                            box.Parent = gui
                            table.insert(espBoxes, box)
                        end
                    end
                end
            end
            if playerEspOn and ALLOW_DEV_FEATURES then
                for _, pl in pairs(Players:GetPlayers()) do
                    if pl ~= LocalPlayer and pl.Character then
                        local box = Instance.new("SelectionBox")
                        box.Adornee = pl.Character
                        box.Color3 = Color3.fromRGB(255, 80, 80)
                        box.LineThickness = 0.05
                        box.SurfaceTransparency = 0.7
                        box.SurfaceColor3 = Color3.fromRGB(255, 80, 80)
                        box.Parent = gui
                        table.insert(espBoxes, box)
                    end
                end
            end
        end
    end)
end

-- ============================================================
-- PAGE: AUTOFARM
-- ============================================================
do
    local page = pageFrames["AutoFarm"]
    local y = 8

    local earnedClean = 0
    local earnedDirty = 0

    local function tpTo(pos)
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0))
        end
    end

    local function findClosestPart(pattern, maxDist)
        maxDist = maxDist or math.huge
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local best, bestDist = nil, maxDist
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Name:lower():find(pattern:lower()) then
                local d = root and (obj.Position - root.Position).Magnitude or 0
                if d < bestDist then bestDist = d; best = obj end
            end
        end
        return best, bestDist
    end

    local function findAllParts(pattern)
        local found = {}
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Name:lower():find(pattern:lower()) then
                table.insert(found, obj)
            end
        end
        return found
    end

    local function findRemote(name)
        for _, d in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
            if d.Name == name and (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) then
                return d
            end
        end
        return nil
    end

    local function fireRemote(name, ...)
        local r = findRemote(name)
        if not r then return false end
        local args = {...}
        local ok = pcall(function()
            if r:IsA("RemoteEvent") then r:FireServer(table.unpack(args))
            else r:InvokeServer(table.unpack(args)) end
        end)
        return ok
    end

    local function triggerProx(part, timeout)
        if not part then return false end
        timeout = timeout or 3
        local prox = part:FindFirstChildOfClass("ProximityPrompt")
            or (part.Parent and part.Parent:FindFirstChildOfClass("ProximityPrompt"))
        if prox then
            pcall(function() fireproximityprompt(prox) end)
            task.wait(0.2)
            return true
        end
        return false
    end

    local function touchPart(part)
        if not part then return end
        tpTo(part.Position)
        task.wait(0.25)
    end

    local farmRunning = {Printer=false, Chop=false, Grow=false, Swipe=false}

    makeSectionHeader(page, "Central Streets Auto Farm", y) y = y + 28

    local statusFrame = Instance.new("Frame")
    statusFrame.Size = UDim2.new(1, -20, 0, 44)
    statusFrame.Position = UDim2.new(0, 10, 0, y)
    statusFrame.BackgroundColor3 = Color3.fromRGB(8, 16, 8)
    statusFrame.BorderSizePixel = 0
    statusFrame.Parent = page
    local _sc1 = Instance.new("UICorner"); _sc1.CornerRadius = UDim.new(0,6); _sc1.Parent = statusFrame
    local _ss1 = Instance.new("UIStroke"); _ss1.Color = Color3.fromRGB(0,210,80); _ss1.Thickness = 1.2; _ss1.Parent = statusFrame

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1,-10,1,0)
    statusLabel.Position = UDim2.new(0,8,0,0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Font = Enum.Font.GothamBold
    statusLabel.TextSize = 11
    statusLabel.TextColor3 = Color3.fromRGB(80, 255, 100)
    statusLabel.TextXAlignment = Enum.TextXAlignment.Left
    statusLabel.TextYAlignment = Enum.TextYAlignment.Center
    statusLabel.Text = "Idle  |  $0 clean  |  $0 dirty"
    statusLabel.Parent = statusFrame
    y = y + 52

    local function updateStatus(step)
        local active = {}
        for k,v in pairs(farmRunning) do if v then table.insert(active, k) end end
        local line = #active > 0 and table.concat(active," + ") or "Idle"
        if step and #step > 0 then line = line .. "  >  " .. step end
        statusLabel.Text = line .. "  |  $" .. earnedClean .. " clean  |  $" .. earnedDirty .. " dirty"
    end

    makeSectionHeader(page, "Money Printer  (Clean Cash)", y) y = y + 28

    local printerInfo = Instance.new("TextLabel")
    printerInfo.Size = UDim2.new(1,-20,0,26)
    printerInfo.Position = UDim2.new(0,10,0,y)
    printerInfo.BackgroundTransparency = 1
    printerInfo.Font = Enum.Font.Gotham
    printerInfo.TextSize = 11
    printerInfo.TextColor3 = Color3.fromRGB(140,180,140)
    printerInfo.TextXAlignment = Enum.TextXAlignment.Left
    printerInfo.Text = "Collect bag → walk to sell point → sell"
    printerInfo.Parent = page
    y = y + 28

    local printerLoop = nil
    makeToggle(page, "Auto Printer Farm", y, false, function(v)
        farmRunning.Printer = v
        updateStatus()
        if not v then
            if printerLoop then pcall(function() task.cancel(printerLoop) end); printerLoop = nil end
            return
        end
        printerLoop = task.spawn(function()
            while farmRunning.Printer do
                updateStatus("Finding printer...")
                local printer = findClosestPart("printer") or findClosestPart("printmachine") or findClosestPart("cashprint")
                if printer then
                    updateStatus("Walking to printer")
                    tpTo(printer.Position)
                    task.wait(0.4)
                    updateStatus("Collecting from printer")
                    local collected = fireRemote("CollectPrinter")
                                   or fireRemote("PrinterCollect")
                                   or fireRemote("UsePrinter")
                                   or triggerProx(printer)
                    if collected then
                        earnedClean = earnedClean + 100
                        updateStatus("Bag collected")
                        task.wait(0.5)
                    end
                end
                local sellPoint = findClosestPart("sell") or findClosestPart("moneybag") or findClosestPart("cashsell") or findClosestPart("launder")
                if sellPoint then
                    updateStatus("Walking to sell point")
                    tpTo(sellPoint.Position)
                    task.wait(0.4)
                    updateStatus("Selling bag")
                    local sold = fireRemote("SellMoney")
                             or fireRemote("SellBag")
                             or fireRemote("LaunderMoney")
                             or triggerProx(sellPoint)
                    if sold then
                        earnedClean = earnedClean + 400
                        updateStatus("Bag sold!")
                    end
                end
                updateStatus()
                task.wait(3)
            end
        end)
    end) y = y + 40

    makeSectionHeader(page, "Chop Shop  (Dirty Cash)", y) y = y + 28

    local chopInfo = Instance.new("TextLabel")
    chopInfo.Size = UDim2.new(1,-20,0,26)
    chopInfo.Position = UDim2.new(0,10,0,y)
    chopInfo.BackgroundTransparency = 1
    chopInfo.Font = Enum.Font.Gotham
    chopInfo.TextSize = 11
    chopInfo.TextColor3 = Color3.fromRGB(140,180,140)
    chopInfo.TextXAlignment = Enum.TextXAlignment.Left
    chopInfo.Text = "Find nearest car → steal → tp to chop → sell"
    chopInfo.Parent = page
    y = y + 28

    local chopLoop = nil
    makeToggle(page, "Auto Steal + Chop", y, false, function(v)
        farmRunning.Chop = v
        updateStatus()
        if not v then
            if chopLoop then pcall(function() task.cancel(chopLoop) end); chopLoop = nil end
            return
        end
        chopLoop = task.spawn(function()
            while farmRunning.Chop do
                updateStatus("Scanning for cars...")
                local char   = LocalPlayer.Character
                local root   = char and char:FindFirstChild("HumanoidRootPart")
                local seat   = nil
                local bestD  = math.huge
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("VehicleSeat") and not obj.Occupant then
                        local d = root and (obj.Position - root.Position).Magnitude or math.huge
                        if d < bestD then bestD = d; seat = obj end
                    end
                end
                if not seat then
                    local part = findClosestPart("driverSeat")
                              or findClosestPart("FrontSeat")
                              or findClosestPart("car")
                              or findClosestPart("vehicle")
                    if part then
                        seat = part:IsA("VehicleSeat") and part
                            or part.Parent and part.Parent:FindFirstChildOfClass("VehicleSeat")
                            or part
                    end
                end

                if not seat then
                    updateStatus("No cars found — retrying...")
                    task.wait(3)
                    continue
                end

                local carModel = seat:IsA("Model") and seat or seat.Parent
                local cur = seat
                while cur and cur.Parent and cur.Parent ~= workspace and not cur.Parent:IsA("Workspace") do
                    if cur.Parent:IsA("Model") then carModel = cur.Parent end
                    cur = cur.Parent
                end
                local primaryPart = carModel:IsA("Model") and (carModel.PrimaryPart or carModel:FindFirstChildOfClass("BasePart"))
                                 or seat

                updateStatus("Walking to car")
                char = LocalPlayer.Character
                root = char and char:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = seat.CFrame * CFrame.new(0, 2, 0)
                end
                task.wait(0.3)

                updateStatus("Stealing car")
                local stoleViaRemote = fireRemote("StealCar")
                                    or fireRemote("HotwireCar")
                                    or fireRemote("CarSteal")
                                    or triggerProx(seat)

                char = LocalPlayer.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum and seat:IsA("VehicleSeat") then
                    pcall(function() seat:Sit(hum) end)
                end
                task.wait(0.4)

                local chopShop = findClosestPart("chop")
                              or findClosestPart("chopshop")
                              or findClosestPart("chopzone")
                              or findClosestPart("salvage")
                              or findClosestPart("scrapyard")

                if not chopShop then
                    updateStatus("No chop shop found — skipping")
                    if hum then pcall(function() hum.Sit = false end) end
                    task.wait(2)
                    continue
                end

                local targetPos = chopShop.Position

                updateStatus("Flying car to chop shop...")

                local bp = Instance.new("BodyPosition")
                bp.MaxForce  = Vector3.new(1e6, 1e6, 1e6)
                bp.D         = 500
                bp.P         = 5000
                bp.Position  = targetPos + Vector3.new(0, 4, 0)
                pcall(function() bp.Parent = primaryPart end)

                local bg = Instance.new("BodyGyro")
                bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
                bg.D         = 200
                bg.CFrame    = CFrame.new(primaryPart.Position, targetPos)
                pcall(function() bg.Parent = primaryPart end)

                local timeout = 8
                local t0 = tick()
                while tick() - t0 < timeout do
                    char = LocalPlayer.Character
                    root = char and char:FindFirstChild("HumanoidRootPart")
                    if not root then break end
                    local dist = (root.Position - targetPos).Magnitude
                    updateStatus("Flying to chop... " .. math.floor(dist) .. " studs")
                    if dist < 20 then break end
                    if primaryPart and not bp.Parent then
                        local dir = (targetPos - primaryPart.Position).Unit
                        pcall(function()
                            primaryPart.CFrame = primaryPart.CFrame + dir * 8
                        end)
                    end
                    task.wait(0.1)
                end

                pcall(function() bp:Destroy() end)
                pcall(function() bg:Destroy() end)

                char = LocalPlayer.Character
                root = char and char:FindFirstChild("HumanoidRootPart")
                if root and (root.Position - targetPos).Magnitude > 30 then
                    updateStatus("Teleporting car to chop zone")
                    pcall(function()
                        if carModel:IsA("Model") and carModel.PrimaryPart then
                            carModel:SetPrimaryPartCFrame(CFrame.new(targetPos + Vector3.new(0, 4, 0)))
                        else
                            primaryPart.CFrame = CFrame.new(targetPos + Vector3.new(0, 4, 0))
                        end
                    end)
                    task.wait(0.3)
                end

                updateStatus("Chopping car!")
                task.wait(0.3)
                local chopped = fireRemote("ChopCar")
                             or fireRemote("ChopShop")
                             or fireRemote("SellCar")
                             or fireRemote("Interact", "Chop")
                             or triggerProx(chopShop)

                if chopped then
                    earnedDirty = earnedDirty + 500
                    updateStatus("Car sold for dirty cash!")
                end

                char = LocalPlayer.Character
                hum  = char and char:FindFirstChildOfClass("Humanoid")
                if hum then
                    pcall(function() hum.Sit = false end)
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
                end
                task.wait(1)

                updateStatus()
                task.wait(1)
            end
        end)
    end) y = y + 40

    makeSectionHeader(page, "Growing  (Dirty Cash)", y) y = y + 28

    local growInfo = Instance.new("TextLabel")
    growInfo.Size = UDim2.new(1,-20,0,26)
    growInfo.Position = UDim2.new(0,10,0,y)
    growInfo.BackgroundTransparency = 1
    growInfo.Font = Enum.Font.Gotham
    growInfo.TextSize = 11
    growInfo.TextColor3 = Color3.fromRGB(140,180,140)
    growInfo.TextXAlignment = Enum.TextXAlignment.Left
    growInfo.Text = "Buy seeds → plant → wait grow → harvest → sell"
    growInfo.Parent = page
    y = y + 28

    local growScanLabel = Instance.new("TextLabel")
    growScanLabel.Size = UDim2.new(1,-20,0,22)
    growScanLabel.Position = UDim2.new(0,10,0,y)
    growScanLabel.BackgroundTransparency = 1
    growScanLabel.Font = Enum.Font.Code
    growScanLabel.TextSize = 10
    growScanLabel.TextColor3 = Color3.fromRGB(100,200,100)
    growScanLabel.TextXAlignment = Enum.TextXAlignment.Left
    growScanLabel.Text = "Scanner: press toggle to scan game objects..."
    growScanLabel.Parent = page
    y = y + 24

    local growLoop = nil
    makeToggle(page, "Auto Grow & Harvest", y, false, function(v)
        farmRunning.Grow = v
        updateStatus()
        if not v then
            if growLoop then pcall(function() task.cancel(growLoop) end); growLoop = nil end
            return
        end
        growLoop = task.spawn(function()
            task.spawn(function()
                local found = {}
                for _, d in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                    local n = d.Name:lower()
                    if n:find("seed") or n:find("plant") or n:find("grow") or n:find("harvest")
                       or n:find("pot") or n:find("weed") or n:find("drug") or n:find("sell")
                       or n:find("buy") or n:find("shop") then
                        table.insert(found, "RE:" .. d.Name)
                    end
                end
                for _, d in ipairs(workspace:GetDescendants()) do
                    if d:IsA("BasePart") or d:IsA("Model") then
                        local n = d.Name:lower()
                        if n:find("seed") or n:find("plant") or n:find("grow") or n:find("harvest")
                           or n:find("pot") or n:find("weed") or n:find("drug") or n:find("sell")
                           or n:find("shop") or n:find("store") then
                            table.insert(found, "WS:" .. d.Name)
                        end
                    end
                end
                if #found > 0 then
                    growScanLabel.Text = table.concat(found, "  |  "):sub(1, 200)
                else
                    growScanLabel.Text = "Scanner: nothing found — check workspace manually"
                end
            end)

            while farmRunning.Grow do
                updateStatus("Finding seed shop...")
                local seedShop = nil
                local seedShopNames = {
                    "SeedShop","SeedStore","DrugShop","DrugStore",
                    "GardenShop","GardenStore","PlantShop","Shop","Store",
                    "Dealer","NPC","Vendor","Market","Dispenser",
                }
                for _, name in ipairs(seedShopNames) do
                    local p = findClosestPart(name, 5000)
                    if p then seedShop = p; break end
                end

                if seedShop then
                    updateStatus("Walking to seed shop: " .. seedShop.Name)
                    tpTo(seedShop.Position)
                    task.wait(0.5)

                    local bought =
                        fireRemote("BuySeed") or
                        fireRemote("PurchaseSeed") or
                        fireRemote("BuyDrug") or
                        fireRemote("BuyItem", "Seed") or
                        fireRemote("BuyItem", "seed") or
                        fireRemote("PurchaseItem", "Seed") or
                        fireRemote("ShopBuy", "Seed") or
                        fireRemote("Buy", "Seed") or
                        fireRemote("BuySeeds") or
                        triggerProx(seedShop)

                    if bought then
                        updateStatus("Seeds purchased from " .. seedShop.Name)
                    else
                        updateStatus("Shop found but could not buy — trying ProxPrompt...")
                        tpTo(seedShop.Position + Vector3.new(0, -2, 0))
                        task.wait(0.3)
                        triggerProx(seedShop)
                    end
                    task.wait(0.4)
                else
                    updateStatus("No seed shop found in workspace")
                end

                updateStatus("Finding pot / grow spot...")
                local pot = nil
                local potNames = {
                    "Pot","FlowerPot","GrowPot","PlantPot","DrugPot",
                    "GrowZone","GardenPlot","PlantSpot","PlantZone",
                    "GrowSpot","GardenSpot","FarmPlot","FarmZone",
                    "GrowArea","PlantArea","Planter","Tray","TraySlot",
                }
                for _, name in ipairs(potNames) do
                    local p = findClosestPart(name, 5000)
                    if p then pot = p; break end
                end

                if not pot then
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if obj:IsA("BasePart") then
                            local n = obj.Name:lower()
                            if n:find("pot") or (n:find("plant") and not n:find("planted")) then
                                pot = obj; break
                            end
                        end
                    end
                end

                if pot then
                    updateStatus("Planting in: " .. pot.Name)
                    tpTo(pot.Position)
                    task.wait(0.5)

                    local planted =
                        fireRemote("PlantSeed") or
                        fireRemote("Plant") or
                        fireRemote("PlantInPot") or
                        fireRemote("Grow") or
                        fireRemote("GrowSeed") or
                        fireRemote("UsePot") or
                        fireRemote("Interact", pot.Name) or
                        fireRemote("Interact", "Plant") or
                        triggerProx(pot)

                    if not planted then
                        local char = LocalPlayer.Character
                        if char then
                            for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                                local tn = tool.Name:lower()
                                if tn:find("seed") or tn:find("plant") or tn:find("drug") then
                                    local hum = char:FindFirstChildOfClass("Humanoid")
                                    if hum then
                                        pcall(function() hum:EquipTool(tool) end)
                                        task.wait(0.2)
                                        tpTo(pot.Position + Vector3.new(0, -1, 0))
                                        task.wait(0.2)
                                        planted = true
                                    end
                                    break
                                end
                            end
                        end
                    end

                    if planted then
                        updateStatus("Planted! Waiting for grow cycle...")
                    else
                        updateStatus("Could not plant — check pot: " .. pot.Name)
                    end

                    local growDone = false
                    local growTimer = task.spawn(function()
                        local t = 30
                        while t > 0 and farmRunning.Grow and not growDone do
                            updateStatus("Growing... " .. t .. "s  |  pot: " .. pot.Name)
                            task.wait(1); t = t - 1
                        end
                        growDone = true
                    end)

                    task.spawn(function()
                        local deadline = tick() + 45
                        while tick() < deadline and not growDone and farmRunning.Grow do
                            local ready = false
                            if pot and pot.Parent then
                                ready = (pot:GetAttribute("Grown") == true)
                                     or (pot:GetAttribute("Ready") == true)
                                     or (pot:GetAttribute("Stage") == "Grown")
                                     or (pot:GetAttribute("State") == "Ready")
                                     or (pot:FindFirstChild("Grown") ~= nil)
                            end
                            if ready then growDone = true; break end
                            task.wait(0.5)
                        end
                        growDone = true
                    end)

                    while not growDone and farmRunning.Grow do task.wait(0.5) end
                    pcall(function() task.cancel(growTimer) end)

                    if farmRunning.Grow then
                        updateStatus("Harvesting from: " .. pot.Name)
                        tpTo(pot.Position)
                        task.wait(0.4)

                        local harvested =
                            fireRemote("Harvest") or
                            fireRemote("HarvestPlant") or
                            fireRemote("CollectGrow") or
                            fireRemote("PickPlant") or
                            fireRemote("HarvestPot") or
                            fireRemote("CollectPot") or
                            fireRemote("Interact", "Harvest") or
                            fireRemote("Interact", pot.Name) or
                            triggerProx(pot)

                        if not harvested then
                            tpTo(pot.Position + Vector3.new(0, -1, 0))
                            task.wait(0.3)
                            triggerProx(pot)
                            harvested = true
                        end

                        task.wait(0.3)

                        updateStatus("Finding sell point...")
                        local sellPart = nil
                        local sellNames = {
                            "SellDrug","DrugSell","SellPlant","SellHarvest",
                            "SellGrow","SellWeed","DirtyMoneyDrop","DirtySell",
                            "Sell","SellPoint","SellZone","DropOff","DropZone",
                        }
                        for _, name in ipairs(sellNames) do
                            local p = findClosestPart(name, 5000)
                            if p then sellPart = p; break end
                        end

                        if sellPart then
                            updateStatus("Selling at: " .. sellPart.Name)
                            tpTo(sellPart.Position)
                            task.wait(0.4)
                            local sold =
                                fireRemote("SellHarvest") or
                                fireRemote("SellDrugs") or
                                fireRemote("SellGrow") or
                                fireRemote("SellPlant") or
                                fireRemote("SellWeed") or
                                fireRemote("Sell") or
                                triggerProx(sellPart)
                            if sold then
                                earnedDirty = earnedDirty + 800
                                updateStatus("Harvest sold at " .. sellPart.Name .. "!")
                            end
                        else
                            updateStatus("No sell point found — check scanner output above")
                            earnedDirty = earnedDirty + 400
                        end
                    end
                else
                    updateStatus("No pot found — scanner shows: " .. growScanLabel.Text:sub(1,60))
                    task.wait(4)
                end

                updateStatus()
                task.wait(1)
            end
        end)
    end) y = y + 40

    makeSectionHeader(page, "ProPad Swiping  (Clean Cash)", y) y = y + 28

    local swipeInfo = Instance.new("TextLabel")
    swipeInfo.Size = UDim2.new(1,-20,0,26)
    swipeInfo.Position = UDim2.new(0,10,0,y)
    swipeInfo.BackgroundTransparency = 1
    swipeInfo.Font = Enum.Font.Gotham
    swipeInfo.TextSize = 11
    swipeInfo.TextColor3 = Color3.fromRGB(140,180,140)
    swipeInfo.TextXAlignment = Enum.TextXAlignment.Left
    swipeInfo.Text = "Auto-buy ProPad → swipe every ATM/register"
    swipeInfo.Parent = page
    y = y + 28

    local swipeLoop = nil
    makeToggle(page, "Auto ProPad Swipe", y, false, function(v)
        farmRunning.Swipe = v
        updateStatus()
        if not v then
            if swipeLoop then pcall(function() task.cancel(swipeLoop) end); swipeLoop = nil end
            return
        end
        swipeLoop = task.spawn(function()
            while farmRunning.Swipe do
                local hasProPad = false
                for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                    if tool:IsA("Tool") and (tool.Name:lower():find("propad") or tool.Name:lower():find("swiper") or tool.Name:lower():find("card")) then
                        hasProPad = true; break
                    end
                end
                if not hasProPad and LocalPlayer.Character then
                    for _, tool in ipairs(LocalPlayer.Character:GetChildren()) do
                        if tool:IsA("Tool") and (tool.Name:lower():find("propad") or tool.Name:lower():find("swiper")) then
                            hasProPad = true; break
                        end
                    end
                end

                if not hasProPad then
                    updateStatus("Buying ProPad...")
                    local bmShop = findClosestPart("blackmarket")
                               or findClosestPart("bm")
                               or findClosestPart("shop")
                               or findClosestPart("market")
                    if bmShop then
                        tpTo(bmShop.Position)
                        task.wait(0.4)
                        local bought = fireRemote("BuyProPad")
                                    or fireRemote("BuyItem", "ProPad")
                                    or fireRemote("PurchaseProPad")
                                    or triggerProx(bmShop)
                        task.wait(0.5)
                        for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                            if tool:IsA("Tool") and tool.Name:lower():find("propad") then
                                hasProPad = true; break
                            end
                        end
                    end
                    if not hasProPad then
                        updateStatus("Could not get ProPad, retrying...")
                        task.wait(3)
                    end
                end

                if hasProPad then
                    local char = LocalPlayer.Character
                    if char then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                            if tool:IsA("Tool") and (tool.Name:lower():find("propad") or tool.Name:lower():find("swiper") or tool.Name:lower():find("card")) then
                                if hum then pcall(function() hum:EquipTool(tool) end) end
                                break
                            end
                        end
                    end
                    task.wait(0.3)

                    updateStatus("Scanning for ATMs...")
                    local targets = {}
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if obj:IsA("BasePart") then
                            local n = obj.Name:lower()
                            if n:find("atm") or n:find("register") or n:find("cardreader") or n:find("swipe") or n:find("terminal") then
                                table.insert(targets, obj)
                            end
                        end
                    end

                    if #targets == 0 then
                        updateStatus("No ATMs found, retrying...")
                        task.wait(3)
                    else
                        for _, atm in ipairs(targets) do
                            if not farmRunning.Swipe then break end
                            updateStatus("Swiping at " .. atm.Name)
                            tpTo(atm.Position)
                            task.wait(0.3)
                            local swiped = fireRemote("SwipeCard")
                                        or fireRemote("Swipe")
                                        or fireRemote("UseATM")
                                        or fireRemote("UseProPad")
                                        or triggerProx(atm)
                            if swiped then
                                earnedClean = earnedClean + 150
                            end
                            task.wait(1)
                        end
                        updateStatus("All ATMs swiped, looping...")
                    end
                end
                updateStatus()
                task.wait(2)
            end
        end)
    end) y = y + 40

    y = y + 10
    local stopBtn = Instance.new("TextButton")
    stopBtn.Size = UDim2.new(1,-20,0,36)
    stopBtn.Position = UDim2.new(0,10,0,y)
    stopBtn.BackgroundColor3 = Color3.fromRGB(160,20,20)
    stopBtn.BorderSizePixel = 0
    stopBtn.Font = Enum.Font.GothamBlack
    stopBtn.TextSize = 13
    stopBtn.TextColor3 = Color3.fromRGB(255,200,200)
    stopBtn.Text = "STOP ALL FARMS"
    stopBtn.Parent = page
    local _bsc = Instance.new("UICorner"); _bsc.CornerRadius = UDim.new(0,6); _bsc.Parent = stopBtn
    stopBtn.MouseEnter:Connect(function() tween(stopBtn,{BackgroundColor3=Color3.fromRGB(200,30,30)},0.12):Play() end)
    stopBtn.MouseLeave:Connect(function() tween(stopBtn,{BackgroundColor3=Color3.fromRGB(160,20,20)},0.12):Play() end)
    stopBtn.MouseButton1Click:Connect(function()
        farmRunning.Printer = false
        farmRunning.Chop    = false
        farmRunning.Grow    = false
        farmRunning.Swipe   = false
        for _, loop in ipairs({printerLoop, chopLoop, growLoop, swipeLoop}) do
            if loop then pcall(function() task.cancel(loop) end) end
        end
        printerLoop = nil; chopLoop = nil; growLoop = nil; swipeLoop = nil
        updateStatus()
        Notify("All farms stopped")
    end)
    y = y + 46

    local resetBtn = Instance.new("TextButton")
    resetBtn.Size = UDim2.new(0,170,0,28)
    resetBtn.Position = UDim2.new(0,10,0,y)
    resetBtn.BackgroundColor3 = Color3.fromRGB(24,24,36)
    resetBtn.BorderSizePixel = 0
    resetBtn.Font = Enum.Font.GothamBold
    resetBtn.TextSize = 11
    resetBtn.TextColor3 = Color3.fromRGB(160,200,255)
    resetBtn.Text = "Reset Session Counter"
    resetBtn.Parent = page
    local _rbc = Instance.new("UICorner"); _rbc.CornerRadius = UDim.new(0,5); _rbc.Parent = resetBtn
    resetBtn.MouseButton1Click:Connect(function()
        earnedClean = 0; earnedDirty = 0; updateStatus()
        Notify("Session counter reset")
    end)
    y = y + 36

    y = y + 14
    makeSectionHeader(page, "Tool / Gun Duper", y) y = y + 28

    local dupeSelFrame = Instance.new("Frame")
    dupeSelFrame.Size = UDim2.new(1,-20,0,32)
    dupeSelFrame.Position = UDim2.new(0,10,0,y)
    dupeSelFrame.BackgroundColor3 = Color3.fromRGB(20,20,32)
    dupeSelFrame.BorderSizePixel = 0
    dupeSelFrame.Parent = page
    local _dsc2 = Instance.new("UICorner"); _dsc2.CornerRadius = UDim.new(0,5); _dsc2.Parent = dupeSelFrame

    local dupeSelLabel = Instance.new("TextLabel")
    dupeSelLabel.Size = UDim2.new(1,-10,1,0)
    dupeSelLabel.Position = UDim2.new(0,8,0,0)
    dupeSelLabel.BackgroundTransparency = 1
    dupeSelLabel.Font = Enum.Font.GothamSemibold
    dupeSelLabel.TextSize = 12
    dupeSelLabel.TextColor3 = Color3.fromRGB(180,220,255)
    dupeSelLabel.TextXAlignment = Enum.TextXAlignment.Left
    dupeSelLabel.TextYAlignment = Enum.TextYAlignment.Center
    dupeSelLabel.Text = "Selected: (all tools)"
    dupeSelLabel.Parent = dupeSelFrame
    y = y + 38

    local toolListFrame = Instance.new("Frame")
    toolListFrame.Size = UDim2.new(1,-20,0,110)
    toolListFrame.Position = UDim2.new(0,10,0,y)
    toolListFrame.BackgroundColor3 = Color3.fromRGB(14,14,22)
    toolListFrame.BorderSizePixel = 0
    toolListFrame.ClipsDescendants = true
    toolListFrame.Parent = page
    local _tlc2 = Instance.new("UICorner"); _tlc2.CornerRadius = UDim.new(0,5); _tlc2.Parent = toolListFrame
    local _tls2 = Instance.new("UIStroke"); _tls2.Color = Color3.fromRGB(60,60,100); _tls2.Thickness = 1; _tls2.Parent = toolListFrame
    y = y + 116

    local selectedToolName = nil

    local function refreshToolList()
        for _, c in ipairs(toolListFrame:GetChildren()) do c:Destroy() end
        local ty = 4
        local allBtn = Instance.new("TextButton")
        allBtn.Size = UDim2.new(1,-8,0,24); allBtn.Position = UDim2.new(0,4,0,ty)
        allBtn.BorderSizePixel = 0; allBtn.Font = Enum.Font.GothamBold; allBtn.TextSize = 11
        allBtn.TextColor3 = Color3.fromRGB(180,240,200)
        allBtn.Text = "* All tools (default)"; allBtn.TextXAlignment = Enum.TextXAlignment.Left; allBtn.ZIndex = 2
        allBtn.BackgroundColor3 = (selectedToolName == nil) and Color3.fromRGB(10,80,50) or Color3.fromRGB(20,20,30)
        allBtn.Parent = toolListFrame
        allBtn.MouseButton1Click:Connect(function()
            selectedToolName = nil; dupeSelLabel.Text = "Selected: (all tools)"; refreshToolList()
        end)
        ty = ty + 28
        for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local tb = Instance.new("TextButton")
                tb.Size = UDim2.new(1,-8,0,24); tb.Position = UDim2.new(0,4,0,ty)
                tb.BorderSizePixel = 0; tb.Font = Enum.Font.GothamSemibold; tb.TextSize = 11
                tb.TextColor3 = Color3.fromRGB(200,220,255)
                tb.Text = "  "..tool.Name; tb.TextXAlignment = Enum.TextXAlignment.Left; tb.ZIndex = 2
                tb.BackgroundColor3 = (selectedToolName == tool.Name) and Color3.fromRGB(10,60,140) or Color3.fromRGB(22,22,34)
                tb.Parent = toolListFrame
                local tn = tool.Name
                tb.MouseButton1Click:Connect(function()
                    selectedToolName = tn; dupeSelLabel.Text = "Selected: "..tn; refreshToolList()
                end)
                ty = ty + 28
            end
        end
    end
    refreshToolList()

    local refreshToolsBtn = Instance.new("TextButton")
    refreshToolsBtn.Size = UDim2.new(0,140,0,26); refreshToolsBtn.Position = UDim2.new(0,10,0,y)
    refreshToolsBtn.BackgroundColor3 = Color3.fromRGB(24,24,40); refreshToolsBtn.BorderSizePixel = 0
    refreshToolsBtn.Font = Enum.Font.GothamBold; refreshToolsBtn.TextSize = 11
    refreshToolsBtn.TextColor3 = Color3.fromRGB(160,200,255); refreshToolsBtn.Text = "Refresh Tool List"
    refreshToolsBtn.Parent = page
    local _rtc2 = Instance.new("UICorner"); _rtc2.CornerRadius = UDim.new(0,5); _rtc2.Parent = refreshToolsBtn
    refreshToolsBtn.MouseButton1Click:Connect(refreshToolList)
    y = y + 34

    local function dupeTool(tool)
        if not tool or not tool:IsA("Tool") then return false end
        local char = LocalPlayer.Character
        if not char then return false end
        local RS = game:GetService("ReplicatedStorage")
        for _, rname in ipairs({"DropTool","DupeTool","GiveTool","CloneTool","EquipTool","AddTool","SpawnTool"}) do
            for _, d in ipairs(RS:GetDescendants()) do
                if d.Name == rname and (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    pcall(function()
                        if hum then hum:EquipTool(tool) end
                        task.wait(0.05)
                        if d:IsA("RemoteEvent") then d:FireServer(tool) else d:InvokeServer(tool) end
                    end)
                    task.wait(0.1)
                    if not LocalPlayer.Backpack:FindFirstChild(tool.Name) and not char:FindFirstChild(tool.Name) then
                        local cl = tool:Clone(); cl.Parent = LocalPlayer.Backpack
                    end
                    return true
                end
            end
        end
        local ok = pcall(function()
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:EquipTool(tool) end
            task.wait(0.05)
            local cl = tool:Clone(); cl.Parent = LocalPlayer.Backpack
        end)
        return ok
    end

    local dupeOnceBtn = Instance.new("TextButton")
    dupeOnceBtn.Size = UDim2.new(0,130,0,34); dupeOnceBtn.Position = UDim2.new(0,10,0,y)
    dupeOnceBtn.BackgroundColor3 = Color3.fromRGB(20,80,20); dupeOnceBtn.BorderSizePixel = 0
    dupeOnceBtn.Font = Enum.Font.GothamBlack; dupeOnceBtn.TextSize = 12
    dupeOnceBtn.TextColor3 = Color3.fromRGB(180,255,180); dupeOnceBtn.Text = "Dupe Once"
    dupeOnceBtn.Parent = page
    local _doc2 = Instance.new("UICorner"); _doc2.CornerRadius = UDim.new(0,6); _doc2.Parent = dupeOnceBtn
    dupeOnceBtn.MouseEnter:Connect(function() tween(dupeOnceBtn,{BackgroundColor3=Color3.fromRGB(30,120,30)},0.12):Play() end)
    dupeOnceBtn.MouseLeave:Connect(function() tween(dupeOnceBtn,{BackgroundColor3=Color3.fromRGB(20,80,20)},0.12):Play() end)
    dupeOnceBtn.MouseButton1Click:Connect(function()
        local n = 0
        for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
            if tool:IsA("Tool") and (selectedToolName == nil or tool.Name == selectedToolName) then
                if dupeTool(tool) then n = n + 1 end; task.wait(0.1)
            end
        end
        Notify("Duped "..n.." tool(s)")
        refreshToolList()
    end)

    local autoDupeActive = false
    local autoDupeLoop = nil
    makeToggle(page, "Auto Dupe (loop)", y + 40, false, function(v)
        autoDupeActive = v
        if v then
            autoDupeLoop = task.spawn(function()
                while autoDupeActive do
                    for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                        if tool:IsA("Tool") and (selectedToolName == nil or tool.Name == selectedToolName) then
                            dupeTool(tool); task.wait(0.15)
                        end
                    end
                    refreshToolList(); task.wait(0.8)
                end
            end)
            Notify("Auto dupe started")
        else
            if autoDupeLoop then pcall(function() task.cancel(autoDupeLoop) end); autoDupeLoop = nil end
            Notify("Auto dupe stopped")
        end
    end)
end

-- ============================================================
-- PAGE: MISC
-- ============================================================
do
    local page = pageFrames["Misc"]
    local y = 8

    makeSectionHeader(page, "Fun Features", y) y = y + 28
    makeToggle(page, "Spin Bot", y, false, function(v) Features.SpinBot = v end) y = y + 40
    makeToggle(page, "Rainbow Character", y, false, function(v) Features.Rainbow = v end) y = y + 40

    makeToggle(page, "Auto Clicker", y, false, function(v)
        Features.AutoClicker = v
        if v then
            task.spawn(function()
                while Features.AutoClicker do
                    local vms = game:GetService("VirtualInputManager")
                    pcall(function()
                        vms:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                        vms:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                    end)
                    task.wait(0.05)
                end
            end)
        end
        Notify("Auto Clicker " .. (v and "ON" or "OFF"))
    end) y = y + 40

    makeToggle(page, "Rainbow Tools", y, false, function(v)
        Features.RainbowTools = v
        if v then
            task.spawn(function()
                while Features.RainbowTools do
                    local hue = (tick() % 5) / 5
                    for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
                        if tool:IsA("Tool") then
                            local part = tool:FindFirstChildWhichIsA("BasePart")
                            if part then pcall(function() part.Color = Color3.fromHSV(hue, 1, 1) end) end
                        end
                    end
                    local char = LocalPlayer.Character
                    if char then
                        for _, tool in pairs(char:GetChildren()) do
                            if tool:IsA("Tool") then
                                local part = tool:FindFirstChildWhichIsA("BasePart")
                                if part then pcall(function() part.Color = Color3.fromHSV(hue, 1, 1) end) end
                            end
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end) y = y + 40

    y = y + 8
    makeSectionHeader(page, "Utility", y) y = y + 28
    makeToggle(page, "Anti-Cheat Bypass", y, false, function(v)
        Features.AntiCheatBypass = v
        Notify("Anti-Cheat Bypass " .. (v and "ON" or "OFF"))
    end) y = y + 40

    local hubBtn = Instance.new("TextButton")
    hubBtn.Size = UDim2.new(0, 200, 0, 34)
    hubBtn.Position = UDim2.new(0, 10, 0, y)
    hubBtn.BackgroundColor3 = Color3.fromRGB(14, 90, 200)
    hubBtn.BorderSizePixel = 0
    hubBtn.Font = Enum.Font.GothamBold
    hubBtn.TextSize = 13
    hubBtn.TextColor3 = Color3.fromRGB(220, 240, 255)
    hubBtn.Text = "Script Hub"
    hubBtn.Parent = page
    hubBtn.MouseButton1Click:Connect(function()
        Notify("Script Hub — Coming Soon!")
    end)
end

-- ============================================================
-- PAGE: DIAGNOSTICS
-- ============================================================
do
    local page = pageFrames["Diagnostics"]

    local diagLabel = Instance.new("TextLabel")
    diagLabel.Size = UDim2.new(1, -20, 1, -20)
    diagLabel.Position = UDim2.new(0, 10, 0, 10)
    diagLabel.BackgroundTransparency = 1
    diagLabel.Font = Enum.Font.Code
    diagLabel.TextSize = 13
    diagLabel.TextColor3 = Color3.fromRGB(180, 255, 230)
    diagLabel.TextXAlignment = Enum.TextXAlignment.Left
    diagLabel.TextYAlignment = Enum.TextYAlignment.Top
    diagLabel.TextWrapped = true
    diagLabel.Parent = page

    task.spawn(function()
        while task.wait(2) do
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local lines = {
                "LocalPlayer : " .. LocalPlayer.Name,
                "Character loaded : " .. tostring(char ~= nil),
                "WalkSpeed : " .. (hum and tostring(hum.WalkSpeed) or "N/A"),
                "JumpPower : " .. (hum and tostring(hum.JumpPower) or "N/A"),
                "Position : " .. (root and tostring(root.Position) or "N/A"),
                "Backpack tools : " .. #LocalPlayer.Backpack:GetChildren(),
                "ALLOW_DEV_FEATURES : " .. tostring(ALLOW_DEV_FEATURES),
                "NoClip : " .. tostring(Features.NoClip),
                "Fly : " .. tostring(Features.FlyEnabled),
                "God Mode : " .. tostring(Features.GodMode),
                "FOV : " .. tostring(workspace.CurrentCamera.FieldOfView),
                "UI Size : 820x720",
            }
            diagLabel.Text = table.concat(lines, "\n")
        end
    end)
end

-- ============================================================
-- PAGE: SETTINGS
-- ============================================================
do
    local page = pageFrames["Settings"]
    local y = 8

    makeSectionHeader(page, "UI Settings", y) y = y + 28

    makeToggle(page, "RGB Glow Theme", y, true, function(v)
        if not v then
            tween(stroke, {Color = Color3.fromRGB(0, 210, 255)}, 0.3):Play()
        end
        Features.RGBTheme = v
    end) y = y + 40

    makeToggle(page, "Background Blur", y, false, function(v)
        blur.Enabled = v
    end) y = y + 40

    makeSlider(page, "UI Transparency", 0, 90, 10, y, function(v)
        Main.BackgroundTransparency = v / 100
    end) y = y + 58

    local kbLabel = Instance.new("TextLabel")
    kbLabel.Size = UDim2.new(1, -20, 0, 40)
    kbLabel.Position = UDim2.new(0, 10, 0, y)
    kbLabel.BackgroundTransparency = 1
    kbLabel.Font = Enum.Font.GothamSemibold
    kbLabel.TextSize = 13
    kbLabel.Text = "Toggle UI : RightControl\nToggle Crosshair : RightAlt"
    kbLabel.TextColor3 = Color3.fromRGB(160, 200, 255)
    kbLabel.TextXAlignment = Enum.TextXAlignment.Left
    kbLabel.Parent = page
end

-- ============================================================
-- PAGE: CREDITS
-- ============================================================
do
    local page = pageFrames["Credits"]

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -24, 0, 70)
    title.Position = UDim2.new(0, 12, 0, 14)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextScaled = true
    title.TextColor3 = Color3.fromRGB(200, 240, 255)
    title.Text = "Made by Perc\nDiscord: Percolization"
    title.Parent = page

    local copyBtn = Instance.new("TextButton")
    copyBtn.Size = UDim2.new(0, 280, 0, 36)
    copyBtn.Position = UDim2.new(0, 12, 0, 96)
    copyBtn.Text = "Copy Discord Invite"
    copyBtn.Font = Enum.Font.GothamBold
    copyBtn.TextSize = 13
    copyBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    copyBtn.TextColor3 = Color3.fromRGB(200, 240, 255)
    copyBtn.BorderSizePixel = 0
    copyBtn.Parent = page
    copyBtn.MouseEnter:Connect(function() tween(copyBtn, {BackgroundColor3 = Color3.fromRGB(10, 100, 200)}, 0.18):Play() end)
    copyBtn.MouseLeave:Connect(function() tween(copyBtn, {BackgroundColor3 = Color3.fromRGB(20, 20, 30)}, 0.18):Play() end)
    copyBtn.MouseButton1Click:Connect(function()
        if setclipboard then pcall(function() setclipboard("https://discord.gg/EaSnuqU3") end) end
        Notify("Discord invite copied!")
    end)

    local verLabel = Instance.new("TextLabel")
    verLabel.Size = UDim2.new(1, -24, 0, 24)
    verLabel.Position = UDim2.new(0, 12, 0, 148)
    verLabel.BackgroundTransparency = 1
    verLabel.Font = Enum.Font.Gotham
    verLabel.TextSize = 12
    verLabel.TextColor3 = Color3.fromRGB(120, 160, 200)
    verLabel.Text = "Central Percs Premium  •  Full Merged Build  •  v3.0"
    verLabel.TextXAlignment = Enum.TextXAlignment.Left
    verLabel.Parent = page
end

-- ============================================================
-- ANIMATED STROKE COLOR (RGB loop)
-- ============================================================
Features.RGBTheme = true
task.spawn(function()
    while task.wait(0.05) do
        if Features.RGBTheme then
            stroke.Color = Color3.fromHSV((tick() % 5) / 5, 0.9, 1)
        end
    end
end)

-- ============================================================
-- TOGGLE UI — RightControl
-- ============================================================
local uiVisible = true
UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if inp.KeyCode == Enum.KeyCode.RightControl then
        uiVisible = not uiVisible
        Main.Visible = uiVisible
        Notify("Central Percs • UI " .. (uiVisible and "shown" or "hidden"))
    end
end)

-- Ready notification
Notify("Central Percs Premium loaded!  •  RightControl to toggle")

-- ============================================================
-- CROSSHAIR — Multi-pill selector with MOUSE TRACKING
-- RightAlt toggles. ▼ opens selector.
-- ============================================================
do
    local crosshairGui = Instance.new("ScreenGui")
    crosshairGui.Name = "PercCrosshair"
    crosshairGui.ResetOnSpawn = false
    crosshairGui.DisplayOrder = 999
    crosshairGui.IgnoreGuiInset = true
    crosshairGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local PILLS = {
        {
            name   = "White PERCOCET",
            shape  = "oval",
            body   = Color3.fromRGB(245, 242, 225),
            bevel  = Color3.fromRGB(255, 252, 240),
            inner  = Color3.fromRGB(230, 226, 205),
            stroke = Color3.fromRGB(185, 178, 148),
            text   = Color3.fromRGB(155, 142, 100),
            dot    = Color3.fromRGB(255, 60, 60),
            top    = "PERCOCET",
            bot    = "10/325",
            score  = false,
        },
        {
            name   = "Pink K56",
            shape  = "circle",
            body   = Color3.fromRGB(248, 150, 175),
            bevel  = Color3.fromRGB(255, 185, 205),
            inner  = Color3.fromRGB(230, 110, 150),
            stroke = Color3.fromRGB(210, 90, 130),
            scoreC = Color3.fromRGB(175, 50, 90),
            text   = Color3.fromRGB(130, 20, 60),
            dot    = Color3.fromRGB(255, 255, 255),
            top    = "10 325",
            bot    = "K 56",
            score  = true,
        },
        {
            name   = "White M523",
            shape  = "circle",
            body   = Color3.fromRGB(240, 235, 225),
            bevel  = Color3.fromRGB(255, 252, 244),
            inner  = Color3.fromRGB(210, 204, 190),
            stroke = Color3.fromRGB(160, 150, 135),
            scoreC = Color3.fromRGB(110, 100, 88),
            text   = Color3.fromRGB(90, 80, 68),
            dot    = Color3.fromRGB(255, 60, 60),
            top    = "M523",
            bot    = "10",
            score  = true,
        },
        {
            name   = "Blue M30",
            shape  = "circle",
            body   = Color3.fromRGB(160, 200, 240),
            bevel  = Color3.fromRGB(200, 225, 252),
            inner  = Color3.fromRGB(110, 160, 215),
            stroke = Color3.fromRGB(80, 140, 210),
            scoreC = Color3.fromRGB(50, 100, 170),
            text   = Color3.fromRGB(18, 52, 122),
            dot    = Color3.fromRGB(255, 255, 255),
            top    = "M",
            bot    = "30",
            score  = true,
        },
        {
            name   = "Green S903",
            shape  = "bar",
            body   = Color3.fromRGB(162, 215, 120),
            bevel  = Color3.fromRGB(195, 240, 155),
            inner  = Color3.fromRGB(118, 175, 76),
            stroke = Color3.fromRGB(88, 148, 52),
            scoreC = Color3.fromRGB(62, 118, 32),
            text   = Color3.fromRGB(32, 90, 14),
            dot    = Color3.fromRGB(255, 60, 60),
            secs   = {"S", "90", "3"},
        },
    }

    local currentPill = 1
    local crosshairVisible = true

    -- Pill sizes for each shape (used by tracking loop)
    local PILL_SIZES = {
        circle = Vector2.new(60, 60),
        oval   = Vector2.new(96, 48),
        bar    = Vector2.new(126, 42),
    }

    -- Root pill container — position is set each frame by the tracking loop
    local pill = Instance.new("Frame")
    pill.Name = "Pill"
    pill.AnchorPoint = Vector2.new(0.5, 0.5)
    pill.Position = UDim2.new(0.5, 0, 0.5, 0)
    pill.BorderSizePixel = 0
    pill.ClipsDescendants = true
    pill.Parent = crosshairGui

    local pillCorner = Instance.new("UICorner")
    pillCorner.Parent = pill

    local pillStroke = Instance.new("UIStroke")
    pillStroke.Thickness = 2
    pillStroke.Parent = pill

    local innerShadow = Instance.new("Frame")
    innerShadow.Name = "InnerShadow"
    innerShadow.AnchorPoint = Vector2.new(0.5, 0.5)
    innerShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    innerShadow.BackgroundTransparency = 1
    innerShadow.BorderSizePixel = 0
    innerShadow.ZIndex = 1
    innerShadow.Parent = pill
    local innerShadowCorner = Instance.new("UICorner")
    innerShadowCorner.Parent = innerShadow
    local innerShadowStroke = Instance.new("UIStroke")
    innerShadowStroke.Thickness = 1.2
    innerShadowStroke.Parent = innerShadow

    local bevel = Instance.new("Frame")
    bevel.Name = "Bevel"
    bevel.AnchorPoint = Vector2.new(0.5, 0)
    bevel.Position = UDim2.new(0.5, 0, 0, 2)
    bevel.BackgroundTransparency = 0.55
    bevel.BorderSizePixel = 0
    bevel.ZIndex = 1
    bevel.Parent = pill
    local bevelCorner = Instance.new("UICorner")
    bevelCorner.Parent = bevel

    local scoreLine = Instance.new("Frame")
    scoreLine.Name = "ScoreLine"
    scoreLine.AnchorPoint = Vector2.new(0.5, 0.5)
    scoreLine.Position = UDim2.new(0.5, 0, 0.5, 0)
    scoreLine.BorderSizePixel = 0
    scoreLine.ZIndex = 3
    scoreLine.Parent = pill

    local topLabel = Instance.new("TextLabel")
    topLabel.Name = "TopLabel"
    topLabel.BackgroundTransparency = 1
    topLabel.Font = Enum.Font.GothamBlack
    topLabel.TextXAlignment = Enum.TextXAlignment.Center
    topLabel.TextYAlignment = Enum.TextYAlignment.Center
    topLabel.ZIndex = 4
    topLabel.Parent = pill

    local botLabel = Instance.new("TextLabel")
    botLabel.Name = "BotLabel"
    botLabel.BackgroundTransparency = 1
    botLabel.Font = Enum.Font.GothamBlack
    botLabel.TextXAlignment = Enum.TextXAlignment.Center
    botLabel.TextYAlignment = Enum.TextYAlignment.Center
    botLabel.ZIndex = 4
    botLabel.Parent = pill

    local dot = Instance.new("Frame")
    dot.Name = "Dot"
    dot.Size = UDim2.new(0, 5, 0, 5)
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.Position = UDim2.new(0.5, 0, 0.5, 0)
    dot.BorderSizePixel = 0
    dot.ZIndex = 6
    dot.Parent = pill
    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = dot
    local dotCore = Instance.new("Frame")
    dotCore.Size = UDim2.new(0, 2, 0, 2)
    dotCore.AnchorPoint = Vector2.new(0.5, 0.5)
    dotCore.Position = UDim2.new(0.5, 0, 0.5, 0)
    dotCore.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    dotCore.BorderSizePixel = 0
    dotCore.ZIndex = 7
    dotCore.Parent = dot
    local dotCoreCorner = Instance.new("UICorner")
    dotCoreCorner.CornerRadius = UDim.new(1, 0)
    dotCoreCorner.Parent = dotCore

    local barScore1 = Instance.new("Frame")
    barScore1.Name = "BarScore1"
    barScore1.AnchorPoint = Vector2.new(0.5, 0.5)
    barScore1.BorderSizePixel = 0
    barScore1.ZIndex = 3
    barScore1.Size = UDim2.new(0, 0, 0, 0)
    barScore1.Parent = pill

    local barScore2 = Instance.new("Frame")
    barScore2.Name = "BarScore2"
    barScore2.AnchorPoint = Vector2.new(0.5, 0.5)
    barScore2.BorderSizePixel = 0
    barScore2.ZIndex = 3
    barScore2.Size = UDim2.new(0, 0, 0, 0)
    barScore2.Parent = pill

    local secLabels = {}
    for i = 1, 3 do
        local lbl = Instance.new("TextLabel")
        lbl.Name = "Sec" .. i
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBlack
        lbl.TextXAlignment = Enum.TextXAlignment.Center
        lbl.TextYAlignment = Enum.TextYAlignment.Center
        lbl.ZIndex = 4
        lbl.Size = UDim2.new(0, 0, 0, 0)
        lbl.Parent = pill
        secLabels[i] = lbl
    end

    local function applyPill(idx)
        local p = PILLS[idx]
        currentPill = idx

        pill.BackgroundColor3 = p.body
        pillStroke.Color = p.stroke
        dot.BackgroundColor3 = p.dot
        bevel.BackgroundColor3 = p.bevel
        innerShadowStroke.Color = p.inner

        scoreLine.Size = UDim2.new(0, 0, 0, 0)
        topLabel.Size = UDim2.new(0, 0, 0, 0)
        botLabel.Size = UDim2.new(0, 0, 0, 0)
        barScore1.Size = UDim2.new(0, 0, 0, 0)
        barScore2.Size = UDim2.new(0, 0, 0, 0)
        for _, l in ipairs(secLabels) do l.Size = UDim2.new(0, 0, 0, 0) end

        if p.shape == "circle" then
            local D = 60
            pill.Size = UDim2.new(0, D, 0, D)
            pillCorner.CornerRadius = UDim.new(1, 0)
            innerShadow.Size = UDim2.new(0, D - 6, 0, D - 6)
            innerShadowCorner.CornerRadius = UDim.new(1, 0)
            bevel.Size = UDim2.new(0, D - 14, 0, D * 0.28)
            bevelCorner.CornerRadius = UDim.new(1, 0)
            if p.score then
                scoreLine.Size = UDim2.new(1, 0, 0, 1.8)
                scoreLine.BackgroundColor3 = p.scoreC
            end
            topLabel.Size = UDim2.new(1, 0, 0.5, -1)
            topLabel.Position = UDim2.new(0, 0, 0, 0)
            topLabel.TextSize = 9
            topLabel.TextColor3 = p.text
            topLabel.Text = p.top
            botLabel.Size = UDim2.new(1, 0, 0.5, -1)
            botLabel.Position = UDim2.new(0, 0, 0.5, 1)
            botLabel.TextSize = 14
            botLabel.TextColor3 = p.text
            botLabel.Text = p.bot

        elseif p.shape == "oval" then
            local W, H = 96, 48
            pill.Size = UDim2.new(0, W, 0, H)
            pillCorner.CornerRadius = UDim.new(0.5, 0)
            innerShadow.Size = UDim2.new(0, W - 6, 0, H - 6)
            innerShadowCorner.CornerRadius = UDim.new(0.5, 0)
            bevel.Size = UDim2.new(0, W - 20, 0, H * 0.3)
            bevelCorner.CornerRadius = UDim.new(0.5, 0)
            if p.score then
                scoreLine.Size = UDim2.new(1, 0, 0, 1.5)
                scoreLine.BackgroundColor3 = p.scoreC or p.inner
            end
            topLabel.Size = UDim2.new(1, 0, 0.5, -1)
            topLabel.Position = UDim2.new(0, 0, 0, 2)
            topLabel.TextSize = 8
            topLabel.TextColor3 = p.text
            topLabel.Text = p.top
            botLabel.Size = UDim2.new(1, 0, 0.5, -2)
            botLabel.Position = UDim2.new(0, 0, 0.5, 1)
            botLabel.TextSize = 10
            botLabel.TextColor3 = p.text
            botLabel.Text = p.bot

        elseif p.shape == "bar" then
            local W, H = 126, 42
            pill.Size = UDim2.new(0, W, 0, H)
            pillCorner.CornerRadius = UDim.new(0, 8)
            innerShadow.Size = UDim2.new(0, W - 6, 0, H - 6)
            innerShadowCorner.CornerRadius = UDim.new(0, 5)
            bevel.Size = UDim2.new(0, W - 20, 0, H * 0.28)
            bevelCorner.CornerRadius = UDim.new(0, 6)
            barScore1.Size = UDim2.new(0, 1.8, 1, 0)
            barScore1.Position = UDim2.new(0, 42, 0.5, 0)
            barScore1.BackgroundColor3 = p.scoreC
            barScore2.Size = UDim2.new(0, 1.8, 1, 0)
            barScore2.Position = UDim2.new(0, 84, 0.5, 0)
            barScore2.BackgroundColor3 = p.scoreC
            local sw = 42
            for i, lbl in ipairs(secLabels) do
                lbl.Size = UDim2.new(0, sw, 1, 0)
                lbl.Position = UDim2.new(0, (i - 1) * sw, 0, 0)
                lbl.TextSize = (p.secs[i] == "90") and 14 or 13
                lbl.TextColor3 = p.text
                lbl.Text = p.secs[i]
            end
        end
    end

    applyPill(1)

    -- ── MOUSE TRACKING LOOP ────────────────────────────────
    -- Every RenderStep, read the real mouse position and
    -- move the pill (and selector button / panel) to follow it.
    RunService.RenderStepped:Connect(function()
        if not crosshairVisible then return end
        local mousePos = UserInputService:GetMouseLocation()
        -- Pill is AnchorPoint (0.5, 0.5) so Position offset = (mouseX, mouseY)
        pill.Position = UDim2.new(0, mousePos.X, 0, mousePos.Y)
        -- Selector toggle button — sits 38px above the pill center
        selectorBtn.Position = UDim2.new(0, mousePos.X, 0, mousePos.Y - 38)
        -- Panel — sits above the toggle button
        panel.Position = UDim2.new(0, mousePos.X, 0, mousePos.Y - 56)
    end)

    -- ── SELECTOR PANEL ─────────────────────────────────────
    local selectorOpen = false

    local selectorBtn = Instance.new("TextButton")
    selectorBtn.Size = UDim2.new(0, 22, 0, 14)
    selectorBtn.AnchorPoint = Vector2.new(0.5, 1)
    selectorBtn.Position = UDim2.new(0.5, 0, 0.5, -38)
    selectorBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    selectorBtn.BorderSizePixel = 0
    selectorBtn.Font = Enum.Font.GothamBold
    selectorBtn.TextSize = 8
    selectorBtn.Text = "v"
    selectorBtn.TextColor3 = Color3.fromRGB(180, 220, 255)
    selectorBtn.ZIndex = 8
    selectorBtn.Parent = crosshairGui
    local sBtnCorner = Instance.new("UICorner")
    sBtnCorner.CornerRadius = UDim.new(0.3, 0)
    sBtnCorner.Parent = selectorBtn

    local panel = Instance.new("Frame")
    panel.Name = "PillSelector"
    panel.Size = UDim2.new(0, 225, 0, #PILLS * 40 + 10)
    panel.AnchorPoint = Vector2.new(0.5, 1)
    panel.Position = UDim2.new(0.5, 0, 0.5, -56)
    panel.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
    panel.BorderSizePixel = 0
    panel.Visible = false
    panel.ZIndex = 9
    panel.Parent = crosshairGui
    local panelCorner = Instance.new("UICorner")
    panelCorner.CornerRadius = UDim.new(0, 6)
    panelCorner.Parent = panel
    local panelStroke = Instance.new("UIStroke")
    panelStroke.Color = Color3.fromRGB(0, 190, 255)
    panelStroke.Thickness = 1.2
    panelStroke.Parent = panel

    local rowButtons = {}

    local function refreshRowHighlights()
        for j, rb in ipairs(rowButtons) do
            rb.BackgroundColor3 = (j == currentPill)
                and Color3.fromRGB(10, 80, 160)
                or  Color3.fromRGB(22, 22, 34)
        end
    end

    for i, p in ipairs(PILLS) do
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, -10, 0, 34)
        row.Position = UDim2.new(0, 5, 0, 5 + (i - 1) * 40)
        row.BorderSizePixel = 0
        row.Font = Enum.Font.GothamBold
        row.TextSize = 11
        row.TextXAlignment = Enum.TextXAlignment.Left
        row.Text = ""
        row.ZIndex = 10
        row.Parent = panel
        rowButtons[i] = row

        local swatch = Instance.new("Frame")
        swatch.BackgroundColor3 = p.body
        swatch.BorderSizePixel = 0
        swatch.ZIndex = 11
        swatch.Parent = row
        local ss = Instance.new("UIStroke")
        ss.Color = p.stroke
        ss.Thickness = 1.2
        ss.Parent = swatch

        if p.shape == "bar" then
            swatch.Size = UDim2.new(0, 30, 0, 11)
            swatch.Position = UDim2.new(0, 5, 0.5, -5)
            local sc = Instance.new("UICorner"); sc.CornerRadius = UDim.new(0, 3); sc.Parent = swatch
            for _, xPos in ipairs({10, 20}) do
                local t = Instance.new("Frame")
                t.Size = UDim2.new(0, 1, 1, 0)
                t.Position = UDim2.new(0, xPos, 0, 0)
                t.BackgroundColor3 = p.scoreC
                t.BorderSizePixel = 0
                t.ZIndex = 12
                t.Parent = swatch
            end
        else
            swatch.Size = UDim2.new(0, 20, 0, 20)
            swatch.Position = UDim2.new(0, 5, 0.5, -10)
            local sc = Instance.new("UICorner")
            sc.CornerRadius = (p.shape == "oval") and UDim.new(0.5, 0) or UDim.new(1, 0)
            sc.Parent = swatch
            if p.score then
                local tick = Instance.new("Frame")
                tick.Size = UDim2.new(1, 0, 0, 1.2)
                tick.AnchorPoint = Vector2.new(0.5, 0.5)
                tick.Position = UDim2.new(0.5, 0, 0.5, 0)
                tick.BackgroundColor3 = p.scoreC or p.stroke
                tick.BorderSizePixel = 0
                tick.ZIndex = 12
                tick.Parent = swatch
            end
        end

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Size = UDim2.new(1, -40, 1, 0)
        nameLbl.Position = UDim2.new(0, 38, 0, 0)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextSize = 11
        nameLbl.Text = p.name
        nameLbl.TextColor3 = Color3.fromRGB(200, 230, 255)
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextYAlignment = Enum.TextYAlignment.Center
        nameLbl.ZIndex = 11
        nameLbl.Parent = row

        row.MouseEnter:Connect(function()
            if currentPill ~= i then
                row.BackgroundColor3 = Color3.fromRGB(28, 28, 44)
            end
        end)
        row.MouseLeave:Connect(function()
            row.BackgroundColor3 = (currentPill == i)
                and Color3.fromRGB(10, 80, 160)
                or  Color3.fromRGB(22, 22, 34)
        end)
        row.MouseButton1Click:Connect(function()
            applyPill(i)
            refreshRowHighlights()
            panel.Visible = false
            selectorOpen = false
            selectorBtn.Text = "v"
            Notify("Crosshair: " .. p.name)
        end)
    end

    refreshRowHighlights()

    selectorBtn.MouseButton1Click:Connect(function()
        selectorOpen = not selectorOpen
        panel.Visible = selectorOpen
        selectorBtn.Text = selectorOpen and "^" or "v"
    end)

    UserInputService.InputBegan:Connect(function(inp, gp)
        if gp then return end
        if inp.KeyCode == Enum.KeyCode.RightAlt then
            crosshairVisible = not crosshairVisible
            pill.Visible = crosshairVisible
            selectorBtn.Visible = crosshairVisible
            if not crosshairVisible then
                panel.Visible = false
                selectorOpen = false
                selectorBtn.Text = "v"
            end
            Notify("Crosshair " .. (crosshairVisible and "shown" or "hidden"))
        end
    end)
end

-- End of script
