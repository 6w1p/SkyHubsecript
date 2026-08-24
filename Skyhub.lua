local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

if CoreGui:FindFirstChild("SkyHubRedzStyle") then
    CoreGui.SkyHubRedzStyle:Destroy()
end

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "SkyHubRedzStyle"
ScreenGui.ResetOnSpawn = false

-- ================== نظام الإشعارات (Notifications) ==================
local NotifyHolder = Instance.new("Frame", ScreenGui)
NotifyHolder.Size = UDim2.new(0, 220, 1, 0)
NotifyHolder.Position = UDim2.new(1, -230, 0, 0)
NotifyHolder.BackgroundTransparency = 1

local NotifyLayout = Instance.new("UIListLayout", NotifyHolder)
NotifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifyLayout.Padding = UDim.new(0, 6)

local function sendNotification(title, text)
    task.spawn(function()
        local card = Instance.new("Frame", NotifyHolder)
        card.Size = UDim2.new(1, 0, 0, 45)
        card.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
        card.BorderSizePixel = 0
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)

        local stroke = Instance.new("UIStroke", card)
        stroke.Color = Color3.fromRGB(0, 150, 255)
        stroke.Thickness = 1

        local tLabel = Instance.new("TextLabel", card)
        tLabel.Size = UDim2.new(1, -10, 0, 18)
        tLabel.Position = UDim2.new(0, 8, 0, 4)
        tLabel.BackgroundTransparency = 1
        tLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
        tLabel.Text = title
        tLabel.TextSize = 11
        tLabel.Font = Enum.Font.GothamBold
        tLabel.TextXAlignment = Enum.TextXAlignment.Left

        local dLabel = Instance.new("TextLabel", card)
        dLabel.Size = UDim2.new(1, -10, 0, 18)
        dLabel.Position = UDim2.new(0, 8, 0, 22)
        dLabel.BackgroundTransparency = 1
        dLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
        dLabel.Text = text
        dLabel.TextSize = 10
        dLabel.Font = Enum.Font.Gotham
        dLabel.TextXAlignment = Enum.TextXAlignment.Left

        task.wait(3)
        card:Destroy()
    end)
end

-- ================== مشغل الصوت ==================
local currentSound = Instance.new("Sound", ScreenGui)
currentSound.Name = "SkyMusicPlayer"
currentSound.Volume = 3
currentSound.Looped = false
currentSound.PlaybackSpeed = 1

local songsList = {
    ["Song 1 (Beat 1)"] = "rbxassetid://1837879082",
    ["Song 2 (Beat 2)"] = "rbxassetid://1837879488",
    ["Song 3 (Chill)"] = "rbxassetid://1843404009",
    ["Song 4 (Beat It Style)"] = "rbxassetid://1845838043",
    ["Song 5 (Billie Jean Style)"] = "rbxassetid://1847523171"
}

local selectedSongId = songsList["Song 1 (Beat 1)"]

-- ================== زر الفتح والإغلاق (شعار الكاتبوث الجديد) ==================
local ToggleBtn = Instance.new("ImageButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 55, 0, 55)
ToggleBtn.Position = UDim2.new(0, 15, 0.35, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Image = "rbxassetid://6023426915" -- أيقونة مؤقتة آمنة ريثما يتم تحميل صورتك
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)

local tStroke = Instance.new("UIStroke", ToggleBtn)
tStroke.Color = Color3.fromRGB(0, 170, 255)
tStroke.Thickness = 2

-- تحميل صورة الكاتبوث الخاصة بك عبر رابط GitHub Raw المباشر
task.spawn(function()
    pcall(function()
        local customImg = "https://raw.githubusercontent.com/6w1p/SkyHub/main/Screenshot_%D9%A2%D9%A0%D9%A2%D9%A6%D9%A0%D9%A8%D9%A2%D9%A1-%D9%A1%D9%A8%D9%A4%D9%A3%D9%A0%D9%A7.jpg"
        if writefile and getgenv and getcustomasset then
            if not isfile("SkyHubLogoCustom.jpg") then
                writefile("SkyHubLogoCustom.jpg", game:HttpGet(customImg))
            end
            if isfile("SkyHubLogoCustom.jpg") then
                ToggleBtn.Image = getcustomasset("SkyHubLogoCustom.jpg")
            end
        else
            -- خيار احتياطي في حال عدم دعم getcustomasset بالمنفذ
            ToggleBtn.Image = customImg
        end
    end)
end)

-- ================== النافذة الرئيسية ==================
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 500, 0, 320)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local mStroke = Instance.new("UIStroke", MainFrame)
mStroke.Color = Color3.fromRGB(45, 45, 55)
mStroke.Thickness = 1.5

local function toggleUI()
    MainFrame.Visible = not MainFrame.Visible
end

ToggleBtn.MouseButton1Click:Connect(toggleUI)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
        toggleUI()
    end
end)

-- الشريط العلوي مع الحقوق واسمك
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundColor3 = Color3.fromRGB(13, 13, 16)
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

local TitleLabel = Instance.new("TextLabel", TopBar)
TitleLabel.Size = UDim2.new(0, 400, 1, 0)
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
TitleLabel.Text = "Sky Hub by tik : .6w1p"
TitleLabel.TextSize = 12
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 2)
CloseBtn.BackgroundTransparency = 1
CloseBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
CloseBtn.Text = "✕"
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.GothamBold

CloseBtn.MouseButton1Click:Connect(function()
    currentSound:Stop()
    ScreenGui:Destroy()
end)

-- القائمة الجانبية للأقسام
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 120, 1, -45)
Sidebar.Position = UDim2.new(0, 8, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

local SideLayout = Instance.new("UIListLayout", Sidebar)
SideLayout.Padding = UDim.new(0, 5)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local TabsFolder = Instance.new("Folder", MainFrame)

local function createTabFrame()
    local frame = Instance.new("ScrollingFrame", TabsFolder)
    frame.Size = UDim2.new(1, -145, 1, -45)
    frame.Position = UDim2.new(0, 135, 0, 40)
    frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    frame.BorderSizePixel = 0
    frame.CanvasSize = UDim2.new(0, 0, 0, 420)
    frame.ScrollBarThickness = 3
    frame.Visible = false
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
    
    local layout = Instance.new("UIListLayout", frame)
    layout.Padding = UDim.new(0, 8)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    return frame
end

local MainTab = createTabFrame()
local MusicTab = createTabFrame()
local EmotesTab = createTabFrame()
local MM2Tab = createTabFrame()

MainTab.Visible = true

local function addTabButton(text, targetTab)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size = UDim2.new(0.9, 0, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.Text = text
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(TabsFolder:GetChildren()) do
            t.Visible = false
        end
        targetTab.Visible = true
    end)
end

addTabButton("🏠 Main", MainTab)
addTabButton("🎵 Music", MusicTab)
addTabButton("💃 Emotes", EmotesTab)
addTabButton("🔪 MM2", MM2Tab)

-- ================== 1. قسم Main ==================
local function createRedzToggle(parent, text, callback)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(0.95, 0, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.Text = "  " .. text
    btn.TextSize = 11
    btn.Font = Enum.Font.Gotham
    btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local statusLabel = Instance.new("TextLabel", btn)
    statusLabel.Size = UDim2.new(0, 60, 1, 0)
    statusLabel.Position = UDim2.new(1, -65, 0, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.TextColor3 = Color3.fromRGB(255, 60, 60)
    statusLabel.Text = "OFF"
    statusLabel.TextSize = 11
    statusLabel.Font = Enum.Font.GothamBold
    statusLabel.TextXAlignment = Enum.TextXAlignment.Right

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        statusLabel.Text = state and "ON" or "OFF"
        statusLabel.TextColor3 = state and Color3.fromRGB(60, 255, 120) or Color3.fromRGB(255, 60, 60)
        sendNotification("Option Toggled", text .. (state and " [ON]" or " [OFF]"))
        pcall(callback, state)
    end)
end

local AimbotState, NoclipState, ESPState = false, false, false
createRedzToggle(MainTab, "Instant Lock Aimbot", function(st) AimbotState = st end)
createRedzToggle(MainTab, "Live Red ESP", function(st) ESPState = st end)
createRedzToggle(MainTab, "Speed Boost (50)", function(st)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = st and 50 or 16
    end
end)
createRedzToggle(MainTab, "Noclip Pass", function(st) NoclipState = st end)
createRedzToggle(MainTab, "Fullbright Vision", function(st)
    Lighting.Brightness = st and 4 or 1
    Lighting.ClockTime = st and 12 or 14
end)

local RejoinBtn = Instance.new("TextButton", MainTab)
RejoinBtn.Size = UDim2.new(0.95, 0, 0, 30)
RejoinBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
RejoinBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
RejoinBtn.Text = "🔄 Rejoin Server"
RejoinBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", RejoinBtn).CornerRadius = UDim.new(0, 6)

RejoinBtn.MouseButton1Click:Connect(function()
    sendNotification("Rejoining...", "Connecting to same server.")
    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)

local ResetBtn = Instance.new("TextButton", MainTab)
ResetBtn.Size = UDim2.new(0.95, 0, 0, 30)
ResetBtn.BackgroundColor3 = Color3.fromRGB(60, 35, 40)
ResetBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
ResetBtn.Text = "💀 Reset Character"
ResetBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", ResetBtn).CornerRadius = UDim.new(0, 6)

ResetBtn.MouseButton1Click:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.Health = 0
    end
end)

-- ================== 2. قسم Music Player ==================
local PlayBtn = Instance.new("TextButton", MusicTab)
PlayBtn.Size = UDim2.new(0.95, 0, 0, 32)
PlayBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 80)
PlayBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayBtn.Text = "▶ Play Music"
PlayBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", PlayBtn).CornerRadius = UDim.new(0, 6)

PlayBtn.MouseButton1Click:Connect(function()
    currentSound.SoundId = selectedSongId
    currentSound:Play()
    sendNotification("Music Player", "Playing selected track.")
end)

local StopBtn = Instance.new("TextButton", MusicTab)
StopBtn.Size = UDim2.new(0.95, 0, 0, 32)
StopBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
StopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StopBtn.Text = "⏹ Stop Music"
StopBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", StopBtn).CornerRadius = UDim.new(0, 6)

StopBtn.MouseButton1Click:Connect(function()
    currentSound:Stop()
    sendNotification("Music Player", "Audio stopped.")
end)

local LoopBtn = Instance.new("TextButton", MusicTab)
LoopBtn.Size = UDim2.new(0.95, 0, 0, 32)
LoopBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
LoopBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
LoopBtn.Text = "🔁 Loop: OFF"
LoopBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", LoopBtn).CornerRadius = UDim.new(0, 6)

LoopBtn.MouseButton1Click:Connect(function()
    currentSound.Looped = not currentSound.Looped
    LoopBtn.Text = currentSound.Looped and "🔁 Loop: ON" or "🔁 Loop: OFF"
    sendNotification("Music Player", "Loop set to " .. tostring(currentSound.Looped))
end)

local SpeedBtn = Instance.new("TextButton", MusicTab)
SpeedBtn.Size = UDim2.new(0.95, 0, 0, 32)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
SpeedBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
SpeedBtn.Text = "⚡ Speed: Normal (1x)"
SpeedBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", SpeedBtn).CornerRadius = UDim.new(0, 6)

local speedMode = 1
SpeedBtn.MouseButton1Click:Connect(function()
    if speedMode == 1 then
        speedMode = 2
        currentSound.PlaybackSpeed = 1.5
        SpeedBtn.Text = "⚡ Speed: Fast (1.5x)"
    elseif speedMode == 2 then
        speedMode = 3
        currentSound.PlaybackSpeed = 0.75
        SpeedBtn.Text = "⚡ Speed: Slow (0.75x)"
    else
        speedMode = 1
        currentSound.PlaybackSpeed = 1
        SpeedBtn.Text = "⚡ Speed: Normal (1x)"
    end
end)

local CustomIdInput = Instance.new("TextBox", MusicTab)
CustomIdInput.Size = UDim2.new(0.95, 0, 0, 30)
CustomIdInput.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
CustomIdInput.TextColor3 = Color3.fromRGB(255, 255, 255)
CustomIdInput.PlaceholderText = "Paste Custom Sound ID..."
CustomIdInput.Font = Enum.Font.Gotham
Instance.new("UICorner", CustomIdInput).CornerRadius = UDim.new(0, 6)

CustomIdInput.FocusLost:Connect(function(enterPressed)
    if enterPressed and tonumber(CustomIdInput.Text) then
        selectedSongId = "rbxassetid://" .. CustomIdInput.Text
        currentSound.SoundId = selectedSongId
        currentSound:Play()
        sendNotification("Custom Sound", "Loaded ID: " .. CustomIdInput.Text)
    end
end)

for sName, sId in pairs(songsList) do
    local btn = Instance.new("TextButton", MusicTab)
    btn.Size = UDim2.new(0.95, 0, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Text = "🎶 " .. sName
    btn.Font = Enum.Font.Gotham
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    btn.MouseButton1Click:Connect(function()
        selectedSongId = sId
        currentSound.SoundId = selectedSongId
        currentSound:Play()
        sendNotification("Playing Song", sName)
    end)
end

-- ================== 3. قسم Emotes Script ==================
local EmoteBtn = Instance.new("TextButton", EmotesTab)
EmoteBtn.Size = UDim2.new(0.95, 0, 0, 45)
EmoteBtn.BackgroundColor3 = Color3.fromRGB(40, 120, 220)
EmoteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EmoteBtn.Text = "✨ Load Emotes Script (Vexro 40K)"
EmoteBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", EmoteBtn).CornerRadius = UDim.new(0, 6)

EmoteBtn.MouseButton1Click:Connect(function()
    sendNotification("Script Execution", "Loading Vexro Emotes...")
    pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Vexro-Emote-Player-V5-40K-Emotes-Keyless-223228"))()
    end)
end)

-- ================== 4. قسم MM2 Script ==================
local MM2Btn = Instance.new("TextButton", MM2Tab)
MM2Btn.Size = UDim2.new(0.95, 0, 0, 45)
MM2Btn.BackgroundColor3 = Color3.fromRGB(180, 40, 80)
MM2Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
MM2Btn.Text = "🔪 Load MM2 Script"
MM2Btn.Font = Enum.Font.GothamBold
Instance.new("UICorner", MM2Btn).CornerRadius = UDim.new(0, 6)

MM2Btn.MouseButton1Click:Connect(function()
    sendNotification("Script Execution", "Loading MM2 Script...")
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Joystickplays/psychic-octo-invention/main/yarhm.lua", false))()
    end)
end)

sendNotification("Sky Hub by tik : .6w1p", "Loaded Successfully!")

-- ================== الوظائف البرمجية ==================
RunService.RenderStepped:Connect(function()
    if AimbotState and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local myPos = LocalPlayer.Character.HumanoidRootPart.Position
        local closestHead = nil
        local shortestDist = math.huge
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") and p.Character:FindFirstChild("Humanoid") then
                if p.Character.Humanoid.Health > 0 then
                    local dist = (p.Character.Head.Position - myPos).Magnitude
                    if dist < shortestDist then
                        shortestDist = dist
                        closestHead = p.Character.Head
                    end
                end
            end
        end
        if closestHead then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, closestHead.Position)
        end
    end
end)

RunService.RenderStepped:Connect(function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            if ESPState and p.Character and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
                if not p.Character:FindFirstChild("RedzESP") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "RedzESP"
                    hl.FillColor = Color3.fromRGB(255, 50, 50)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.Parent = p.Character
                end
            else
                if p.Character and p.Character:FindFirstChild("RedzESP") then
                    p.Character.RedzESP:Destroy()
                end
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if NoclipState and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)
