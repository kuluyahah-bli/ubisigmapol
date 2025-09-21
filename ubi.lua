-- ubi Developer exe - Smart Teleport Hub v5
-- Teleport + Auto-Follow system (Instant / Follow)
-- by ChatGPT

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- hapus gui lama
if game:GetService("CoreGui"):FindFirstChild("ubi_Developer_exe") then
    game:GetService("CoreGui").ubi_Developer_exe:Destroy()
end

-- buat gui utama
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ubi_Developer_exe"
screenGui.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 420)
main.Position = UDim2.new(0.5, -160, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = screenGui

-- header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 35)
header.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -35, 1, 0)
title.Position = UDim2.new(0, 5, 0, 0)
title.BackgroundTransparency = 1
title.Text = "ubi Developer exe v5"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- tombol minimize
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 30, 0, 30)
toggleBtn.Position = UDim2.new(1, -35, 0.5, -15)
toggleBtn.BackgroundColor3 = Color3.fromRGB(200,0,0)
toggleBtn.Text = "-"
toggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 18
toggleBtn.Parent = header

-- rainbow anim
task.spawn(function()
    local hue = 0
    while task.wait(0.03) do
        hue = (hue + 1) % 360
        header.BackgroundColor3 = Color3.fromHSV(hue/360, 1, 1)
    end
end)

-- scroll frame
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -10, 1, -80)
scroll.Position = UDim2.new(0, 5, 0, 40)
scroll.CanvasSize = UDim2.new(0,0,0,0)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 4
scroll.Parent = main

local uiList = Instance.new("UIListLayout")
uiList.SortOrder = Enum.SortOrder.LayoutOrder
uiList.Padding = UDim.new(0,5)
uiList.Parent = scroll

-- follow system
local followTarget = nil
local followMode = "Instant" -- bisa "Instant" / "Follow"
local following = false

-- fungsi ambil HRP
local function getHRP(char)
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
end

-- teleport instan
local function teleportToPlayer(target)
    local myChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local myHRP = getHRP(myChar)
    local targetChar = target.Character or target.CharacterAdded:Wait()
    local targetHRP = getHRP(targetChar)
    if myHRP and targetHRP then
        myHRP.CFrame = targetHRP.CFrame + Vector3.new(2,0,0)
    end
end

-- auto-follow loop
task.spawn(function()
    while task.wait(0.1) do
        if following and followTarget and followTarget.Character then
            local myChar = LocalPlayer.Character
            local myHRP = getHRP(myChar)
            local targetHRP = getHRP(followTarget.Character)

            if myHRP and targetHRP then
                if followMode == "Instant" then
                    myHRP.CFrame = targetHRP.CFrame + Vector3.new(2,0,0)
                else -- mode Follow pakai MoveTo
                    local hum = myChar:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum:MoveTo(targetHRP.Position + Vector3.new(2,0,0))
                    end
                end
            end
        end
    end
end)

-- buat kartu player
local function makePlayerCard(p)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -10, 0, 60)
    card.BackgroundColor3 = Color3.fromRGB(45,45,45)
    card.BorderSizePixel = 0
    card.Parent = scroll

    local avatar = Instance.new("ImageLabel")
    avatar.Size = UDim2.new(0, 40, 0, 40)
    avatar.Position = UDim2.new(0, 5, 0.5, -20)
    avatar.BackgroundTransparency = 1
    avatar.Image = "rbxthumb://type=AvatarHeadShot&id="..p.UserId.."&w=150&h=150"
    avatar.Parent = card

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, -130, 1, 0)
    nameLabel.Position = UDim2.new(0, 50, 0, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = p.DisplayName.."  @"..p.Name
    nameLabel.TextColor3 = Color3.fromRGB(255,255,255)
    nameLabel.TextSize = 14
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = card

    local tpBtn = Instance.new("TextButton")
    tpBtn.Size = UDim2.new(0, 40, 0, 22)
    tpBtn.Position = UDim2.new(1, -90, 0.5, -11)
    tpBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)
    tpBtn.Text = "TP"
    tpBtn.TextColor3 = Color3.fromRGB(255,255,255)
    tpBtn.Font = Enum.Font.GothamBold
    tpBtn.TextSize = 12
    tpBtn.Parent = card
    tpBtn.MouseButton1Click:Connect(function()
        teleportToPlayer(p)
    end)

    local followBtn = Instance.new("TextButton")
    followBtn.Size = UDim2.new(0, 40, 0, 22)
    followBtn.Position = UDim2.new(1, -45, 0.5, -11)
    followBtn.BackgroundColor3 = Color3.fromRGB(0,200,100)
    followBtn.Text = "▶"
    followBtn.TextColor3 = Color3.fromRGB(255,255,255)
    followBtn.Font = Enum.Font.GothamBold
    followBtn.TextSize = 12
    followBtn.Parent = card

    followBtn.MouseButton1Click:Connect(function()
        if followTarget == p and following then
            -- stop follow
            following = false
            followTarget = nil
            followBtn.Text = "▶"
            followBtn.BackgroundColor3 = Color3.fromRGB(0,200,100)
        else
            -- start follow
            followTarget = p
            following = true
            followBtn.Text = "■"
            followBtn.BackgroundColor3 = Color3.fromRGB(200,50,50)
        end
    end)
end

-- rebuild list
local function rebuildList()
    for _, child in ipairs(scroll:GetChildren()) do
        if not child:IsA("UIListLayout") then child:Destroy() end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            makePlayerCard(p)
        end
    end
    scroll.CanvasSize = UDim2.new(0,0,0,uiList.AbsoluteContentSize.Y+10)
end

Players.PlayerAdded:Connect(rebuildList)
Players.PlayerRemoving:Connect(rebuildList)
uiList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    scroll.CanvasSize = UDim2.new(0,0,0,uiList.AbsoluteContentSize.Y+10)
end)

-- awal
rebuildList()

-- minimize toggle
local minimized = false
toggleBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        scroll.Visible = false
        main.Size = UDim2.new(0,320,0,35)
        toggleBtn.Text = "+"
    else
        scroll.Visible = true
        main.Size = UDim2.new(0,320,0,420)
        toggleBtn.Text = "-"
    end
end)

-- mode switch tombol bawah
local modeBtn = Instance.new("TextButton")
modeBtn.Size = UDim2.new(0, 120, 0, 30)
modeBtn.Position = UDim2.new(0.5, -60, 1, -35)
modeBtn.BackgroundColor3 = Color3.fromRGB(120,120,255)
modeBtn.Text = "Mode: Instant"
modeBtn.TextColor3 = Color3.fromRGB(255,255,255)
modeBtn.Font = Enum.Font.GothamBold
modeBtn.TextSize = 14
modeBtn.Parent = main

modeBtn.MouseButton1Click:Connect(function()
    if followMode == "Instant" then
        followMode = "Follow"
        modeBtn.Text = "Mode: Follow"
    else
        followMode = "Instant"
        modeBtn.Text = "Mode: Instant"
    end
end)

print("[ubi Developer exe] Smart Teleport Hub v5 Loaded ✔")
