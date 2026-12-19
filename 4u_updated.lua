```lua
local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local workspaceService = game:GetService("Workspace")
local httpService = game:GetService("HttpService")
local textService = game:GetService("TextService")
local lighting = game:GetService("Lighting")
local tweenService = game:GetService("TweenService")

-- ============================================================================
-- lims typewriter — types out → pauses → erases → repeats
-- UTF-8 safe (works with emoji, em-dash, etc.)
-- ============================================================================
-- texts can be a single string (old behavior) or an array of strings, which it
-- cycles through forever: type phrase 1, pause, erase, pause, type phrase 2, ...
local function typewrite(label, texts, typeSpeed, eraseSpeed, pauseEnd, pauseStart)
    typeSpeed  = typeSpeed  or 0.10
    eraseSpeed = eraseSpeed or 0.05
    pauseEnd   = pauseEnd   or 1.8
    pauseStart = pauseStart or 0.5

    if type(texts) == "string" then
        texts = { texts }
    end

    local charsPerPhrase = {}
    for _, text in ipairs(texts) do
        local chars = {}
        for _, code in utf8.codes(text) do
            table.insert(chars, utf8.char(code))
        end
        table.insert(charsPerPhrase, chars)
    end

    task.spawn(function()
        local phraseIndex = 1
        while label and label.Parent do
            local chars = charsPerPhrase[phraseIndex]
            local acc = ""
            for i = 1, #chars do
                if not label.Parent then return end
                acc = acc .. chars[i]
                label.Text = acc
                task.wait(typeSpeed)
            end

            task.wait(pauseEnd)

            for i = #chars, 1, -1 do
                if not label.Parent then return end
                acc = string.sub(acc, 1, #acc - #chars[i])
                label.Text = acc
                task.wait(eraseSpeed)
            end

            task.wait(pauseStart)
            phraseIndex = (phraseIndex % #charsPerPhrase) + 1
        end
    end)
end

if not game:IsLoaded() then
  game.Loaded:Wait()
end

pcall(function()
  if type(setfpscap) == "function" then
    setfpscap(60)
  end
end)

local v1, v2 = pcall(function()
  return game:HttpGet("https://raw.githubusercontent.com/masterhubgg/Master-Hub-Status/refs/heads/main/status2.txt?nocache="
    .. tostring(os.time()))
end)

local f1, f2, f3, v3, f4, f5, f6, f7, f8, f9, f10, f11, f12, f13, f14, f15, f16, f17, f18, f19,
  f20, f21, f22, f23, f24, localPlayer, currentCamera, v4, v5, f25, f26, f27, v6, getPlayers,
  v7, v8, v9, f28, f29, v10, v11, f30, f31, v12, raycastParams, v13, f32, v14, f33,
  triggerbotFOV, uiStroke, v15, v16, playerVisualizationTool, fovCircle, uiStroke2, aimToggle,
  v17, v18, position, position2, mainWindow, tabStrip, v19, position3, position4,
  scrollingFrame, f34, f35, f36, uiListLayout, f37, v20, v21, v22, f38, f39, f40, v23, v24, f41,
  f42, v25, fov, uiStroke3, f43, f45, v26, v27, fpsCounter, textLabel, mastersamFPSOverlay,
  connect, v28, v29, f46, v30, terrain, v31, v32, v33, v34, v35, v36, connect2, connect3, v37,
  v38, f47, f48, f49, f50, v39, v40, f51, f52, f53, v41, v42, v43, v44, menuReopenButton, v45,
  v46, position5, position6

if (v1 and v2:gsub("%s+", "") or "offline") ~= "online" then
  local limsMaintenance = Instance.new("ScreenGui")
  limsMaintenance.Name = "limsMaintenance"
  limsMaintenance.ResetOnSpawn = false
  limsMaintenance.IgnoreGuiInset = true
  limsMaintenance.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  limsMaintenance.Parent = players.LocalPlayer:WaitForChild("PlayerGui")

  local frame = Instance.new("Frame")
  frame.Size = UDim2.fromScale(1, 1)
  frame.BackgroundColor3 = Color3.fromRGB(8, 9, 13)
  frame.BackgroundTransparency = 0.08
  frame.BorderSizePixel = 0
  frame.Parent = limsMaintenance

  local frame2 = Instance.new("Frame")
  frame2.AnchorPoint = Vector2.new(0.5, 0.5)
  frame2.Position = UDim2.fromScale(0.5, 0.5)
  frame2.Size = UDim2.fromOffset(340, 110)
  frame2.BackgroundColor3 = Color3.fromRGB(13, 15, 21)
  frame2.BorderSizePixel = 0
  frame2.Parent = frame

  local uiStroke4 = Instance.new("UIStroke")
  uiStroke4.Color = Color3.fromRGB(255, 92, 190)
  uiStroke4.Thickness = 1
  uiStroke4.Transparency = 0.15
  uiStroke4.Parent = frame2

  local textLabel2 = Instance.new("TextLabel")
  textLabel2.Size = UDim2.new(1, 0, 0, 36)
  textLabel2.Position = UDim2.fromOffset(0, 18)
  textLabel2.BackgroundTransparency = 1
  textLabel2.Text = ""
  textLabel2.TextColor3 = Color3.fromRGB(255, 92, 190)
  textLabel2.TextSize = 16
  textLabel2.Font = Enum.Font.SciFi
  textLabel2.TextXAlignment = Enum.TextXAlignment.Center
  textLabel2.Parent = frame2

  typewrite(textLabel2, "🔧  lims — UNDER MAINTENANCE", 0.07, 0.04, 2.0, 0.6)

  local textLabel3 = Instance.new("TextLabel")
  textLabel3.Size = UDim2.new(1, 0, 0, 24)
  textLabel3.Position = UDim2.fromOffset(0, 58)
  textLabel3.BackgroundTransparency = 1
  textLabel3.Text = "lims is currently down. Check back soon."
  textLabel3.TextColor3 = Color3.fromRGB(160, 168, 195)
  textLabel3.TextSize = 12
  textLabel3.Font = Enum.Font.Code
  textLabel3.TextXAlignment = Enum.TextXAlignment.Center
  textLabel3.Parent = frame2

  error("[lims] Script is under maintenance.")
  return
else
  localPlayer = players.LocalPlayer
  localPlayer:WaitForChild("PlayerGui")

  Color3.fromRGB(255, 255, 255)
  currentCamera = workspaceService.CurrentCamera

  v4 = {
    TrackingEnabled = false,
    Smoothness = 0.25,
    AimPart = "Head",
    FOVEnabled = true,
    FOVSize = 15,
    ShowAimButton = false,
    ESPEnabled = false,
    SnapLines = false,
    SnapLineThickness = 1.5,
    SnapLineColor = Color3.fromRGB(255, 90, 170),
    SnapLineTargetColor = Color3.fromRGB(70, 255, 150),
    BoxESP = false,
    NameTags = false,
    HealthBar = false,
    Distance = false,
    BoxColor = Color3.fromRGB(255, 0, 0),
    WallCheck = true,
    TeamCheck = true,
    BigHead = false,
    BigHeadSize = 5,
    HitboxExpander = false,
    HitboxSize = 10,
    TrackingKey = Enum.KeyCode.Z,
    DiscordLink = "lims",
    UsageWebhook = "https://discord.com/api/webhooks/1545688427112964108/O0gPas2VOGtbf-RukQzsK_GHlW9bpANb6DbO3MHzYgclU8PM4Ve4MhMFvObEeOdPHwkM",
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
    SA2_FovTransparency = 0.9,
    SA2_FovColor = Color3.fromRGB(255, 90, 170),
    SA2_FovTargetColor = Color3.fromRGB(255, 255, 255),
    SA2_ThreeSixtyMode = false,
    SA2_TargetRange = 500,
    SA2_Prediction = 0,
    SA2_GetTarget = "Closest",
    SA2_AimMethods = { "Raycast" },
    SA2_RemoteNames = {
      "hit", "bullet", "projectile", "hitscan", "shoot", "fire", "damage", "attack",
      "alkedion", "aladia",
    },
    SA2_Key = Enum.KeyCode.R,
    RapidFire = false,
    RapidFireRate = 20,
    RapidFireFOV = 60,
    Triggerbot = false,
    TriggerbotRate = 100,
    TriggerbotInterval = 0.01,
    TriggerbotFOV = 10,
    TriggerbotFOVVisible = false,
    TriggerbotFOVColor = Color3.fromRGB(255, 90, 170),
    TriggerbotFOVTargetColor = Color3.fromRGB(255, 255, 255),
    TriggerbotFOVTransparency = 0.9,
    AntiKick = true,
  }

  v5 = {}
  local v47 = setmetatable({}, { __mode = "k" })

  function f1(p1, p2)
    local connect4 = p1:Connect(p2)
    table.insert(v5, connect4)
    return connect4
  end

  function f2(p3)
    if v4.AimPart == "Head" then
      return f25(p3, "Head")
    end

    if v4.AimPart == "Torso" then
      return f25(p3, "UpperTorso") or f25(p3, "Torso") or f25(p3, "HumanoidRootPart")
    end

    return f25(p3, "HumanoidRootPart")
  end

  function f25(key, key2)
    if not key then
      return nil
    else
      local v48 = v47[key]

      if not v48 then
        v48 = {}
        v47[key] = v48
      end

      local v49 = v48[key2]

      if v49 and v49.Parent == key then
        return v49
      else
        local findFirstChild = key:FindFirstChild(key2)
        v48[key2] = findFirstChild
        return findFirstChild
      end
    end
  end

  function f26(p4)
    if not p4 then
      return nil
    else
      local character = p4.Character

      if not character or not character.Parent then
        return nil
      else
        local v50 = v47[character]
        local humanoid = v50 and v50.__humanoid
        local humanoidRootPart = v50 and v50.HumanoidRootPart

        if not humanoid or humanoid.Parent ~= character then
          humanoid = character:FindFirstChildOfClass("Humanoid")
        end

        if not humanoid then
          return nil
        end

        if not humanoidRootPart or humanoidRootPart.Parent ~= character then
          humanoidRootPart = f25(character, "HumanoidRootPart")
        end

        if humanoid.Health <= 0 or not humanoidRootPart then
          return nil
        else
          local v51 = v47[character]
          v51.__humanoid = humanoid
          v51.HumanoidRootPart = humanoidRootPart

          return character, humanoid, humanoidRootPart
        end
      end
    end
  end

  function f27(text)
    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    local textLabel4

    if not playerGui then
      return
    else
      local playerToolNotifications = playerGui:FindFirstChild("PlayerToolNotifications")

      if not playerToolNotifications then
        return
      else
        textLabel4 = Instance.new("TextLabel")
        textLabel4.Size = UDim2.new(0, 260, 0, 40)
        textLabel4.BackgroundColor3 = Color3.fromRGB(13, 15, 21)
        textLabel4.BackgroundTransparency = 0.05
        textLabel4.BorderSizePixel = 0
        textLabel4.TextColor3 = Color3.fromRGB(240, 243, 250)
        textLabel4.TextSize = 14
        textLabel4.Font = Enum.Font.BuilderSansMedium
        textLabel4.Text = text
        textLabel4.Parent = playerToolNotifications

        local getChildren = playerToolNotifications:GetChildren()

        if #getChildren > 4 then
          local v52 = #getChildren - 4
          local count = 0

          while true do
            count = 1 + count

            if not (count <= v52) then
              break
            end

            local v53 = count

            if getChildren[v53]:IsA("TextLabel") then
              getChildren[v53]:Destroy()
            end
          end
        end

        if playerToolNotifications:FindFirstChildOfClass("UIListLayout") then
          textLabel4.LayoutOrder = math.floor(os.clock() * 1000)
        end

        task.delay(2, function()
          if textLabel4.Parent then
            textLabel4:Destroy()
          end
        end)

        return
      end
    end
  end

  v6 = {}
  getPlayers = players:GetPlayers()

  f1(players.PlayerAdded, function() getPlayers = players:GetPlayers() end)

  f1(players.PlayerRemoving, function()
    task.defer(function() getPlayers = players:GetPlayers() end)
  end)

  v7 = nil
  v8 = nil
  v9 = { "StageTeamSide", "Team", "TeamName", "TeamColor", "TeamId", "TeamID", "team" }

  function f28(p5)
    if not p5 then
      return nil
    end

    for index, value in ipairs(v9) do
      local getAttribute = p5:GetAttribute(value)

      if getAttribute ~= nil then
        return value .. "=" .. tostring(getAttribute)
      else
        local findFirstChild2 = p5:FindFirstChild(value)

        if findFirstChild2 and findFirstChild2:IsA("ValueBase") then
          return value .. "=" .. tostring(findFirstChild2.Value)
        end
      end
    end

    return nil
  end

  function f29(p6)
    if not p6 then
      return nil
    else
      local v54 = f28(p6) or f28(p6.Character)

      if v54 then
        return v54
      else
        local v55 = f28((p6:FindFirstChild("leaderstats")))

        if v55 then
          return v55
        end

        if not p6.Neutral then
          return "TeamColor=" .. tostring(p6.TeamColor)
        end

        return nil
      end
    end
  end

  v10 = 0
  v11 = 0

  function f30()
    local v56 = os.clock()

    if v56 - v11 > 0.5 then
      local v57 = {}
      local count2 = 0

      for index2, value2 in ipairs(players:GetPlayers()) do
        local v58 = f29(value2)

        if v58 and not v57[v58] then
          v57[v58] = true
          count2 = count2 + 1
        end
      end

      v10 = count2
      v11 = v56
    end

    return v10
  end

  function v7(p7)
    if p7 and p7.Team then
      return "team:" .. p7.Team.Name
    end

    return f29(p7)
  end

  function f31(p8)
    if not p8 or p8 == localPlayer then
      return false
    end

    if localPlayer.Team or p8.Team then
      return localPlayer.Team ~= nil and p8.Team ~= nil and localPlayer.Team == p8.Team
    else
      local v59 = f29(localPlayer)
      local v60 = not v59
      local v61 = f29(p8)

      if v60 or not v61 then
        return false
      end

      if f30() < 2 then
        return false
      end

      return v59 == v61
    end
  end

  v3 = setmetatable({}, { __mode = "k" })

  function f3(p9)
    if not p9 or p9 == localPlayer then
      return false
    end

    if v4.TeamCheck and v8(p9) then
      return false
    end

    return true
  end

  function v8(key3)
    if not key3 or key3 == localPlayer then
      return false
    else
      local v62 = os.clock()
      local v63 = v3[key3]

      if v63 and v62 - v63[1] < 0.5 then
        return v63[2]
      else
        local v64 = f31(key3)

        if v63 then
          v63[1] = v62
          v63[2] = v64
        else
          v3[key3] = { v62, v64 }
        end

        return v64
      end
    end
  end

  v12 = nil

  raycastParams = RaycastParams.new()
  raycastParams.FilterType = Enum.RaycastFilterType.Exclude
  raycastParams.IgnoreWater = true

  v13 = setmetatable({}, { __mode = "k" })

  function v12(key4, p10)
    if not v4.WallCheck then
      return true
    else
      local position7 = currentCamera.CFrame.Position
      local character2 = localPlayer.Character
      local v65 = os.clock()
      local v66 = v13[key4]

      if v66 and v66.character == character2 and v65 - v66.time < 0.08 then
        return v66.visible
      else
        raycastParams.FilterDescendantsInstances = { character2, key4 }

        local v67 = workspaceService:Raycast(position7, p10.Position - position7, raycastParams)
          == nil

        v13[key4] = { character = character2, time = v65, visible = v67 }
        return v67
      end
    end
  end

  function f32(p11)
    local v68 = currentCamera

    if not v68 then
      return nil
    else
      local viewportSize = v68.ViewportSize
      local v69 = viewportSize.Y * 0.5
      local v70 = viewportSize.X * 0.5
      local fovSize = p11 or v4.FOVSize
      local v71 = fovSize * fovSize
      local huge = math.huge
      local v72 = nil

      for index3, value3 in ipairs(getPlayers) do
        local v73, v74, v75 = f26(value3)

        if v73 and f3(value3) then
          local v76 = f2(v73)

          if v76 then
            local v77, v78 = v68:WorldToViewportPoint(v76.Position)

            if v78 and v77.Z > 0 then
              local v79 = v77.X - v70
              local v80 = v77.Y - v69
              local v81 = v79 * v79 + v80 * v80

              if v81 <= v71 and v81 < huge and v12(v73, v76) then
                v72 = value3
                huge = v81
              end
            end
          end
        end
      end

      return v72
    end
  end

  v14 = 0

  function f33()
    local v82 = os.clock()

    if v82 - v14 < v4.TriggerbotInterval then
      return
    end

    local character3 = localPlayer.Character

    if not character3 then
      return
    end

    local tool = character3:FindFirstChildOfClass("Tool")

    if not tool then
      return
    end

    v14 = v82
    pcall(function() tool:Activate() end)

    task.delay(0.03, function()
      if tool and tool.Parent == character3 then
        pcall(function() tool:Deactivate() end)
      end
    end)
  end

  triggerbotFOV = nil
  uiStroke = nil
  v15 = 0
  v16 = nil

  f1(runService.Heartbeat, function()
    if not v4.Triggerbot then
      v16 = nil

      if triggerbotFOV then
        triggerbotFOV.Visible = false
      end

      return
    else
      local v83 = triggerbotFOV
      local v84 = os.clock()

      if v84 - v15 >= 0.083333 then
        v15 = v84
        v16 = f32(v4.TriggerbotFOV)
      end

      local v85 = v16

      if v83 and uiStroke then
        local currentCamera2 = workspaceService.CurrentCamera

        if currentCamera2 and v4.TriggerbotFOVVisible then
          local viewportSize2 = currentCamera2.ViewportSize

          triggerbotFOV.Position = UDim2.fromOffset(viewportSize2.X / 2, viewportSize2.Y / 2)
          triggerbotFOV.Size = UDim2.fromOffset(v4.TriggerbotFOV * 2, v4.TriggerbotFOV * 2)
          triggerbotFOV.Visible = true

          local v86 = uiStroke
          v86.Color = v85 and v4.TriggerbotFOVTargetColor or v4.TriggerbotFOVColor

          uiStroke.Transparency = 1 - math.clamp(v4.TriggerbotFOVTransparency, 0, 1)
        else
          triggerbotFOV.Visible = false
        end
      end

      if v85 then
        f33()
      end

      return
    end
  end)

  local playerGui2 = localPlayer:WaitForChild("PlayerGui")
  local playerVisualizationTool2 = playerGui2:FindFirstChild("PlayerVisualizationTool")

  if playerVisualizationTool2 then
    playerVisualizationTool2:Destroy()
  end

  playerVisualizationTool = Instance.new("ScreenGui")
  playerVisualizationTool.Name = "PlayerVisualizationTool"
  playerVisualizationTool.ResetOnSpawn = false
  playerVisualizationTool.IgnoreGuiInset = true
  playerVisualizationTool.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  playerVisualizationTool.Enabled = true
  playerVisualizationTool.Parent = playerGui2

  triggerbotFOV = Instance.new("Frame")
  triggerbotFOV.Name = "TriggerbotFOV"
  triggerbotFOV.AnchorPoint = Vector2.new(0.5, 0.5)
  triggerbotFOV.BackgroundTransparency = 1
  triggerbotFOV.BorderSizePixel = 0
  triggerbotFOV.Size = UDim2.fromOffset(v4.TriggerbotFOV * 2, v4.TriggerbotFOV * 2)
  triggerbotFOV.Visible = false
  triggerbotFOV.Parent = playerVisualizationTool

  Instance.new("UICorner", triggerbotFOV).CornerRadius = UDim.new(1, 0)

  uiStroke = Instance.new("UIStroke")
  uiStroke.Thickness = 1
  uiStroke.Color = v4.TriggerbotFOVColor
  uiStroke.Transparency = 1 - v4.TriggerbotFOVTransparency
  uiStroke.Parent = triggerbotFOV

  function f44()
    playerVisualizationTool.Enabled = true
  end

  local playerToolNotifications2 = Instance.new("Frame")
  playerToolNotifications2.Name = "PlayerToolNotifications"
  playerToolNotifications2.AnchorPoint = Vector2.new(1, 1)
  playerToolNotifications2.Position = UDim2.new(1, -16, 1, -16)
  playerToolNotifications2.Size = UDim2.new(0, 260, 0, 200)
  playerToolNotifications2.BackgroundTransparency = 1
  playerToolNotifications2.Parent = playerVisualizationTool

  local uiListLayout2 = Instance.new("UIListLayout")
  uiListLayout2.VerticalAlignment = Enum.VerticalAlignment.Bottom
  uiListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Right
  uiListLayout2.Padding = UDim.new(0, 8)
  uiListLayout2.Parent = playerToolNotifications2

  fovCircle = Instance.new("Frame")
  fovCircle.Name = "FOVCircle"
  fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
  fovCircle.BackgroundTransparency = 1
  fovCircle.Size = UDim2.fromOffset(v4.FOVSize * 2, v4.FOVSize * 2)
  fovCircle.Parent = playerVisualizationTool

  local uiCorner = Instance.new("UICorner")
  uiCorner.CornerRadius = UDim.new(1, 0)
  uiCorner.Parent = fovCircle

  uiStroke2 = Instance.new("UIStroke")
  uiStroke2.Thickness = 1.5
  uiStroke2.Color = Color3.fromRGB(255, 90, 170)
  uiStroke2.Transparency = 0.2
  uiStroke2.Parent = fovCircle

  aimToggle = Instance.new("TextButton")
  aimToggle.Name = "AimToggle"
  aimToggle.AnchorPoint = Vector2.new(0, 1)
  aimToggle.Position = UDim2.new(0, 75, 1, -15)
  aimToggle.Size = UDim2.fromOffset(48, 48)

  aimToggle.BackgroundColor3 = v4.TrackingEnabled and Color3.fromRGB(70, 255, 150)
    or Color3.fromRGB(235, 65, 65)

  aimToggle.Text = "AIM"
  aimToggle.TextColor3 = Color3.new(1, 1, 1)
  aimToggle.TextSize = 12
  aimToggle.Font = Enum.Font.BuilderSansBold
  aimToggle.AutoButtonColor = false
  aimToggle.Visible = false
  aimToggle.Parent = nil

  Instance.new("UICorner", aimToggle).CornerRadius = UDim.new(1, 0)

  local uiStroke5 = Instance.new("UIStroke")
  uiStroke5.Color = Color3.fromRGB(255, 255, 255)
  uiStroke5.Thickness = 2
  uiStroke5.Transparency = 0.35
  uiStroke5.Parent = aimToggle

  v17 = false
  v18 = false
  position = nil
  position2 = nil

  f1(aimToggle.InputBegan, function(p12)
    local v87 = p12.UserInputType == Enum.UserInputType.MouseButton1
      or p12.UserInputType == Enum.UserInputType.Touch

    local connect5

    if v87 then
      v17 = true
      v18 = false
      position = p12.Position
      position2 = aimToggle.Position

      connect5 = nil

      connect5 = p12.Changed:Connect(function()
        if p12.UserInputState == Enum.UserInputState.End then
          v17 = false
          connect5:Disconnect()
        end
      end)
    end
  end)

  f1(userInputService.InputChanged, function(p13)
    if v17
      and (p13.UserInputType == Enum.UserInputType.MouseMovement
        or p13.UserInputType == Enum.UserInputType.Touch) then
      local v88 = p13.Position - position

      if math.abs(v88.X) > 4 or math.abs(v88.Y) > 4 then
        v18 = true
      end

      aimToggle.Position = UDim2.new(
        position2.X.Scale, position2.X.Offset + v88.X, position2.Y.Scale,
        position2.Y.Offset + v88.Y
      )
    end
  end)

  mainWindow = Instance.new("Frame")
  mainWindow.Name = "MainWindow"
  mainWindow.AnchorPoint = Vector2.new(0.5, 0.5)
  mainWindow.Position = UDim2.fromScale(0.5, 0.5)
  mainWindow.Size = UDim2.fromOffset(470, 330)
  mainWindow.BackgroundColor3 = Color3.fromRGB(9, 10, 14)
  mainWindow.BorderSizePixel = 0
  mainWindow.Parent = playerVisualizationTool

  tabStrip = nil
  v19 = false
  position3 = nil
  position4 = nil
  local color = Color3.fromRGB(9, 10, 14)
  local color2 = Color3.fromRGB(17, 19, 26)
  local color3 = Color3.fromRGB(44, 48, 66)
  local color4 = Color3.fromRGB(232, 236, 246)
  local color5 = Color3.fromRGB(122, 130, 156)
  mainWindow.BackgroundColor3 = color

  local uiCorner2 = Instance.new("UICorner")
  uiCorner2.CornerRadius = UDim.new(0, 8)
  uiCorner2.Parent = mainWindow

  local uiStroke6 = Instance.new("UIStroke")
  uiStroke6.Color = color3
  uiStroke6.Thickness = 1
  uiStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
  uiStroke6.Parent = mainWindow

  local header = Instance.new("Frame")
  header.Name = "Header"
  header.Size = UDim2.new(1, 0, 0, 42)
  header.BackgroundTransparency = 1
  header.BorderSizePixel = 0
  header.Active = true
  header.Parent = mainWindow

  local textLabel5 = Instance.new("TextLabel")
  textLabel5.BackgroundTransparency = 1
  textLabel5.Position = UDim2.fromOffset(16, 4)
  textLabel5.Size = UDim2.new(1, -70, 0, 20)
  textLabel5.Font = Enum.Font.GothamBold
  textLabel5.Text = ""
  textLabel5.TextColor3 = color4
  textLabel5.TextSize = 15
  textLabel5.TextXAlignment = Enum.TextXAlignment.Left
  textLabel5.Parent = header

  typewrite(textLabel5, { "lims", "lims runs ts" }, 0.04, 0.025, 0.9, 0.3)

  local textLabel6 = Instance.new("TextLabel")
  textLabel6.BackgroundTransparency = 1
  textLabel6.Position = UDim2.fromOffset(16, 24)
  textLabel6.Size = UDim2.new(1, -70, 0, 12)
  textLabel6.Font = Enum.Font.Gotham
  textLabel6.Text = "</33"
  textLabel6.TextColor3 = color5
  textLabel6.TextSize = 10
  textLabel6.TextXAlignment = Enum.TextXAlignment.Left
  textLabel6.Parent = header

  local hideButton = Instance.new("TextButton")
  hideButton.Name = "HideButton"
  hideButton.AnchorPoint = Vector2.new(1, 0.5)
  hideButton.Position = UDim2.new(1, -12, 0.5, 0)
  hideButton.Size = UDim2.fromOffset(26, 26)
  hideButton.BackgroundColor3 = color2
  hideButton.BorderSizePixel = 0
  hideButton.Text = "-"
  hideButton.TextColor3 = color4
  hideButton.TextSize = 18
  hideButton.Font = Enum.Font.GothamBold
  hideButton.AutoButtonColor = false
  hideButton.Active = true
  hideButton.ZIndex = 20
  hideButton.Parent = header

  local uiCorner3 = Instance.new("UICorner")
  uiCorner3.CornerRadius = UDim.new(0, 6)
  uiCorner3.Parent = hideButton

  local frame3 = Instance.new("Frame")
  frame3.Position = UDim2.fromOffset(0, 41)
  frame3.Size = UDim2.new(1, 0, 0, 1)
  frame3.BackgroundColor3 = color3
  frame3.BorderSizePixel = 0
  frame3.Parent = mainWindow

  tabStrip = Instance.new("Frame")
  tabStrip.Name = "TabStrip"
  tabStrip.Position = UDim2.fromOffset(12, 47)
  tabStrip.Size = UDim2.new(1, -24, 0, 28)
  tabStrip.BackgroundTransparency = 1
  tabStrip.BorderSizePixel = 0
  tabStrip.Parent = mainWindow

  local uiListLayout3 = Instance.new("UIListLayout")
  uiListLayout3.FillDirection = Enum.FillDirection.Horizontal
  uiListLayout3.Padding = UDim.new(0, 4)
  uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout3.Parent = tabStrip

  local frame4 = Instance.new("Frame")
  frame4.Position = UDim2.fromOffset(12, 75)
  frame4.Size = UDim2.new(1, -24, 0, 1)
  frame4.BackgroundColor3 = color3
  frame4.BorderSizePixel = 0
  frame4.Parent = mainWindow

  f1(header.InputBegan, function(p14)
    local v89 = p14.UserInputType == Enum.UserInputType.MouseButton1
      or p14.UserInputType == Enum.UserInputType.Touch

    local connect6

    if v89 then
      v19 = true
      position3 = p14.Position
      position4 = mainWindow.Position

      connect6 = nil

      connect6 = p14.Changed:Connect(function()
        if p14.UserInputState == Enum.UserInputState.End then
          v19 = false
          connect6:Disconnect()
        end
      end)
    end
  end)

  f1(userInputService.InputChanged, function(p15)
    if v19
      and (p15.UserInputType == Enum.UserInputType.MouseMovement
        or p15.UserInputType == Enum.UserInputType.Touch) then
      local v90 = p15.Position - position3

      mainWindow.Position = UDim2.new(
        position4.X.Scale, position4.X.Offset + v90.X, position4.Y.Scale,
        position4.Y.Offset + v90.Y
      )
    end
  end)

  scrollingFrame = Instance.new("ScrollingFrame")
  scrollingFrame.Position = UDim2.fromOffset(12, 84)
  scrollingFrame.Size = UDim2.new(1, -24, 1, -96)
  scrollingFrame.BackgroundColor3 = Color3.fromRGB(8, 5, 18)
  scrollingFrame.BackgroundTransparency = 1
  scrollingFrame.BorderSizePixel = 0
  scrollingFrame.ClipsDescendants = true
  scrollingFrame.CanvasSize = UDim2.fromOffset(0, 0)

  function f34(text2, p16, fn)
    local v91 = p16 and true or false
    local color6 = Color3.fromRGB(70, 255, 150)
    local color7 = Color3.fromRGB(44, 48, 66)
    local color8 = Color3.fromRGB(122, 130, 156)

    local textButton = Instance.new("TextButton")
    textButton.Size = UDim2.new(1, 0, 0, 36)
    textButton.BackgroundColor3 = Color3.fromRGB(17, 19, 26)
    textButton.BorderSizePixel = 0
    textButton.AutoButtonColor = false
    textButton.Text = ""
    textButton.Parent = scrollingFrame

    local frame5 = Instance.new("Frame")
    frame5.Size = UDim2.new(0, 2, 1, 0)
    frame5.BackgroundColor3 = v91 and color6 or color7
    frame5.BorderSizePixel = 0
    frame5.Parent = textButton

    local textLabel7 = Instance.new("TextLabel")
    textLabel7.Position = UDim2.fromOffset(14, 0)
    textLabel7.Size = UDim2.new(1, -112, 1, 0)
    textLabel7.BackgroundTransparency = 1
    textLabel7.Text = text2
    textLabel7.TextColor3 = Color3.fromRGB(214, 220, 234)
    textLabel7.TextSize = 12
    textLabel7.Font = Enum.Font.Code
    textLabel7.TextXAlignment = Enum.TextXAlignment.Left
    textLabel7.TextTruncate = Enum.TextTruncate.AtEnd
    textLabel7.Parent = textButton

    local textLabel8 = Instance.new("TextLabel")
    textLabel8.AnchorPoint = Vector2.new(1, 0.5)
    textLabel8.Position = UDim2.new(1, -58, 0.5, 0)
    textLabel8.Size = UDim2.fromOffset(30, 14)
    textLabel8.BackgroundTransparency = 1
    textLabel8.Text = v91 and "ON" or "OFF"
    textLabel8.TextColor3 = v91 and color6 or color8
    textLabel8.TextSize = 10
    textLabel8.Font = Enum.Font.Code
    textLabel8.TextXAlignment = Enum.TextXAlignment.Right
    textLabel8.Parent = textButton

    local frame6 = Instance.new("Frame")
    frame6.AnchorPoint = Vector2.new(1, 0.5)
    frame6.Position = UDim2.new(1, -12, 0.5, 0)
    frame6.Size = UDim2.fromOffset(36, 16)
    frame6.BackgroundColor3 = Color3.fromRGB(9, 10, 14)
    frame6.BorderSizePixel = 0
    frame6.Parent = textButton

    local uiStroke7 = Instance.new("UIStroke")
    uiStroke7.Color = v91 and color6 or color7
    uiStroke7.Thickness = 1
    uiStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke7.Parent = frame6

    local frame7 = Instance.new("Frame")
    frame7.AnchorPoint = Vector2.new(0, 0.5)
    frame7.Size = UDim2.fromOffset(10, 10)
    frame7.Position = v91 and UDim2.new(1, -13, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
    frame7.BackgroundColor3 = v91 and color6 or color8
    frame7.BorderSizePixel = 0
    frame7.Parent = frame6

    f1(textButton.MouseButton1Click, function()
      v91 = not v91

      frame7.Position = v91 and UDim2.new(1, -13, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
      frame7.BackgroundColor3 = v91 and color6 or color8

      uiStroke7.Color = v91 and color6 or color7
      frame5.BackgroundColor3 = v91 and color6 or color7

      textLabel8.Text = v91 and "ON" or "OFF"
      textLabel8.TextColor3 = v91 and color6 or color8

      fn(v91)
    end)

    return textButton
  end

  scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
  scrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
  scrollingFrame.ScrollBarThickness = 3

  function f35(text3, index4, p17, fn2)
    local v92 = p17

    local textButton2 = Instance.new("TextButton")
    textButton2.Size = UDim2.new(1, 0, 0, 36)
    textButton2.BackgroundColor3 = Color3.fromRGB(17, 19, 26)
    textButton2.BorderSizePixel = 0
    textButton2.AutoButtonColor = false
    textButton2.Text = ""
    textButton2.Parent = scrollingFrame

    local frame8 = Instance.new("Frame")
    frame8.Size = UDim2.new(0, 2, 1, 0)
    frame8.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
    frame8.BorderSizePixel = 0
    frame8.Parent = textButton2

    local textLabel9 = Instance.new("TextLabel")
    textLabel9.Position = UDim2.fromOffset(14, 0)
    textLabel9.Size = UDim2.new(0.5, 0, 1, 0)
    textLabel9.BackgroundTransparency = 1
    textLabel9.Text = text3
    textLabel9.TextColor3 = Color3.fromRGB(214, 220, 234)
    textLabel9.TextSize = 12
    textLabel9.Font = Enum.Font.Code
    textLabel9.TextXAlignment = Enum.TextXAlignment.Left
    textLabel9.Parent = textButton2

    local textLabel10 = Instance.new("TextLabel")
    textLabel10.Position = UDim2.new(0.4, 0, 0, 0)
    textLabel10.Size = UDim2.new(0.6, -32, 1, 0)
    textLabel10.BackgroundTransparency = 1
    textLabel10.Text = v92
    textLabel10.TextColor3 = Color3.fromRGB(70, 255, 150)
    textLabel10.TextSize = 12
    textLabel10.Font = Enum.Font.Code
    textLabel10.TextXAlignment = Enum.TextXAlignment.Right
    textLabel10.Parent = textButton2

    local frame9 = Instance.new("Frame")
    frame9.AnchorPoint = Vector2.new(0.5, 0.5)
    frame9.Position = UDim2.new(1, -16, 0.5, 0)
    frame9.Size = UDim2.fromOffset(6, 6)
    frame9.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
    frame9.BorderSizePixel = 0
    frame9.Parent = textButton2

    local v93 = false
    local frame10

    local function f54()
      if frame10 then
        frame10:Destroy()
        frame10 = nil
      end

      v93 = false
    end

    f1(textButton2.MouseButton1Click, function()
      if v93 then
        f54()
        return
      else
        v93 = true

        frame10 = Instance.new("Frame")
        frame10.ZIndex = 50
        frame10.ClipsDescendants = true
        frame10.BackgroundColor3 = Color3.fromRGB(13, 15, 21)
        frame10.BorderSizePixel = 0
        frame10.Parent = playerVisualizationTool

        local uiStroke8 = Instance.new("UIStroke")
        uiStroke8.Color = Color3.fromRGB(255, 92, 190)
        uiStroke8.Thickness = 1
        uiStroke8.Transparency = 0.4
        uiStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        uiStroke8.Parent = frame10

        local absolutePosition = textButton2.AbsolutePosition
        local absoluteSize = textButton2.AbsoluteSize

        frame10.Position = UDim2.fromOffset(
          absolutePosition.X, absolutePosition.Y + absoluteSize.Y + 4
        )

        frame10.Size = UDim2.fromOffset(absoluteSize.X, math.min(#index4 * 32, 160))

        Instance.new("UIListLayout").Parent = frame10

        for index5, value4 in ipairs(index4) do
          local v94 = value4

          local textButton3 = Instance.new("TextButton")
          textButton3.Size = UDim2.new(1, 0, 0, 32)
          textButton3.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
          textButton3.BackgroundTransparency = 1
          textButton3.BorderSizePixel = 0
          textButton3.AutoButtonColor = false
          textButton3.Text = v94

          textButton3.TextColor3 = v94 == v92 and Color3.fromRGB(70, 255, 150)
            or Color3.fromRGB(220, 225, 235)

          textButton3.TextSize = 12
          textButton3.Font = Enum.Font.Code
          textButton3.TextXAlignment = Enum.TextXAlignment.Left
          textButton3.ZIndex = 51
          textButton3.Parent = frame10

          local uiPadding = Instance.new("UIPadding")
          uiPadding.PaddingLeft = UDim.new(0, 14)
          uiPadding.Parent = textButton3

          f1(textButton3.MouseButton1Click, function()
            v92 = v94
            textLabel10.Text = v94
            fn2(v94)
            f54()
          end)
        end

        return
      end
    end)

    return textButton2
  end

  scrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 92, 190)

  function f36(p18, p19, p20)
    return f34(p18, p19, p20)
  end

  scrollingFrame.Active = true
  scrollingFrame.ScrollBarImageTransparency = 0.3
  scrollingFrame.ScrollingEnabled = true
  scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
  scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
  scrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar

  uiListLayout = scrollingFrame:FindFirstChildOfClass("UIListLayout")

  if uiListLayout then
    uiListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
      scrollingFrame.CanvasSize = UDim2.fromOffset(0, uiListLayout.AbsoluteContentSize.Y + 12)
    end)
  end

  scrollingFrame.Parent = mainWindow

  function f4(text4, index6, index7, index8, p21, fn3, p22)
    local frame11 = Instance.new("Frame")
    frame11.Size = UDim2.new(1, 0, 0, 58)
    frame11.BackgroundColor3 = Color3.fromRGB(17, 19, 26)
    frame11.BorderSizePixel = 0
    frame11.Parent = scrollingFrame

    local frame12 = Instance.new("Frame")
    frame12.Size = UDim2.new(0, 2, 1, 0)
    frame12.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
    frame12.BorderSizePixel = 0
    frame12.Parent = frame11

    local textLabel11 = Instance.new("TextLabel")
    textLabel11.Position = UDim2.fromOffset(14, 6)
    textLabel11.Size = UDim2.new(1, -100, 0, 18)
    textLabel11.BackgroundTransparency = 1
    textLabel11.TextColor3 = Color3.fromRGB(214, 220, 234)
    textLabel11.TextSize = 12
    textLabel11.Font = Enum.Font.Code
    textLabel11.TextXAlignment = Enum.TextXAlignment.Left
    textLabel11.Parent = frame11

    local textLabel12 = Instance.new("TextLabel")
    textLabel12.AnchorPoint = Vector2.new(1, 0)
    textLabel12.Position = UDim2.new(1, -12, 0, 6)
    textLabel12.Size = UDim2.fromOffset(76, 18)
    textLabel12.BackgroundTransparency = 1
    textLabel12.TextColor3 = Color3.fromRGB(70, 255, 150)
    textLabel12.TextSize = 12
    textLabel12.Font = Enum.Font.Code
    textLabel12.TextXAlignment = Enum.TextXAlignment.Right
    textLabel12.Parent = frame11

    local frame13 = Instance.new("Frame")
    frame13.Position = UDim2.fromOffset(14, 28)
    frame13.Size = UDim2.new(1, -28, 0, 22)
    frame13.BackgroundTransparency = 1
    frame13.BorderSizePixel = 0
    frame13.Active = true
    frame13.Parent = frame11

    local frame14 = Instance.new("Frame")
    frame14.AnchorPoint = Vector2.new(0, 0.5)
    frame14.Position = UDim2.new(0, 0, 0.5, 0)
    frame14.Size = UDim2.new(1, 0, 0, 4)
    frame14.BackgroundColor3 = Color3.fromRGB(34, 38, 54)
    frame14.BorderSizePixel = 0
    frame14.Parent = frame13

    local frame15 = Instance.new("Frame")
    frame15.Size = UDim2.new(0, 0, 1, 0)
    frame15.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
    frame15.BorderSizePixel = 0
    frame15.Parent = frame14

    local frame16 = Instance.new("Frame")
    frame16.AnchorPoint = Vector2.new(0.5, 0.5)
    frame16.Size = UDim2.fromOffset(8, 18)
    frame16.BackgroundColor3 = Color3.fromRGB(232, 236, 246)
    frame16.BorderSizePixel = 0
    frame16.Parent = frame13

    local uiStroke9 = Instance.new("UIStroke")
    uiStroke9.Color = Color3.fromRGB(255, 92, 190)
    uiStroke9.Thickness = 1
    uiStroke9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke9.Parent = frame16

    local v95 = false

    local function f55(p23)
      if p22 then
        return p22(p23)
      end

      if index8 < 1 then
        return string.format("%.2f", p23)
      end

      return tostring(math.floor(p23 + 0.5))
    end

    local function f56(p24)
      local v96 = math.clamp(p24, index6, index7)

      if index8 > 0 then
        local v97 = math.floor((v96 - index6) / index8 + 0.5)
        v96 = math.clamp(index6 + v97 * index8, index6, index7)
      end

      local v98 = index7 - index6
      local v99 = v98 == 0 and 0 or (v96 - index6) / v98
      frame15.Size = UDim2.new(v99, 0, 1, 0)
      frame16.Position = UDim2.new(v99, 0, 0.5, 0)
      textLabel11.Text = text4
      textLabel12.Text = f55(v96)
      fn3(v96)
    end

    local function f57(index9)
      local v100 = math.max(frame13.AbsoluteSize.X, 1)

      f56(index6
        + (index7 - index6)
          * (math.clamp(index9.Position.X - frame13.AbsolutePosition.X, 0, v100) / v100))
    end

    f1(frame13.InputBegan, function(p25)
      if p25.UserInputType == Enum.UserInputType.MouseButton1
        or p25.UserInputType == Enum.UserInputType.Touch then
        v95 = true
        f57(p25)
      end
    end)

    f1(userInputService.InputChanged, function(p26)
      if v95
        and (p26.UserInputType == Enum.UserInputType.MouseMovement
          or p26.UserInputType == Enum.UserInputType.Touch) then
        f57(p26)
      end
    end)

    f1(userInputService.InputEnded, function(p27)
      if p27.UserInputType == Enum.UserInputType.MouseButton1
        or p27.UserInputType == Enum.UserInputType.Touch then
        v95 = false
      end
    end)

    f56(p21)
    return frame11
  end

  function f5()
    for index10, value5 in ipairs(scrollingFrame:GetChildren()) do
      if not value5:IsA("UICorner") then
        value5:Destroy()
      end
    end
  end

  function f37(p28)
    local v101 = string.upper(p28)
    local x = #v101 * 7

    pcall(function()
      x = textService:GetTextSize(v101, 11, Enum.Font.Code, Vector2.new(1000, 20)).X
    end)

    local frame17 = Instance.new("Frame")
    frame17.Size = UDim2.new(1, 0, 0, 26)
    frame17.BackgroundTransparency = 1
    frame17.BorderSizePixel = 0
    frame17.Parent = scrollingFrame

    local frame18 = Instance.new("Frame")
    frame18.AnchorPoint = Vector2.new(0, 0.5)
    frame18.Position = UDim2.new(0, 3, 0.5, 0)
    frame18.Size = UDim2.fromOffset(6, 6)
    frame18.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
    frame18.BorderSizePixel = 0
    frame18.Parent = frame17

    local textLabel13 = Instance.new("TextLabel")
    textLabel13.Position = UDim2.fromOffset(18, 0)
    textLabel13.Size = UDim2.new(0, x + 4, 1, 0)
    textLabel13.BackgroundTransparency = 1
    textLabel13.Text = v101
    textLabel13.TextColor3 = Color3.fromRGB(232, 236, 246)
    textLabel13.TextSize = 11
    textLabel13.Font = Enum.Font.Code
    textLabel13.TextXAlignment = Enum.TextXAlignment.Left
    textLabel13.Parent = frame17

    local frame19 = Instance.new("Frame")
    frame19.Position = UDim2.new(0, 18 + x + 14, 0.5, 0)
    frame19.Size = UDim2.new(1, -(18 + x + 14), 0, 1)
    frame19.BackgroundColor3 = Color3.fromRGB(44, 48, 66)
    frame19.BorderSizePixel = 0
    frame19.Parent = frame17

    return frame17
  end

  function f6()
    local uiListLayout4 = Instance.new("UIListLayout")
    uiListLayout4.Padding = UDim.new(0, 6)
    uiListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout4.Parent = scrollingFrame

    v22(scrollingFrame)
    return uiListLayout4
  end

  v20 = {}

  function f7(p29, fn4)
    v21 = p29

    for key5, value6 in pairs(v20) do
      local v102 = key5 == p29
      local label = value6:FindFirstChild("Label")
      local index11 = value6:FindFirstChild("Index")
      local bar = value6:FindFirstChild("Bar")

      if label then
        label.TextColor3 = v102 and Color3.fromRGB(240, 244, 252)
          or Color3.fromRGB(122, 130, 156)
      end

      if index11 then
        index11.TextColor3 = v102 and Color3.fromRGB(255, 92, 190)
          or Color3.fromRGB(88, 95, 120)
      end

      if bar then
        bar.Size = v102 and UDim2.new(1, 0, 0, 2) or UDim2.new(0, 0, 0, 2)
      end

      value6.BackgroundTransparency = v102 and 0.92 or 1
    end

    f5()
    scrollingFrame.CanvasPosition = Vector2.new(0, 0)
    fn4()
  end

  v21 = nil

  local function makeTextButton(key6, p30)
    local v103 = 1

    for key7 in pairs(v20) do
      v103 = v103 + 1
    end

    local textButton4 = Instance.new("TextButton")
    textButton4.Size = UDim2.fromOffset(92, 28)
    textButton4.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
    textButton4.BackgroundTransparency = 1
    textButton4.BorderSizePixel = 0
    textButton4.AutoButtonColor = false
    textButton4.Text = ""
    textButton4.LayoutOrder = v103
    textButton4.Parent = tabStrip

    local index12 = Instance.new("TextLabel")
    index12.Name = "Index"
    index12.Position = UDim2.fromOffset(8, 0)
    index12.Size = UDim2.fromOffset(16, 28)
    index12.BackgroundTransparency = 1
    index12.Text = string.format("%02d", v103)
    index12.TextColor3 = Color3.fromRGB(88, 95, 120)
    index12.TextSize = 9
    index12.Font = Enum.Font.Code
    index12.TextXAlignment = Enum.TextXAlignment.Left
    index12.Parent = textButton4

    local label2 = Instance.new("TextLabel")
    label2.Name = "Label"
    label2.Position = UDim2.fromOffset(28, 0)
    label2.Size = UDim2.new(1, -32, 1, 0)
    label2.BackgroundTransparency = 1
    label2.Text = string.upper(key6)
    label2.TextColor3 = Color3.fromRGB(122, 130, 156)
    label2.TextSize = 12
    label2.Font = Enum.Font.Code
    label2.TextXAlignment = Enum.TextXAlignment.Left
    label2.Parent = textButton4

    local bar2 = Instance.new("Frame")
    bar2.Name = "Bar"
    bar2.AnchorPoint = Vector2.new(0.5, 1)
    bar2.Position = UDim2.new(0.5, 0, 1, 0)
    bar2.Size = UDim2.new(0, 0, 0, 2)
    bar2.BackgroundColor3 = Color3.fromRGB(255, 92, 190)
    bar2.BorderSizePixel = 0
    bar2.Parent = textButton4

    v20[key6] = textButton4
    return textButton4
  end

  v22 = nil

  function v22(parent)
    local uiPadding2 = Instance.new("UIPadding")
    uiPadding2.PaddingTop = UDim.new(0, 2)
    uiPadding2.PaddingBottom = UDim.new(0, 12)
    uiPadding2.PaddingLeft = UDim.new(0, 0)
    uiPadding2.PaddingRight = UDim.new(0, 8)
    uiPadding2.Parent = parent
  end

  local v104 = makeTextButton("Main", "crosshair")
  local v105 = makeTextButton("ESP", "eye")
  local v106 = makeTextButton("Mics", "globe")
  local v107 = makeTextButton("About", "info")

  function f38(p31)
    v4.TrackingEnabled = p31

    if p31 then
      aimToggle.Text = "AIM"
      aimToggle.BackgroundColor3 = Color3.fromRGB(70, 255, 150)
      f27("Aimbot ON")
    else
      aimToggle.Text = "OFF"
      aimToggle.BackgroundColor3 = Color3.fromRGB(235, 65, 65)

      task.delay(0.3, function()
        if not v4.TrackingEnabled then
          aimToggle.Text = "AIM"
        end
      end)

      f27("Aimbot OFF")
    end

    fovCircle.Visible = p31 and v4.FOVEnabled
  end

  function f39(p32)
    local v108 = tonumber(p32) or 100

    if v108 >= 100 then
      return true
    end

    if v108 <= 0 then
      return false
    end

    return math.random(1, 100) <= v108
  end

  function f40(p33)
    if not p33 or p33 == localPlayer then
      return false
    elseif v4.SA2_TeamTarget == "All" then
      return true
    else
      if v4.SA2_TeamTarget == "Teams" then
        return v8(p33)
      end

      return not v8(p33)
    end
  end

  function f8(p34)
    if typeof(p34) ~= "Instance" then
      return false
    end

    if not (p34:IsA("RemoteEvent") or p34:IsA("RemoteFunction") or p34:IsA("UnreliableRemoteEvent")) then
      return false
    else
      local v109 = string.lower(p34.Name)

      for index13, value7 in ipairs(v4.SA2_RemoteNames or {}) do
        if string.find(v109, string.lower(tostring(value7)), 1, true) then
          return true
        end
      end

      return false
    end
  end

  function f9(p35)
    local v110, v111, v112 = f26(p35)
    return v110 ~= nil and v111 ~= nil and v111.Health > 0 and v112 ~= nil
  end

  -- ==========================================================================
  -- Rapid Fire
  -- ==========================================================================
  local lastFireCall = nil

  local function startFireCapture()
    if type(hookmetamethod) ~= "function" or type(newcclosure) ~= "function"
      or type(getnamecallmethod) ~= "function" or type(checkcaller) ~= "function" then
      return
    end

    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(...)
      if checkcaller() then
        return oldNamecall(...)
      end

      local method = getnamecallmethod()
      if method == "FireServer" or method == "InvokeServer" then
        local args = { ... }
        local remote = args[1]

        if f8(remote) then
          local rest = {}
          for i = 2, #args do
            rest[i - 1] = args[i]
          end
          lastFireCall = { Remote = remote, Method = method, Args = rest, Time = os.clock() }
        end
      end

      return oldNamecall(...)
    end))
  end

  startFireCapture()

  local lastRapidFireTime = 0

  f1(runService.Heartbeat, function()
    if not v4.RapidFire then
      return
    end

    local now = os.clock()
    local interval = 1 / math.max(tonumber(v4.RapidFireRate) or 20, 1)

    if now - lastRapidFireTime < interval then
      return
    end

    local target = f32(v4.RapidFireFOV)
    if not target then
      return
    end

    lastRapidFireTime = now

    if lastFireCall and lastFireCall.Remote and lastFireCall.Remote.Parent then
      pcall(function()
        if lastFireCall.Method == "FireServer" then
          lastFireCall.Remote:FireServer(unpack(lastFireCall.Args))
        else
          lastFireCall.Remote:InvokeServer(unpack(lastFireCall.Args))
        end
      end)
    else
      local character9 = localPlayer.Character
      local tool2 = character9 and character9:FindFirstChildOfClass("Tool")

      if tool2 then
        pcall(function() tool2:Activate() end)

        task.delay(0.03, function()
          if tool2 and tool2.Parent == character9 then
            pcall(function() tool2:Deactivate() end)
          end
        end)
      end
    end
  end)

  -- ==========================================================================
  -- Client-side Anti-Kick (blocks LocalPlayer:Kick & Idled AFK kicks only)
  -- ==========================================================================
  local antiKickConnections = {}
  local antiKickHookInstalled = false

  local function setAntiAFK(enabled)
    for _, conn in ipairs(antiKickConnections) do
      pcall(function() conn:Disconnect() end)
    end
    table.clear(antiKickConnections)

    if not enabled or typeof(getconnections) ~= "function" then
      return
    end

    pcall(function()
      for _, conn in ipairs(getconnections(localPlayer.Idled)) do
        if conn.Disable then
          conn:Disable()
          table.insert(antiKickConnections, conn)
        end
      end
    end)
  end

  local function installAntiKickHook()
    if antiKickHookInstalled then
      return
    end
    if type(hookmetamethod) ~= "function" or type(newcclosure) ~= "function"
      or type(getnamecallmethod) ~= "function" then
      return
    end

    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
      if v4.AntiKick and self == localPlayer and getnamecallmethod() == "Kick" then
        if type(checkcaller) ~= "function" or not checkcaller() then
          return nil
        end
      end
      return oldNamecall(self, ...)
    end))

    antiKickHookInstalled = true
  end

  installAntiKickHook()
  setAntiAFK(v4.AntiKick)

  v23 = {
    targetPart = nil,
    targetPlayer = nil,
    namecallOld = nil,
    indexOld = nil,
    mouseHookActive = false,
    hookActive = false,
    fovCircle = nil,
    fovStroke = nil,
  }

  function f10(index14)
    local v113 = not index14 or not index14.Parent
    local zero

    if v113 then
      return nil
    else
      local v114 = tonumber(v4.SA2_Prediction)
      local v115 = math.clamp(v114 or 0, 0, 0.5)

      if v115 <= 0 then
        return index14.Position
      end

      zero = Vector3.zero
      pcall(function() zero = index14.AssemblyLinearVelocity end)
      return index14.Position + zero * v115
    end
  end

  function f11()
    if v23.namecallOld and hookmetamethod then
      pcall(function() hookmetamethod(game, "__namecall", v23.namecallOld) end)
      v23.namecallOld = nil
    end

    if v23.indexOld and hookmetamethod then
      pcall(function() hookmetamethod(game, "__index", v23.indexOld) end)
      v23.indexOld = nil
    end

    v23.hookActive = false
    v23.mouseHookActive = false
  end

  function f12(p36)
    local v116 = v24(p36)

    if not v116 then
      return nil
    elseif v4.SA2_TargetPart == "Random" then
      if f39(v4.SA2_HeadshotChance) then
        return f25(v116, "Head") or f25(v116, "HumanoidRootPart")
      end

      return f25(v116, "HumanoidRootPart") or f25(v116, "Head")
    else
      return f25(v116, v4.SA2_TargetPart) or f25(v116, "Head") or f25(v116, "HumanoidRootPart")
    end
  end

  v24 = nil

  function f13(key8, p37)
    if not v4.SA2_Wallcheck then
      return true
    end

    if not key8 or not p37 then
      return false
    else
      local currentCamera3 = workspaceService.CurrentCamera

      if not currentCamera3 then
        return false
      else
        local position8 = currentCamera3.CFrame.Position
        local position9 = p37.Position
        local rayParams = v23.rayParams

        if not rayParams then
          rayParams = RaycastParams.new()
          rayParams.FilterType = Enum.RaycastFilterType.Exclude
          rayParams.IgnoreWater = true

          v23.rayParams = rayParams
        end

        local character4 = localPlayer.Character
        local v117 = os.clock()
        local visibilityCache = v23.visibilityCache

        if not visibilityCache then
          visibilityCache = setmetatable({}, { __mode = "k" })
          v23.visibilityCache = visibilityCache
        end

        local v118 = visibilityCache[key8]

        if v118 and v118.character == character4 and v117 - v118.time < 0.08 then
          return v118.visible
        else
          rayParams.FilterDescendantsInstances = { character4, key8 }

          local v119 = workspaceService:Raycast(position8, position9 - position8, rayParams)
            == nil

          visibilityCache[key8] = { character = character4, time = v117, visible = v119 }
          return v119
        end
      end
    end
  end

  function v24(p38)
    if not p38 then
      return nil
    elseif typeof(p38) == "Instance" then
      if p38:IsA("Player") then
        return p38.Character
      end

      if p38:IsA("Model") then
        return p38
      end

      return nil
    else
      return nil
    end
  end

  function f14()
    if not v4.SilentAimHK then
      v23.targetPlayer = nil
      v23.targetPart = nil
      return
    else
      local targetPlayer, targetPart = f41()

      v23.targetPlayer = targetPlayer
      v23.targetPart = targetPart

      return
    end
  end

  function f41()
    local health

    if not v4.SilentAimHK then
      return nil, nil
    else
      local currentCamera4 = workspaceService.CurrentCamera

      if not currentCamera4 then
        return nil, nil
      else
        local vector = Vector2.new(
          currentCamera4.ViewportSize.X / 2, currentCamera4.ViewportSize.Y / 2
        )

        local v120 = nil
        local v121 = nil
        local huge2 = math.huge
        local v122 = (tonumber(v4.SA2_FovRadius) or 100) ^ 2
        local v123 = tonumber(v4.SA2_TargetRange) or 500
        local character5 = localPlayer.Character
        local humanoidRootPart2 = character5 and character5:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart2 then
          return nil, nil
        else
          local position10 = humanoidRootPart2.Position
          local v124 = v123 * v123

          for index15, value8 in ipairs(getPlayers) do
            if f40(value8) and f9(value8) then
              local character6 = value8.Character
              local v125 = f12(value8)

              if character6 and v125 then
                local v126 = v125.Position - position10
                local v127 = v126.X * v126.X + v126.Y * v126.Y + v126.Z * v126.Z

                if v127 <= v124 then
                  local v128, v129 = currentCamera4:WorldToViewportPoint(v125.Position)
                  local v130 = false
                  local huge3 = math.huge

                  if v4.SA2_ThreeSixtyMode then
                    v130 = true
                  elseif v129 and v128.Z > 0 then
                    local v131 = v128.X - vector.X
                    local v132 = v128.Y - vector.Y
                    huge3 = v131 * v131 + v132 * v132
                    v130 = huge3 <= v122
                  end

                  if v130 and f13(character6, v125) then
                    if v4.SA2_GetTarget == "Lowest Health" then
                      local humanoid2 = character6:FindFirstChildOfClass("Humanoid")
                      health = humanoid2 and humanoid2.Health or math.huge
                    else
                      health = v4.SA2_ThreeSixtyMode and v127 or huge3
                    end

                    if health < huge2 then
                      v121 = v125
                      huge2 = health
                      v120 = value8
                    end
                  end
                end
              end
            end
          end

          return v120, v121
        end
      end
    end
  end

  function f42(p39, p40, p41, p42)
    local v133 = typeof(p39)
    local v134 = type(p40) == "string" and string.lower(p40) or ""

    if v133 == "Vector3" then
      if v134 == "direction" or v134 == "lookvector" or v134 == "dir" or v134 == "aimdirection" then
        local v135 = p41 - p39
        return v135.Magnitude > 0 and v135.Unit or p39
      end

      if v134 == "hitposition" or v134 == "hitpos" or v134 == "endposition" or v134 == "endpos"
        or v134 == "targetposition" then
        return p41
      end

      if v4.SA2_BulletTeleport
        and (v134 == "origin" or v134 == "start" or v134 == "startpos" or v134 == "startposition"
          or v134 == "muzzleposition") then
        local v136 = p41 - p39
        return v136.Magnitude > 0 and p41 - v136.Unit * 2 or p39
      end

      return p39
    elseif v133 == "CFrame" then
      if v134 == "direction" or v134 == "lookvector" or v134 == "dir" then
        return CFrame.lookAt(p39.Position, p41)
      end

      if v134 == "origin" or v134 == "start" or v134 == "startpos" or v134 == "startposition" then
        if v4.SA2_BulletTeleport then
          local v137 = p41 - p39.Position

          if v137.Magnitude > 0 then
            return CFrame.new(p41 - v137.Unit * 2)
          end

          return p39
        end

        return p39
      end

      return p39
    elseif v133 == "Ray" then
      local origin = p39.Origin

      if v4.SA2_BulletTeleport then
        local v138 = p41 - origin

        if v138.Magnitude > 0 then
          origin = p41 - v138.Unit * 2
        end
      end

      local v139 = p41 - origin
      return v139.Magnitude > 0 and Ray.new(origin, v139.Unit * 1000) or p39
    else
      if v133 == "table" then
        local v140 = false
        local v141 = {}
        local v142 = false
        local v143 = false

        for key9, value9 in pairs(p39) do
          local v144 = type(key9) == "string" and string.lower(key9) or ""
          v141[key9] = f42(value9, v144, p41, p42)

          if v144 == "direction" or v144 == "lookvector" or v144 == "dir" then
            v142 = true
          elseif v144 == "hitposition" or v144 == "hitpos" or v144 == "endposition"
            or v144 == "endpos" then
            v143 = true
          elseif v144 == "hitpart" or v144 == "target" then
            v140 = true
          end
        end

        if v142 and not v143 then
          v141.hitPosition = p41
        end

        if v142 and not v140 then
          v141.hitPart = p42
        end

        if v4.SA2_Wallbang then
          for key10 in pairs(v141) do
            local v145 = type(key10) == "string" and string.lower(key10) or ""

            if v145 == "hitthroughwall" or v145 == "ignorewalls" or v145 == "wallbang"
              or v145 == "penetrate" then
              v141[key10] = true
            end
          end
        end

        return v141
      end

      return p39
    end
  end

  function f15(p43, p44, p45)
    local v146 = table.clone(p43)

    for index16, value10 in ipairs(v146) do
      local v147 = typeof(value10)

      if v147 == "table" then
        v146[index16] = f42(value10, nil, p44, p45)
      elseif v147 == "Vector3" then
        local v148 = p44 - value10

        if v148.Magnitude > 0 then
          v146[index16] = v148.Unit * math.max(v148.Magnitude, 1)
        end
      elseif v147 == "CFrame" then
        v146[index16] = CFrame.lookAt(value10.Position, p44)
      elseif v147 == "Ray" then
        v146[index16] = f42(value10, nil, p44, p45)
      end
    end

    return v146
  end

  function f16(p46)
    v4.SilentAimHK = p46

    if p46 then
      v25()
      f27("Silent Aim ON")
    else
      v23.targetPlayer = nil
      v23.targetPart = nil

      f11()
      f27("Silent Aim OFF")
    end
  end

  v25 = nil

  function v25()
    if v23.hookActive then
      return
    end

    if type(hookmetamethod) ~= "function" or type(newcclosure) ~= "function"
      or type(getnamecallmethod) ~= "function" or type(checkcaller) ~= "function" then
      return
    end

    local v149 = {}
    local v150 = nil
    local v151 = -1
    local v152 = false
    local getMouse = nil

    local f58

    function f58()
      local sa2AimMethods = v4.SA2_AimMethods or {}

      if sa2AimMethods == v150 and #sa2AimMethods == v151 then
        return
      end

      v150 = sa2AimMethods
      v151 = #sa2AimMethods
      v149 = {}
      v152 = false

      for index17, value11 in ipairs(sa2AimMethods) do
        v149[value11] = true

        if value11 == "Mouse.Hit" then
          v152 = true
        end
      end
    end

    local f59

    function f59()
      getMouse = localPlayer:GetMouse()
      return getMouse
    end

    f58()

    local v153 = nil

    v153 = hookmetamethod(game, "__namecall", newcclosure(function(...)
      if not v4.SilentAimHK then
        return v153(...)
      elseif v4._SA2HookBusy then
        return v153(...)
      elseif checkcaller() then
        return v153(...)
      else
        local v154 = getnamecallmethod()
        local v155 = v154 == "Raycast"
        local v156 = not v155
        local v157 = v154 == "FireServer"
        local v158 = v154 == "InvokeServer"

        if v156 and not v157 and not v158 then
          return v153(...)
        else
          f58()
          local v159 = v149

          if v155 and not v159.Raycast then
            return v153(...)
          end

          if v157 and not v159.FireServer then
            return v153(...)
          end

          if v158 and not v159.InvokeServer then
            return v153(...)
          else
            local v160 = { ... }

            if (v157 or v158) and not f8(v160[1]) then
              return v153(...)
            end

            if not v4.SA2_ThreeSixtyMode and not f39(v4.SA2_HitChance) then
              return v153(...)
            else
              local targetPart2 = v23.targetPart

              if not targetPart2 or not targetPart2.Parent then
                return v153(...)
              else
                local v161 = f10(targetPart2)

                if not v161 then
                  return v153(...)
                elseif v155 then
                  local v162 = v160[2]
                  local v163 = v160[3]

                  if typeof(v162) ~= "Vector3" or typeof(v163) ~= "Vector3" then
                    return v153(...)
                  elseif v4.SA2_BulletTeleport then
                    local v164 = v161 - v162

                    if v164.Magnitude > 0 then
                      local unit = v164.Unit
                      v160[2] = v161 - unit * 2
                      v160[3] = unit * (v164.Magnitude + 2)
                    end

                    return v153(unpack(v160))
                  elseif v4.SA2_Wallbang then
                    return {
                      Instance = targetPart2,
                      Position = v161,
                      Normal = (v161 - v162).Magnitude > 0 and (v161 - v162).Unit
                        or Vector3.new(0, 1, 0),
                      Material = targetPart2.Material,
                      Distance = (v161 - v162).Magnitude,
                    }
                  else
                    local v165 = v161 - v162

                    if v165.Magnitude > 0 then
                      v160[3] = v165.Unit * v163.Magnitude
                    end

                    return v153(unpack(v160))
                  end
                else
                  return v153(unpack((f15(v160, v161, targetPart2))))
                end
              end
            end
          end
        end
      end
    end))

    v23.namecallOld = v153
    v23.hookActive = true

    local v166

    if not v23.indexOld and v152 then
      v166 = nil

      v166 = hookmetamethod(game, "__index", newcclosure(function(p47, p48)
        if not v4.SilentAimHK or v4._SA2HookBusy or checkcaller() then
          return v166(p47, p48)
        end

        f58()

        if not v152 then
          return v166(p47, p48)
        end

        if p47 ~= (getMouse or f59()) then
          return v166(p47, p48)
        else
          local targetPart3 = v23.targetPart

          if not targetPart3 or not targetPart3.Parent then
            return v166(p47, p48)
          else
            local currentCamera5 = workspaceService.CurrentCamera
            local v167 = not currentCamera5
            local v168 = f10(targetPart3)

            if v167 or not v168 then
              return v166(p47, p48)
            elseif p48 == "Hit" then
              local v169 = v168 - currentCamera5.CFrame.Position

              if v169.Magnitude > 0 then
                return CFrame.lookAt(v168, v168 + v169.Unit)
              end

              return v166(p47, p48)
            elseif p48 == "Target" then
              return targetPart3
            elseif p48 == "TargetFilter" then
              return nil
            elseif p48 == "UnitRay" then
              local v170 = v168 - currentCamera5.CFrame.Position

              if v170.Magnitude > 0 then
                return Ray.new(currentCamera5.CFrame.Position, v170.Unit * (v170.Magnitude + 5))
              end

              return v166(p47, p48)
            elseif p48 == "X" then
              return currentCamera5:WorldToViewportPoint(v168).X
            else
              if p48 == "Y" then
                return currentCamera5:WorldToViewportPoint(v168).Y
              end

              return v166(p47, p48)
            end
          end
        end
      end))

      v23.indexOld = v166
      v23.mouseHookActive = true
    end
  end

  f1(runService.Heartbeat, function()
    if not v4.SilentAimHK then
      return
    else
      local v171 = os.clock()

      if v171 - (v23.lastScan or 0) < 0.066667 then
        return
      end

      v23.lastScan = v171
      f14()
      return
    end
  end)

  local limsSilentAimFOV = Instance.new("ScreenGui")
  limsSilentAimFOV.Name = "limsSilentAimFOV"
  limsSilentAimFOV.ResetOnSpawn = false
  limsSilentAimFOV.IgnoreGuiInset = true
  limsSilentAimFOV.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  limsSilentAimFOV.Parent = localPlayer:WaitForChild("PlayerGui")

  fov = Instance.new("Frame")
  fov.Name = "FOV"
  fov.AnchorPoint = Vector2.new(0.5, 0.5)
  fov.BackgroundTransparency = 1
  fov.BorderSizePixel = 0
  fov.Visible = false
  fov.Parent = limsSilentAimFOV

  Instance.new("UICorner", fov).CornerRadius = UDim.new(1, 0)

  uiStroke3 = Instance.new("UIStroke")
  uiStroke3.Thickness = 1
  uiStroke3.Parent = fov

  v23.fovCircle = fov
  v23.fovStroke = uiStroke3

  f1(runService.Heartbeat, function()
    if not v4.SilentAimHK then
      if fov.Visible then
        fov.Visible = false
      end

      return
    else
      local v172 = os.clock()

      if v172 - (v23.lastFovUpdate or 0) < 0.25 then
        return
      else
        v23.lastFovUpdate = v172
        local currentCamera6 = workspaceService.CurrentCamera

        if not currentCamera6 then
          return
        else
          local sa2FovVisible = v4.SilentAimHK and v4.SA2_FovVisible
            and not v4.SA2_ThreeSixtyMode

          fov.Visible = sa2FovVisible

          if sa2FovVisible then
            local viewportSize3 = currentCamera6.ViewportSize

            fov.Position = UDim2.fromOffset(viewportSize3.X / 2, viewportSize3.Y / 2)

            fov.Size = UDim2.fromOffset(
              math.max(2, v4.SA2_FovRadius * 2), math.max(2, v4.SA2_FovRadius * 2)
            )

            uiStroke3.Color = v23.targetPart and v4.SA2_FovTargetColor or v4.SA2_FovColor
            uiStroke3.Transparency = 1 - math.clamp(v4.SA2_FovTransparency, 0, 1)
          end

          return
        end
      end
    end
  end)

  f1(userInputService.InputBegan, function(p49, p50)
    if p50 then
      return
    end

    if p49.KeyCode == v4.SA2_Key then
      f16(not v4.SilentAimHK)
    end
  end)

  if Window and type(Window.OnDestroy) == "function" then
    pcall(function() Window:OnDestroy(function() pcall(function() f11() end) end) end)
  end

  function f43()
    f6()
    f37("Visual Overlay")

    f36("Enable ESP", v4.ESPEnabled, function(espEnabled) v4.ESPEnabled = espEnabled end)
    f36("Box ESP", v4.BoxESP, function(boxESP) v4.BoxESP = boxESP end)
    f36("Name Tags", v4.NameTags, function(nameTags) v4.NameTags = nameTags end)
    f36("Distance", v4.Distance, function(distance) v4.Distance = distance end)
    f36("Health Bar", v4.HealthBar, function(healthBar2) v4.HealthBar = healthBar2 end)
  end

  function f45()
    f6()
    f37("Silent Aim & Aimbot & Triggerbot")

    f34("Silent aim", v4.SilentAimHK, function(p51)
      f16(p51)
      task.defer(function() f7("Main", f45) end)
    end)

    if v4.SilentAimHK then
      f34("Wall Check", v4.SA2_Wallcheck, function(sa2Wallcheck)
        v4.SA2_Wallcheck = sa2Wallcheck
      end)

      f34("Show FOV", v4.SA2_FovVisible, function(sa2FovVisible2)
        v4.SA2_FovVisible = sa2FovVisible2
      end)

      f4("FOV", 10, 500, 5, v4.SA2_FovRadius, function(sa2FovRadius)
        v4.SA2_FovRadius = sa2FovRadius
      end)
    end

    f34("Aimbot", v4.TrackingEnabled, function(p52)
      f38(p52)
      task.defer(function() f7("Main", f45) end)
    end)

    if v4.TrackingEnabled then
      f37("Aim Settings")

      f4(
        "Smoothness", 0.1, 0.9, 0.05, v4.Smoothness,
        function(smoothness) v4.Smoothness = smoothness end,
        function(p53) return string.format("%.2f", p53) end
      )

      f4("FOV Size", 10, 500, 5, v4.FOVSize, function(index18)
        v4.FOVSize = index18
        fovCircle.Size = UDim2.fromOffset(index18 * 2, index18 * 2)
      end)

      f34("Wall Check", v4.WallCheck, function(wallCheck) v4.WallCheck = wallCheck end)

      f34("Team Check", v4.TeamCheck, function(p54)
        v4.TeamCheck = p54

        f27("Team Check " .. (p54 and "ON" or "OFF") .. "  •  You: "
          .. tostring(v7(localPlayer) or "not detected"))

        local count3 = 0

        for index19, value12 in ipairs(players:GetPlayers()) do
          if value12 ~= localPlayer and count3 < 3 then
            count3 = count3 + 1

            f27(string.sub(value12.Name, 1, 10) .. ": "
              .. tostring(v7(value12) or "not detected")
              .. (v8(value12) and " (mate)" or " (enemy)"))
          end
        end
      end)

      f35("Aim Part", { "Head", "Torso", "(Soon)" }, v4.AimPart, function(aimPart)
        v4.AimPart = aimPart
      end)

      f34("Hide FOV Circle", not v4.FOVEnabled, function(p55)
        v4.FOVEnabled = not p55
        fovCircle.Visible = v4.FOVEnabled and v4.TrackingEnabled
      end)
    end

    f34("Triggerbot", v4.Triggerbot, function(p56)
      v4.Triggerbot = p56

      if triggerbotFOV then
        local v173 = triggerbotFOV
        v173.Visible = p56 and v4.TriggerbotFOVVisible
      end

      f27(p56 and "Triggerbot ON" or "Triggerbot OFF")

      task.defer(function()
        if v21 == "Main" then
          f7("Main", f45)
        end
      end)
    end)

    if v4.Triggerbot then
      v4.TriggerbotRate = 100
      v4.TriggerbotInterval = 0.01

      f34("Show FOV", v4.TriggerbotFOVVisible, function(p57)
        v4.TriggerbotFOVVisible = p57

        if triggerbotFOV then
          local v174 = triggerbotFOV
          v174.Visible = v4.Triggerbot and p57
        end
      end)

      f4("FOV", 10, 500, 5, v4.TriggerbotFOV, function(index20)
        v4.TriggerbotFOV = index20

        if triggerbotFOV then
          triggerbotFOV.Size = UDim2.fromOffset(index20 * 2, index20 * 2)
        end
      end)
    end

    f34("Rapid Fire", v4.RapidFire, function(rapidFire)
      v4.RapidFire = rapidFire
      f27(rapidFire and "Rapid Fire ON" or "Rapid Fire OFF")

      task.defer(function()
        if v21 == "Main" then
          f7("Main", f45)
        end
      end)
    end)

    if v4.RapidFire then
      f27("Rapid Fire reuses Team Check / Wall Check above - it only replays into a "
        .. "valid, visible enemy")

      f4("Rate (shots/sec)", 1, 40, 1, v4.RapidFireRate, function(rapidFireRate)
        v4.RapidFireRate = rapidFireRate
      end)

      f4("FOV", 10, 500, 5, v4.RapidFireFOV, function(rapidFireFOV)
        v4.RapidFireFOV = rapidFireFOV
      end)
    end
  end

  v26 = nil
  v27 = false
  fpsCounter = nil
  textLabel = nil
  mastersamFPSOverlay = nil
  connect = nil

  function f17()
    if connect then
      connect:Disconnect()
      connect = nil
    end

    if fpsCounter then
      fpsCounter:Destroy()
      fpsCounter = nil
      textLabel = nil
    end

    if mastersamFPSOverlay then
      mastersamFPSOverlay:Destroy()
      mastersamFPSOverlay = nil
    end

    v28 = 0
    v29 = 0
  end

  v28 = 0
  v29 = 0

  function f46()
    f17()

    mastersamFPSOverlay = Instance.new("ScreenGui")
    mastersamFPSOverlay.Name = "limsFPSOverlay"
    mastersamFPSOverlay.ResetOnSpawn = false
    mastersamFPSOverlay.IgnoreGuiInset = true
    mastersamFPSOverlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    mastersamFPSOverlay.DisplayOrder = 9999
    mastersamFPSOverlay.Parent = localPlayer:WaitForChild("PlayerGui")

    fpsCounter = Instance.new("Frame")
    fpsCounter.Name = "FPSCounter"
    fpsCounter.AnchorPoint = Vector2.new(1, 0)
    fpsCounter.Position = UDim2.new(1, -14, 0, 14)
    fpsCounter.Size = UDim2.fromOffset(82, 28)
    fpsCounter.BackgroundColor3 = Color3.fromRGB(17, 19, 26)
    fpsCounter.BackgroundTransparency = 0.12
    fpsCounter.BorderSizePixel = 0
    fpsCounter.ZIndex = 100
    fpsCounter.Parent = mastersamFPSOverlay

    local textLabel14 = Instance.new("TextLabel")
    textLabel14.Position = UDim2.fromOffset(8, 4)
    textLabel14.Size = UDim2.new(0.38, 0, 0, 20)
    textLabel14.BackgroundTransparency = 1
    textLabel14.Text = "FPS"
    textLabel14.TextColor3 = Color3.fromRGB(255, 170, 205)
    textLabel14.TextSize = 10
    textLabel14.Font = Enum.Font.BuilderSansBold
    textLabel14.TextXAlignment = Enum.TextXAlignment.Left
    textLabel14.ZIndex = 101
    textLabel14.Parent = fpsCounter

    textLabel = Instance.new("TextLabel")
    textLabel.Position = UDim2.new(0.38, 0, 0, 4)
    textLabel.Size = UDim2.new(0.62, -8, 0, 20)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = "-- FPS"
    textLabel.TextColor3 = Color3.fromRGB(80, 230, 140)
    textLabel.TextSize = 10
    textLabel.Font = Enum.Font.BuilderSansBold
    textLabel.TextXAlignment = Enum.TextXAlignment.Right
    textLabel.ZIndex = 101
    textLabel.Parent = fpsCounter

    local textLabel15 = Instance.new("TextLabel")
    textLabel15.Position = UDim2.fromOffset(0, 0)
    textLabel15.Size = UDim2.fromOffset(0, 0)
    textLabel15.BackgroundTransparency = 1
    textLabel15.Text = ""
    textLabel15.TextColor3 = Color3.fromRGB(150, 160, 180)
    textLabel15.TextSize = 1
    textLabel15.Font = Enum.Font.BuilderSansMedium
    textLabel15.TextXAlignment = Enum.TextXAlignment.Left
    textLabel15.ZIndex = 101
    textLabel15.Parent = fpsCounter

    connect = runService.RenderStepped:Connect(function(delta)
      if not v27 or not textLabel then
        return
      end

      if delta > 0 then
        v28 = v28 + delta
        v29 = v29 + 1
      end

      if v28 >= 1 then
        textLabel.Text = tostring((math.floor(v29 / v28 + 0.5))) .. " FPS"
        v28 = 0
        v29 = 0
      end
    end)
  end

  v30 = {}
  terrain = workspace.Terrain
  v31 = false
  v32 = 0

  v33 = {
    quality = nil,
    meshDetail = nil,
    lighting = {},
    terrain = {},
    instances = setmetatable({}, { __mode = "k" }),
  }

  v34 = {}
  v35 = 0
  v36 = false
  connect2 = nil
  connect3 = nil

  v37 = {
    GlobalShadows = false,
    FogStart = 9000000000,
    FogEnd = 9000000000,
    Brightness = 0.5,
    Ambient = Color3.fromRGB(180, 180, 180),
    OutdoorAmbient = Color3.fromRGB(180, 180, 180),
    ShadowSoftness = 0,
    EnvironmentDiffuseScale = 0,
    EnvironmentSpecularScale = 0,
    ExposureCompensation = 0,
  }

  v38 = {
    WaterWaveSize = 0,
    WaterWaveSpeed = 0,
    WaterReflectance = 0,
    WaterTransparency = 0,
    Decoration = false,
  }

  function f47(p58, key11)
    return p58[key11]
  end

  function f22(p59, key12, p60)
    p59[key12] = p60
  end

  function f18(p61, p62)
    for key13, value13 in pairs(p62) do
      pcall(f22, p61, key13, value13)
      p62[key13] = nil
    end
  end

  function f48(p63, p64, p65)
    for key14, value14 in pairs(p65) do
      local v175, v176 = pcall(f47, p63, key14)

      if v175 then
        if p64[key14] == nil then
          p64[key14] = v176
        end

        pcall(f22, p63, key14, value14)
      end
    end
  end

  function f19(p66)
    while v31 and v32 == p66 do
      task.wait()

      if v32 ~= p66 then
        break
      else
        local v177 = os.clock()

        while v35 > 0 do
          v34[v35] = nil
          v35 = v35 - 1

          if os.clock() - v177 > 0.004 then
            break
          end
        end

        if v35 == 0 then
          break
        end
      end
    end

    if v32 == p66 then
      v36 = false
    end
  end

  function f49(p67)
    v35 = v35 + 1
    v34[v35] = p67

    if not v36 then
      v36 = true
      task.spawn(f19, v32)
    end
  end

  function v30.IsEnabled()
    return v31
  end

  function v30.Enable()
    if v31 then
      return
    end

    v31 = true
    v32 = v32 + 1
    local rendering = settings().Rendering

    pcall(function()
      v33.quality = rendering.QualityLevel
      v33.meshDetail = rendering.MeshPartDetailLevel
    end)

    pcall(function() rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function() rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01 end)

    f48(lighting, v33.lighting, v37)
    f48(terrain, v33.terrain, v38)

    v34 = {}
    v35 = 0

    for index21, value15 in ipairs(lighting:GetDescendants()) do
      v35 = v35 + 1
      v34[v35] = value15
    end

    for index22, value16 in ipairs(workspace:GetDescendants()) do
      v35 = v35 + 1
      v34[v35] = value16
    end

    v36 = true
    task.spawn(f19, v32)

    if connect2 then
      connect2:Disconnect()
    end

    if connect3 then
      connect3:Disconnect()
    end

    connect2 = workspace.DescendantAdded:Connect(f49)
    connect3 = lighting.DescendantAdded:Connect(f49)
    f27("Potato Graphics enabled")
  end

  function v30.Disable()
    if not v31 then
      return
    end

    v31 = false
    v32 = v32 + 1
    local v178 = v32

    if connect2 then
      connect2:Disconnect()
      connect2 = nil
    end

    if connect3 then
      connect3:Disconnect()
      connect3 = nil
    end

    v34 = {}
    v35 = 0
    v36 = false

    pcall(function()
      local rendering2 = settings().Rendering

      if v33.quality then
        rendering2.QualityLevel = v33.quality
      end

      if v33.meshDetail then
        rendering2.MeshPartDetailLevel = v33.meshDetail
      end
    end)

    v33.quality = nil
    v33.meshDetail = nil

    f18(lighting, v33.lighting)
    f18(terrain, v33.terrain)

    task.spawn(function()
      local v179 = {}

      for key15 in pairs(v33.instances) do
        v179[#v179 + 1] = key15
      end

      local v180 = os.clock()

      for index23, value17 in ipairs(v179) do
        if v32 ~= v178 then
          return
        else
          local v181 = v33.instances[value17]

          if v181 then
            if value17.Parent then
              for key16, value18 in pairs(v181) do
                pcall(f22, value17, key16, value18)
              end
            end

            v33.instances[value17] = nil
          end

          if os.clock() - v180 > 0.004 then
            task.wait()
            v180 = os.clock()
          end
        end
      end
    end)

    f27("Potato Graphics disabled")
  end

  function v30.CanUnlockFps()
    return false
  end

  function v30.IsFpsUnlocked()
    return false
  end

  function f20(key17)
    local v182 = key17 and v39[key17]

    if key17 and key17.Parent and v182 then
      key17.Size = v182
    end

    if key17 then
      v39[key17] = nil
    end
  end

  function f21(key18)
    if key18 and v39[key18] == nil then
      v39[key18] = key18.Size
    end
  end

  function v30.SetFpsUnlock()
    pcall(function()
      if type(setfpscap) == "function" then
        setfpscap(60)
      end
    end)
  end

  function f50()
    f6()
    f37("PROTECTION")

    f34("Anti-Kick", v4.AntiKick, function(enabled)
      v4.AntiKick = enabled
      if enabled then
        installAntiKickHook()
      end
      setAntiAFK(enabled)
      f27(enabled and "Anti-Kick enabled" or "Anti-Kick disabled")
    end)

    f37("PERFORMANCE")

    f34("FPS Meter", v27, function(p68)
      v27 = p68

      if p68 then
        f27("FPS Meter enabled")
      else
        f17()
        f27("FPS Meter disabled")
      end

      task.defer(function()
        if v21 == "Mics" then
          f7("Mics", f50)
        end
      end)
    end)

    if v27 then
      f46()
    end

    f37("POTATO GRAPHICS")

    f34("Enable Potato Graphics", v30.IsEnabled(), function(p69)
      if p69 then
        v30.Enable()
      else
        v30.Disable()
      end

      task.defer(function()
        if v21 == "Mics" then
          f7("Mics", f50)
        end
      end)
    end)

    if v30.CanUnlockFps() then
      f34("Unlock FPS Cap", v30.IsFpsUnlocked(), function(p70)
        v30.SetFpsUnlock(p70)

        task.defer(function()
          if v21 == "Mics" then
            f7("Mics", f50)
          end
        end)
      end)
    end

    f37("Character Modifiers")

    f34("Big Head", v4.BigHead, function(p71)
      v4.BigHead = p71
      v26()
      f27(p71 and "Big Head enabled" or "Big Head disabled")
    end)

    f34("Hitbox Expander", v4.HitboxExpander, function(p72)
      v4.HitboxExpander = p72
      v26()
      f27(p72 and "Hitbox Expander enabled" or "Hitbox Expander disabled")

      task.defer(function()
        if v21 == "Mics" then
          f7("Mics", f50)
        end
      end)
    end)

    if v4.HitboxExpander then
      f4("Hitbox Size", 2, 20, 1, math.clamp(v4.HitboxSize, 2, 20), function(p73)
        v4.HitboxSize = math.clamp(p73, 2, 20)
        v26()
      end)
    end
  end

  v39 = {}

  function v26()
    for index24, value19 in ipairs(players:GetPlayers()) do
      if value19 ~= localPlayer and value19.Character then
        local character7 = value19.Character
        local head = character7:FindFirstChild("Head")
        local humanoidRootPart3 = character7:FindFirstChild("HumanoidRootPart")

        if head then
          f21(head)

          if v4.BigHead then
            head.Size = Vector3.new(v4.BigHeadSize, v4.BigHeadSize, v4.BigHeadSize)
            head.CanCollide = false

            local specialMesh = head:FindFirstChildOfClass("SpecialMesh")

            if specialMesh then
              specialMesh.Scale = Vector3.new(v4.BigHeadSize, v4.BigHeadSize, v4.BigHeadSize)
            end
          else
            f20(head)
            local specialMesh2 = head:FindFirstChildOfClass("SpecialMesh")

            if specialMesh2 then
              specialMesh2.Scale = Vector3.new(1, 1, 1)
            end
          end
        end

        if humanoidRootPart3 then
          f21(humanoidRootPart3)

          if v4.HitboxExpander then
            humanoidRootPart3.Size = Vector3.new(v4.HitboxSize, v4.HitboxSize, v4.HitboxSize)
            humanoidRootPart3.Transparency = 0.7
            humanoidRootPart3.CanCollide = false
          else
            f20(humanoidRootPart3)
            humanoidRootPart3.Transparency = 1
          end
        end
      end
    end
  end

  f1(localPlayer.CharacterAdded, function()
    task.wait(0.5)
    v26()
  end)

  f1(players.PlayerAdded, function(p74)
    f1(p74.CharacterAdded, function()
      task.wait(0.5)
      v26()
    end)
  end)

  v40 = nil

  function f51(text5, text6, p75)
    local frame20 = Instance.new("Frame")
    frame20.Size = UDim2.new(1, 0, 0, 58)
    frame20.BackgroundColor3 = Color3.fromRGB(17, 19, 26)
    frame20.BorderSizePixel = 0
    frame20.Parent = scrollingFrame

    local textLabel16 = Instance.new("TextLabel")
    textLabel16.Position = UDim2.fromOffset(12, 6)
    textLabel16.Size = UDim2.new(1, -84, 0, 20)
    textLabel16.BackgroundTransparency = 1
    textLabel16.Text = text5
    textLabel16.TextColor3 = Color3.fromRGB(230, 235, 245)
    textLabel16.TextSize = 12
    textLabel16.Font = Enum.Font.BuilderSansBold
    textLabel16.TextXAlignment = Enum.TextXAlignment.Left
    textLabel16.Parent = frame20

    local textBox = Instance.new("TextBox")
    textBox.Position = UDim2.fromOffset(12, 28)
    textBox.Size = UDim2.new(1, -84, 0, 22)
    textBox.BackgroundTransparency = 1
    textBox.ClearTextOnFocus = false
    textBox.Text = text6
    textBox.TextColor3 = Color3.fromRGB(122, 130, 156)
    textBox.TextSize = 10
    textBox.Font = Enum.Font.BuilderSans
    textBox.TextXAlignment = Enum.TextXAlignment.Left
    textBox.TextTruncate = Enum.TextTruncate.AtEnd
    textBox.Parent = frame20

    local textButton5 = Instance.new("TextButton")
    textButton5.AnchorPoint = Vector2.new(1, 0.5)
    textButton5.Position = UDim2.new(1, -10, 0.5, 0)
    textButton5.Size = UDim2.fromOffset(58, 28)
    textButton5.BackgroundColor3 = Color3.fromRGB(255, 90, 170)
    textButton5.BorderSizePixel = 0
    textButton5.AutoButtonColor = false
    textButton5.Text = "COPY"
    textButton5.TextColor3 = Color3.new(1, 1, 1)
    textButton5.TextSize = 10
    textButton5.Font = Enum.Font.BuilderSansBold
    textButton5.Parent = frame20

    f1(textButton5.MouseButton1Click, function() v40(textBox.Text, p75) end)
    return frame20
  end

  function v40(p76, p77)
    if not p76 or p76 == "" or p76:find("PASTE_") then
      f27("Set your " .. p77 .. " link first")
      return
    end

    if typeof(setclipboard) == "function" then
      setclipboard(p76)
      f27(p77 .. " link copied")
    else
      f27("Select the link and copy it")
    end
  end

  function f52()
    f6()
    f51("Discord", v4.DiscordLink, "Discord")
    f37("UPCOMING FEATURES")

    for index25, value20 in ipairs({ "Rapid Fire", "Fast Reload" }) do
      local textLabel17 = Instance.new("TextLabel")
      textLabel17.Size = UDim2.new(1, 0, 0, 28)
      textLabel17.BackgroundColor3 = Color3.fromRGB(17, 19, 26)
      textLabel17.BorderSizePixel = 0
      textLabel17.Text = "• " .. value20
      textLabel17.TextColor3 = Color3.fromRGB(190, 195, 210)
      textLabel17.TextSize = 11
      textLabel17.Font = Enum.Font.BuilderSans
      textLabel17.TextXAlignment = Enum.TextXAlignment.Left
      textLabel17.Parent = scrollingFrame

      local uiPadding3 = Instance.new("UIPadding")
      uiPadding3.PaddingLeft = UDim.new(0, 12)
      uiPadding3.Parent = textLabel17
    end
  end

  f1(v104.MouseButton1Click, function() f7("Main", f45) end)
  f1(v105.MouseButton1Click, function() f7("ESP", f43) end)
  f1(v106.MouseButton1Click, function() f7("Mics", f50) end)
  f1(v107.MouseButton1Click, function() f7("About", f52) end)

  f7("Main", f45)

  function f53(key19)
    local v183 = v6[key19]

    if not v183 then
      return
    end

    for key20, value21 in pairs(v183) do
      if typeof(value21) == "Instance" and value21.Parent then
        value21:Destroy()
      end
    end

    v6[key19] = nil
  end

  local function makeTextLabel(value22)
    if value22 == localPlayer then
      return
    else
      f53(value22)

      local playerToolBox = Instance.new("Highlight")
      playerToolBox.Name = "PlayerToolBox"
      playerToolBox.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
      playerToolBox.FillTransparency = 1
      playerToolBox.OutlineTransparency = 0
      playerToolBox.Enabled = false
      playerToolBox.Parent = playerVisualizationTool

      local playerToolTag = Instance.new("BillboardGui")
      playerToolTag.Name = "PlayerToolTag"
      playerToolTag.Size = UDim2.fromOffset(170, 70)
      playerToolTag.StudsOffset = Vector3.new(0, 3, 0)
      playerToolTag.AlwaysOnTop = true
      playerToolTag.Enabled = false
      playerToolTag.Parent = playerVisualizationTool

      local frame21 = Instance.new("Frame")
      frame21.Size = UDim2.fromScale(1, 1)
      frame21.BackgroundTransparency = 1
      frame21.Parent = playerToolTag

      local name = Instance.new("TextLabel")
      name.Name = "Name"
      name.Size = UDim2.new(1, 0, 0, 22)
      name.BackgroundTransparency = 1
      name.TextColor3 = Color3.new(1, 1, 1)
      name.TextStrokeTransparency = 0.4
      name.Font = Enum.Font.BuilderSansBold
      name.TextSize = 13
      name.Parent = frame21

      local distance2 = Instance.new("TextLabel")
      distance2.Name = "Distance"
      distance2.Position = UDim2.fromOffset(0, 20)
      distance2.Size = UDim2.new(1, 0, 0, 18)
      distance2.BackgroundTransparency = 1
      distance2.TextColor3 = Color3.fromRGB(205, 210, 220)
      distance2.TextStrokeTransparency = 0.5
      distance2.Font = Enum.Font.BuilderSans
      distance2.TextSize = 11
      distance2.Parent = frame21

      local frame22 = Instance.new("Frame")
      frame22.Position = UDim2.fromOffset(-8, 0)
      frame22.Size = UDim2.fromOffset(4, 35)
      frame22.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
      frame22.BorderSizePixel = 0
      frame22.Parent = frame21

      local frame23 = Instance.new("Frame")
      frame23.AnchorPoint = Vector2.new(0, 1)
      frame23.Position = UDim2.fromScale(0, 1)
      frame23.Size = UDim2.fromScale(1, 1)
      frame23.BackgroundColor3 = Color3.fromRGB(70, 220, 110)
      frame23.BorderSizePixel = 0
      frame23.Parent = frame22

      v6[value22] = {
        Highlight = playerToolBox,
        Billboard = playerToolTag,
        Name = name,
        Distance = distance2,
        HealthBackground = frame22,
        HealthFill = frame23,
      }

      return
    end
  end

  for index26, value23 in ipairs(players:GetPlayers()) do
    makeTextLabel(value23)
  end

  f1(players.PlayerAdded, makeTextLabel)
  f1(players.PlayerRemoving, f53)

  v41 = 0
  v42 = nil
  v43 = 0
  v44 = false

  f1(runService.RenderStepped, function()
    currentCamera = workspaceService.CurrentCamera

    if not currentCamera then
      return
    else
      local trackingEnabled = v4.TrackingEnabled
      local fovEnabled = v4.FOVEnabled and trackingEnabled

      if fovCircle.Visible ~= fovEnabled then
        fovCircle.Visible = fovEnabled
      end

      if trackingEnabled then
        local viewportSize4 = currentCamera.ViewportSize

        fovCircle.Position = UDim2.fromOffset(viewportSize4.X / 2, viewportSize4.Y / 2)
        fovCircle.Size = UDim2.fromOffset(v4.FOVSize * 2, v4.FOVSize * 2)

        local v184 = os.clock()
        local v185 = v42
        local v186 = #getPlayers
        local v187 = 0.083333333333333

        if v186 > 20 then
          v187 = 0.1
        elseif v186 > 12 then
          v187 = 0.090909090909091
        end

        if v184 - v43 >= v187 or v185 and not f26(v185) then
          v43 = v184
          v185 = f32()
          v42 = v185
        end

        local color9 = v185
        color9 = v185 and Color3.fromRGB(255, 255, 255)

        local color10 = color9
        color10 = color9 or Color3.fromRGB(255, 90, 170)

        if uiStroke2.Color ~= color10 then
          uiStroke2.Color = color10
        end

        if v185 then
          local v188 = f26(v185)

          if v188 then
            local v189 = f2(v188)

            if v189 then
              local cframe = CFrame.lookAt(currentCamera.CFrame.Position, v189.Position)
              local v190 = math.clamp(v4.Smoothness, 0.1, 0.9)
              currentCamera.CFrame = currentCamera.CFrame:Lerp(cframe, v190)
            end
          end
        end
      end

      local v191 = os.clock()
      local v192 = 0.1
      local v193 = #getPlayers

      if v193 > 24 then
        v192 = 0.14285714285714
      elseif v193 > 16 then
        v192 = 0.125
      end

      if v191 - v41 < v192 then
        return
      else
        v41 = v191
        local espEnabled2 = v4.ESPEnabled

        if not espEnabled2 then
          if not v44 then
            return
          end

          v44 = false
        else
          v44 = true
        end

        local boxESP2 = v4.BoxESP
        local nameTags2 = v4.NameTags
        local distance3 = v4.Distance
        local healthBar = v4.HealthBar

        local v194 = nameTags2
        v194 = nameTags2 or distance3 or healthBar

        local boxColor = v4.BoxColor
        local humanoidRootPart4 = nil

        if espEnabled2 and distance3 then
          local character8 = localPlayer.Character
          humanoidRootPart4 = character8 and character8:FindFirstChild("HumanoidRootPart")
        end

        for key21, value24 in pairs(v6) do
          local v195 = nil
          local v196 = nil
          local v197 = nil

          if espEnabled2 then
            v196, v197, v195 = f26(key21)
          end

          local highlight = value24.Highlight
          local billboard = value24.Billboard

          if espEnabled2 and v196 then
            if highlight then
              if highlight.Adornee ~= v196 then
                highlight.Adornee = v196
              end

              if highlight.OutlineColor ~= boxColor then
                highlight.OutlineColor = boxColor
              end

              if highlight.Enabled ~= boxESP2 then
                highlight.Enabled = boxESP2
              end
            end

            if billboard then
              local head2 = v196:FindFirstChild("Head") or v195

              if billboard.Adornee ~= head2 then
                billboard.Adornee = head2
              end

              if billboard.Enabled ~= v194 then
                billboard.Enabled = v194
              end
            end

            if v194 then
              local name2 = value24.Name

              if name2 then
                if name2.Visible ~= nameTags2 then
                  name2.Visible = nameTags2
                end

                if nameTags2 and name2.Text ~= key21.DisplayName then
                  name2.Text = key21.DisplayName
                end
              end

              local distance4 = value24.Distance

              if distance4 then
                if distance4.Visible ~= distance3 then
                  distance4.Visible = distance3
                end

                if distance3 then
                  local v198 = ""

                  if humanoidRootPart4 then
                    v198 = string.format("%d m", math.floor((humanoidRootPart4.Position
                        - v195.Position).Magnitude
                      + 0.5))
                  end

                  if distance4.Text ~= v198 then
                    distance4.Text = v198
                  end
                end
              end

              local healthBackground = value24.HealthBackground
              local healthFill = value24.HealthFill

              if healthBackground and healthFill then
                if healthBackground.Visible ~= healthBar then
                  healthBackground.Visible = healthBar
                  healthFill.Visible = healthBar
                end

                if healthBar then
                  local v199 = math.clamp(v197.Health / math.max(v197.MaxHealth, 1), 0, 1)
                  healthFill.Size = UDim2.new(1, 0, v199, 0)

                  healthFill.BackgroundColor3 = Color3.fromRGB(
                    70 + (1 - v199) * 185, 220 * v199, 80
                  )
                end
              end
            end
          else
            if highlight and highlight.Enabled then
              highlight.Enabled = false
            end

            if billboard and billboard.Enabled then
              billboard.Enabled = false
            end
          end
        end

        return
      end
    end
  end)

  f1(aimToggle.MouseButton1Click, function()
    if v18 then
      v18 = false
      return
    end

    f38(not v4.TrackingEnabled)
  end)

  menuReopenButton = Instance.new("ImageButton")
  menuReopenButton.Name = "MenuReopenButton"
  menuReopenButton.AnchorPoint = Vector2.new(1, 1)
  menuReopenButton.Position = UDim2.new(1, -18, 1, -18)
  menuReopenButton.Size = UDim2.fromOffset(52, 52)
  menuReopenButton.BackgroundColor3 = Color3.fromRGB(9, 10, 14)
  menuReopenButton.BackgroundTransparency = 0
  menuReopenButton.Image = ""
  menuReopenButton.AutoButtonColor = false
  menuReopenButton.ScaleType = Enum.ScaleType.Fit
  menuReopenButton.Visible = false
  menuReopenButton.ZIndex = 1000
  menuReopenButton.Parent = playerVisualizationTool

  local uiCorner4 = Instance.new("UICorner")
  uiCorner4.CornerRadius = UDim.new(1, 0)
  uiCorner4.Parent = menuReopenButton

  local uiStroke10 = Instance.new("UIStroke")
  uiStroke10.Color = Color3.fromRGB(255, 92, 190)
  uiStroke10.Thickness = 1.5
  uiStroke10.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
  uiStroke10.Parent = menuReopenButton

  -- ============================================================================
  -- Reconstructed tail: menu reopen button drag + hide/show functions
  -- ============================================================================
  v45 = false
  v46 = false
  position5 = nil
  position6 = nil

  f1(menuReopenButton.InputBegan, function(p78)
    if p78.UserInputType == Enum.UserInputType.MouseButton1
      or p78.UserInputType == Enum.UserInputType.Touch then
      v45 = true
      v46 = false
      position5 = p78.Position
      position6 = menuReopenButton.Position

      local connect7
      connect7 = p78.Changed:Connect(function()
        if p78.UserInputState == Enum.UserInputState.End then
          v45 = false
          connect7:Disconnect()
        end
      end)
    end
  end)

  f1(userInputService.InputChanged, function(p79)
    if v45 and (p79.UserInputType == Enum.UserInputType.MouseMovement
      or p79.UserInputType == Enum.UserInputType.Touch) then
      local v201 = p79.Position - position5
      if math.abs(v201.X) > 4 or math.abs(v201.Y) > 4 then
        v46 = true
      end
      menuReopenButton.Position = UDim2.new(
        position6.X.Scale, position6.X.Offset + v201.X,
        position6.Y.Scale, position6.Y.Offset + v201.Y
      )
    end
  end)

  local function hideUI()
    mainWindow.Visible = false
    tabStrip.Visible = false
    menuReopenButton.Visible = true
  end

  local function showUI()
    mainWindow.Visible = true
    tabStrip.Visible = true
    menuReopenButton.Visible = false
  end

  f1(hideButton.MouseButton1Click, function()
    hideUI()
  end)

  f1(menuReopenButton.MouseButton1Click, function()
    if v46 then
      v46 = false
      return
    end
    showUI()
  end)

  aimToggle.Parent = playerVisualizationTool
  aimToggle.Visible = true
end
```
