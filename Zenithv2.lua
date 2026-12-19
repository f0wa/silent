if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local uiParent = player:WaitForChild("PlayerGui")

local function runPrerequisite(url, name)
    local ok, result = pcall(function()
        local source = game:HttpGet(url)
        local runner = loadstring(source)
        assert(type(runner) == "function", name .. " source did not return executable code")
        return runner()
    end)

    if not ok then
        warn("[Zenith] " .. name .. " failed to initialize: " .. tostring(result))
    end
    return ok
end

do
    local ANTI_KICK_URL = "https://raw.githubusercontent.com/SUUUUUS00000/MEGGD-Anti-kick/refs/heads/main/MEGGD%20Best%20Anti-kick.lua"
    runPrerequisite(ANTI_KICK_URL, "Anti-kick")
end

local KeyVerified = true
local showMainUI = function() end

local WHITE = Color3.fromRGB(255, 255, 255)
local GREY = Color3.fromRGB(150, 150, 170)
local DARK = Color3.fromRGB(10, 10, 15)
local PANEL = Color3.fromRGB(15, 15, 22)
local PANEL2 = Color3.fromRGB(22, 22, 32)
local BLUE = Color3.fromRGB(155, 90, 255)
local PURPLE = Color3.fromRGB(160, 90, 255)

do
    local promptGui = Instance.new("ScreenGui")
    promptGui.Name = "ZenithPCClientPrompt"
    promptGui.ResetOnSpawn = false
    promptGui.IgnoreGuiInset = true
    promptGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    promptGui.Parent = uiParent

    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.35
    overlay.BorderSizePixel = 0
    overlay.Parent = promptGui

    local box = Instance.new("Frame")
    box.AnchorPoint = Vector2.new(0.5, 0.5)
    box.Position = UDim2.fromScale(0.5, 0.5)
    box.Size = UDim2.fromOffset(330, 190)
    box.BackgroundColor3 = PANEL
    box.BorderSizePixel = 0
    box.Parent = overlay
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(65, 65, 90)
    stroke.Thickness = 1.5
    stroke.Transparency = 0.25
    stroke.Parent = box

    local title = Instance.new("TextLabel")
    title.Position = UDim2.fromOffset(20, 18)
    title.Size = UDim2.new(1, -40, 0, 25)
    title.BackgroundTransparency = 1
    title.Text = "Fake PC Client"
    title.TextColor3 = WHITE
    title.Font = Enum.Font.GothamBold
    title.TextSize = 17
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = box

    local message = Instance.new("TextLabel")
    message.Position = UDim2.fromOffset(20, 52)
    message.Size = UDim2.new(1, -40, 0, 48)
    message.BackgroundTransparency = 1
    message.Text = "Do you want to use the Fake PC Client?"
    message.TextColor3 = Color3.fromRGB(190, 195, 210)
    message.Font = Enum.Font.Gotham
    message.TextSize = 11
    message.TextWrapped = true
    message.TextXAlignment = Enum.TextXAlignment.Left
    message.Parent = box

    local yes = Instance.new("TextButton")
    yes.Position = UDim2.fromOffset(20, 122)
    yes.Size = UDim2.new(0.5, -25, 0, 42)
    yes.BackgroundColor3 = PURPLE
    yes.BorderSizePixel = 0
    yes.AutoButtonColor = false
    yes.Text = "YES"
    yes.TextColor3 = WHITE
    yes.Font = Enum.Font.GothamBold
    yes.TextSize = 12
    yes.Parent = box
    Instance.new("UICorner", yes).CornerRadius = UDim.new(0, 9)

    local no = Instance.new("TextButton")
    no.Position = UDim2.new(0.5, 5, 0, 122)
    no.Size = UDim2.new(0.5, -25, 0, 42)
    no.BackgroundColor3 = PANEL2
    no.BorderSizePixel = 0
    no.AutoButtonColor = false
    no.Text = "NO"
    no.TextColor3 = WHITE
    no.Font = Enum.Font.GothamBold
    no.TextSize = 12
    no.Parent = box
    Instance.new("UICorner", no).CornerRadius = UDim.new(0, 9)

    local choice = nil
    yes.MouseButton1Click:Connect(function() choice = true end)
    no.MouseButton1Click:Connect(function() choice = false end)

    repeat task.wait() until choice ~= nil
    promptGui:Destroy()

    if choice then
        local DEVICE_SPOOFER_URL = "https://raw.githubusercontent.com/yBloodz/Free-scripts/refs/heads/main/MVSD-DEVICE-SPOOFER"
        runPrerequisite(DEVICE_SPOOFER_URL, "Device Spoofer")
    end
end

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")

local LocalPlayer = player
local Camera = Workspace.CurrentCamera

local Config = {
    TrackingEnabled = false,
    Smoothness = 0.25,
    AimPart = "Head",
    FOVEnabled = true,
    FOVSize = 20,
    ShowAimButton = false,
    ShowSilentAimButton = false,
    ShowTriggerbotButton = false,
    SilentAimButtonLocked = false,
    TriggerbotButtonLocked = false,

    ESPEnabled = true,
    BoxESP = true,
    NameTags = false,
    HealthBar = false,
    Distance = false,
    BoxColor = Color3.fromRGB(255, 80, 80),

    WallCheck = true,

    BigHead = false,
    BigHeadSize = 5,
    Fly = false,
    FlySpeed = 10,
    SpeedHack = false,
    WalkSpeedValue = 16,
    NoClip = false,
    InfiniteJump = false,
    HitboxExpander = false,
    HitboxSize = 10,

    TeleportEnabled = false,
    TrackingKey = Enum.KeyCode.Z,

    ViewCameraTP = false,
    CameraTPActive = false,
    CameraTPOriginalType = nil,
    CameraTPOriginalSubject = nil,
    CameraTPOriginalCFrame = nil,
    CameraTPSpeed = 140,
    CameraTPSensitivity = 0.40,
    CameraTPButtonLocked = false,
    SpectateEnabled = false,
    SpectateActive = false,
    SpectateTarget = nil,

    DiscordLink = "https://discord.gg/XrTdN9umb",
    TikTokLink = "https://www.tiktok.com/@nstrscript2",
    YouTubeLink = "https://www.youtube.com/@s1rcxlotus",

    SilentAimHK = false,
    SA2_TargetPart = "Head",
    SA2_TeamTarget = "Enemies",
    SA2_Wallcheck = false,
    SA2_Wallbang = false,
    SA2_BulletTeleport = false,
    SA2_HitChance = 100,
    SA2_HeadshotChance = 100,
    SA2_FovRadius = 100,
    SA2_FovVisible = true,
    SA2_FovTransparency = 0.90,
    SA2_FovColor = Color3.fromRGB(160, 90, 255),
    SA2_FovTargetColor = Color3.fromRGB(160, 90, 255),
    SA2_ThreeSixtyMode = false,
    SA2_TargetRange = 500,
    SA2_Prediction = 0,
    SA2_GetTarget = "Closest",
    SA2_AimMethods = {"Raycast"},
    SA2_RemoteNames = {"hit", "bullet", "projectile", "hitscan"},
    SA2_Key = Enum.KeyCode.R,

    Triggerbot = false,
    TriggerbotRate = 100,
    TriggerbotInterval = 0.01,
    TriggerbotFOV = 10,
    TriggerbotFOVVisible = false,
    TriggerbotFOVColor = Color3.fromRGB(160, 90, 255),
    TriggerbotFOVTargetColor = Color3.fromRGB(160, 90, 255),
    TriggerbotFOVTransparency = 0.90,
}

local Connections = {}
local ESP = {}
local ESPFolder = Workspace:FindFirstChild("ZenithESP")
if not ESPFolder then
    ESPFolder = Instance.new("Folder")
    ESPFolder.Name = "ZenithESP"
    ESPFolder.Parent = Workspace
end

local function connect(signal, callback)
    local c = signal:Connect(callback)
    table.insert(Connections, c)
    return c
end

local function notify(text)
    local gui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not gui then return end

    local holder = gui:FindFirstChild("PlayerToolNotifications")
    if not holder then return end

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 260, 0, 40)
    label.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
    label.BackgroundTransparency = 0.05
    label.BorderSizePixel = 0
    label.TextColor3 = Color3.fromRGB(240, 243, 250)
    label.TextSize = 13
    label.Font = Enum.Font.GothamMedium
    label.Text = text
    label.Parent = holder

    Instance.new("UICorner", label).CornerRadius = UDim.new(0, 10)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(155, 90, 255)
    stroke.Transparency = 0.3
    stroke.Parent = label

    local list = holder:FindFirstChildOfClass("UIListLayout")
    if list then
        label.LayoutOrder = math.floor(os.clock() * 1000)
    end

    task.delay(2.5, function()
        if label.Parent then
            TweenService:Create(label, TweenInfo.new(0.25), {
                BackgroundTransparency = 1,
                TextTransparency = 1
            }):Play()
            task.wait(0.3)
            label:Destroy()
        end
    end)
end

local function getCharacter(player)
    if not player then return nil end
    local character = player.Character
    if not character or not character.Parent then return nil end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")

    if not humanoid or humanoid.Health <= 0 or not root then
        return nil
    end

    return character, humanoid, root
end

local function getAimPart(character)
    if Config.AimPart == "Head" then
        return character:FindFirstChild("Head")
    elseif Config.AimPart == "Torso" then
        return character:FindFirstChild("UpperTorso")
            or character:FindFirstChild("Torso")
            or character:FindFirstChild("HumanoidRootPart")
    else
        return character:FindFirstChild("HumanoidRootPart")
    end
end

local function isEnemy(player)
    if not player or player == LocalPlayer then
        return false
    end
    return true
end

local function hasLineOfSight(character, targetPart)
    if not Config.WallCheck then
        return true
    end

    local origin = Camera.CFrame.Position
    local direction = targetPart.Position - origin

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {
        LocalPlayer.Character,
        character
    }
    params.IgnoreWater = true

    local result = Workspace:Raycast(origin, direction, params)
    return result == nil
end

local function getTarget(fovRadius)
    local center = Camera.ViewportSize / 2
    local bestPlayer = nil
    local bestDistance = math.huge
    fovRadius = fovRadius or Config.FOVSize

    for _, player in ipairs(Players:GetPlayers()) do
        local character = getCharacter(player)

        if character and isEnemy(player) then
            local part = getAimPart(character)

            if part then
                local screenPosition, visible = Camera:WorldToViewportPoint(part.Position)

                if visible and screenPosition.Z > 0 then
                    local dx = screenPosition.X - center.X
                    local dy = screenPosition.Y - center.Y
                    local distance = math.sqrt(dx * dx + dy * dy)

                    if distance <= fovRadius and distance < bestDistance then
                        if hasLineOfSight(character, part) then
                            bestDistance = distance
                            bestPlayer = player
                        end
                    end
                end
            end
        end
    end

    return bestPlayer
end

local TriggerbotLastShot = 0
local TriggerbotFOVCircle = nil
local TriggerbotFOVStroke = nil

local function triggerbotShoot()
    local now = os.clock()
    if now - TriggerbotLastShot < Config.TriggerbotInterval then
        return
    end

    local character = LocalPlayer.Character
    if not character then return end

    local tool = character:FindFirstChildOfClass("Tool")
    if not tool then return end

    TriggerbotLastShot = now
    pcall(function()
        tool:Activate()
    end)

    task.delay(0.03, function()
        if tool and tool.Parent == character then
            pcall(function()
                tool:Deactivate()
            end)
        end
    end)
end

connect(RunService.Heartbeat, function()
    if not KeyVerified or not Config.Triggerbot then
        if TriggerbotFOVCircle then TriggerbotFOVCircle.Visible = false end
        return
    end

    local target = getTarget(Config.TriggerbotFOV)

    if TriggerbotFOVCircle and TriggerbotFOVStroke then
        local camera = Workspace.CurrentCamera
        if camera and Config.TriggerbotFOVVisible then
            local viewport = camera.ViewportSize
            TriggerbotFOVCircle.Position = UDim2.fromOffset(viewport.X / 2, viewport.Y / 2)
            TriggerbotFOVCircle.Size = UDim2.fromOffset(Config.TriggerbotFOV * 2, Config.TriggerbotFOV * 2)
            TriggerbotFOVCircle.Visible = true
            TriggerbotFOVStroke.Color = Config.TriggerbotFOVColor
            TriggerbotFOVStroke.Transparency = 1 - math.clamp(Config.TriggerbotFOVTransparency, 0, 1)
        else
            TriggerbotFOVCircle.Visible = false
        end
    end

    if target then
        triggerbotShoot()
    end
end)

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("PlayerVisualizationTool")
if old then
    old:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PlayerVisualizationTool"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = false
ScreenGui.Parent = PlayerGui

TriggerbotFOVCircle = Instance.new("Frame")
TriggerbotFOVCircle.Name = "TriggerbotFOV"
TriggerbotFOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
TriggerbotFOVCircle.BackgroundTransparency = 1
TriggerbotFOVCircle.BorderSizePixel = 0
TriggerbotFOVCircle.Size = UDim2.fromOffset(Config.TriggerbotFOV * 2, Config.TriggerbotFOV * 2)
TriggerbotFOVCircle.Visible = false
TriggerbotFOVCircle.Parent = ScreenGui
Instance.new("UICorner", TriggerbotFOVCircle).CornerRadius = UDim.new(1, 0)

TriggerbotFOVStroke = Instance.new("UIStroke")
TriggerbotFOVStroke.Thickness = 1
TriggerbotFOVStroke.Color = Config.TriggerbotFOVColor
TriggerbotFOVStroke.Transparency = 1 - Config.TriggerbotFOVTransparency
TriggerbotFOVStroke.Parent = TriggerbotFOVCircle

showMainUI = function()
    ScreenGui.Enabled = true
end

local NotificationHolder = Instance.new("Frame")
NotificationHolder.Name = "PlayerToolNotifications"
NotificationHolder.AnchorPoint = Vector2.new(1, 1)
NotificationHolder.Position = UDim2.new(1, -16, 1, -16)
NotificationHolder.Size = UDim2.new(0, 260, 0, 200)
NotificationHolder.BackgroundTransparency = 1
NotificationHolder.Parent = ScreenGui

local notificationLayout = Instance.new("UIListLayout")
notificationLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
notificationLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
notificationLayout.Padding = UDim.new(0, 8)
notificationLayout.Parent = NotificationHolder

local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOVCircle"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Size = UDim2.fromOffset(Config.FOVSize * 2, Config.FOVSize * 2)
FOVCircle.Parent = ScreenGui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = FOVCircle

local fovStroke = Instance.new("UIStroke")
fovStroke.Thickness = 1.5
fovStroke.Color = Color3.fromRGB(155, 90, 255)
fovStroke.Transparency = 0.2
fovStroke.Parent = FOVCircle

local AimToggle = Instance.new("TextButton")
AimToggle.Name = "AimToggle"
AimToggle.AnchorPoint = Vector2.new(0, 1)
AimToggle.Position = UDim2.new(0, 75, 1, -15)
AimToggle.Size = UDim2.fromOffset(48, 48)
AimToggle.BackgroundColor3 = Config.TrackingEnabled
    and Color3.fromRGB(145, 75, 235)
    or Color3.fromRGB(235, 65, 65)
AimToggle.Text = "AIM"
AimToggle.TextColor3 = Color3.new(1, 1, 1)
AimToggle.TextSize = 11
AimToggle.Font = Enum.Font.GothamBold
AimToggle.AutoButtonColor = false
AimToggle.Visible = Config.ShowAimButton
AimToggle.Parent = ScreenGui
Instance.new("UICorner", AimToggle).CornerRadius = UDim.new(0, 12)

local aimButtonLocked = false
local lockPanelOpen = false

local aimDragging = false
local aimDragStart
local aimStartPosition
local aimMoved = false

connect(AimToggle.InputBegan, function(input)
    if aimButtonLocked then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        aimDragging = true
        aimMoved = false
        aimDragStart = input.Position
        aimStartPosition = AimToggle.Position

        local changed
        changed = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                aimDragging = false
                changed:Disconnect()
            end
        end)
    end
end)

connect(UserInputService.InputChanged, function(input)
    if not aimButtonLocked and aimDragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - aimDragStart

        if math.abs(delta.X) > 4 or math.abs(delta.Y) > 4 then
            aimMoved = true
        end

        local targetPosition = UDim2.new(
            aimStartPosition.X.Scale,
            aimStartPosition.X.Offset + delta.X,
            aimStartPosition.Y.Scale,
            aimStartPosition.Y.Offset + delta.Y
        )
        AimToggle.Position = AimToggle.Position:Lerp(targetPosition, 0.32)
    end
end)

local hideMainMenu

local Main = Instance.new("Frame")
Main.Name = "MainWindow"
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.Size = UDim2.fromOffset(410, 305)
Main.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(50, 60, 85)
MainStroke.Thickness = 1.2
MainStroke.Parent = Main

local Scale = Instance.new("UIScale")
Scale.Scale = 1
Scale.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 58)
Header.BackgroundColor3 = Color3.fromRGB(19, 22, 31)
Header.BorderSizePixel = 0
Header.Parent = Main

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 14)
headerCorner.Parent = Header

local HeaderFix = Instance.new("Frame")
HeaderFix.Position = UDim2.new(0, 0, 1, -10)
HeaderFix.Size = UDim2.new(1, 0, 0, 10)
HeaderFix.BackgroundColor3 = Color3.fromRGB(19, 22, 31)
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Position = UDim2.fromOffset(18, 9)
HeaderTitle.Size = UDim2.new(1, -80, 0, 24)
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.Text = "Zenith Hub"
HeaderTitle.TextColor3 = Color3.fromRGB(250, 252, 255)
HeaderTitle.TextSize = 18
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = Header

local HeaderSub = Instance.new("TextLabel")
HeaderSub.BackgroundTransparency = 1
HeaderSub.Position = UDim2.fromOffset(19, 32)
HeaderSub.Size = UDim2.new(1, -80, 0, 16)
HeaderSub.Font = Enum.Font.Gotham
HeaderSub.Text = "developed by s1rcxlotus"
HeaderSub.TextColor3 = Color3.fromRGB(120, 130, 155)
HeaderSub.TextSize = 10
HeaderSub.TextXAlignment = Enum.TextXAlignment.Left
HeaderSub.Parent = Header

local HideButton = Instance.new("TextButton")
HideButton.Name = "HideButton"
HideButton.AnchorPoint = Vector2.new(1, 0.5)
HideButton.Position = UDim2.new(1, -14, 0.5, 0)
HideButton.Size = UDim2.fromOffset(34, 34)
HideButton.BackgroundColor3 = Color3.fromRGB(26, 30, 42)
HideButton.Text = "—"
HideButton.TextColor3 = Color3.fromRGB(220, 225, 240)
HideButton.TextSize = 16
HideButton.Font = Enum.Font.GothamBold
HideButton.AutoButtonColor = false
HideButton.Active = true
HideButton.ZIndex = 20
HideButton.Parent = Header
Instance.new("UICorner", HideButton).CornerRadius = UDim.new(0, 10)

connect(HideButton.Activated, function()
    hideMainMenu()
end)

local dragging = false
local dragStart
local startPosition

connect(Header.InputBegan, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        local changed
        changed = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                changed:Disconnect()
            end
        end)
    end
end)

connect(UserInputService.InputChanged, function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        local targetPosition = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
        Main.Position = Main.Position:Lerp(targetPosition, 0.28)
    end
end)

local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(12, 68)
Sidebar.Size = UDim2.fromOffset(102, 225)
Sidebar.BackgroundTransparency = 1
Sidebar.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.Padding = UDim.new(0, 8)
TabLayout.Parent = Sidebar

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(124, 68)
Content.Size = UDim2.new(1, -136, 1, -78)
Content.BackgroundColor3 = Color3.fromRGB(17, 20, 28)
Content.BorderSizePixel = 0
Content.ClipsDescendants = true
Content.CanvasSize = UDim2.fromOffset(0, 0)
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.ScrollingDirection = Enum.ScrollingDirection.Y
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Color3.fromRGB(155, 90, 255)
Content.Active = true
Content.ScrollBarImageTransparency = 0.3
Content.ScrollingEnabled = true
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 10)

local updateRealHitbox

local Tabs = {}
local CurrentTab

local function clearContent()
    for _, child in ipairs(Content:GetChildren()) do
        if not child:IsA("UICorner") then
            child:Destroy()
        end
    end
end

local LucideIcons
pcall(function()
    local source = game:HttpGet(
        "https://raw.githubusercontent.com/deividcomsono/lucide-roblox-direct/refs/heads/main/source.lua"
    )
    LucideIcons = loadstring(source)()
end)

local function getLucideAsset(iconName)
    if not LucideIcons or type(LucideIcons.GetAsset) ~= "function" then
        return nil
    end

    local ok, asset = pcall(LucideIcons.GetAsset, iconName)
    if not ok or type(asset) ~= "table" then
        return nil
    end

    return asset
end

local function createFallbackIcon(parent, iconName)
    local holder = Instance.new("Frame")
    holder.Name = "Icon"
    holder.Position = UDim2.fromOffset(10, 8)
    holder.Size = UDim2.fromOffset(20, 20)
    holder.BackgroundTransparency = 1
    holder.Parent = parent

    local strokeColor = Color3.fromRGB(185, 190, 215)
    local thickness = 1.7

    local function line(a, b)
        local f = Instance.new("Frame")
        f.BorderSizePixel = 0
        f.BackgroundColor3 = strokeColor
        f.AnchorPoint = Vector2.new(0, 0.5)
        f.Position = UDim2.fromScale(a[1], a[2])

        local dx, dy = b[1] - a[1], b[2] - a[2]
        local len = math.sqrt(dx * dx + dy * dy)

        f.Size = UDim2.new(0, len * 20, 0, thickness)
        f.Rotation = math.deg(math.atan2(dy, dx))
        f.Parent = holder
    end

    local function circle(pos, size, filled)
        local f = Instance.new("Frame")
        f.BorderSizePixel = 0
        f.BackgroundTransparency = filled and 0 or 1
        f.BackgroundColor3 = strokeColor
        f.Position = UDim2.fromScale(pos[1], pos[2])
        f.Size = UDim2.fromScale(size, size)
        f.Parent = holder

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(1, 0)
        c.Parent = f

        if not filled then
            local s = Instance.new("UIStroke")
            s.Color = strokeColor
            s.Thickness = thickness
            s.Parent = f
        end
    end

    if iconName == "crosshair" then
        circle({0.25, 0.25}, 0.50, false)
        circle({0.44, 0.44}, 0.12, true)
        line({0.50, 0.02}, {0.50, 0.23})
        line({0.50, 0.77}, {0.50, 0.98})
        line({0.02, 0.50}, {0.23, 0.50})
        line({0.77, 0.50}, {0.98, 0.50})

    elseif iconName == "eye" then
        line({0.08, 0.50}, {0.28, 0.28})
        line({0.28, 0.28}, {0.50, 0.20})
        line({0.50, 0.20}, {0.72, 0.28})
        line({0.72, 0.28}, {0.92, 0.50})
        line({0.92, 0.50}, {0.72, 0.72})
        line({0.72, 0.72}, {0.50, 0.80})
        line({0.50, 0.80}, {0.28, 0.72})
        line({0.28, 0.72}, {0.08, 0.50})
        circle({0.41, 0.41}, 0.18, false)

    elseif iconName == "globe-2" or iconName == "globe" then

    elseif iconName == "user-round" or iconName == "user" then
        circle({0.36, 0.08}, 0.28, false)

        local body = Instance.new("Frame")
        body.BorderSizePixel = 0
        body.BackgroundTransparency = 1
        body.Position = UDim2.fromScale(0.17, 0.46)
        body.Size = UDim2.fromScale(0.66, 0.44)
        body.Parent = holder

        local s = Instance.new("UIStroke")
        s.Color = strokeColor
        s.Thickness = thickness
        s.Parent = body

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(1, 0)
        c.Parent = body

    elseif iconName == "info" or iconName == "badge-info" then
        circle({0.12, 0.12}, 0.76, false)
        circle({0.465, 0.25}, 0.07, true)
        line({0.50, 0.40}, {0.50, 0.73})
    end

    return holder
end

local function createTabIcon(parent, iconName)
    local holder = Instance.new("ImageLabel")
    holder.Name = "Icon"
    holder.Position = UDim2.fromOffset(10, 8)
    holder.Size = UDim2.fromOffset(20, 20)
    holder.BackgroundTransparency = 1
    holder.ScaleType = Enum.ScaleType.Fit
    holder.ImageColor3 = Color3.fromRGB(185, 190, 215)
    holder.Parent = parent

    if iconName == "globe" then
        holder.Image = "rbxassetid://10723404337"
        return holder
    end

    local asset = getLucideAsset(iconName)

    if asset then
        local image = asset.Url
        local id = asset.Id or asset.id

        if not image and id then
            image = "rbxassetid://" .. tostring(id)
        end

        if image then
            holder.Image = image

            local rectOffset = asset.ImageRectOffset or asset.imageRectOffset
            local rectSize = asset.ImageRectSize or asset.imageRectSize

            if rectOffset and rectSize then
                holder.ImageRectOffset = rectOffset
                holder.ImageRectSize = rectSize
            end

            return holder
        end
    end

    holder:Destroy()
    return createFallbackIcon(parent, iconName)
end

local function createTabButton(name, iconName)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 36)
    button.BackgroundColor3 = Color3.fromRGB(21, 25, 35)
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.Text = ""
    button.Parent = Sidebar

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)

    createTabIcon(button, iconName)

    local textLabel = Instance.new("TextLabel")
    textLabel.Name = "Label"
    textLabel.Position = UDim2.fromOffset(35, 0)
    textLabel.Size = UDim2.new(1, -41, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = name
    textLabel.TextColor3 = Color3.fromRGB(140, 150, 175)
    textLabel.TextSize = 11
    textLabel.Font = Enum.Font.GothamMedium
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.Parent = button

    Tabs[name] = button
    return button
end

local function selectTab(name, builder)
    CurrentTab = name

    for tabName, button in pairs(Tabs) do
        local active = tabName == name
        local textColor = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 150, 175)
        button.BackgroundColor3 = active and Color3.fromRGB(125, 65, 205) or Color3.fromRGB(21, 25, 35)

        local label = button:FindFirstChild("Label")
        if label then
            label.TextColor3 = textColor
        end
    end

    clearContent()
    Content.CanvasPosition = Vector2.new(0, 0)
    builder()
end

local function addPadding(parent)
    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 12)
    padding.PaddingBottom = UDim.new(0, 12)
    padding.PaddingLeft = UDim.new(0, 12)
    padding.PaddingRight = UDim.new(0, 12)
    padding.Parent = parent
end

local function createContentLayout()
    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 8)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = Content

    addPadding(Content)
    return list
end

local function createSection(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 24)
    label.BackgroundTransparency = 1
    label.Text = string.upper(text)
    label.TextColor3 = Color3.fromRGB(165, 90, 255)
    label.TextSize = 10
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Content
    return label
end

local function createToggle(text, value, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 34)
    button.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.Text = ""
    button.Parent = Content

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local check = Instance.new("Frame")
    check.Position = UDim2.fromOffset(10, 8)
    check.Size = UDim2.fromOffset(18, 18)
    check.BackgroundColor3 = value and Color3.fromRGB(145, 75, 235)
        or Color3.fromRGB(38, 43, 56)
    check.BorderSizePixel = 0
    check.Parent = button
    Instance.new("UICorner", check).CornerRadius = UDim.new(0, 5)

    local checkText = Instance.new("TextLabel")
    checkText.Size = UDim2.fromScale(1, 1)
    checkText.BackgroundTransparency = 1
    checkText.Text = value and "✓" or ""
    checkText.TextColor3 = Color3.new(1, 1, 1)
    checkText.Font = Enum.Font.GothamBold
    checkText.TextSize = 12
    checkText.Parent = check

    local label = Instance.new("TextLabel")
    label.Position = UDim2.fromOffset(38, 0)
    label.Size = UDim2.new(1, -46, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 225, 235)
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    local state = value

    connect(button.MouseButton1Click, function()
        state = not state
        TweenService:Create(check, TweenInfo.new(0.15), {
            BackgroundColor3 = state and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
        }):Play()
        checkText.Text = state and "✓" or ""

        callback(state)
    end)

    return button
end

local function createSimpleToggle(text, value, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 42)
    holder.BackgroundTransparency = 1
    holder.Parent = Content

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.Text = ""
    button.Parent = holder
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local check = Instance.new("Frame")
    check.Position = UDim2.fromOffset(10, 12)
    check.Size = UDim2.fromOffset(18, 18)
    check.BackgroundColor3 = value and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
    check.BorderSizePixel = 0
    check.Parent = button
    Instance.new("UICorner", check).CornerRadius = UDim.new(0, 5)

    local checkText = Instance.new("TextLabel")
    checkText.Size = UDim2.fromScale(1, 1)
    checkText.BackgroundTransparency = 1
    checkText.Text = value and "✓" or ""
    checkText.TextColor3 = Color3.new(1, 1, 1)
    checkText.Font = Enum.Font.GothamBold
    checkText.TextSize = 12
    checkText.Parent = check

    local label = Instance.new("TextLabel")
    label.Position = UDim2.fromOffset(38, 0)
    label.Size = UDim2.new(1, -46, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 225, 235)
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    local state = value

    connect(button.MouseButton1Click, function()
        state = not state
        check.BackgroundColor3 = state and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
        checkText.Text = state and "✓" or ""
        callback(state)
    end)

    return holder
end

local function createDropdown(text, options, selected, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.Text = ""
    button.Parent = Content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local title = Instance.new("TextLabel")
    title.Position = UDim2.fromOffset(12, 0)
    title.Size = UDim2.new(0.5, 0, 1, 0)
    title.BackgroundTransparency = 1
    title.Text = text
    title.TextColor3 = Color3.fromRGB(210, 215, 225)
    title.TextSize = 11
    title.Font = Enum.Font.GothamMedium
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = button

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Position = UDim2.new(0.4, 0, 0, 0)
    valueLabel.Size = UDim2.new(0.6, -12, 1, 0)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = selected
    valueLabel.TextColor3 = Color3.fromRGB(155, 90, 255)
    valueLabel.TextSize = 11
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = button

    local open = false
    local menu

    local function close()
        if menu then
            menu:Destroy()
            menu = nil
        end
        open = false
    end

    connect(button.MouseButton1Click, function()
        if open then
            close()
            return
        end

        open = true
        menu = Instance.new("Frame")
        menu.ZIndex = 50
        menu.ClipsDescendants = true
        menu.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
        menu.BorderSizePixel = 0
        menu.Parent = ScreenGui
        Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 8)

        local absPos = button.AbsolutePosition
        local absSize = button.AbsoluteSize
        menu.Position = UDim2.fromOffset(absPos.X, absPos.Y + absSize.Y + 4)
        menu.Size = UDim2.fromOffset(absSize.X, math.min(#options * 32, 160))

        local list = Instance.new("UIListLayout")
        list.Parent = menu

        for _, option in ipairs(options) do
            local optionButton = Instance.new("TextButton")
            optionButton.Size = UDim2.new(1, 0, 0, 32)
            optionButton.BackgroundTransparency = 1
            optionButton.Text = option
            optionButton.TextColor3 = Color3.fromRGB(220, 225, 235)
            optionButton.TextSize = 11
            optionButton.Font = Enum.Font.GothamMedium
            optionButton.ZIndex = 51
            optionButton.Parent = menu

            connect(optionButton.MouseButton1Click, function()
                selected = option
                valueLabel.Text = option
                callback(option)
                close()
            end)
        end
    end)

    return button
end

local function createSlider(text, min, max, step, value, callback, formatter)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 64)
    holder.BackgroundTransparency = 1
    holder.Parent = Content

    local label = Instance.new("TextLabel")
    label.Position = UDim2.fromOffset(2, 0)
    label.Size = UDim2.new(1, -4, 0, 22)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(225, 220, 240)
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder

    local valueLabel = Instance.new("TextLabel")
    valueLabel.AnchorPoint = Vector2.new(1, 0)
    valueLabel.Position = UDim2.new(1, -2, 0, 0)
    valueLabel.Size = UDim2.fromOffset(70, 22)
    valueLabel.BackgroundTransparency = 1
    valueLabel.TextColor3 = Color3.fromRGB(180, 125, 255)
    valueLabel.TextSize = 11
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = holder

    local bar = Instance.new("Frame")
    bar.Position = UDim2.fromOffset(2, 31)
    bar.Size = UDim2.new(1, -4, 0, 7)
    bar.BackgroundColor3 = Color3.fromRGB(43, 35, 58)
    bar.BorderSizePixel = 0
    bar.Active = true
    bar.Parent = holder
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(155, 75, 245)
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Size = UDim2.fromOffset(16, 16)
    knob.BackgroundColor3 = Color3.fromRGB(215, 180, 255)
    knob.BorderSizePixel = 0
    knob.Parent = bar
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local draggingSlider = false

    local function formatValue(v)
        if formatter then return formatter(v) end
        if step < 1 then return string.format("%.2f", v) end
        return tostring(math.floor(v + 0.5))
    end

    local function setValue(v)
        v = math.clamp(v, min, max)
        if step > 0 then
            v = min + math.floor((v - min) / step + 0.5) * step
            v = math.clamp(v, min, max)
        end

        local range = max - min
        local alpha = range == 0 and 0 or (v - min) / range
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        label.Text = text
        valueLabel.Text = formatValue(v)
        callback(v)
    end

    local function fromInput(input)
        local width = math.max(bar.AbsoluteSize.X, 1)
        local x = math.clamp(input.Position.X - bar.AbsolutePosition.X, 0, width)
        setValue(min + (max - min) * (x / width))
    end

    connect(bar.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = true
            fromInput(input)
        end
    end)

    connect(UserInputService.InputChanged, function(input)
        if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            fromInput(input)
        end
    end)

    connect(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = false
        end
    end)

    setValue(value)
    return holder
end

local MainTab = createTabButton("Main", "crosshair")
local VisualTab = createTabButton("ESP", "eye")
local GarapalTab = createTabButton("Mics", "globe")
local TeleportTab = createTabButton("Teleport", "user-round")
local AboutTab = createTabButton("About", "info")

-- ============================================================================
-- FIX 1: forward declarations (sa2SetEnabled, refreshSilentAimButton, refreshTriggerbotButton)
-- ============================================================================
local refreshAimModeVisibility
local sa2SetEnabled
local refreshSilentAimButton
local refreshTriggerbotButton

local function updateAimButtonState(enabled)
    Config.TrackingEnabled = enabled

    if enabled then
        if Config.SilentAimHK then
            sa2SetEnabled(false)
        end
        Config.SilentAimHK = false
        Config.Triggerbot = false
        if TriggerbotFOVCircle then
            TriggerbotFOVCircle.Visible = false
        end
        AimToggle.Text = "ON"
        AimToggle.BackgroundColor3 = Color3.fromRGB(145, 75, 235)
        notify("Aimbot ON")
    else
        AimToggle.Text = "AIM"
        AimToggle.BackgroundColor3 = Color3.fromRGB(235, 65, 65)
        notify("Aimbot OFF")
    end

    FOVCircle.Visible = enabled and Config.FOVEnabled
    if refreshSilentAimButton then refreshSilentAimButton() end
    if refreshTriggerbotButton then refreshTriggerbotButton() end
    if refreshAimModeVisibility then refreshAimModeVisibility() end
end

local SA2 = {
    targetPart = nil,
    targetPlayer = nil,
    namecallOld = nil,
    indexOld = nil,
    mouseHookActive = false,
    hookActive = false,
    fovCircle = nil,
    fovStroke = nil,
}

local function sa2Chance(chance)
    chance = tonumber(chance) or 100
    if chance >= 100 then return true end
    if chance <= 0 then return false end
    return math.random(1, 100) <= chance
end

local function sa2Character(target)
    if not target then return nil end
    if typeof(target) == "Instance" then
        if target:IsA("Player") then
            return target.Character
        elseif target:IsA("Model") then
            return target
        end
    end
    return nil
end

local function sa2Alive(target)
    local char = sa2Character(target)
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    return hum ~= nil and hum.Health > 0 and root ~= nil
end

local function sa2Part(target)
    local char = sa2Character(target)
    if not char then return nil end

    if Config.SA2_TargetPart == "Random" then
        if sa2Chance(Config.SA2_HeadshotChance) then
            return char:FindFirstChild("Head")
                or char:FindFirstChild("HumanoidRootPart")
        end
        return char:FindFirstChild("HumanoidRootPart")
            or char:FindFirstChild("Head")
    end

    return char:FindFirstChild(Config.SA2_TargetPart)
        or char:FindFirstChild("Head")
        or char:FindFirstChild("HumanoidRootPart")
end

local function sa2Enemy(player)
    if not player or player == LocalPlayer then return false end

    if Config.SA2_TeamTarget == "All" then
        return true
    end

    if Config.SA2_TeamTarget == "Teams" then
        if LocalPlayer.Team and player.Team then
            return LocalPlayer.Team == player.Team
        end
        return false
    end

    if LocalPlayer.Team and player.Team then
        return LocalPlayer.Team ~= player.Team
    end

    return true
end

local function sa2Visible(character, part)
    if not Config.SA2_Wallcheck then return true end
    if not character or not part then return false end

    local camera = Workspace.CurrentCamera
    if not camera then return false end

    local origin = camera.CFrame.Position
    local direction = part.Position - origin

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {
        LocalPlayer.Character,
        character
    }
    params.IgnoreWater = true

    return Workspace:Raycast(origin, direction, params) == nil
end

local function sa2PredictedPosition(part)
    if not part or not part.Parent then return nil end

    local prediction = tonumber(Config.SA2_Prediction) or 0
    prediction = math.clamp(prediction, 0, 0.5)

    if prediction <= 0 then
        return part.Position
    end

    local velocity = Vector3.zero
    pcall(function()
        velocity = part.AssemblyLinearVelocity
    end)

    return part.Position + (velocity * prediction)
end

local function sa2FindTarget()
    if not Config.SilentAimHK then
        return nil, nil
    end

    local camera = Workspace.CurrentCamera
    if not camera then return nil, nil end

    local center = Vector2.new(
        camera.ViewportSize.X / 2,
        camera.ViewportSize.Y / 2
    )

    local bestPlayer = nil
    local bestPart = nil
    local bestScore = math.huge
    local fovSq = (tonumber(Config.SA2_FovRadius) or 100) ^ 2
    local range = tonumber(Config.SA2_TargetRange) or 500
    local localCharacter = LocalPlayer.Character
    local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")

    if not localRoot then return nil, nil end

    for _, target in ipairs(game:GetService("Players"):GetPlayers()) do
        if sa2Enemy(target) and sa2Alive(target) then
            local character = target.Character
            local part = sa2Part(target)

            if character and part then
                local worldDistance = (part.Position - localRoot.Position).Magnitude

                if worldDistance <= range and sa2Visible(character, part) then
                    local screen, onScreen = camera:WorldToViewportPoint(part.Position)
                    local inFov = false
                    local screenDistance = math.huge

                    if Config.SA2_ThreeSixtyMode then
                        inFov = true
                    elseif onScreen and screen.Z > 0 then
                        local dx = screen.X - center.X
                        local dy = screen.Y - center.Y
                        screenDistance = dx * dx + dy * dy
                        inFov = screenDistance <= fovSq
                    end

                    if inFov then
                        local score
                        if Config.SA2_GetTarget == "Lowest Health" then
                            local hum = character:FindFirstChildOfClass("Humanoid")
                            score = hum and hum.Health or math.huge
                        else
                            score = Config.SA2_ThreeSixtyMode
                                and worldDistance
                                or screenDistance
                        end

                        if score < bestScore then
                            bestScore = score
                            bestPlayer = target
                            bestPart = part
                        end
                    end
                end
            end
        end
    end

    return bestPlayer, bestPart
end

local function sa2UpdateTarget()
    if not Config.SilentAimHK then
        SA2.targetPlayer = nil
        SA2.targetPart = nil
        return
    end

    local playerTarget, partTarget = sa2FindTarget()
    SA2.targetPlayer = playerTarget
    SA2.targetPart = partTarget
end

local function sa2RewriteValue(value, keyHint, targetPos, hitPart)
    local kind = typeof(value)
    keyHint = type(keyHint) == "string" and string.lower(keyHint) or ""

    if kind == "Vector3" then
        if keyHint == "direction"
            or keyHint == "lookvector"
            or keyHint == "dir"
            or keyHint == "aimdirection" then
            local delta = targetPos - value
            return delta.Magnitude > 0 and delta.Unit or value
        elseif keyHint == "hitposition"
            or keyHint == "hitpos"
            or keyHint == "endposition"
            or keyHint == "endpos"
            or keyHint == "targetposition" then
            return targetPos
        elseif Config.SA2_BulletTeleport
            and (keyHint == "origin"
                or keyHint == "start"
                or keyHint == "startpos"
                or keyHint == "startposition"
                or keyHint == "muzzleposition") then
            local delta = targetPos - value
            return delta.Magnitude > 0
                and targetPos - delta.Unit * 2
                or value
        end
        return value

    elseif kind == "CFrame" then
        if keyHint == "direction"
            or keyHint == "lookvector"
            or keyHint == "dir" then
            return CFrame.lookAt(value.Position, targetPos)
        elseif keyHint == "origin"
            or keyHint == "start"
            or keyHint == "startpos"
            or keyHint == "startposition" then
            if Config.SA2_BulletTeleport then
                local delta = targetPos - value.Position
                if delta.Magnitude > 0 then
                    return CFrame.new(targetPos - delta.Unit * 2)
                end
            end
            return value
        end
        return value

    elseif kind == "Ray" then
        local origin = value.Origin
        if Config.SA2_BulletTeleport then
            local delta = targetPos - origin
            if delta.Magnitude > 0 then
                origin = targetPos - delta.Unit * 2
            end
        end
        local delta = targetPos - origin
        return delta.Magnitude > 0
            and Ray.new(origin, delta.Unit * 1000)
            or value

    elseif kind == "table" then
        local out = {}
        local hasDirection = false
        local hasHitPosition = false
        local hasHitPart = false

        for key, child in pairs(value) do
            local hint = type(key) == "string" and string.lower(key) or ""
            out[key] = sa2RewriteValue(child, hint, targetPos, hitPart)

            if hint == "direction"
                or hint == "lookvector"
                or hint == "dir" then
                hasDirection = true
            elseif hint == "hitposition"
                or hint == "hitpos"
                or hint == "endposition"
                or hint == "endpos" then
                hasHitPosition = true
            elseif hint == "hitpart"
                or hint == "target" then
                hasHitPart = true
            end
        end

        if hasDirection and not hasHitPosition then
            out.hitPosition = targetPos
        end
        if hasDirection and not hasHitPart then
            out.hitPart = hitPart
        end

        if Config.SA2_Wallbang then
            for key in pairs(out) do
                local hint = type(key) == "string" and string.lower(key) or ""
                if hint == "hitthroughwall"
                    or hint == "ignorewalls"
                    or hint == "wallbang"
                    or hint == "penetrate" then
                    out[key] = true
                end
            end
        end

        return out
    end

    return value
end

local function sa2RewriteArguments(arguments, targetPos, hitPart)
    local newArgs = table.clone(arguments)

    for i, value in ipairs(newArgs) do
        local kind = typeof(value)

        if kind == "table" then
            newArgs[i] = sa2RewriteValue(value, nil, targetPos, hitPart)
        elseif kind == "Vector3" then
            local delta = targetPos - value
            if delta.Magnitude > 0 then
                newArgs[i] = delta.Unit * math.max(delta.Magnitude, 1)
            end
        elseif kind == "CFrame" then
            newArgs[i] = CFrame.lookAt(value.Position, targetPos)
        elseif kind == "Ray" then
            newArgs[i] = sa2RewriteValue(value, nil, targetPos, hitPart)
        end
    end

    return newArgs
end

local function sa2RemoteMatches(remote)
    if typeof(remote) ~= "Instance" then return false end
    if not (
        remote:IsA("RemoteEvent")
        or remote:IsA("RemoteFunction")
        or remote:IsA("UnreliableRemoteEvent")
    ) then
        return false
    end

    local remoteName = string.lower(remote.Name)
    for _, wanted in ipairs(Config.SA2_RemoteNames or {}) do
        if string.find(remoteName, string.lower(tostring(wanted)), 1, true) then
            return true
        end
    end

    return false
end

local function sa2RestoreHooks()
    if SA2.namecallOld and hookmetamethod then
        pcall(function()
            hookmetamethod(game, "__namecall", SA2.namecallOld)
        end)
        SA2.namecallOld = nil
    end

    if SA2.indexOld and hookmetamethod then
        pcall(function()
            hookmetamethod(game, "__index", SA2.indexOld)
        end)
        SA2.indexOld = nil
    end

    SA2.hookActive = false
    SA2.mouseHookActive = false
end

local function sa2InstallHooks()
    if SA2.hookActive then return end

    if type(hookmetamethod) ~= "function"
        or type(newcclosure) ~= "function"
        or type(getnamecallmethod) ~= "function"
        or type(checkcaller) ~= "function" then
        warn("[Zenith] SilentAim HK needs metamethod hook support.")
        return
    end

    SA2.namecallOld = hookmetamethod(game, "__namecall", newcclosure(function(...)
        local args = {...}

        if not Config.SilentAimHK then
            return SA2.namecallOld(...)
        end

        if Config._SA2HookBusy then
            return SA2.namecallOld(...)
        end

        if checkcaller() then
            return SA2.namecallOld(...)
        end

        local method = getnamecallmethod()
        local isRaycast = method == "Raycast"
        local isFire = method == "FireServer"
        local isInvoke = method == "InvokeServer"

        if not isRaycast and not isFire and not isInvoke then
            return SA2.namecallOld(...)
        end

        local enabledMethods = {}
        for _, name in ipairs(Config.SA2_AimMethods or {}) do
            enabledMethods[name] = true
        end

        if isRaycast and not enabledMethods.Raycast then
            return SA2.namecallOld(...)
        end
        if isFire and not enabledMethods.FireServer then
            return SA2.namecallOld(...)
        end
        if isInvoke and not enabledMethods.InvokeServer then
            return SA2.namecallOld(...)
        end

        if (isFire or isInvoke) and not sa2RemoteMatches(args[1]) then
            return SA2.namecallOld(...)
        end

        if not Config.SA2_ThreeSixtyMode
            and not sa2Chance(Config.SA2_HitChance) then
            return SA2.namecallOld(...)
        end

        local hitPart = SA2.targetPart
        if not hitPart or not hitPart.Parent then
            return SA2.namecallOld(...)
        end

        local targetPos = sa2PredictedPosition(hitPart)
        if not targetPos then
            return SA2.namecallOld(...)
        end

        if isRaycast then
            local origin = args[2]
            local direction = args[3]

            if typeof(origin) ~= "Vector3"
                or typeof(direction) ~= "Vector3" then
                return SA2.namecallOld(...)
            end

            if Config.SA2_BulletTeleport then
                local delta = targetPos - origin
                if delta.Magnitude > 0 then
                    local unit = delta.Unit
                    args[2] = targetPos - unit * 2
                    args[3] = unit * (delta.Magnitude + 2)
                end
            elseif Config.SA2_Wallbang then
                return {
                    Instance = hitPart,
                    Position = targetPos,
                    Normal = (targetPos - origin).Magnitude > 0
                        and (targetPos - origin).Unit
                        or Vector3.new(0, 1, 0),
                    Material = hitPart.Material,
                    Distance = (targetPos - origin).Magnitude
                }
            else
                local delta = targetPos - origin
                if delta.Magnitude > 0 then
                    args[3] = delta.Unit * direction.Magnitude
                end
            end

            return SA2.namecallOld(unpack(args))
        end

        local rewritten = sa2RewriteArguments(args, targetPos, hitPart)
        return SA2.namecallOld(unpack(rewritten))
    end))

    SA2.hookActive = true

    if not SA2.indexOld then
        SA2.indexOld = hookmetamethod(game, "__index", newcclosure(function(self, key)
            if not Config.SilentAimHK
                or Config._SA2HookBusy
                or checkcaller() then
                return SA2.indexOld(self, key)
            end

            local mouseMethodEnabled = false
            for _, aimMethod in ipairs(Config.SA2_AimMethods or {}) do
                if aimMethod == "Mouse.Hit" then
                    mouseMethodEnabled = true
                    break
                end
            end
            if not mouseMethodEnabled then
                return SA2.indexOld(self, key)
            end

            if self ~= LocalPlayer:GetMouse() then
                return SA2.indexOld(self, key)
            end

            local hitPart = SA2.targetPart
            if not hitPart or not hitPart.Parent then
                return SA2.indexOld(self, key)
            end

            local camera = Workspace.CurrentCamera
            local targetPos = sa2PredictedPosition(hitPart)
            if not camera or not targetPos then
                return SA2.indexOld(self, key)
            end

            if key == "Hit" then
                local direction = targetPos - camera.CFrame.Position
                if direction.Magnitude > 0 then
                    return CFrame.lookAt(targetPos, targetPos + direction.Unit)
                end
            elseif key == "Target" then
                return hitPart
            elseif key == "TargetFilter" then
                return nil
            elseif key == "UnitRay" then
                local direction = targetPos - camera.CFrame.Position
                if direction.Magnitude > 0 then
                    return Ray.new(camera.CFrame.Position, direction.Unit * (direction.Magnitude + 5))
                end
            elseif key == "X" then
                local point = camera:WorldToViewportPoint(targetPos)
                return point.X
            elseif key == "Y" then
                local point = camera:WorldToViewportPoint(targetPos)
                return point.Y
            end

            return SA2.indexOld(self, key)
        end))
        SA2.mouseHookActive = true
    end
end

-- ============================================================================
-- FIX 2: assign to the forward-declared local (no more shadow)
-- ============================================================================
sa2SetEnabled = function(enabled)
    Config.SilentAimHK = enabled

    if enabled then
        sa2InstallHooks()
        notify("Silent Aim ON")
    else
        SA2.targetPlayer = nil
        SA2.targetPart = nil
        notify("Silent Aim OFF")
    end
end

local refreshMainUI

local function createFeatureAimButton(name, text, position, getEnabled, setEnabled, isShown, setShown, isLocked, setLocked, onToggle)
    local button = Instance.new("TextButton")
    button.Name = name
    button.AnchorPoint = Vector2.new(0, 1)
    button.Position = position
    button.Size = UDim2.fromOffset(48, 48)
    button.BackgroundColor3 = getEnabled()
        and Color3.fromRGB(145, 75, 235)
        or Color3.fromRGB(235, 65, 65)
    button.Text = text .. "\n" .. (getEnabled() and "ON" or "OFF")
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 9
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Visible = isShown()
    button.Parent = ScreenGui
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 12)

    local dragging = false
    local dragStart
    local startPosition
    local moved = false

    connect(button.InputBegan, function(input)
        if isLocked() then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            moved = false
            dragStart = input.Position
            startPosition = button.Position

            local changed
            changed = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    changed:Disconnect()
                end
            end)
        end
    end)

    connect(UserInputService.InputChanged, function(input)
        if not isLocked() and dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart

            if math.abs(delta.X) > 4 or math.abs(delta.Y) > 4 then
                moved = true
            end

            local targetPosition = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
            button.Position = button.Position:Lerp(targetPosition, 0.32)
        end
    end)

    local function applyVisual(enabled)
        enabled = enabled == true
        button.Visible = isShown() == true
        button.Text = text .. "\n" .. (enabled and "ON" or "OFF")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(145, 75, 235)
            or Color3.fromRGB(235, 65, 65)
    end

    local function refresh()
        applyVisual(getEnabled() == true)
    end

    connect(button.MouseButton1Click, function()
        if moved then
            moved = false
            return
        end

        local nextState = not (getEnabled() == true)
        setEnabled(nextState)

        applyVisual(nextState)

        if onToggle then
            onToggle(nextState)
        end

        refresh()
        task.defer(function()
            refresh()
            task.defer(refresh)
        end)
    end)

    return button, refresh
end

-- ============================================================================
-- FIX 3: split declaration — assign to the forward-declared locals
-- ============================================================================
local SilentAimToggle
SilentAimToggle, refreshSilentAimButton = createFeatureAimButton(
    "SilentAimToggle",
    "SILENT",
    UDim2.new(0, 135, 1, -15),
    function() return Config.SilentAimHK end,
    function(v)
        if v then
            Config.TrackingEnabled = false
            Config.Triggerbot = false
            if TriggerbotFOVCircle then
                TriggerbotFOVCircle.Visible = false
            end
            updateAimButtonState(false)
        end
        sa2SetEnabled(v)
    end,
    function() return Config.ShowSilentAimButton end,
    function(v) Config.ShowSilentAimButton = v end,
    function() return Config.SilentAimButtonLocked end,
    function(v) Config.SilentAimButtonLocked = v end,
    function(v)
        if refreshSilentAimButton then refreshSilentAimButton() end
        if refreshAimModeVisibility then refreshAimModeVisibility() end
        task.defer(function()
            if refreshMainUI then refreshMainUI() end
        end)
    end
)

local TriggerbotToggle
TriggerbotToggle, refreshTriggerbotButton = createFeatureAimButton(
    "TriggerbotToggle",
    "TRIGGER",
    UDim2.new(0, 195, 1, -15),
    function() return Config.Triggerbot end,
    function(v)
        if v then
            Config.TrackingEnabled = false
            Config.SilentAimHK = false
            sa2SetEnabled(false)
            updateAimButtonState(false)
        end
        Config.Triggerbot = v
        if TriggerbotFOVCircle then
            TriggerbotFOVCircle.Visible = v and Config.TriggerbotFOVVisible
        end
        notify(v and "Triggerbot ON" or "Triggerbot OFF")
    end,
    function() return Config.ShowTriggerbotButton end,
    function(v) Config.ShowTriggerbotButton = v end,
    function() return Config.TriggerbotButtonLocked end,
    function(v) Config.TriggerbotButtonLocked = v end,
    function(v)
        if refreshTriggerbotButton then refreshTriggerbotButton() end
        if refreshAimModeVisibility then refreshAimModeVisibility() end
        task.defer(function()
            if refreshMainUI then refreshMainUI() end
        end)
    end
)

refreshAimModeVisibility = function()
    AimToggle.Visible = Config.ShowAimButton

    if SilentAimToggle then
        SilentAimToggle.Visible = Config.ShowSilentAimButton
    end

    if TriggerbotToggle then
        TriggerbotToggle.Visible = Config.ShowTriggerbotButton
    end

    AimToggle.Text = Config.TrackingEnabled and "ON" or "AIM"
    if Config.TrackingEnabled == true then
        AimToggle.BackgroundColor3 = Color3.fromRGB(145, 75, 235)
    else
        AimToggle.BackgroundColor3 = Color3.fromRGB(235, 65, 65)
    end

    if refreshSilentAimButton then refreshSilentAimButton() end
    if refreshTriggerbotButton then refreshTriggerbotButton() end
end

refreshAimModeVisibility()

connect(RunService.Heartbeat, function()
    if not Config.SilentAimHK then
        return
    end

    sa2UpdateTarget()
end)

do
    local gui = Instance.new("ScreenGui")
    gui.Name = "ZenithSilentAimFOV"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local circle = Instance.new("Frame")
    circle.Name = "FOV"
    circle.AnchorPoint = Vector2.new(0.5, 0.5)
    circle.BackgroundTransparency = 1
    circle.BorderSizePixel = 0
    circle.Visible = false
    circle.Parent = gui
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1
    stroke.Parent = circle

    SA2.fovCircle = circle
    SA2.fovStroke = stroke

    connect(RunService.Heartbeat, function()
        local camera = Workspace.CurrentCamera
        if not camera then return end

        local active = Config.SilentAimHK
            and Config.SA2_FovVisible
            and not Config.SA2_ThreeSixtyMode

        circle.Visible = active

        if active then
            local viewport = camera.ViewportSize
            circle.Position = UDim2.fromOffset(viewport.X / 2, viewport.Y / 2)
            circle.Size = UDim2.fromOffset(
                math.max(2, Config.SA2_FovRadius * 2),
                math.max(2, Config.SA2_FovRadius * 2)
            )

            stroke.Color = Config.SA2_FovColor
            stroke.Transparency = 1 - math.clamp(Config.SA2_FovTransparency, 0, 1)
        end
    end)
end

connect(UserInputService.InputBegan, function(input, processed)
    if processed then return end
    if input.KeyCode == Config.SA2_Key then
        sa2SetEnabled(not Config.SilentAimHK)
    end
end)

if Window and type(Window.OnDestroy) == "function" then
    pcall(function()
        Window:OnDestroy(function()
            pcall(function() sa2RestoreHooks() end)
        end)
    end)
end

local function createWarningMessage()
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 58)
    frame.BackgroundColor3 = Color3.fromRGB(58, 35, 82)
    frame.BorderSizePixel = 0
    frame.Parent = Content
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

    local title = Instance.new("TextLabel")
    title.Position = UDim2.fromOffset(12, 7)
    title.Size = UDim2.new(1, -24, 0, 17)
    title.BackgroundTransparency = 1
    title.Text = "Warning"
    title.TextColor3 = Color3.fromRGB(225, 200, 255)
    title.TextSize = 11
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = frame

    local message = Instance.new("TextLabel")
    message.Position = UDim2.fromOffset(12, 24)
    message.Size = UDim2.new(1, -24, 0, 28)
    message.BackgroundTransparency = 1
    message.Text = "Use at your own risk • Don't use your main account if you plan to use this cheat."
    message.TextColor3 = Color3.fromRGB(235, 230, 245)
    message.TextSize = 9
    message.Font = Enum.Font.Gotham
    message.TextWrapped = true
    message.TextXAlignment = Enum.TextXAlignment.Left
    message.TextYAlignment = Enum.TextYAlignment.Top
    message.Parent = frame

    return frame
end

local function buildMain()
    createContentLayout()

    createSection("Silent Aim & Aimbot & Triggerbot")

    if not Config.TrackingEnabled and not Config.Triggerbot then
        createSimpleToggle("Silent aim", Config.SilentAimHK, function(v)
            if v then
                Config.TrackingEnabled = false
                Config.Triggerbot = false
                if TriggerbotFOVCircle then
                    TriggerbotFOVCircle.Visible = false
                end
                updateAimButtonState(false)
            end
            sa2SetEnabled(v)
            if refreshSilentAimButton then refreshSilentAimButton() end
            if refreshTriggerbotButton then refreshTriggerbotButton() end
            if refreshAimModeVisibility then refreshAimModeVisibility() end
            task.defer(function()
                selectTab("Main", buildMain)
            end)
        end)
    end
    if Config.SilentAimHK then
        createSimpleToggle("Wall Check", Config.SA2_Wallcheck, function(v)
            Config.SA2_Wallcheck = v
        end)

        createSimpleToggle("Show FOV", Config.SA2_FovVisible, function(v)
            Config.SA2_FovVisible = v
        end)

        createSlider("FOV", 10, 500, 5, Config.SA2_FovRadius, function(v)
            Config.SA2_FovRadius = v
        end)

        do
            local holder = Instance.new("Frame")
            holder.Size = UDim2.new(1, 0, 0, 42)
            holder.BackgroundTransparency = 1
            holder.Parent = Content

            local showButton = Instance.new("TextButton")
            showButton.Size = UDim2.new(1, 0, 0, 42)
            showButton.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
            showButton.BorderSizePixel = 0
            showButton.AutoButtonColor = false
            showButton.Text = ""
            showButton.Parent = holder
            Instance.new("UICorner", showButton).CornerRadius = UDim.new(0, 8)

            local check = Instance.new("Frame")
            check.Position = UDim2.fromOffset(10, 12)
            check.Size = UDim2.fromOffset(18, 18)
            check.BackgroundColor3 = Config.ShowSilentAimButton and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
            check.BorderSizePixel = 0
            check.Parent = showButton
            Instance.new("UICorner", check).CornerRadius = UDim.new(0, 5)

            local checkText = Instance.new("TextLabel")
            checkText.Size = UDim2.fromScale(1, 1)
            checkText.BackgroundTransparency = 1
            checkText.Text = Config.ShowSilentAimButton and "✓" or ""
            checkText.TextColor3 = Color3.new(1, 1, 1)
            checkText.Font = Enum.Font.GothamBold
            checkText.TextSize = 12
            checkText.Parent = check

            local showLabel = Instance.new("TextLabel")
            showLabel.Position = UDim2.fromOffset(38, 0)
            showLabel.Size = UDim2.new(1, -48, 1, 0)
            showLabel.BackgroundTransparency = 1
            showLabel.Text = "Show Aim Button"
            showLabel.TextColor3 = Color3.fromRGB(220, 225, 235)
            showLabel.TextSize = 12
            showLabel.Font = Enum.Font.GothamMedium
            showLabel.TextXAlignment = Enum.TextXAlignment.Left
            showLabel.Parent = showButton

            local arrowButton = Instance.new("TextButton")
            arrowButton.AnchorPoint = Vector2.new(1, 0.5)
            arrowButton.Position = UDim2.new(1, -8, 0.5, 0)
            arrowButton.Size = UDim2.fromOffset(34, 32)
            arrowButton.BackgroundColor3 = Color3.fromRGB(35, 27, 48)
            arrowButton.BorderSizePixel = 0
            arrowButton.AutoButtonColor = false
            arrowButton.Text = "›"
            arrowButton.TextColor3 = Color3.fromRGB(205, 175, 245)
            arrowButton.TextSize = 21
            arrowButton.Font = Enum.Font.GothamBold
            arrowButton.ZIndex = 3
            arrowButton.Parent = showButton
            Instance.new("UICorner", arrowButton).CornerRadius = UDim.new(0, 8)

            local lockOpen = false
            local lockRow = Instance.new("TextButton")
            lockRow.Position = UDim2.fromOffset(0, 47)
            lockRow.Size = UDim2.new(1, 0, 0, 38)
            lockRow.BackgroundColor3 = Color3.fromRGB(27, 23, 38)
            lockRow.BorderSizePixel = 0
            lockRow.AutoButtonColor = false
            lockRow.Text = ""
            lockRow.Visible = false
            lockRow.Parent = holder
            Instance.new("UICorner", lockRow).CornerRadius = UDim.new(0, 8)

            local lockLabel = Instance.new("TextLabel")
            lockLabel.Position = UDim2.fromOffset(38, 0)
            lockLabel.Size = UDim2.new(1, -84, 1, 0)
            lockLabel.BackgroundTransparency = 1
            lockLabel.Text = "SILENT button lock"
            lockLabel.TextColor3 = Color3.fromRGB(205, 210, 225)
            lockLabel.TextSize = 11
            lockLabel.Font = Enum.Font.GothamMedium
            lockLabel.TextXAlignment = Enum.TextXAlignment.Left
            lockLabel.Parent = lockRow

            local lockCheck = Instance.new("Frame")
            lockCheck.Position = UDim2.fromOffset(10, 10)
            lockCheck.Size = UDim2.fromOffset(18, 18)
            lockCheck.BackgroundColor3 = Config.SilentAimButtonLocked and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
            lockCheck.BorderSizePixel = 0
            lockCheck.Parent = lockRow
            Instance.new("UICorner", lockCheck).CornerRadius = UDim.new(0, 5)

            local lockCheckText = Instance.new("TextLabel")
            lockCheckText.Size = UDim2.fromScale(1, 1)
            lockCheckText.BackgroundTransparency = 1
            lockCheckText.Text = Config.SilentAimButtonLocked and "✓" or ""
            lockCheckText.TextColor3 = Color3.new(1, 1, 1)
            lockCheckText.Font = Enum.Font.GothamBold
            lockCheckText.TextSize = 12
            lockCheckText.Parent = lockCheck

            local function refreshSilentControls()
                check.BackgroundColor3 = Config.ShowSilentAimButton and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
                checkText.Text = Config.ShowSilentAimButton and "✓" or ""
                SilentAimToggle.Visible = Config.ShowSilentAimButton
                lockRow.Visible = Config.ShowSilentAimButton and lockOpen
                holder.Size = UDim2.new(1, 0, 0, lockRow.Visible and 89 or 42)
                arrowButton.Text = lockOpen and "⌄" or "›"
                lockCheck.BackgroundColor3 = Config.SilentAimButtonLocked and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
                lockCheckText.Text = Config.SilentAimButtonLocked and "✓" or ""
                if refreshSilentAimButton then refreshSilentAimButton() end
            end

            connect(showButton.MouseButton1Click, function()
                Config.ShowSilentAimButton = not Config.ShowSilentAimButton
                if not Config.ShowSilentAimButton then lockOpen = false end
                refreshSilentControls()
                if refreshAimModeVisibility then refreshAimModeVisibility() end
            end)

            connect(arrowButton.MouseButton1Click, function()
                if not Config.ShowSilentAimButton then return end
                lockOpen = not lockOpen
                refreshSilentControls()
            end)

            connect(lockRow.MouseButton1Click, function()
                Config.SilentAimButtonLocked = not Config.SilentAimButtonLocked
                refreshSilentControls()
                notify(Config.SilentAimButtonLocked and "SILENT button locked" or "SILENT button unlocked")
            end)

            refreshSilentControls()
        end
    end

    if not Config.SilentAimHK and not Config.Triggerbot then
        createSimpleToggle("Aimbot", Config.TrackingEnabled, function(v)
            if v then
                if Config.SilentAimHK then
                    sa2SetEnabled(false)
                end
                Config.SilentAimHK = false
                Config.Triggerbot = false
                if TriggerbotFOVCircle then
                    TriggerbotFOVCircle.Visible = false
                end
                sa2SetEnabled(false)
            end
            updateAimButtonState(v)
            if refreshSilentAimButton then refreshSilentAimButton() end
            if refreshTriggerbotButton then refreshTriggerbotButton() end
            if refreshAimModeVisibility then refreshAimModeVisibility() end
            task.defer(function()
                selectTab("Main", buildMain)
            end)
        end)
    end

    if Config.TrackingEnabled then
        do
            local holder = Instance.new("Frame")
            holder.Size = UDim2.new(1, 0, 0, 42)
            holder.BackgroundTransparency = 1
            holder.Parent = Content

            local showButton = Instance.new("TextButton")
            showButton.Size = UDim2.new(1, 0, 0, 42)
            showButton.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
            showButton.BorderSizePixel = 0
            showButton.AutoButtonColor = false
            showButton.Text = ""
            showButton.Parent = holder
            Instance.new("UICorner", showButton).CornerRadius = UDim.new(0, 8)

            local check = Instance.new("Frame")
            check.Position = UDim2.fromOffset(10, 12)
            check.Size = UDim2.fromOffset(18, 18)
            check.BackgroundColor3 = Config.ShowAimButton and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
            check.BorderSizePixel = 0
            check.Parent = showButton
            Instance.new("UICorner", check).CornerRadius = UDim.new(0, 5)

            local checkText = Instance.new("TextLabel")
            checkText.Size = UDim2.fromScale(1, 1)
            checkText.BackgroundTransparency = 1
            checkText.Text = Config.ShowAimButton and "✓" or ""
            checkText.TextColor3 = Color3.new(1, 1, 1)
            checkText.Font = Enum.Font.GothamBold
            checkText.TextSize = 12
            checkText.Parent = check

            local showLabel = Instance.new("TextLabel")
            showLabel.Position = UDim2.fromOffset(38, 0)
            showLabel.Size = UDim2.new(1, -82, 1, 0)
            showLabel.BackgroundTransparency = 1
            showLabel.Text = "Show Aim Button"
            showLabel.TextColor3 = Color3.fromRGB(220, 225, 235)
            showLabel.TextSize = 12
            showLabel.Font = Enum.Font.GothamMedium
            showLabel.TextXAlignment = Enum.TextXAlignment.Left
            showLabel.Parent = showButton

            local arrowButton = Instance.new("TextButton")
            arrowButton.AnchorPoint = Vector2.new(1, 0.5)
            arrowButton.Position = UDim2.new(1, -8, 0.5, 0)
            arrowButton.Size = UDim2.fromOffset(34, 32)
            arrowButton.BackgroundColor3 = Color3.fromRGB(35, 27, 48)
            arrowButton.BorderSizePixel = 0
            arrowButton.AutoButtonColor = false
            arrowButton.Text = "›"
            arrowButton.TextColor3 = Color3.fromRGB(205, 175, 245)
            arrowButton.TextSize = 21
            arrowButton.Font = Enum.Font.GothamBold
            arrowButton.Parent = showButton
            Instance.new("UICorner", arrowButton).CornerRadius = UDim.new(0, 8)

            local lockRow = Instance.new("TextButton")
            lockRow.Position = UDim2.fromOffset(0, 47)
            lockRow.Size = UDim2.new(1, 0, 0, 38)
            lockRow.BackgroundColor3 = Color3.fromRGB(27, 23, 38)
            lockRow.BorderSizePixel = 0
            lockRow.AutoButtonColor = false
            lockRow.Text = ""
            lockRow.Visible = false
            lockRow.Parent = holder
            Instance.new("UICorner", lockRow).CornerRadius = UDim.new(0, 8)

            local lockLabel = Instance.new("TextLabel")
            lockLabel.Position = UDim2.fromOffset(38, 0)
            lockLabel.Size = UDim2.new(1, -84, 1, 0)
            lockLabel.BackgroundTransparency = 1
            lockLabel.Text = "AIM button lock"
            lockLabel.TextColor3 = Color3.fromRGB(205, 210, 225)
            lockLabel.TextSize = 11
            lockLabel.Font = Enum.Font.GothamMedium
            lockLabel.TextXAlignment = Enum.TextXAlignment.Left
            lockLabel.Parent = lockRow

            local lockCheck = Instance.new("Frame")
            lockCheck.Position = UDim2.fromOffset(10, 10)
            lockCheck.Size = UDim2.fromOffset(18, 18)
            lockCheck.BackgroundColor3 = aimButtonLocked and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
            lockCheck.BorderSizePixel = 0
            lockCheck.Parent = lockRow
            Instance.new("UICorner", lockCheck).CornerRadius = UDim.new(0, 5)

            local lockCheckText = Instance.new("TextLabel")
            lockCheckText.Size = UDim2.fromScale(1, 1)
            lockCheckText.BackgroundTransparency = 1
            lockCheckText.Text = aimButtonLocked and "✓" or ""
            lockCheckText.TextColor3 = Color3.new(1, 1, 1)
            lockCheckText.Font = Enum.Font.GothamBold
            lockCheckText.TextSize = 12
            lockCheckText.Parent = lockCheck

            local function refreshShowAim()
                check.BackgroundColor3 = Config.ShowAimButton and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
                checkText.Text = Config.ShowAimButton and "✓" or ""
                AimToggle.Visible = Config.ShowAimButton
                lockRow.Visible = Config.ShowAimButton and lockPanelOpen
                holder.Size = UDim2.new(1, 0, 0, lockRow.Visible and 89 or 42)
                arrowButton.Text = lockPanelOpen and "⌄" or "›"
                lockCheck.BackgroundColor3 = aimButtonLocked and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
                lockCheckText.Text = aimButtonLocked and "✓" or ""
            end

            connect(showButton.MouseButton1Click, function()
                Config.ShowAimButton = not Config.ShowAimButton
                if not Config.ShowAimButton then lockPanelOpen = false end
                refreshShowAim()
            end)

            connect(arrowButton.MouseButton1Click, function()
                if not Config.ShowAimButton then return end
                lockPanelOpen = not lockPanelOpen
                refreshShowAim()
            end)

            connect(lockRow.MouseButton1Click, function()
                aimButtonLocked = not aimButtonLocked
                refreshShowAim()
                notify(aimButtonLocked and "AIM button locked" or "AIM button unlocked")
            end)

            refreshShowAim()
        end

        createSection("Aim Settings")
        createSlider("Smoothness", 0.1, 0.9, 0.05, Config.Smoothness, function(v)
            Config.Smoothness = v
        end, function(v) return string.format("%.2f", v) end)

        createSlider("FOV Size", 10, 500, 5, Config.FOVSize, function(v)
            Config.FOVSize = v
            FOVCircle.Size = UDim2.fromOffset(v * 2, v * 2)
        end)

        createSimpleToggle("Wall Check", Config.WallCheck, function(v)
            Config.WallCheck = v
        end)

        createDropdown("Aim Part", {"Head", "Torso", "(Soon)"}, Config.AimPart, function(v)
            Config.AimPart = v
        end)

        createSimpleToggle("Hide FOV Circle", not Config.FOVEnabled, function(v)
            Config.FOVEnabled = not v
            FOVCircle.Visible = Config.FOVEnabled and Config.TrackingEnabled
        end)
    end

    if not Config.SilentAimHK and not Config.TrackingEnabled then
        createSimpleToggle("Triggerbot", Config.Triggerbot, function(v)
            if v then
                Config.TrackingEnabled = false
                Config.SilentAimHK = false
                if TriggerbotFOVCircle then
                    TriggerbotFOVCircle.Visible = Config.TriggerbotFOVVisible
                end
                updateAimButtonState(false)
                sa2SetEnabled(false)
            end
            Config.Triggerbot = v
            if refreshTriggerbotButton then refreshTriggerbotButton() end
            if refreshSilentAimButton then refreshSilentAimButton() end
            if refreshAimModeVisibility then refreshAimModeVisibility() end
            if TriggerbotFOVCircle then
                TriggerbotFOVCircle.Visible = v and Config.TriggerbotFOVVisible
            end
            notify(v and "Triggerbot ON" or "Triggerbot OFF")
            task.defer(function()
                if CurrentTab == "Main" then
                    selectTab("Main", buildMain)
                end
            end)
        end)
    end

    if Config.Triggerbot then
        Config.TriggerbotRate = 100
        Config.TriggerbotInterval = 0.01

        createSimpleToggle("Show FOV", Config.TriggerbotFOVVisible, function(v)
            Config.TriggerbotFOVVisible = v
            if TriggerbotFOVCircle then
                TriggerbotFOVCircle.Visible = Config.Triggerbot and v
            end
        end)

        createSlider("FOV", 10, 500, 5, Config.TriggerbotFOV, function(v)
            Config.TriggerbotFOV = v
            if TriggerbotFOVCircle then
                TriggerbotFOVCircle.Size = UDim2.fromOffset(v * 2, v * 2)
            end
        end)

        do
            local holder = Instance.new("Frame")
            holder.Size = UDim2.new(1, 0, 0, 42)
            holder.BackgroundTransparency = 1
            holder.Parent = Content

            local showButton = Instance.new("TextButton")
            showButton.Size = UDim2.new(1, 0, 0, 42)
            showButton.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
            showButton.BorderSizePixel = 0
            showButton.AutoButtonColor = false
            showButton.Text = ""
            showButton.Parent = holder
            Instance.new("UICorner", showButton).CornerRadius = UDim.new(0, 8)

            local check = Instance.new("Frame")
            check.Position = UDim2.fromOffset(10, 12)
            check.Size = UDim2.fromOffset(18, 18)
            check.BackgroundColor3 = Config.ShowTriggerbotButton and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
            check.BorderSizePixel = 0
            check.Parent = showButton
            Instance.new("UICorner", check).CornerRadius = UDim.new(0, 5)

            local checkText = Instance.new("TextLabel")
            checkText.Size = UDim2.fromScale(1, 1)
            checkText.BackgroundTransparency = 1
            checkText.Text = Config.ShowTriggerbotButton and "✓" or ""
            checkText.TextColor3 = Color3.new(1, 1, 1)
            checkText.Font = Enum.Font.GothamBold
            checkText.TextSize = 12
            checkText.Parent = check

            local showLabel = Instance.new("TextLabel")
            showLabel.Position = UDim2.fromOffset(38, 0)
            showLabel.Size = UDim2.new(1, -48, 1, 0)
            showLabel.BackgroundTransparency = 1
            showLabel.Text = "Show Aim Button"
            showLabel.TextColor3 = Color3.fromRGB(220, 225, 235)
            showLabel.TextSize = 12
            showLabel.Font = Enum.Font.GothamMedium
            showLabel.TextXAlignment = Enum.TextXAlignment.Left
            showLabel.Parent = showButton

            local arrowButton = Instance.new("TextButton")
            arrowButton.AnchorPoint = Vector2.new(1, 0.5)
            arrowButton.Position = UDim2.new(1, -8, 0.5, 0)
            arrowButton.Size = UDim2.fromOffset(34, 32)
            arrowButton.BackgroundColor3 = Color3.fromRGB(35, 27, 48)
            arrowButton.BorderSizePixel = 0
            arrowButton.AutoButtonColor = false
            arrowButton.Text = "›"
            arrowButton.TextColor3 = Color3.fromRGB(205, 175, 245)
            arrowButton.TextSize = 21
            arrowButton.Font = Enum.Font.GothamBold
            arrowButton.ZIndex = 3
            arrowButton.Parent = showButton
            Instance.new("UICorner", arrowButton).CornerRadius = UDim.new(0, 8)

            local lockOpen = false
            local lockRow = Instance.new("TextButton")
            lockRow.Position = UDim2.fromOffset(0, 47)
            lockRow.Size = UDim2.new(1, 0, 0, 38)
            lockRow.BackgroundColor3 = Color3.fromRGB(27, 23, 38)
            lockRow.BorderSizePixel = 0
            lockRow.AutoButtonColor = false
            lockRow.Text = ""
            lockRow.Visible = false
            lockRow.Parent = holder
            Instance.new("UICorner", lockRow).CornerRadius = UDim.new(0, 8)

            local lockLabel = Instance.new("TextLabel")
            lockLabel.Position = UDim2.fromOffset(38, 0)
            lockLabel.Size = UDim2.new(1, -84, 1, 0)
            lockLabel.BackgroundTransparency = 1
            lockLabel.Text = "TRIGGER button lock"
            lockLabel.TextColor3 = Color3.fromRGB(205, 210, 225)
            lockLabel.TextSize = 11
            lockLabel.Font = Enum.Font.GothamMedium
            lockLabel.TextXAlignment = Enum.TextXAlignment.Left
            lockLabel.Parent = lockRow

            local lockCheck = Instance.new("Frame")
            lockCheck.Position = UDim2.fromOffset(10, 10)
            lockCheck.Size = UDim2.fromOffset(18, 18)
            lockCheck.BackgroundColor3 = Config.TriggerbotButtonLocked and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
            lockCheck.BorderSizePixel = 0
            lockCheck.Parent = lockRow
            Instance.new("UICorner", lockCheck).CornerRadius = UDim.new(0, 5)

            local lockCheckText = Instance.new("TextLabel")
            lockCheckText.Size = UDim2.fromScale(1, 1)
            lockCheckText.BackgroundTransparency = 1
            lockCheckText.Text = Config.TriggerbotButtonLocked and "✓" or ""
            lockCheckText.TextColor3 = Color3.new(1, 1, 1)
            lockCheckText.Font = Enum.Font.GothamBold
            lockCheckText.TextSize = 12
            lockCheckText.Parent = lockCheck

            local function refreshTriggerControls()
                check.BackgroundColor3 = Config.ShowTriggerbotButton and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
                checkText.Text = Config.ShowTriggerbotButton and "✓" or ""
                TriggerbotToggle.Visible = Config.ShowTriggerbotButton
                lockRow.Visible = Config.ShowTriggerbotButton and lockOpen
                holder.Size = UDim2.new(1, 0, 0, lockRow.Visible and 89 or 42)
                arrowButton.Text = lockOpen and "⌄" or "›"
                lockCheck.BackgroundColor3 = Config.TriggerbotButtonLocked and Color3.fromRGB(145, 75, 235) or Color3.fromRGB(38, 43, 56)
                lockCheckText.Text = Config.TriggerbotButtonLocked and "✓" or ""
                if refreshTriggerbotButton then refreshTriggerbotButton() end
            end

            connect(showButton.MouseButton1Click, function()
                Config.ShowTriggerbotButton = not Config.ShowTriggerbotButton
                if not Config.ShowTriggerbotButton then lockOpen = false end
                refreshTriggerControls()
                if refreshAimModeVisibility then refreshAimModeVisibility() end
            end)

            connect(arrowButton.MouseButton1Click, function()
                if not Config.ShowTriggerbotButton then return end
                lockOpen = not lockOpen
                refreshTriggerControls()
            end)

            connect(lockRow.MouseButton1Click, function()
                Config.TriggerbotButtonLocked = not Config.TriggerbotButtonLocked
                refreshTriggerControls()
                notify(Config.TriggerbotButtonLocked and "TRIGGER button locked" or "TRIGGER button unlocked")
            end)

            refreshTriggerControls()
        end
    end

    if not Config.TrackingEnabled then
        createWarningMessage()
    end
end

refreshMainUI = function()
    if CurrentTab == "Main" then
        selectTab("Main", buildMain)
    end
end

local function buildVisuals()
    createContentLayout()
    createSection("Visual Overlay")

    createToggle("Enable ESP", Config.ESPEnabled, function(v) Config.ESPEnabled = v end)
    createToggle("Box ESP", Config.BoxESP, function(v) Config.BoxESP = v end)
    createToggle("Name Tags", Config.NameTags, function(v) Config.NameTags = v end)
    createToggle("Distance", Config.Distance, function(v) Config.Distance = v end)
end

local function buildGarapal()
    createContentLayout()
    createSection("Movement")

    createSimpleToggle("Speed Hack", Config.SpeedHack, function(v)
        Config.SpeedHack = v
        local char = LocalPlayer.Character
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if v then
                humanoid:SetAttribute("ZenithOriginalWalkSpeed", humanoid.WalkSpeed)
                humanoid.WalkSpeed = Config.WalkSpeedValue
            else
                local original = humanoid:GetAttribute("ZenithOriginalWalkSpeed")
                if typeof(original) == "number" then
                    humanoid.WalkSpeed = original
                    humanoid:SetAttribute("ZenithOriginalWalkSpeed", nil)
                end
            end
        end
        notify(v and "Speed Hack enabled" or "Speed Hack disabled")
        task.defer(function()
            if CurrentTab == "Mics" then
                selectTab("Mics", buildGarapal)
            end
        end)
    end)

    if Config.SpeedHack then
        createSlider("WalkSpeed", 16, 250, 5, Config.WalkSpeedValue, function(v)
            Config.WalkSpeedValue = v
            if Config.SpeedHack then
                local char = LocalPlayer.Character
                local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                if humanoid then humanoid.WalkSpeed = v end
            end
        end)
    end

    createSimpleToggle("Fly hack", Config.Fly, function(v)
        Config.Fly = v
        notify(v and "Fly hack enabled" or "Fly hack disabled")
        task.defer(function()
            if CurrentTab == "Mics" then
                selectTab("Mics", buildGarapal)
            end
        end)
    end)

    if Config.Fly then
        createSlider("Fly hack Speed", 10, 200, 5, Config.FlySpeed, function(v)
            Config.FlySpeed = v
        end)
    end

    createToggle("No Clip", Config.NoClip, function(v)
        Config.NoClip = v
        notify(v and "No Clip enabled" or "No Clip disabled")
    end)

    createToggle("Infinite Jump", Config.InfiniteJump, function(v)
        Config.InfiniteJump = v
        notify(v and "Infinite Jump enabled" or "Infinite Jump disabled")
    end)

    createSection("Character Modifiers")
    createSimpleToggle("Big Head", Config.BigHead, function(v)
        Config.BigHead = v
        updateRealHitbox()
        notify(v and "Big Head enabled" or "Big Head disabled")
    end)

    createSimpleToggle("Hitbox Expander", Config.HitboxExpander, function(v)
        Config.HitboxExpander = v
        updateRealHitbox()
        notify(v and "Hitbox Expander enabled" or "Hitbox Expander disabled")
        task.defer(function()
            if CurrentTab == "Mics" then
                selectTab("Mics", buildGarapal)
            end
        end)
    end)

    if Config.HitboxExpander then
        createSlider("Hitbox Size", 2, 20, 1, math.clamp(Config.HitboxSize, 2, 20), function(v)
            Config.HitboxSize = math.clamp(v, 2, 20)
            updateRealHitbox()
        end)
    end
end

connect(LocalPlayer.CharacterAdded, function(char)
    local humanoid = char:WaitForChild("Humanoid", 5)
    if not humanoid or not KeyVerified then return end
    if Config.SpeedHack then
        humanoid:SetAttribute("ZenithOriginalWalkSpeed", humanoid.WalkSpeed)
        humanoid.WalkSpeed = Config.WalkSpeedValue
    end
end)

connect(RunService.Heartbeat, function()
    if not KeyVerified or not Config.SpeedHack then return end
    local char = LocalPlayer.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = Config.WalkSpeedValue
    end
end)

RunService.Stepped:Connect(function()
    if not KeyVerified then return end
    if Config.NoClip then
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if not KeyVerified then return end
    if Config.InfiniteJump then
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end
end)

local originalPartSizes = {}

local function rememberPartSize(part)
    if part and originalPartSizes[part] == nil then
        originalPartSizes[part] = part.Size
    end
end

local function restorePartSize(part)
    local original = part and originalPartSizes[part]
    if part and part.Parent and original then
        part.Size = original
    end
    if part then
        originalPartSizes[part] = nil
    end
end

updateRealHitbox = function()
    if not KeyVerified then return end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local head = char:FindFirstChild("Head")
            local root = char:FindFirstChild("HumanoidRootPart")

            if head then
                rememberPartSize(head)

                if Config.BigHead then
                    head.Size = Vector3.new(
                        Config.BigHeadSize,
                        Config.BigHeadSize,
                        Config.BigHeadSize
                    )
                    head.CanCollide = false

                    local mesh = head:FindFirstChildOfClass("SpecialMesh")
                    if mesh then
                        mesh.Scale = Vector3.new(
                            Config.BigHeadSize,
                            Config.BigHeadSize,
                            Config.BigHeadSize
                        )
                    end
                else
                    restorePartSize(head)

                    local mesh = head:FindFirstChildOfClass("SpecialMesh")
                    if mesh then
                        mesh.Scale = Vector3.new(1, 1, 1)
                    end
                end
            end

            if root then
                rememberPartSize(root)

                if Config.HitboxExpander then
                    root.Size = Vector3.new(
                        Config.HitboxSize,
                        Config.HitboxSize,
                        Config.HitboxSize
                    )
                    root.Transparency = 0.7
                    root.CanCollide = false
                else
                    restorePartSize(root)
                    root.Transparency = 1
                end
            end
        end
    end
end

connect(LocalPlayer.CharacterAdded, function()
    task.wait(0.5)
    updateRealHitbox()
end)

connect(Players.PlayerAdded, function(player)
    connect(player.CharacterAdded, function()
        task.wait(0.5)
        updateRealHitbox()
    end)
end)

local PCFlyKeys = {
    W = false, A = false, S = false, D = false,
    Space = false, LeftControl = false
}

connect(UserInputService.InputBegan, function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

    local key = input.KeyCode
    if key == Enum.KeyCode.W then
        PCFlyKeys.W = true
    elseif key == Enum.KeyCode.A then
        PCFlyKeys.A = true
    elseif key == Enum.KeyCode.S then
        PCFlyKeys.S = true
    elseif key == Enum.KeyCode.D then
        PCFlyKeys.D = true
    elseif key == Enum.KeyCode.Space then
        PCFlyKeys.Space = true
    elseif key == Enum.KeyCode.LeftControl then
        PCFlyKeys.LeftControl = true
    end
end)

connect(UserInputService.InputEnded, function(input)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

    local key = input.KeyCode
    if key == Enum.KeyCode.W then
        PCFlyKeys.W = false
    elseif key == Enum.KeyCode.A then
        PCFlyKeys.A = false
    elseif key == Enum.KeyCode.S then
        PCFlyKeys.S = false
    elseif key == Enum.KeyCode.D then
        PCFlyKeys.D = false
    elseif key == Enum.KeyCode.Space then
        PCFlyKeys.Space = false
    elseif key == Enum.KeyCode.LeftControl then
        PCFlyKeys.LeftControl = false
    end
end)

connect(RunService.RenderStepped, function(dt)
    if not KeyVerified then return end

    local char = LocalPlayer.Character
    if not char then return end

    local root = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local camera = Workspace.CurrentCamera
    if not root or not humanoid or not camera then return end

    if Config.Fly then
        local moveDir = humanoid.MoveDirection

        local look = camera.CFrame.LookVector
        local right = camera.CFrame.RightVector

        local flatForward = Vector3.new(look.X, 0, look.Z)
        local flatRight = Vector3.new(right.X, 0, right.Z)

        if flatForward.Magnitude > 0.001 then
            flatForward = flatForward.Unit
        else
            flatForward = Vector3.zero
        end

        if flatRight.Magnitude > 0.001 then
            flatRight = flatRight.Unit
        else
            flatRight = Vector3.zero
        end

        local forwardInput = moveDir:Dot(flatForward)
        local strafeInput = moveDir:Dot(flatRight)

        if UserInputService.KeyboardEnabled then
            forwardInput = (PCFlyKeys.W and 1 or 0) - (PCFlyKeys.S and 1 or 0)
            strafeInput = (PCFlyKeys.D and 1 or 0) - (PCFlyKeys.A and 1 or 0)
        end

        local verticalInput = 0
        if PCFlyKeys.Space then verticalInput += 1 end
        if PCFlyKeys.LeftControl then verticalInput -= 1 end

        local flyDirection =
            flatRight * strafeInput +
            flatForward * forwardInput +
            Vector3.new(0, verticalInput, 0)

        humanoid.PlatformStand = true
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero

        if flyDirection.Magnitude > 0.001 then
            flyDirection = flyDirection.Unit
            local nextPosition = root.Position + flyDirection * Config.FlySpeed * dt
            root.CFrame = CFrame.new(nextPosition, nextPosition + camera.CFrame.LookVector)
        end
    else
        if humanoid.PlatformStand then
            humanoid.PlatformStand = false
        end
    end
end)

local function getValidPlayers()
    local result = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local character, humanoid, root = getCharacter(player)
            if character and humanoid and root then
                table.insert(result, player)
            end
        end
    end

    table.sort(result, function(a, b)
        return string.lower(a.DisplayName) < string.lower(b.DisplayName)
    end)

    return result
end

local function teleportToPlayer(player)
    if not Config.TeleportEnabled then
        notify("Enable teleport first")
        return
    end

    if not player or player == LocalPlayer then
        notify("Invalid player")
        return
    end

    local _, _, targetRoot = getCharacter(player)
    local localCharacter = LocalPlayer.Character
    local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")

    if not localRoot or not targetRoot then
        notify("Player is no longer available")
        return
    end

    localRoot.CFrame = targetRoot.CFrame + Vector3.new(0, 3, 0)
    notify("Teleported to " .. player.DisplayName)
end

local function createTeleportPlayerButton(player)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.Text = ""
    button.Parent = Content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Position = UDim2.fromOffset(12, 3)
    nameLabel.Size = UDim2.new(1, -70, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.DisplayName
    nameLabel.TextColor3 = Color3.fromRGB(230, 235, 245)
    nameLabel.TextSize = 11
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = button

    local userLabel = Instance.new("TextLabel")
    userLabel.Position = UDim2.fromOffset(12, 21)
    userLabel.Size = UDim2.new(1, -70, 0, 15)
    userLabel.BackgroundTransparency = 1
    userLabel.Text = "@" .. player.Name
    userLabel.TextColor3 = Color3.fromRGB(130, 140, 165)
    userLabel.TextSize = 9
    userLabel.Font = Enum.Font.Gotham
    userLabel.TextXAlignment = Enum.TextXAlignment.Left
    userLabel.Parent = button

    local action = Instance.new("TextLabel")
    action.AnchorPoint = Vector2.new(1, 0.5)
    action.Position = UDim2.new(1, -10, 0.5, 0)
    action.Size = UDim2.fromOffset(48, 24)
    action.BackgroundColor3 = Color3.fromRGB(45, 32, 68)
    action.BorderSizePixel = 0
    action.Text = "TP"
    action.TextColor3 = Color3.fromRGB(205, 175, 245)
    action.TextSize = 10
    action.Font = Enum.Font.GothamBold
    action.Parent = button
    Instance.new("UICorner", action).CornerRadius = UDim.new(0, 6)

    connect(button.MouseButton1Click, function()
        teleportToPlayer(player)
    end)

    return button
end

local function buildTeleport()
    createContentLayout()
    createSection("Teleport To Player")

    createSimpleToggle("Enable Teleport", Config.TeleportEnabled, function(v)
        Config.TeleportEnabled = v
        notify(v and "Teleport enabled" or "Teleport disabled")
    end)

    local players = getValidPlayers()
    if #players == 0 then
        local none = Instance.new("TextLabel")
        none.Size = UDim2.new(1, 0, 0, 30)
        none.BackgroundTransparency = 1
        none.Text = "No other players in game"
        none.TextColor3 = Color3.fromRGB(140, 150, 175)
        none.TextSize = 11
        none.Font = Enum.Font.GothamMedium
        none.TextXAlignment = Enum.TextXAlignment.Left
        none.Parent = Content
    else
        for _, p in ipairs(players) do
            createTeleportPlayerButton(p)
        end
    end
end

local function buildAbout()
    createContentLayout()
    createSection("Zenith Hub — About")

    local function linkButton(label, url)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 38)
        b.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.Text = ""
        b.Parent = Content
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

        local l = Instance.new("TextLabel")
        l.Position = UDim2.fromOffset(12, 0)
        l.Size = UDim2.new(1, -24, 1, 0)
        l.BackgroundTransparency = 1
        l.Text = label
        l.TextColor3 = Color3.fromRGB(220, 225, 235)
        l.TextSize = 12
        l.Font = Enum.Font.GothamMedium
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.Parent = b

        connect(b.MouseButton1Click, function()
            pcall(function() setclipboard(url) end)
            notify("Copied: " .. label)
        end)
        return b
    end

    createSection("Links")
    linkButton("Discord: " .. Config.DiscordLink, Config.DiscordLink)
    linkButton("TikTok: " .. Config.TikTokLink, Config.TikTokLink)
    linkButton("YouTube: " .. Config.YouTubeLink, Config.YouTubeLink)

    createSection("Credits")
    local credit = Instance.new("TextLabel")
    credit.Size = UDim2.new(1, 0, 0, 40)
    credit.BackgroundTransparency = 1
    credit.Text = "Zenith Hub — developed by s1rcxlotus\nModded by you."
    credit.TextColor3 = Color3.fromRGB(140, 150, 175)
    credit.TextSize = 11
    credit.Font = Enum.Font.Gotham
    credit.TextWrapped = true
    credit.TextXAlignment = Enum.TextXAlignment.Left
    credit.Parent = Content
end

hideMainMenu = function()
    ScreenGui.Enabled = false
end

MainTab.MouseButton1Click:Connect(function()
    selectTab("Main", buildMain)
end)
VisualTab.MouseButton1Click:Connect(function()
    selectTab("ESP", buildVisuals)
end)
GarapalTab.MouseButton1Click:Connect(function()
    selectTab("Mics", buildGarapal)
end)
TeleportTab.MouseButton1Click:Connect(function()
    selectTab("Teleport", buildTeleport)
end)
AboutTab.MouseButton1Click:Connect(function()
    selectTab("About", buildAbout)
end)

selectTab("Main", buildMain)
showMainUI()

connect(UserInputService.InputBegan, function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        if ScreenGui.Enabled then
            ScreenGui.Enabled = false
        else
            ScreenGui.Enabled = true
        end
    end
end)

task.spawn(function()
    while task.wait(5) do
        if ScreenGui.Enabled and CurrentTab == "Teleport" then
            selectTab("Teleport", buildTeleport)
        end
    end
end)

notify("Zenith Hub loaded — Right Ctrl to toggle UI")
