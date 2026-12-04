local sharedEnv = getgenv()

if sharedEnv.ScriptExecuted or sharedEnv.ScriptStarting then
    return
end

sharedEnv.ScriptStarting = true

task.delay(60, function()
    if sharedEnv.ScriptStarting then
        sharedEnv.ScriptStarting = nil
    end
end)

local flag = false
local RunService = game:GetService("RunService")
local flag2 = true

local flag3
flag3 = true
local HttpService
HttpService = game:GetService("HttpService")

local settings = {
        country = getgenv().SetCountry or "United States",
        webhookUrl = getgenv().FarmWebhookUrl or ""
}

getgenv().TimeFarmed = getgenv().TimeFarmed or 0
getgenv().session_start = getgenv().session_start or os.time()
getgenv().carriedKills = getgenv().carriedKills or 0
getgenv().emotes = getgenv().emotes or 0
local doServerHop = getgenv().DoServerHop
if doServerHop == nil then
        doServerHop = true
end
local killsHop = tonumber(getgenv().KillsHop)
if killsHop == nil then
        killsHop = 0
end
killsHop = math.max(0, math.floor(killsHop))

local higherKillsDifference = 15000

local noRender = getgenv().NoRender == true
local autoExecute = getgenv().AutoExecute == true
local AUTOEXECUTE_URL = "https://raw.githubusercontent.com/skidbudnoo-prog/obfuscated-stuff/refs/heads/main/test%20tsb.lua"

pcall(function()
        RunService:Set3dRenderingEnabled(not noRender)
end)

local fn4
fn4 = function(enabled)
        flag3 = enabled == true
end


if not getgenv().TimeFarmed then
        getgenv().TimeFarmed = 0
end

local savedCarriedKills
savedCarriedKills = getgenv().SavedCarriedKills or 0
local savedEmotes
savedEmotes = getgenv().SavedEmotes or 0
local savedSessionStart
savedSessionStart = getgenv().SavedSessionStart or os.time()
local n3
n3 = 0
local n4
n4 = 0
local n5
n5 = 0
local n6
n6 = 0
local n7
n7 = 0
local flag4
flag4 = false
local cFrame
cFrame = nil
local v2
v2 = nil
local flag5
flag5 = false
local flag6
flag6 = false
local flag7
flag7 = false
local flag8, n8, TeleportService, Players, VirtualInputManager, localPlayer, currentCamera, fn6, fn7

do
        local flag9 = false
        flag8 = false
        n8 = 0
        TeleportService = game:GetService("TeleportService")
        Players = game:GetService("Players")
        local UserInputService = game:GetService("UserInputService")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        VirtualInputManager = game:GetService("VirtualInputManager")
        localPlayer = Players.LocalPlayer
        currentCamera = workspace.CurrentCamera
        local leaderstats

        if not localPlayer:FindFirstChild("leaderstats") or not localPlayer.leaderstats:FindFirstChild("Total Kills") then
                leaderstats = localPlayer
        else
                leaderstats = localPlayer.leaderstats
        end


-- Integrated SaitamaFarm GUI controller
do
        local Players = game:GetService("Players")
        local player = Players.LocalPlayer
        local playerGui = player:WaitForChild("PlayerGui")

        local previous = playerGui:FindFirstChild("Skibidi Fart")
        if previous then
                previous:Destroy()
        end

        local SkibidiFart = Instance.new("ScreenGui")
        local MinimizedFrameForMinimizedFarm = Instance.new("Frame")
        local TextButton = Instance.new("TextButton")
        local UICorner = Instance.new("UICorner")
        local UICorner_2 = Instance.new("UICorner")
        local AuraFrame = Instance.new("Frame")
        local tufftomAuramoments = Instance.new("ImageLabel")
        local UpperAura = Instance.new("Frame")
        local TextLabel = Instance.new("TextLabel")
        local TextLabel_2 = Instance.new("TextLabel")
        local tuff = Instance.new("Frame")
        local UICorner_3 = Instance.new("UICorner")
        local ouuhdesigntuff = Instance.new("Frame")
        local UICorner_4 = Instance.new("UICorner")
        local TextLabel_3 = Instance.new("TextLabel")
        local TextLabel_4 = Instance.new("TextLabel")
        local tuff_2 = Instance.new("Frame")
        local UICorner_5 = Instance.new("UICorner")
        local ouuhdesigntuff_2 = Instance.new("Frame")
        local UICorner_6 = Instance.new("UICorner")
        local TextLabel_5 = Instance.new("TextLabel")
        local TextLabel_6 = Instance.new("TextLabel")
        local tuff_3 = Instance.new("Frame")
        local UICorner_7 = Instance.new("UICorner")
        local ouuhdesigntuff_3 = Instance.new("Frame")
        local UICorner_8 = Instance.new("UICorner")
        local TextLabel_7 = Instance.new("TextLabel")
        local TextLabel_8 = Instance.new("TextLabel")
        local tuff_4 = Instance.new("Frame")
        local UICorner_9 = Instance.new("UICorner")
        local ouuhdesigntuff_4 = Instance.new("Frame")
        local UICorner_10 = Instance.new("UICorner")
        local TextLabel_9 = Instance.new("TextLabel")
        local TextLabel_10 = Instance.new("TextLabel")
        local tuff_5 = Instance.new("Frame")
        local UICorner_11 = Instance.new("UICorner")
        local ouuhdesigntuff_5 = Instance.new("Frame")
        local UICorner_12 = Instance.new("UICorner")
        local TextLabel_11 = Instance.new("TextLabel")
        local TextLabel_12 = Instance.new("TextLabel")
        local tuff_6 = Instance.new("Frame")
        local UICorner_13 = Instance.new("UICorner")
        local ouuhdesigntuff_6 = Instance.new("Frame")
        local UICorner_14 = Instance.new("UICorner")
        local TextLabel_13 = Instance.new("TextLabel")
        local TextLabel_14 = Instance.new("TextLabel")
        local LineAuratom = Instance.new("Frame")
        local UltimelebarCounter = Instance.new("Frame")
        local UICorner_15 = Instance.new("UICorner")
        local TextLabel_15 = Instance.new("TextLabel")
        local Debar = Instance.new("Frame")
        local UICorner_16 = Instance.new("UICorner")
        local TextLabel_16 = Instance.new("TextLabel")
        local Leminimize = Instance.new("TextButton")
        local UICorner_17 = Instance.new("UICorner")

        -- Properties:


SkibidiFart.Name = "Skibidi Fart"
SkibidiFart.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
SkibidiFart.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SkibidiFart.ResetOnSpawn = false
MinimizedFrameForMinimizedFarm.Visible = false
AuraFrame.Visible = true

MinimizedFrameForMinimizedFarm.Name = "Minimized Frame ( For Minimized Farm )"
MinimizedFrameForMinimizedFarm.Parent = SkibidiFart
MinimizedFrameForMinimizedFarm.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
MinimizedFrameForMinimizedFarm.BorderColor3 = Color3.fromRGB(0, 0, 0)
MinimizedFrameForMinimizedFarm.BorderSizePixel = 0
MinimizedFrameForMinimizedFarm.Position = UDim2.new(0.00680272095, 0, 0.482120842, 0)
MinimizedFrameForMinimizedFarm.Size = UDim2.new(0, 64, 0, 61)

TextButton.Parent = MinimizedFrameForMinimizedFarm
TextButton.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton.BorderSizePixel = 0
TextButton.Size = UDim2.new(0, 64, 0, 61)
TextButton.Font = Enum.Font.SourceSansBold
TextButton.Text = "SCSF"
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TextButton.TextScaled = true
TextButton.TextSize = 14.000
TextButton.TextWrapped = true

UICorner.Parent = TextButton

UICorner_2.Parent = MinimizedFrameForMinimizedFarm

AuraFrame.Name = "AuraFrame"
AuraFrame.Parent = SkibidiFart
AuraFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AuraFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
AuraFrame.Position = UDim2.new(0.359254509, 0, 0.23730965, 0)
AuraFrame.Size = UDim2.new(0, 548, 0, 321)

tufftomAuramoments.Name = "tufftomAuramoments"
tufftomAuramoments.Parent = AuraFrame
tufftomAuramoments.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
tufftomAuramoments.BorderColor3 = Color3.fromRGB(0, 0, 0)
tufftomAuramoments.BorderSizePixel = 0
tufftomAuramoments.Size = UDim2.new(0, 548, 0, 321)
tufftomAuramoments.Image = "rbxassetid://138574940167269"
tufftomAuramoments.ImageColor3 = Color3.fromRGB(43, 43, 43)

UpperAura.Name = "UpperAura"
UpperAura.Parent = AuraFrame
UpperAura.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
UpperAura.BorderColor3 = Color3.fromRGB(0, 0, 0)
UpperAura.BorderSizePixel = 0
UpperAura.Size = UDim2.new(0, 548, 0, 43)

TextLabel.Parent = UpperAura
TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.BackgroundTransparency = 1.000
TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.BorderSizePixel = 0
TextLabel.Position = UDim2.new(0.0291970801, 0, 0.139534891, 0)
TextLabel.Size = UDim2.new(0, 190, 0, 30)
TextLabel.Font = Enum.Font.SourceSansBold
TextLabel.Text = "Skibidi Convenient Saitama Farm"
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.TextScaled = true
TextLabel.TextSize = 26.000
TextLabel.TextWrapped = true
TextLabel.TextXAlignment = Enum.TextXAlignment.Left

TextLabel_2.Parent = UpperAura
TextLabel_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_2.BackgroundTransparency = 1.000
TextLabel_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_2.BorderSizePixel = 0
TextLabel_2.Position = UDim2.new(0.395985395, 0, 0.232558146, 0)
TextLabel_2.Size = UDim2.new(0, 129, 0, 23)
TextLabel_2.Font = Enum.Font.SourceSansBold
TextLabel_2.Text = "Hmmm... The ui is familiar"
TextLabel_2.TextColor3 = Color3.fromRGB(116, 116, 116)
TextLabel_2.TextScaled = true
TextLabel_2.TextSize = 26.000
TextLabel_2.TextWrapped = true
TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left

tuff.Name = "tuff"
tuff.Parent = AuraFrame
tuff.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
tuff.BorderColor3 = Color3.fromRGB(0, 0, 0)
tuff.BorderSizePixel = 0
tuff.Position = UDim2.new(0.0419708043, 0, 0.174454823, 0)
tuff.Size = UDim2.new(0, 159, 0, 67)

UICorner_3.Parent = tuff

ouuhdesigntuff.Name = "ouuhdesigntuff"
ouuhdesigntuff.Parent = tuff
ouuhdesigntuff.BackgroundColor3 = Color3.fromRGB(220, 89, 78)
ouuhdesigntuff.BorderColor3 = Color3.fromRGB(0, 0, 0)
ouuhdesigntuff.BorderSizePixel = 0
ouuhdesigntuff.Position = UDim2.new(0.0754716992, 0, 0.122397929, 0)
ouuhdesigntuff.Size = UDim2.new(0, 4, 0, 50)

UICorner_4.Parent = ouuhdesigntuff

TextLabel_3.Parent = tuff
TextLabel_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_3.BackgroundTransparency = 1.000
TextLabel_3.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_3.BorderSizePixel = 0
TextLabel_3.Position = UDim2.new(0.138364777, 0, 0.122397929, 0)
TextLabel_3.Size = UDim2.new(0, 31, 0, 20)
TextLabel_3.Font = Enum.Font.SourceSansBold
TextLabel_3.Text = "KILLS"
TextLabel_3.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_3.TextSize = 14.000

TextLabel_4.Parent = tuff
TextLabel_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_4.BackgroundTransparency = 1.000
TextLabel_4.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_4.BorderSizePixel = 0
TextLabel_4.Position = UDim2.new(0.100628927, 0, 0.519456744, 0)
TextLabel_4.Size = UDim2.new(0, 31, 0, 12)
TextLabel_4.Font = Enum.Font.SourceSansBold
TextLabel_4.Text = "0"
TextLabel_4.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_4.TextSize = 22.000
TextLabel_4.TextWrapped = true

tuff_2.Name = "tuff"
tuff_2.Parent = AuraFrame
tuff_2.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
tuff_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
tuff_2.BorderSizePixel = 0
tuff_2.Position = UDim2.new(0.0419708043, 0, 0.414330214, 0)
tuff_2.Size = UDim2.new(0, 159, 0, 67)

UICorner_5.Parent = tuff_2

ouuhdesigntuff_2.Name = "ouuhdesigntuff"
ouuhdesigntuff_2.Parent = tuff_2
ouuhdesigntuff_2.BackgroundColor3 = Color3.fromRGB(120, 192, 107)
ouuhdesigntuff_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
ouuhdesigntuff_2.BorderSizePixel = 0
ouuhdesigntuff_2.Position = UDim2.new(0.0754716992, 0, 0.122397929, 0)
ouuhdesigntuff_2.Size = UDim2.new(0, 4, 0, 50)

UICorner_6.Parent = ouuhdesigntuff_2

TextLabel_5.Parent = tuff_2
TextLabel_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_5.BackgroundTransparency = 1.000
TextLabel_5.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_5.BorderSizePixel = 0
TextLabel_5.Position = UDim2.new(0.245283023, 0, 0.12239781, 0)
TextLabel_5.Size = UDim2.new(0, 14, 0, 20)
TextLabel_5.Font = Enum.Font.SourceSansBold
TextLabel_5.Text = "STATUS"
TextLabel_5.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_5.TextSize = 14.000

TextLabel_6.Parent = tuff_2
TextLabel_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_6.BackgroundTransparency = 1.000
TextLabel_6.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_6.BorderSizePixel = 0
TextLabel_6.Position = UDim2.new(0.138364777, 0, 0.62393415, 0)
TextLabel_6.Size = UDim2.new(0, 31, 0, 7)
TextLabel_6.Font = Enum.Font.SourceSansBold
TextLabel_6.Text = "Farming"
TextLabel_6.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_6.TextSize = 21.000
TextLabel_6.TextWrapped = true

tuff_3.Name = "tuff"
tuff_3.Parent = AuraFrame
tuff_3.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
tuff_3.BorderColor3 = Color3.fromRGB(0, 0, 0)
tuff_3.BorderSizePixel = 0
tuff_3.Position = UDim2.new(0.354014605, 0, 0.174454823, 0)
tuff_3.Size = UDim2.new(0, 159, 0, 67)

UICorner_7.Parent = tuff_3

ouuhdesigntuff_3.Name = "ouuhdesigntuff"
ouuhdesigntuff_3.Parent = tuff_3
ouuhdesigntuff_3.BackgroundColor3 = Color3.fromRGB(218, 171, 29)
ouuhdesigntuff_3.BorderColor3 = Color3.fromRGB(0, 0, 0)
ouuhdesigntuff_3.BorderSizePixel = 0
ouuhdesigntuff_3.Position = UDim2.new(0.0754716992, 0, 0.122397929, 0)
ouuhdesigntuff_3.Size = UDim2.new(0, 4, 0, 50)

UICorner_8.Parent = ouuhdesigntuff_3

TextLabel_7.Parent = tuff_3
TextLabel_7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_7.BackgroundTransparency = 1.000
TextLabel_7.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_7.BorderSizePixel = 0
TextLabel_7.Position = UDim2.new(0.188679248, 0, 0.122398265, 0)
TextLabel_7.Size = UDim2.new(0, 23, 0, 20)
TextLabel_7.Font = Enum.Font.SourceSansBold
TextLabel_7.Text = "STREAK"
TextLabel_7.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_7.TextSize = 14.000

TextLabel_8.Parent = tuff_3
TextLabel_8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_8.BackgroundTransparency = 1.000
TextLabel_8.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_8.BorderSizePixel = 0
TextLabel_8.Position = UDim2.new(0.100628927, 0, 0.519456744, 0)
TextLabel_8.Size = UDim2.new(0, 31, 0, 12)
TextLabel_8.Font = Enum.Font.SourceSansBold
TextLabel_8.Text = "0"
TextLabel_8.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_8.TextSize = 22.000
TextLabel_8.TextWrapped = true

tuff_4.Name = "tuff"
tuff_4.Parent = AuraFrame
tuff_4.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
tuff_4.BorderColor3 = Color3.fromRGB(0, 0, 0)
tuff_4.BorderSizePixel = 0
tuff_4.Position = UDim2.new(0.354014605, 0, 0.414330214, 0)
tuff_4.Size = UDim2.new(0, 159, 0, 67)

UICorner_9.Parent = tuff_4

ouuhdesigntuff_4.Name = "ouuhdesigntuff"
ouuhdesigntuff_4.Parent = tuff_4
ouuhdesigntuff_4.BackgroundColor3 = Color3.fromRGB(133, 20, 194)
ouuhdesigntuff_4.BorderColor3 = Color3.fromRGB(0, 0, 0)
ouuhdesigntuff_4.BorderSizePixel = 0
ouuhdesigntuff_4.Position = UDim2.new(0.0754716992, 0, 0.122397929, 0)
ouuhdesigntuff_4.Size = UDim2.new(0, 4, 0, 50)

UICorner_10.Parent = ouuhdesigntuff_4

TextLabel_9.Parent = tuff_4
TextLabel_9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_9.BackgroundTransparency = 1.000
TextLabel_9.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_9.BorderSizePixel = 0
TextLabel_9.Position = UDim2.new(0.188679248, 0, 0.12239781, 0)
TextLabel_9.Size = UDim2.new(0, 23, 0, 20)
TextLabel_9.Font = Enum.Font.SourceSansBold
TextLabel_9.Text = "TARGET"
TextLabel_9.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_9.TextSize = 14.000

TextLabel_10.Parent = tuff_4
TextLabel_10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_10.BackgroundTransparency = 1.000
TextLabel_10.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_10.BorderSizePixel = 0
TextLabel_10.Position = UDim2.new(0.100628927, 0, 0.519456565, 0)
TextLabel_10.Size = UDim2.new(0, 143, 0, 12)
TextLabel_10.Font = Enum.Font.SourceSansBold
TextLabel_10.Text = "Roblox tuf 123"
TextLabel_10.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_10.TextSize = 22.000
TextLabel_10.TextWrapped = true

tuff_5.Name = "tuff"
tuff_5.Parent = AuraFrame
tuff_5.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
tuff_5.BorderColor3 = Color3.fromRGB(0, 0, 0)
tuff_5.BorderSizePixel = 0
tuff_5.Position = UDim2.new(0.677007318, 0, 0.174454823, 0)
tuff_5.Size = UDim2.new(0, 159, 0, 67)

UICorner_11.Parent = tuff_5

ouuhdesigntuff_5.Name = "ouuhdesigntuff"
ouuhdesigntuff_5.Parent = tuff_5
ouuhdesigntuff_5.BackgroundColor3 = Color3.fromRGB(49, 144, 218)
ouuhdesigntuff_5.BorderColor3 = Color3.fromRGB(0, 0, 0)
ouuhdesigntuff_5.BorderSizePixel = 0
ouuhdesigntuff_5.Position = UDim2.new(0.0754716992, 0, 0.122397929, 0)
ouuhdesigntuff_5.Size = UDim2.new(0, 4, 0, 50)

UICorner_12.Parent = ouuhdesigntuff_5

TextLabel_11.Parent = tuff_5
TextLabel_11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_11.BackgroundTransparency = 1.000
TextLabel_11.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_11.BorderSizePixel = 0
TextLabel_11.Position = UDim2.new(0.333333343, 0, 0.122398265, 0)
TextLabel_11.Size = UDim2.new(0, 31, 0, 20)
TextLabel_11.Font = Enum.Font.SourceSansBold
TextLabel_11.Text = "KILLS PER HOUR"
TextLabel_11.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_11.TextSize = 14.000

TextLabel_12.Parent = tuff_5
TextLabel_12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_12.BackgroundTransparency = 1.000
TextLabel_12.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_12.BorderSizePixel = 0
TextLabel_12.Position = UDim2.new(0.100628927, 0, 0.519456744, 0)
TextLabel_12.Size = UDim2.new(0, 31, 0, 12)
TextLabel_12.Font = Enum.Font.SourceSansBold
TextLabel_12.Text = "0"
TextLabel_12.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_12.TextSize = 22.000
TextLabel_12.TextWrapped = true

tuff_6.Name = "tuff"
tuff_6.Parent = AuraFrame
tuff_6.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
tuff_6.BorderColor3 = Color3.fromRGB(0, 0, 0)
tuff_6.BorderSizePixel = 0
tuff_6.Position = UDim2.new(0.677007318, 0, 0.414330214, 0)
tuff_6.Size = UDim2.new(0, 159, 0, 67)

UICorner_13.Parent = tuff_6

ouuhdesigntuff_6.Name = "ouuhdesigntuff"
ouuhdesigntuff_6.Parent = tuff_6
ouuhdesigntuff_6.BackgroundColor3 = Color3.fromRGB(49, 144, 218)
ouuhdesigntuff_6.BorderColor3 = Color3.fromRGB(0, 0, 0)
ouuhdesigntuff_6.BorderSizePixel = 0
ouuhdesigntuff_6.Position = UDim2.new(0.0754716992, 0, 0.122397929, 0)
ouuhdesigntuff_6.Size = UDim2.new(0, 4, 0, 50)

UICorner_14.Parent = ouuhdesigntuff_6

TextLabel_13.Parent = tuff_6
TextLabel_13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_13.BackgroundTransparency = 1.000
TextLabel_13.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_13.BorderSizePixel = 0
TextLabel_13.Position = UDim2.new(0.295597494, 0, 0.12239781, 0)
TextLabel_13.Size = UDim2.new(0, 31, 0, 20)
TextLabel_13.Font = Enum.Font.SourceSansBold
TextLabel_13.Text = "KILLS TO HOP"
TextLabel_13.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_13.TextSize = 14.000

TextLabel_14.Parent = tuff_6
TextLabel_14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_14.BackgroundTransparency = 1.000
TextLabel_14.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_14.BorderSizePixel = 0
TextLabel_14.Position = UDim2.new(0.100628927, 0, 0.519456744, 0)
TextLabel_14.Size = UDim2.new(0, 31, 0, 12)
TextLabel_14.Font = Enum.Font.SourceSansBold
TextLabel_14.Text = "67"
TextLabel_14.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_14.TextSize = 22.000
TextLabel_14.TextWrapped = true

LineAuratom.Name = "LineAuratom"
LineAuratom.Parent = AuraFrame
LineAuratom.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LineAuratom.BorderColor3 = Color3.fromRGB(0, 0, 0)
LineAuratom.BorderSizePixel = 0
LineAuratom.Position = UDim2.new(0.0291970801, 0, 0.669781923, 0)
LineAuratom.Size = UDim2.new(0, 514, 0, 4)

UltimelebarCounter.Name = "UltimelebarCounter"
UltimelebarCounter.Parent = AuraFrame
UltimelebarCounter.BackgroundColor3 = Color3.fromRGB(11, 15, 20)
UltimelebarCounter.BorderColor3 = Color3.fromRGB(0, 0, 0)
UltimelebarCounter.BorderSizePixel = 0
UltimelebarCounter.Position = UDim2.new(0.0310218986, 0, 0.728971958, 0)
UltimelebarCounter.Size = UDim2.new(0, 514, 0, 62)

UICorner_15.Parent = UltimelebarCounter

TextLabel_15.Parent = UltimelebarCounter
TextLabel_15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_15.BackgroundTransparency = 1.000
TextLabel_15.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_15.BorderSizePixel = 0
TextLabel_15.Position = UDim2.new(0.0547072105, 0, 0.172837779, 0)
TextLabel_15.Size = UDim2.new(0, 31, 0, 17)
TextLabel_15.Font = Enum.Font.SourceSansBold
TextLabel_15.Text = "ULTIMATE"
TextLabel_15.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_15.TextSize = 14.000

Debar.Name = "Debar"
Debar.Parent = UltimelebarCounter
Debar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Debar.BorderColor3 = Color3.fromRGB(0, 0, 0)
Debar.BorderSizePixel = 0
Debar.Position = UDim2.new(0.0350194536, 0, 0.449670404, 0)
Debar.Size = UDim2.new(0, 481, 0, 22)

UICorner_16.Parent = Debar

TextLabel_16.Parent = Debar
TextLabel_16.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_16.BackgroundTransparency = 1.000
TextLabel_16.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_16.BorderSizePixel = 0
TextLabel_16.Position = UDim2.new(0.462191582, 0, 0.17283769, 0)
TextLabel_16.Size = UDim2.new(0, 31, 0, 14)
TextLabel_16.Font = Enum.Font.SourceSansBold
TextLabel_16.Text = "0%"
TextLabel_16.TextColor3 = Color3.fromRGB(121, 121, 121)
TextLabel_16.TextSize = 14.000

Leminimize.Name = "Leminimize"
Leminimize.Parent = AuraFrame
Leminimize.BackgroundColor3 = Color3.fromRGB(45, 63, 83)
Leminimize.BorderColor3 = Color3.fromRGB(0, 0, 0)
Leminimize.BorderSizePixel = 0
Leminimize.Position = UDim2.new(0.93065691, 0, 0.0186915882, 0)
Leminimize.Size = UDim2.new(0, 30, 0, 30)
Leminimize.Font = Enum.Font.SourceSans
Leminimize.Text = "-"
Leminimize.TextColor3 = Color3.fromRGB(255, 255, 255)
Leminimize.TextScaled = true
Leminimize.TextSize = 14.000
Leminimize.TextWrapped = true

UICorner_17.Parent = Leminimize



        local fill = Instance.new("Frame")
        fill.Name = "UltimateFill"
        fill.BackgroundColor3 = Color3.fromRGB(220, 89, 78)
        fill.BorderSizePixel = 0
        fill.Position = UDim2.new(0, 0, 0, 0)
        fill.Size = UDim2.new(0, 0, 1, 0)
        fill.ZIndex = Debar.ZIndex + 1
        fill.Parent = Debar

        local fillCorner = Instance.new("UICorner")
        fillCorner.CornerRadius = UDim.new(0, 6)
        fillCorner.Parent = fill
        TextLabel_16.ZIndex = fill.ZIndex + 1
        TextLabel_16.Size = UDim2.new(1, 0, 1, 0)
        TextLabel_16.Position = UDim2.new(0, 0, 0, 0)
        TextLabel_16.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel_16.TextYAlignment = Enum.TextYAlignment.Center

        local function setMinimized(minimized)
                AuraFrame.Visible = not minimized
                MinimizedFrameForMinimizedFarm.Visible = minimized
        end

        Leminimize.MouseButton1Click:Connect(function()
                setMinimized(true)
        end)

        TextButton.MouseButton1Click:Connect(function()
                setMinimized(false)
        end)

        local streak = 0
        local sessionStarted = os.clock()
        local streakKillStat = (player:FindFirstChild("leaderstats") or player:WaitForChild("leaderstats")):WaitForChild("Total Kills")
        local lastObservedTotalKills = tonumber(streakKillStat.Value) or 0

        -- Streak tab only: each positive Total Kills change counts as one streak kill.
        -- This intentionally does not add the numeric size of the stat jump.
        streakKillStat:GetPropertyChangedSignal("Value"):Connect(function()
                local currentTotalKills = tonumber(streakKillStat.Value) or lastObservedTotalKills
                if currentTotalKills > lastObservedTotalKills then
                        streak += 1
                        if TextLabel_8 and TextLabel_8.Parent then
                                TextLabel_8.Text = tostring(streak)
                        end
                end
                lastObservedTotalKills = currentTotalKills
        end)

        local function setLabel(label, value)
                if label and label.Parent then
                        label.Text = tostring(value)
                end
        end

        local function resetStreakOnCharacter(character)
                local humanoid = character and (character:FindFirstChildOfClass("Humanoid")
                        or character:WaitForChild("Humanoid", 10))
                if humanoid then
                        humanoid.Died:Connect(function()
                                streak = 0
                                setLabel(TextLabel_8, streak)
                        end)
                end
        end

        player.CharacterAdded:Connect(resetStreakOnCharacter)
        if player.Character then
                task.spawn(resetStreakOnCharacter, player.Character)
        end

        local function findUltimateBar()
                local gui = player:FindFirstChildOfClass("PlayerGui")
                local magicHealth = gui and gui:FindFirstChild("MagicHealth", true)
                local health = magicHealth and magicHealth:FindFirstChild("Health", true)
                return health and health:FindFirstChild("Bar")
        end

        local function updateGui()
                local gained = tonumber(n3) or 0
                setLabel(TextLabel_4, gained)
                setLabel(TextLabel_8, streak)

                local elapsed = math.max(os.clock() - sessionStarted, 1)
                setLabel(TextLabel_12, math.floor((gained / elapsed) * 3600))

                local currentTarget
                if type(fn7) == "function" then
                        local ok, result = pcall(fn7)
                        if ok then
                                currentTarget = result
                        end
                end
                setLabel(TextLabel_10, currentTarget and currentTarget.DisplayName or "None")

                setLabel(TextLabel_6, (flag3 and currentTarget ~= nil) and "Farm" or "Idle")
                setLabel(TextLabel_14, killsHop == 0 and "Infinite" or tostring(killsHop))

                local bar = findUltimateBar()
                local percentage = 0
                if bar and bar:IsA("GuiObject") then
                        percentage = math.clamp(bar.Size.X.Scale, 0, 1)
                end
                fill.Size = UDim2.new(percentage, 0, 1, 0)
                setLabel(TextLabel_16, math.floor(percentage * 100 + 0.5) .. "%")
        end

        local api = {}
        function api.SetStatus(value) setLabel(TextLabel_6, value) end
        function api.SetTarget(value) setLabel(TextLabel_10, value or "None") end
        function api.SetKillsToHop(value) setLabel(TextLabel_14, value) end
        function api.SetKillsGained(value) setLabel(TextLabel_4, value) end
        function api.SetStreak(value) streak = tonumber(value) or 0; setLabel(TextLabel_8, streak) end
        function api.SetUltimate(value)
                local percentage = math.clamp(tonumber(value) or 0, 0, 100) / 100
                fill.Size = UDim2.new(percentage, 0, 1, 0)
                setLabel(TextLabel_16, math.floor(percentage * 100 + 0.5) .. "%")
        end
        getgenv().SaitamaFarmGUI = api

        local TweenService = game:GetService("TweenService")
        local UserInputService = game:GetService("UserInputService")
        local dragTarget = UpperAura
        local dragging = false
        local dragInput
        local dragStart
        local startPosition

        dragTarget.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        dragStart = input.Position
                        startPosition = AuraFrame.Position
                        input.Changed:Connect(function()
                                if input.UserInputState == Enum.UserInputState.End then
                                        dragging = false
                                end
                        end)
                end
        end)

        dragTarget.InputChanged:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                        dragInput = input
                end
        end)

        UserInputService.InputChanged:Connect(function(input)
                if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
                        local delta = input.Position - dragStart
                        AuraFrame.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
                                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
                end
        end)

        local popupScale = Instance.new("UIScale")
        popupScale.Scale = 0.82
        popupScale.Parent = AuraFrame
        AuraFrame.BackgroundTransparency = 1
        TweenService:Create(popupScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        TweenService:Create(AuraFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()

        task.spawn(function()
                while SkibidiFart.Parent do
                        pcall(updateGui)
                        task.wait(0.25)
                end
        end)
end


        fn6 = function()
                local name = localPlayer and localPlayer.Name or "Unknown"
                local v3 = n3
                local v4 = savedEmotes
                local v5 = n6
                local v6 = n4
                local timeFarmed = getgenv().TimeFarmed or 0
                local text = string.format("%02d:%02d:%02d", math.floor(timeFarmed / 3600), math.floor(timeFarmed % 3600 / 60), timeFarmed % 60)

                local tbl4 = {
                        embeds = {
                                {
                                        title = "Skidfune Public Farm",
                                        color = 0,
                                        description = string.format([[**User:** ||%s||
**Kills farmed:** %s
**Emotes unlocked:** %s
**Total kills:** %s
**Kill / hr:** %s
**Time farmed:** %s]], name, tostring(v3), tostring(v4), tostring(v5), tostring(v6), text),
                                        timestamp = DateTime.now():ToIsoDate(),
                                },
                        },
                }

                local ok, result = pcall(function()
                        return request({
                                Url = settings.webhookUrl,
                                Method = "POST",
                                Headers = { ["Content-Type"] = "application/json" },
                                Body = HttpService:JSONEncode(tbl4),
                        })
                end)

                if not ok then
                        warn("Webhook request failed: " .. tostring(result))
                end

                return ok, result
        end

        -- Sends a webhook notification when a staff member is detected and the
        -- force-hop system is about to teleport/kick the local player.
        -- `info` is a string describing the staff member (name, userid, reason).
        notifyStaffHop = function(info)
                if not v or not settings.webhookUrl or settings.webhookUrl == "" then return end
                local name = localPlayer and localPlayer.Name or "Unknown"
                local tbl4 = {
                        embeds = {
                                {
                                        title = "Oh noes! — a staf joned de sever..",
                                        color = 16711680,  -- red
                                        description = string.format([[**User:** ||%s||
**Reason:** Staff member joined the server
**Staff info:** %s
**Action:** Teleporting to another server (kick as fallback)]], name, info or "Unknown"),
                                        timestamp = DateTime.now():ToIsoDate(),
                                },
                        },
                }
                pcall(function()
                        return request({
                                Url = settings.webhookUrl,
                                Method = "POST",
                                Headers = { ["Content-Type"] = "application/json" },
                                Body = HttpService:JSONEncode(tbl4),
                        })
                end)
        end

        workspace.FallenPartsDestroyHeight = (0/0)

        workspace:GetPropertyChangedSignal("FallenPartsDestroyHeight"):Connect(function()
                local fallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight

                if fallenPartsDestroyHeight == fallenPartsDestroyHeight then
                        workspace.FallenPartsDestroyHeight = (0/0)
                end
        end)

        local part = Instance.new("Part", workspace)
        part.CFrame = CFrame.new(0, -10008, 0)
        part.Anchored = true
        part.Size = Vector3.new(2048, 10, 2048)
        part.Transparency = 0.5
        part.CanCollide = true
        part.Name = game:GetService("HttpService"):GenerateGUID()
        local health = 100
        local connection = nil
        local connection2 = nil

        local function fn8(arg)
                if not arg then
                        return
                end
                local humanoid = arg:FindFirstChildOfClass("Humanoid") or arg:WaitForChild("Humanoid", 3)
                local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart") or arg:WaitForChild("HumanoidRootPart", 3)
                if not humanoid or not humanoidRootPart then
                        return
                end
                health = humanoid.Health

                if connection then
                        connection:Disconnect()
                        connection = nil
                end

                if connection2 then
                        connection2:Disconnect()
                        connection2 = nil
                end

                connection2 = RunService.RenderStepped:Connect(function()
                        local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")

                        if humanoidRootPart2 then
                                health = humanoid.Health
                                part.CFrame = CFrame.new(humanoidRootPart2.Position.X, -10008, humanoidRootPart2.Position.Z)
                        end
                end)

                connection = humanoid.HealthChanged:Connect(function(health2)
                        local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")

                        if health2 <= 0 and humanoidRootPart2 and humanoidRootPart2.CFrame.Y <= 0 then
                                humanoid.Health = health
                        end
                end)
        end

        fn8(localPlayer.Character)

        localPlayer.CharacterAdded:Connect(function(character)
                task.wait(0.1)
                fn8(character)
        end)

        local tbl4 = {}
        local obj = setmetatable({}, { __mode = "k" })

        local function createFolder(parent)
                if not parent then
                        return nil
                end
                local movingExclusion = parent:FindFirstChild("MovingExclusion")
                if movingExclusion then
                        return movingExclusion
                end
                local folder = Instance.new("Folder")
                folder.Name = "MovingExclusion"

                folder.Parent = parent
                obj[folder] = true
                return folder
        end

        local function fn9(arg)
                if not arg then
                        return
                end
                createFolder(arg)

                local connection3 = arg.ChildRemoved:Connect(function(child)
                        if child.Name == "MovingExclusion" then
                                task.defer(createFolder, arg)
                        end
                end)

                table.insert(tbl4, connection3)
        end

        fn9(localPlayer.Character)

        table.insert(tbl4, localPlayer.CharacterAdded:Connect(function(character)
                task.wait(0.1)
                fn9(character)
        end))

        local flag10 = false
        local v3 = nil
        local v4 = nil
        local v5 = nil
        local tbl5 = {}
        local model = Instance.new("Model", workspace)
        local humanoid = Instance.new("Humanoid", model)
        local part2 = Instance.new("Part", model)
        part2.Name = "HumanoidRootPart"
        part2.CanCollide = false
        part2.Transparency = 1
        part2.Anchored = true
        part2.Size = Vector3.new(2, 2, 1)
        getgenv().InvisHumanoid = humanoid
        getgenv().InvisPart30 = part2
        local flag11 = false

        local function fn10()
                if not flag11 then
                        return
                end
                flag11 = false
                getgenv().InvisActive = false
                flag10 = false

                if v3 then
                        pcall(function()
                                if v3.IsPlaying then
                                        v3:Stop()
                                end
                        end)

                        v3 = nil
                end

                v4 = nil
                local character = localPlayer.Character

                if character then
                        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

                        if humanoidRootPart and v5 then
                                pcall(function()
                                        humanoidRootPart.CFrame = v5
                                end)
                        end

                        v5 = nil
                        local humanoid2 = character:FindFirstChildOfClass("Humanoid")

                        if humanoid2 then
                                pcall(function()
                                        workspace.CurrentCamera.CameraSubject = humanoid2
                                end)
                        end

                        pcall(function()
                                character:SetAttribute("NoHeadLerp", false)
                        end)

                        for _, v6 in pairs(tbl5) do
                                pcall(function()
                                        v6:Disconnect()
                                end)
                        end

                        tbl5 = {}

                        for _, descendant in pairs(character:GetDescendants()) do
                                if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                                        descendant.LocalTransparencyModifier = 0
                                end
                        end
                end
        end

        local function fn11()
                if v3 then
                        pcall(function()
                                if v3.IsPlaying then
                                        v3:Stop()
                                end
                        end)

                        v3 = nil
                end

                v4 = nil
                v5 = nil
                flag10 = false
        end

        local function fn12(arg)
                if not arg:IsA("BasePart") then
                        return
                end

                if arg.Name == "HumanoidRootPart" then
                        return
                end

                if arg.Transparency == 1 then
                        return
                end

                if arg.Name:lower():find("hitbox") then
                        return
                end
                arg.LocalTransparencyModifier = 0.5

                local connection3 = arg:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
                        if not flag11 then
                                return
                        end

                        if arg.LocalTransparencyModifier ~= 0.5 then
                                arg.LocalTransparencyModifier = 0.5
                        end
                end)

                table.insert(tbl5, connection3)
        end

        local function fn13(arg)
                for _, descendant in pairs(arg:GetDescendants()) do
                        fn12(descendant)
                end

                local connection3 = arg.DescendantAdded:Connect(function(descendant)
                        if flag11 then
                                fn12(descendant)
                        end
                end)

                table.insert(tbl5, connection3)
        end

        local function fn14()
                if flag11 then
                        fn10()
                        return
                end
                local character = localPlayer.Character
                if not character then
                        return
                end
                local humanoid2 = character:FindFirstChildOfClass("Humanoid")
                local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                if not humanoid2 or not humanoidRootPart then
                        return
                end
                flag11 = true
                getgenv().InvisActive = true
                flag10 = false
                local character2 = localPlayer.Character

                if character2 then
                        fn13(character2)
                end
        end

        RunService.Heartbeat:Connect(function()
                if not flag3 then
                        return
                end

                if flag6 or flag8 then
                        getgenv().desync = nil
                end

                local flag12 = getgenv().desync ~= nil
                if not flag11 and not flag12 then
                        return
                end

                if flag10 then
                        return
                end
                flag10 = true
                local character = localPlayer.Character
                local humanoid2 = character and character:FindFirstChildOfClass("Humanoid")
                local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                if not character or not humanoid2 or not humanoidRootPart then
                        flag10 = false
                        return
                end

                if humanoid2.Health <= 0 then
                        if flag11 then
                                task.spawn(fn11)
                        end

                        flag10 = false
                        return
                end

                local cFrame2 = humanoidRootPart.CFrame
                local velocity = humanoidRootPart.Velocity
                v5 = cFrame2
                local currentCamera2 = workspace.CurrentCamera
                local flag13 = flag12 and not localPlayer.Character:FindFirstChild("AbsoluteImmortal")
                local cFrame3 = nil

                if flag13 then
                        cFrame3 = getgenv().desync.CFrame
                        cFrame3 = cFrame3 or nil
                end

                if cFrame3 then
                        local flag14

                        if currentCamera2 then
                                flag14 = not (flag11 and not flag12)
                        else
                                flag14 = currentCamera2
                        end

                        if flag14 then
                                character:SetAttribute("NoHeadLerp", true)
                                currentCamera2.CameraSubject = humanoid
                        end

                        if flag4 and cFrame then
                                part2.CFrame = cFrame
                        else
                                part2.CFrame = cFrame2
                        end

                        humanoidRootPart.CFrame = cFrame3
                end

                local v6 = nil

                if flag11 then
                        if v4 ~= humanoid2 then
                                if v3 then
                                        pcall(function()
                                                if v3.IsPlaying then
                                                        v3:Stop()
                                                end

                                                v3:Destroy()
                                        end)

                                        v3 = nil
                                end

                                v4 = humanoid2
                        end

                        local animator = humanoid2:FindFirstChildOfClass("Animator")

                        if animator then
                                if not v3 or v3.Parent == nil then
                                        local animation = Instance.new("Animation")
                                        animation.AnimationId = "rbxassetid://71181015443030"
                                        v3 = animator:LoadAnimation(animation)
                                        v3.Priority = Enum.AnimationPriority.Action4
                                        v3:Play()
                                        v3:AdjustSpeed(0)
                                        v3:AdjustWeight(2e9)
                                end

                                v6 = v3
                                v6.TimePosition = 13.45
                        end
                end

                RunService.RenderStepped:Wait()
                humanoid.CameraOffset = humanoid2.CameraOffset

                if v6 and v6.IsPlaying then
                        pcall(function()
                                v6:Stop()
                        end)
                end

                if cFrame3 then
                        if flag4 and cFrame then
                                humanoidRootPart.CFrame = cFrame
                        else
                                local flag14 = currentCamera2 and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter and not flag12

                                if flag14 then
                                        flag14 = not (flag11 and not flag12)
                                end

                                if flag14 then
                                        local lookVector = currentCamera2.CFrame.LookVector
                                        local vector = Vector3.new(lookVector.X, 0, lookVector.Z)

                                        if vector.Magnitude > 0.001 then
                                                humanoidRootPart.CFrame = CFrame.new(cFrame2.Position, cFrame2.Position + vector)
                                        else
                                                humanoidRootPart.CFrame = cFrame2
                                        end
                                else
                                        humanoidRootPart.CFrame = cFrame2
                                end
                        end
                end

                humanoidRootPart.Velocity = velocity
                flag10 = false
        end)

        fn14()

        task.spawn(function()
                local function fn15(arg)
                        while true do
                                task.wait()
                                if not (localPlayer.Character == arg and arg:FindFirstChild("HumanoidRootPart") and arg:FindFirstChildOfClass("Humanoid")) then
                                        continue
                                end
                                break
                        end

                        if localPlayer.Character ~= arg then
                                return
                        end
                        local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")

                        task.spawn(function()
                                while task.wait() and (not localPlayer.Character or localPlayer.Character == arg) do
                                        if getgenv().desync and not arg:FindFirstChild("AbsoluteImmortal") then
                                                local tbl6 = {}

                                                local ok, result = pcall(function()
                                                        return ReplicatedStorage.Resources.NinjaUlt.Afterimage_Despawn:Clone()
                                                end)

                                                local ok2, result2 = pcall(function()
                                                        return ReplicatedStorage.Resources.VanishingKick.tpthing:Clone()
                                                end)

                                                if ok and result then
                                                        result.Parent = humanoidRootPart
                                                        tbl6[1] = result

                                                        for _, child in pairs(result:GetChildren()) do
                                                                if child:IsA("ParticleEmitter") then
                                                                        child.Enabled = true
                                                                        child.Rate = 100
                                                                end
                                                        end
                                                end

                                                if ok2 and result2 then
                                                        result2.Parent = humanoidRootPart
                                                        tbl6[2] = result2
                                                        result2.Enabled = true
                                                        result2.Rate = 100
                                                end

                                                while true do
                                                        if tbl6[1] and tbl6[1].Parent then
                                                                tbl6[1].CFrame = humanoidRootPart.CFrame
                                                        end

                                                        RunService.RenderStepped:Wait()
                                                        if not (not getgenv().desync or arg:FindFirstChild("AbsoluteImmortal")) then
                                                                continue
                                                        end
                                                        break
                                                end

                                                for _, v6 in pairs(tbl6) do
                                                        pcall(function()
                                                                v6:Destroy()
                                                        end)
                                                end
                                        end
                                end
                        end)

                        task.spawn(function()
                                for _, descendant in pairs(arg:GetDescendants()) do
                                        if descendant:IsA("BasePart") and descendant ~= humanoidRootPart and descendant.Transparency ~= 1 and not descendant.Name:lower():find("hitbox") then
                                                task.spawn(function()
                                                        while task.wait() and (not localPlayer.Character or localPlayer.Character == arg) do
                                                                if descendant and (flag11 or getgenv().desync and not arg:FindFirstChild("AbsoluteImmortal")) then
                                                                        descendant.Transparency = 0.5

                                                                        while true do
                                                                                RunService.RenderStepped:Wait()
                                                                                local flag12 = not flag11
                                                                                local absoluteImmortal

                                                                                if flag12 then
                                                                                        absoluteImmortal = not getgenv().desync or arg:FindFirstChild("AbsoluteImmortal")
                                                                                else
                                                                                        absoluteImmortal = flag12
                                                                                end

                                                                                absoluteImmortal = absoluteImmortal or localPlayer.Character and localPlayer.Character ~= arg
                                                                                if not absoluteImmortal then
                                                                                        continue
                                                                                end
                                                                                break
                                                                        end

                                                                        descendant.Transparency = 0
                                                                end
                                                        end
                                                end)
                                        end
                                end
                        end)
                end

                if localPlayer.Character then
                        task.spawn(fn15, localPlayer.Character)
                end

                localPlayer.CharacterAdded:Connect(function(character)
                        task.spawn(fn15, character)
                end)
        end)

        local Lighting = game:GetService("Lighting")
        local Workspace_ = game:GetService("Workspace")
        local terrain = Workspace:FindFirstChildOfClass("Terrain")

        local function fn15(arg, arg2)
                pcall(function()
                        arg:Connect(arg2)
                end)
        end

        local tbl6 = {
                function()
                        local color = Color3.fromRGB(0, 85, 190)

                        local function fn16(arg)
                                if arg:IsA("Trail") then
                                        arg.Color = ColorSequence.new(color)
                                        arg.Texture = ""
                                        arg.LightEmission = 0.8
                                elseif arg:IsA("ParticleEmitter") then
                                        arg.Color = ColorSequence.new(color)
                                        arg.LightEmission = 0.75
                                end
                        end

                        local function fn17(arg)
                                for _, descendant in ipairs(arg:GetDescendants()) do
                                        if descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") then
                                                fn16(descendant)
                                        end
                                end

                                fn15(arg.DescendantAdded, function(arg2)
                                        if arg2:IsA("Trail") or arg2:IsA("ParticleEmitter") then
                                                fn16(arg2)
                                        end
                                end)
                        end

                        if localPlayer.Character then
                                fn17(localPlayer.Character)
                        end

                        fn15(localPlayer.CharacterAdded, fn17)
                end,
                function()
                        local tbl6 = {
                                Bk = 92959017845968,
                                Ft = 129304841254693,
                                Lf = 129249062260004,
                                Rt = 117319232583147,
                                Up = 121193772599100,
                                Dn = 115022734343595,
                        }

                        for _, child in ipairs(Lighting:GetChildren()) do
                                if child:IsA("Sky") then
                                        child:Destroy()
                                end
                        end

                        local sky = Instance.new("Sky")

                        for k, v6 in pairs(tbl6) do
                                sky["Skybox" .. k] = "rbxassetid://" .. v6
                        end

                        sky.Parent = Lighting
                end,
                function()
                        Lighting.ClockTime = 12
                        Lighting.GlobalShadows = false
                        Lighting.Brightness = 0.8
                        Lighting.ExposureCompensation = -0.2
                        local v6 = Lighting
                        Lighting.FogStart = 9e9
                        v6.FogEnd = 9e9

                        for _, child in ipairs(Lighting:GetChildren()) do
                                if child:IsA("PostEffect") or child:IsA("SunRaysEffect") then
                                        child.Enabled = false
                                end
                        end
                end,
                function()
                        fn15(Workspace_.DescendantAdded, function(arg)
                                if arg:IsA("Smoke") then
                                        arg:Destroy()
                                elseif arg:IsA("ParticleEmitter") then
                                        local model2 = arg:FindFirstAncestorOfClass("Model")

                                        if not (model2 and model2:FindFirstChild("Class") and model2.Class.Value == "Hero Hunter") then
                                                arg:Destroy()
                                        end
                                end
                        end)
                end,
                function()
                        if not terrain then
                                return
                        end

                        for _, child in ipairs(terrain:GetChildren()) do
                                if child:IsA("Clouds") then
                                        child.Enabled = false
                                end
                        end

                        fn15(terrain.ChildAdded, function(arg)
                                if arg:IsA("Clouds") then
                                        arg.Enabled = false
                                end
                        end)
                end,
                function()
                        local function fn16()
                                local sky = Lighting:FindFirstChildOfClass("Sky")

                                if sky then
                                        sky.SunAngularSize = 0
                                        sky.SunTextureId = ""
                                        sky.MoonAngularSize = 0
                                        sky.MoonTextureId = ""
                                end
                        end

                        fn16()
                        local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

                        if atmosphere then
                                atmosphere.Density = 0
                                atmosphere.Haze = 0
                                atmosphere.Glare = 0
                        end

                        fn15(Lighting.ChildAdded, function(arg)
                                if arg:IsA("Sky") then
                                        task.wait()
                                        fn16()
                                elseif arg:IsA("Atmosphere") then
                                        arg.Density = 0
                                        arg.Haze = 0
                                        arg.Glare = 0
                                end
                        end)
                end,
        }

        task.spawn(function()
                local tbl7 = { 1, 2, 3, 4, 5, 6 }

                while #tbl7 > 0 do
                        local n9 = math.random(#tbl7)
                        pcall(tbl6[tbl7[n9]])
                        table.remove(tbl7, n9)
                end
        end)

        pcall(function()
                local level01 = Enum.QualityLevel.Level01
                v().Rendering.QualityLevel = level01
        end)

        local flag12 = false

        local function fn16(arg)
                if typeof(arg) == "Instance" then
                        if arg:IsA("Player") then
                                return arg.Character
                        end

                        if arg:IsA("Model") then
                                return arg
                        end
                end

                return nil
        end

        local function fn17(arg)
                return arg and arg:FindFirstChild("HumanoidRootPart") or nil
        end

        local function fn18(arg)
                return arg and arg:FindFirstChildOfClass("Humanoid") or nil
        end

        local function fn19()
                local players = Players:GetPlayers()
                local v6 = table.find(players, localPlayer)

                if v6 then
                        table.remove(players, v6)
                end

                return players
        end

        local function fn20(arg, arg2)
                if not arg then
                        return false
                end

                for _, v6 in pairs(arg:GetPlayingAnimationTracks()) do
                        if v6.Animation.AnimationId:match(arg2) then
                                return true
                        end
                end

                return false
        end

        fn7 = function()
                local huge = math.huge
                local v6 = nil

                for _, player in ipairs(Players:GetPlayers()) do
                        if player ~= localPlayer then
                                if player ~= v2 then
                                        local character = player.Character

                                        if character then
                                                if character:FindFirstChild("HumanoidRootPart") then
                                                        local humanoid2 = character:FindFirstChildOfClass("Humanoid")

                                                        if humanoid2 then
                                                                if humanoid2.Health then
                                                                        local torso = character:FindFirstChild("Torso")

                                                                        if not (not torso or torso.Transparency == 1) then
                                                                                if not fn20(humanoid2, "15128849047") then
                                                                                        if not character:FindFirstChildWhichIsA("ForceField") then
                                                                                                if not (character:GetAttribute("Ulted") and (character:GetAttribute("Character") == "Batter" or character:GetAttribute("Character") == "Bald") or character:FindFirstChild("Counter")) then
                                                                                                        local position = character.HumanoidRootPart.Position

                                                                                                        if position.X >= -500 and position.X <= 800 and position.Z >= -600 and position.Z <= 700 then
                                                                                                                local health2 = humanoid2.Health

                                                                                                                if health2 > 0 and health2 < huge then
                                                                                                                        huge = health2
                                                                                                                        v6 = player
                                                                                                                end
                                                                                                        end
                                                                                                end
                                                                                        end
                                                                                end
                                                                        end
                                                                end
                                                        end
                                                end
                                        end
                                end
                        end
                end

                return v6
        end

        local function fn21(arg)
                local humanoid2 = arg:WaitForChild("Humanoid")

                arg.DescendantAdded:Connect(function(descendant)
                        if descendant.Name == "Ragdoll" or descendant.Name == "RagdollSim" then
                                if not flag12 and humanoid2.Health > 0 and not arg:FindFirstChild("ExtraHitbox") then
                                        task.spawn(function()
                                                while true do
                                                        flag12 = true
                                                        getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                                        task.wait()
                                                        if not (descendant.Parent ~= arg or humanoid2.Health <= 0) then
                                                                continue
                                                        end
                                                        break
                                                end

                                                flag12 = false
                                                getgenv().desync = nil
                                        end)
                                end
                        end
                end)

                task.spawn(function()
                        local playerGui = localPlayer:WaitForChild("PlayerGui")
                        if not playerGui then
                                return
                        end
                        local hotbar = playerGui:WaitForChild("Hotbar")
                        if not hotbar then
                                return
                        end
                        local backpack = hotbar:WaitForChild("Backpack")
                        if not backpack then
                                return
                        end
                        local hotbar2 = backpack:WaitForChild("Hotbar")
                        if not hotbar2 then
                                return
                        end
                        local n22 = hotbar2:WaitForChild("2")
                        if not n22 then
                                return
                        end
                        local base = n22:WaitForChild("Base")
                        if not base then
                                return
                        end

                        base.ChildAdded:Connect(function(child)
                                if child.Name == "Cooldown" and localPlayer.Character:GetAttribute("Ulted") then
                                        task.spawn(function()
                                                flag9 = true
                                                task.wait(0.05)
                                                flag9 = false
                                        end)
                                end
                        end)
                end)

                local tbl7 = { ["18464351556"] = true, ["18464372850"] = true, ["136370737633649"] = true }

                humanoid2.AnimationPlayed:Connect(function(arg2)
                        local animationId = arg2.Animation.AnimationId
                        if tbl7[animationId:match("%d+")] then
                                v2 = fn7()
                                return
                        end

                        local function fn22(arg3)
                                if not arg3 or not arg3:IsA("Player") then
                                        return false
                                end
                                local attribute = fn16(arg3)
                                attribute = attribute and attribute:GetAttribute("Character")
                                if type(attribute) ~= "string" then
                                        return false
                                end
                                local str = attribute:lower()
                                return str == "hunter" or str == "blade" or str:find("zombie", 1, true) ~= nil
                        end

                        local function fn23(arg3)
                                local v6 = nil

                                return (RunService.Heartbeat:Connect(function()
                                        if not arg3() then
                                                v6:Disconnect()
                                                return
                                        end
                                        local v7 = fn17(fn16(localPlayer))

                                        if v7 then
                                                v7.AssemblyLinearVelocity = Vector3.new()
                                                v7.AssemblyAngularVelocity = Vector3.new()
                                        end
                                end))
                        end

                        local connection3 = nil
                        local connection4 = nil
                        local v6 = nil
                        local v7 = nil
                        local flag13 = false

                        local function fn24()
                                if connection3 then
                                        connection3:Disconnect()
                                        connection3 = nil
                                end

                                if connection4 then
                                        connection4:Disconnect()
                                        connection4 = nil
                                end

                                if sethiddenproperty then
                                        if v6 and v6.Parent then
                                                pcall(function()
                                                        sethiddenproperty(v6, "PhysicsRepRootPart", nil)
                                                end)
                                        end

                                        if v7 and v7.Parent then
                                                pcall(function()
                                                        sethiddenproperty(v7, "PhysicsRepRootPart", nil)
                                                end)
                                        end
                                end

                                if v6 and v6.Parent then
                                        v6.CFrame = CFrame.new(v6.Position)
                                        v6.AssemblyLinearVelocity = Vector3.zero
                                        v6.AssemblyAngularVelocity = Vector3.zero

                                        pcall(function()
                                                v6.Velocity = Vector3.zero
                                        end)

                                        pcall(function()
                                                v6.RotVelocity = Vector3.zero
                                        end)

                                        local humanoid3 = v6.Parent:FindFirstChildOfClass("Humanoid")

                                        if humanoid3 then
                                                pcall(function()
                                                        humanoid3.AutoRotate = true
                                                end)
                                        end
                                end

                                v6 = nil
                                v7 = nil
                        end

                        local function fn25()
                                fn24()
                        end

                        local function fn26(arg3, arg4)
                                if flag13 then
                                        return
                                end

                                if connection3 then
                                        connection3:Disconnect()
                                        connection3 = nil
                                end

                                if v6 and v6.Parent then
                                        v6.AssemblyLinearVelocity = Vector3.zero
                                        v6.AssemblyAngularVelocity = Vector3.zero

                                        pcall(function()
                                                v6.Velocity = Vector3.zero
                                        end)

                                        pcall(function()
                                                v6.RotVelocity = Vector3.zero
                                        end)
                                end

                                if not arg3 or not arg4 then
                                        return
                                end
                                v6 = arg3
                                v7 = arg4

                                if connection4 then
                                        connection4:Disconnect()
                                        connection4 = nil
                                end

                                local humanoid3 = arg3.Parent and arg3.Parent:FindFirstChildOfClass("Humanoid")

                                if humanoid3 then
                                        connection4 = RunService.RenderStepped:Connect(function()
                                                if humanoid3 and humanoid3.Parent then
                                                        pcall(function()
                                                                humanoid3.AutoRotate = false
                                                        end)
                                                end
                                        end)
                                end

                                arg3.CFrame = CFrame.new(0, 0, 5)
                                arg3.AssemblyLinearVelocity = Vector3.zero
                                arg3.AssemblyAngularVelocity = Vector3.zero

                                if sethiddenproperty then
                                        pcall(function()
                                                sethiddenproperty(arg3, "PhysicsRepRootPart", arg3)
                                        end)

                                        pcall(function()
                                                sethiddenproperty(arg3, "PhysicsRepRootPart", arg4)
                                        end)
                                end

                                local v8 = nil

                                connection3 = RunService.Heartbeat:Connect(function()
                                        if not arg3 or not arg3.Parent or not arg4 or not arg4.Parent then
                                                v8:Disconnect()

                                                if connection3 == v8 then
                                                        connection3 = nil
                                                end

                                                if sethiddenproperty then
                                                        if arg3 and arg3.Parent then
                                                                pcall(function()
                                                                        sethiddenproperty(arg3, "PhysicsRepRootPart", nil)
                                                                end)
                                                        end

                                                        if arg4 and arg4.Parent then
                                                                pcall(function()
                                                                        sethiddenproperty(arg4, "PhysicsRepRootPart", nil)
                                                                end)
                                                        end
                                                end

                                                if arg3 and arg3.Parent then
                                                        arg3.AssemblyLinearVelocity = Vector3.zero
                                                        arg3.AssemblyAngularVelocity = Vector3.zero

                                                        pcall(function()
                                                                arg3.Velocity = Vector3.zero
                                                        end)

                                                        pcall(function()
                                                                arg3.RotVelocity = Vector3.zero
                                                        end)
                                                end

                                                return
                                        end

                                        arg3.CFrame = CFrame.new(0, 0, 5)
                                        arg3.AssemblyLinearVelocity = Vector3.zero
                                        arg3.AssemblyAngularVelocity = Vector3.zero

                                        if sethiddenproperty then
                                                pcall(function()
                                                        sethiddenproperty(arg3, "PhysicsRepRootPart", arg4)
                                                end)
                                        end
                                end)
                        end

                        if animationId:match("18896229321") then
                                task.wait(0.01)
                                if not flag9 then
                                        return
                                end
                                flag13 = false
                                getgenv().desync = nil
                                flag8 = true

                                task.spawn(function()
                                        local v8 = fn16(localPlayer)
                                        if not v8 then
                                                return
                                        end

                                        if v8:GetAttribute("Character") ~= "Purple" then
                                                return
                                        end
                                        local n9 = tick() + 3
                                        local flag14 = true
                                        local now = tick()
                                        local n10 = 70
                                        local n11 = 30

                                        local function fn27(arg3)
                                                return arg3:match("%d+")
                                        end

                                        local function fn28()
                                                for _, v9 in ipairs(localPlayer.Character.Humanoid.Animator:GetPlayingAnimationTracks()) do
                                                        if fn27(v9.Animation.AnimationId) == "18896229321" then
                                                                return v9
                                                        end
                                                end

                                                return nil
                                        end

                                        local v9 = fn28()

                                        while not v9 do
                                                task.wait()
                                                v9 = fn28()
                                        end

                                        task.spawn(function()
                                                while true do
                                                        task.wait()
                                                        v9 = fn28()
                                                        local flag15 = not v9 or v9.TimePosition >= n10 / n11

                                                        if not flag15 then
                                                                local n12 = now + 2.2
                                                                flag15 = tick() >= n12
                                                        end

                                                        if not flag15 then
                                                                continue
                                                        end
                                                        break
                                                end

                                                flag13 = true
                                                if not fn16(localPlayer) then
                                                        return
                                                end

                                                pcall(function()
                                                        localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(150, 441, 32)
                                                end)

                                                pcall(function()
                                                        localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(150, -10000, 32)
                                                end)

                                                task.wait(1.5)
                                                flag8 = false
                                        end)

                                        fn23(function()
                                                return flag14
                                        end)

                                        local tbl8 = {}
                                        local v10 = nil
                                        local now2 = tick()
                                        local v11 = fn16(localPlayer)

                                        if v11 and fn17(v11) then
                                        end

                                        local function fn29(arg3)
                                                if not arg3 then
                                                        return nil
                                                end

                                                if arg3:IsA("Player") then
                                                        return fn16(arg3)
                                                end
                                                return nil
                                        end

                                        local function fn30(arg3)
                                                return fn18(fn29(arg3))
                                        end

                                        local function fn31(arg3)
                                                return fn17(fn29(arg3))
                                        end

                                        local function fn32(arg3)
                                                if not arg3 then
                                                        return false
                                                end

                                                if arg3:FindFirstChild("ForceField") then
                                                        return true
                                                end

                                                if arg3:FindFirstChild("AbsoluteImmortal") then
                                                        return true
                                                end

                                                if arg3:FindFirstChild("BeingGrabbed") then
                                                        return true
                                                end

                                                if arg3:FindFirstChild("HunterCounter") then
                                                        return true
                                                end

                                                if arg3:FindFirstChild("AtomicCounter") then
                                                        return true
                                                end

                                                if arg3:FindFirstChild("forcefield") then
                                                        return true
                                                end
                                                return false
                                        end

                                        local function fn33(arg3)
                                                local v12 = fn29(arg3)
                                                local v13 = v12 and fn18(v12)
                                                local v14 = v12 and fn17(v12)
                                                if not v12 or not v13 or not v14 then
                                                        return true
                                                end

                                                if v13.Health <= 0 then
                                                        return true
                                                end

                                                if arg3:IsA("Player") then
                                                        if fn32(v12) then
                                                                return true
                                                        end

                                                        if v12:FindFirstChild("Counter") then
                                                                return true
                                                        end

                                                        if fn20(v13, "15128849047") then
                                                                return true
                                                        end

                                                        if v12:GetAttribute("Ulted") and v12:GetAttribute("Character") == "Batter" then
                                                                return true
                                                        end
                                                end

                                                local position = v12.HumanoidRootPart.Position
                                                if not (position.X >= -500 and position.X <= 800 and position.Z >= -600 and position.Z <= 700) then
                                                        return true
                                                end
                                                return false
                                        end

                                        local function fn34(arg3)
                                                local v12 = fn30(arg3)
                                                local v13

                                                if v12 then
                                                        v13 = fn20(v12, "18896222853") or fn20(v12, "137434257516014")
                                                else
                                                        v13 = v12
                                                end

                                                return v13
                                        end

                                        local function fn35(arg3)
                                                if not arg3 or not arg3:IsA("Player") then
                                                        return false
                                                end
                                                local v12 = fn16(arg3)
                                                local v13 = v12 and fn18(v12)
                                                if not v12 or not v13 then
                                                        return false
                                                end

                                                if v13.Health <= 0 then
                                                        return false
                                                end

                                                if fn20(v13, "15128849047") then
                                                        return false
                                                end
                                                return fn32(v12)
                                        end

                                        local function fn36()
                                                local weakestDummy = workspace.Live:FindFirstChild("Weakest Dummy")
                                                if not weakestDummy then
                                                        return nil
                                                end
                                                local v12 = fn18(weakestDummy)
                                                if not v12 or v12.Health <= 0 then
                                                        return nil
                                                end
                                                return weakestDummy
                                        end

                                        local function fn37(arg3)
                                                local tbl9 = {}
                                                local tbl10 = {}

                                                for _, v12 in pairs(fn19()) do
                                                        if not (v12 == arg3 or tbl8[v12]) then
                                                                local v13 = fn31(v12)

                                                                if not fn33(v12) and not fn34(v12) and v13 then
                                                                        if fn22(v12) then
                                                                                table.insert(tbl9, v12)
                                                                        else
                                                                                table.insert(tbl10, v12)
                                                                        end
                                                                end
                                                        end
                                                end

                                                if #tbl9 > 0 then
                                                        return tbl9[math.random(1, #tbl9)]
                                                end

                                                if #tbl10 > 0 then
                                                        return tbl10[math.random(1, #tbl10)]
                                                end
                                                local v12 = fn36()
                                                if v12 and v12 ~= arg3 and not tbl8[v12] then
                                                        return v12
                                                end
                                                return nil
                                        end

                                        local function fn38()
                                                local v12 = fn16(localPlayer)
                                                local v13 = v12 and fn18(v12)

                                                if v13 then
                                                        pcall(function()
                                                                v13.AutoRotate = true
                                                        end)
                                                end
                                        end

                                        local function fn39()
                                                for _, v12 in pairs(fn19()) do
                                                        if tbl8[v12] then
                                                                continue
                                                        end

                                                        if fn35(v12) then
                                                                return true
                                                        end
                                                end

                                                return false
                                        end

                                        local flag15 = false

                                        local function fn40()
                                                if flag15 then
                                                        return
                                                end
                                                flag15 = true
                                                fn24()
                                                fn38()

                                                if _ffWatchConn then
                                                        pcall(function()
                                                                _ffWatchConn:Disconnect()
                                                        end)
                                                end

                                                if _dummyRespawnConn then
                                                        pcall(function()
                                                                _dummyRespawnConn:Disconnect()
                                                        end)
                                                end

                                                if _currentTargetAnimConn then
                                                        pcall(function()
                                                                _currentTargetAnimConn:Disconnect()
                                                        end)

                                                        _currentTargetAnimConn = nil
                                                end

                                                flag14 = false
                                                fn25()
                                        end

                                        local connection5 = nil
                                        local fn41 = nil

                                        fn41 = function(arg3)
                                                if connection5 then
                                                        pcall(function()
                                                                connection5:Disconnect()
                                                        end)

                                                        connection5 = nil
                                                end

                                                fn24()
                                                v10 = arg3
                                                now2 = tick()

                                                if arg3 then
                                                        local v12 = fn16(localPlayer)
                                                        v12 = v12 and fn17(v12)
                                                        local v13 = fn31(arg3)

                                                        if v12 and v13 then
                                                                fn26(v12, v13)
                                                                local v14 = fn30(arg3)

                                                                if v14 then
                                                                        local animator = v14:FindFirstChildOfClass("Animator")

                                                                        connection5 = (animator and animator.AnimationPlayed or v14.AnimationPlayed):Connect(function(arg4)
                                                                                local animationId2 = arg4.Animation.AnimationId

                                                                                if animationId2:match("18896222853") or animationId2:match("137434257516014") then
                                                                                        if not flag14 then
                                                                                                return
                                                                                        end
                                                                                        local v15 = v10
                                                                                        if not v15 then
                                                                                                return
                                                                                        end
                                                                                        tbl8[v15] = true
                                                                                        fn24()
                                                                                        local v16 = fn37(v15)

                                                                                        if v16 then
                                                                                                fn41(v16)

                                                                                                if fn37(v16) == nil and not fn39() then
                                                                                                        task.wait(0.1)
                                                                                                        tbl8[v16] = true
                                                                                                        _everybodyDone = true
                                                                                                        fn40()
                                                                                                end
                                                                                        elseif fn39() then
                                                                                                fn24()
                                                                                                v10 = nil
                                                                                        else
                                                                                                _everybodyDone = true
                                                                                                fn40()
                                                                                        end
                                                                                end
                                                                        end)
                                                                end
                                                        end
                                                end
                                        end

                                        workspace.Live.ChildAdded:Connect(function(child)
                                                if child.Name == "Weakest Dummy" then
                                                        tbl8[child] = nil
                                                end
                                        end)

                                        RunService.RenderStepped:Connect(function()
                                                for _, v12 in pairs(fn19()) do
                                                        if tbl8[v12] then
                                                                local v13 = fn16(v12)
                                                                local v14 = v13 and fn18(v13)

                                                                if v13 and v14 and v14.Health > 0 and not fn32(v13) then
                                                                        tbl8[v12] = nil

                                                                        if not v10 then
                                                                                fn41(v12)
                                                                        end
                                                                end
                                                        end
                                                end
                                        end)

                                        local v12 = fn37(nil)

                                        if v12 then
                                                fn41(v12)

                                                if fn37(v12) == nil then
                                                        task.wait(0.1)
                                                        tbl8[v12] = true
                                                        fn40()
                                                        return
                                                end
                                        end

                                        while true do
                                                if arg2.IsPlaying and tick() < n9 then
                                                        if flag13 then
                                                                fn40()
                                                                break
                                                        else
                                                                RunService.Heartbeat:Wait()
                                                                local now3 = tick()
                                                                local flag16

                                                                if not v10 then
                                                                        flag16 = true
                                                                elseif fn33(v10) then
                                                                        if not fn35(v10) then
                                                                                tbl8[v10] = true
                                                                        end

                                                                        flag16 = true
                                                                else
                                                                        flag16 = false

                                                                        if now3 - now2 >= 0.8 then
                                                                                tbl8[v10] = true
                                                                                flag16 = true
                                                                        end
                                                                end

                                                                if flag16 then
                                                                        local v13 = fn37(v10)

                                                                        if not v13 then
                                                                                if fn39() then
                                                                                        fn24()
                                                                                        v10 = nil
                                                                                        continue
                                                                                else
                                                                                        fn40()
                                                                                        break
                                                                                end
                                                                        else
                                                                                fn41(v13)

                                                                                if fn37(v13) == nil and not fn39() then
                                                                                        task.wait(0.1)
                                                                                        tbl8[v13] = true
                                                                                        fn40()
                                                                                        break
                                                                                else
                                                                                        continue
                                                                                end
                                                                        end
                                                                else
                                                                        continue
                                                                end
                                                        end
                                                end

                                                break
                                        end

                                        fn40()
                                end)
                        end
                end)
        end

        task.spawn(function()
                local statsFolder = localPlayer:WaitForChild("leaderstats")
                local totalKills = statsFolder:WaitForChild("Total Kills")
                local attribute = localPlayer:GetAttribute("LastEmoteSpin")
                local value = totalKills.Value
                n5 = totalKills.Value - savedCarriedKills

                while true do
                        task.wait(0.25)
                        n6 = totalKills.Value
                        n3 = n6 - n5
                        n7 = n6 - value
                        local attribute2 = localPlayer:GetAttribute("LastEmoteSpin")

                        if attribute2 ~= attribute then
                                savedEmotes += 1
                                attribute = attribute2
                        end

                        n4 = math.floor(n3 / math.max(os.time() - savedSessionStart, 1) / 3600)
                        getgenv().FarmStats = {
                                Kills = n3,
                                KillsPerHour = n4,
                                Emotes = savedEmotes,
                                TotalKills = n6,
                        }
                end
        end)

        task.spawn(function()
                while true do
                        if flag3 then
                                local genv = getgenv()
                                genv.TimeFarmed = genv.TimeFarmed + 1
                        end

                        getgenv().FarmTime = getgenv().TimeFarmed
                        task.wait(1)
                end
        end)

        localPlayer.CharacterAdded:Connect(function(character)
                task.wait(0.5)
                fn21(character)

                character:GetAttributeChangedSignal("Ulted"):Connect(function()
                        if localPlayer.Character:GetAttribute("Ulted") then
                                n8 += 1
                                print("[Skidbidi] Ulted detected, time ulted: " .. tostring(n8))
                        end
                end)
        end)

        if localPlayer.Character then
                fn21(localPlayer.Character)

                localPlayer.Character:GetAttributeChangedSignal("Ulted"):Connect(function()
                        if localPlayer.Character:GetAttribute("Ulted") then
                                n8 += 1
                                print("[Skidbidi] Ulted detected, time ulted: " .. tostring(n8))
                        end
                end)
        end
end

do
        local tbl4 = {
                {
                        QueryV2 = true,
                        Page = 1,
                        Filters = {
                                Countries = { [settings.country] = true },
                                Tags = {},
                                HideFull = true,
                                HideTagged = false,
                                FriendsOnly = false,
                                HidePassword = false,
                        },
                        limit = 60,
                        Category = "Server List",
                        Region = settings.country,
                        Sort = { Keys = { { By = "kills", Dir = "low" } } },
                        Search = "",
                        notFull = false,
                },
        }

        local function fn8()
                local teleportScript = string.format([[getgenv().TimeFarmed=%d
getgenv().SavedCarriedKills=%d
getgenv().SavedEmotes=%d
getgenv().SavedSessionStart=%d
getgenv().KillsHop=%d
getgenv().SetCountry=%q
getgenv().NoRender=%s
getgenv().AutoExecute=%s
getgenv().ScriptExecuted=false
]], getgenv().TimeFarmed, n3, savedEmotes, savedSessionStart, killsHop, settings.country, tostring(noRender), tostring(autoExecute))

                if autoExecute and AUTOEXECUTE_URL ~= "" and not AUTOEXECUTE_URL:find("YOUR_SHORTENED_LOADER_URL_HERE", 1, true) then
                        teleportScript = teleportScript .. string.format("\ntask.wait(5)\nloadstring(game:HttpGet(%q))()\n", AUTOEXECUTE_URL)
                end

                if type(queue_on_teleport) == "function" then
                        pcall(queue_on_teleport, teleportScript)
                elseif type(queueonteleport) == "function" then
                        pcall(queueonteleport, teleportScript)
                end
        end

        local function fn9(arg)
                local tbl5 = {}

                for _, server in ipairs(arg.servers) do
                        local players = server.players

                        if players and players >= 10 and players <= 13 and server.id ~= game.JobId then
                                table.insert(tbl5, server)
                        end
                end

                if #tbl5 == 0 then
                        return nil
                end
                return tbl5[math.random(1, #tbl5)]
        end

        local flag9 = false
        local flag10 = false
        local flag11 = false
        local staffHopInfo = nil  -- description of the staff member that triggered force-hop

        doHopServer = function()
                local flag12 = not flag11 and not flag10

                if flag12 then
                        flag12 = not (doServerHop and flag3)
                end

                if flag12 then
                        return
                end

                if flag9 then
                        return
                end
                flag9 = true

                while true do
                        task.wait()
                        if not (not flag6 and not flag8) then
                                continue
                        end
                        break
                end

                fn8()
                local response = game:GetService("ReplicatedStorage"):WaitForChild("Ranked"):WaitForChild("GetServerBrowserData"):InvokeServer(unpack(tbl4))
                task.wait(2)
                flag = false

                if getgenv().PBF_WS then
                        pcall(function()
                                getgenv().PBF_WS:Close()
                        end)

                        getgenv().PBF_WS = nil
                end

                if flag11 then
                        -- Staff detected: send webhook, then keep trying to TELEPORT to another server.
                        -- NO KICK — just keep retrying teleport forever until it works.
                        pcall(notifyStaffHop, staffHopInfo)

                        -- Keep trying to teleport until we leave the server
                        task.spawn(function()
                                while true do
                                        local v3OK, v3 = pcall(fn9, response)
                                        if v3OK and v3 then
                                                if stafforcehop then
                                                        pcall(function()
                                                                TeleportService:TeleportToPlaceInstance(game.PlaceId, v3.id, localPlayer)
                                                        end)
                                                else
                                                        pcall(function()
                                                                game:GetService("ReplicatedStorage"):WaitForChild("Ranked"):WaitForChild("CustomServerHandler"):InvokeServer({
                                                                        Action = "JoinServer",
                                                                        JobId = v3.id,
                                                                        ServerCode = v3.serverCode or "",
                                                                        JoinCode = v3.joinCode or "",
                                                                        Password = nil,
                                                                })
                                                        end)
                                                end
                                        end
                                        -- Wait 3 seconds between attempts (also gives teleport time to work)
                                        task.wait(3)
                                end
                        end)
                        return  -- Don't run the infinite hop loop below — staff case is handled
                end

                task.spawn(function()
                        while true do
                                print("[le ~ hoping le servers] Hopping ...")

                                if not flag11 then
                                        response = game:GetService("ReplicatedStorage"):WaitForChild("Ranked"):WaitForChild("GetServerBrowserData"):InvokeServer(unpack(tbl4))
                                end

                                local v3 = fn9(response)

                                if v3 then
                                        if stafforcehop then
                                                pcall(function()
                                                        TeleportService:TeleportToPlaceInstance(game.PlaceId, v3.id, localPlayer)
                                                end)
                                        else
                                                pcall(function()
                                                        game:GetService("ReplicatedStorage"):WaitForChild("Ranked"):WaitForChild("CustomServerHandler"):InvokeServer({
                                                                Action = "JoinServer",
                                                                JobId = v3.id,
                                                                ServerCode = v3.serverCode or "",
                                                                JoinCode = v3.joinCode or "",
                                                                Password = nil,
                                                        })
                                                end)
                                        end
                                end

                                task.wait(3)
                        end
                end)
        end

        local tbl5 = {
                422755031,
                198131804,
                681405668,
                3414432341,
                339633571,
                430966809,
                2039323684,
                117723419,
                1015595932,
                263944298,
                112905203,
                2284964418,
                1266437961,
                3120648134,
                1148139861,
                1633233654,
                3350014406,
                971193650,
                661273560,
                66105529,
                77342385,
                167343092,
                2055306963,
                141984224,
                438917845,
                1391134999,
                1796550069,
                255671730,
                3162123826,
                1059541187,
                1259898795,
                31070091,
                1041867508,
                994994173,
                1446694201,
                77525605,
                1001242712,
                2533866869,
                4983064295,
        }

        local function fn10(arg)
                if arg == localPlayer then
                        return
                end

                local ok, result = pcall(function()
                        return arg:IsInGroup(12013007)
                end)

                if ok and result then
                        local ok2, result2 = pcall(function()
                                return arg:GetRoleInGroup(12013007)
                        end)

                        local v3 = ok2 and result2
                        local flag12 = false

                        if v3 then
                                local str = result2:lower()
                                flag12 = str:find("moderator") or str:find("developer") or str:find("contributor") or str:find("tester") or str:find("owner") or str:find("anomaly player")
                        end

                        if flag12 then
                                fn4(false)
                                staffHopInfo = arg.Name .. " (UserId " .. arg.UserId .. ", group role: " .. tostring(result2) .. ")"
                                flag11 = true
                                doHopServer()
                                return
                        end
                end

                for _, v3 in ipairs(tbl5) do
                        if arg.UserId == v3 then
                                fn4(false)
                                staffHopInfo = arg.Name .. " (UserId " .. arg.UserId .. " in hardcoded staff list)"
                                flag11 = true
                                doHopServer()
                                return
                        end
                end

                local tbl6 = {}

                for _, v3 in ipairs(tbl5) do
                        local ok2, result2 = pcall(function()
                                return arg:IsFriendsWith(v3)
                        end)

                        if ok2 and result2 then
                                local ok3, result3 = pcall(function()
                                        return Players:GetNameFromUserIdAsync(v3)
                                end)

                                if ok3 then
                                        local displayName = result3

                                        pcall(function()
                                                local userInfosByUserIdsAsync = game:GetService("UserService"):GetUserInfosByUserIdsAsync({ v3 })

                                                if userInfosByUserIdsAsync and userInfosByUserIdsAsync[1] then
                                                        displayName = userInfosByUserIdsAsync[1].DisplayName
                                                end
                                        end)

                                        tbl6[#tbl6 + 1] = displayName .. "(@" .. result3 .. ")"
                                end
                        end
                end

                if #tbl6 > 0 then
                        fn4(false)
                        staffHopInfo = arg.Name .. " (UserId " .. arg.UserId .. ", friend of staff: " .. table.concat(tbl6, ", ") .. ")"
                        flag11 = true
                        doHopServer()
                        return
                end

                if higherKillsDifference <= 0 then
                        return
                end

                local function getLocalTotalKills()
                        local localStats = localPlayer:FindFirstChild("leaderstats")
                        local localStat = localStats and localStats:FindFirstChild("Total Kills")
                        return localStat and tonumber(localStat.Value) or nil
                end

                local function watchTotalKills(totalKills)
                        local function checkDifference()
                                if arg.Parent ~= Players or not totalKills.Parent then
                                        return
                                end

                                local localKills = getLocalTotalKills()
                                local otherKills = tonumber(totalKills.Value)
                                if localKills and otherKills and otherKills >= localKills + higherKillsDifference then
                                        doHopServer()
                                end
                        end

                        checkDifference()
                        totalKills:GetPropertyChangedSignal("Value"):Connect(checkDifference)
                end

                local function watchLeaderstats(leaderstats)
                        local totalKills = leaderstats:FindFirstChild("Total Kills")
                        if totalKills then
                                watchTotalKills(totalKills)
                                return
                        end

                        local statConnection
                        statConnection = leaderstats.ChildAdded:Connect(function(child)
                                if child.Name == "Total Kills" then
                                        statConnection:Disconnect()
                                        watchTotalKills(child)
                                end
                        end)
                end

                local leaderstats = arg:FindFirstChild("leaderstats")
                if leaderstats then
                        watchLeaderstats(leaderstats)
                else
                        local statsConnection
                        statsConnection = arg.ChildAdded:Connect(function(child)
                                if child.Name == "leaderstats" then
                                        statsConnection:Disconnect()
                                        watchLeaderstats(child)
                                end
                        end)
                end
        end

        Players.PlayerAdded:Connect(function(player)
                task.spawn(pcall, fn10, player)
        end)

        task.spawn(function()
                local localStats = localPlayer:WaitForChild("leaderstats", 30)
                local localStat = localStats and localStats:WaitForChild("Total Kills", 30)
                if not localStat then
                        return
                end

                local function recheckPlayers()
                        if higherKillsDifference <= 0 then
                                return
                        end
                        for _, otherPlayer in ipairs(Players:GetPlayers()) do
                                if otherPlayer ~= localPlayer then
                                        local otherStats = otherPlayer:FindFirstChild("leaderstats")
                                        local otherStat = otherStats and otherStats:FindFirstChild("Total Kills")
                                        if otherStat and tonumber(otherStat.Value) >= (tonumber(localStat.Value) or 0) + higherKillsDifference then
                                                doHopServer()
                                                return
                                        end
                                end
                        end
                end

                localStat:GetPropertyChangedSignal("Value"):Connect(recheckPlayers)
                recheckPlayers()
        end)

        for _, player in pairs(Players:GetPlayers()) do
                if player ~= localPlayer then
                        task.spawn(pcall, fn10, player)
                end
        end

        if killsHop > 0 then
                task.spawn(function()
                        while not flag9 do
                                if (tonumber(n7) or 0) >= killsHop then
                                        doHopServer()
                                        return
                                end
                                task.wait(0.25)
                        end
                end)
        end

        local str = "undefined"

        pcall(function()
                if type(gethwid) == "function" then
                        str = gethwid() or "none"
                elseif type(getfingerprintid) == "function" then
                        str = getfingerprintid() or "none"
                elseif type(getdeviceid) == "function" then
                        str = getdeviceid() or "none"
                end
        end)

        local name = localPlayer.Name
        local str2 = "wss://pbf-websocket.baovq-tiger.workers.dev/?" .. "serverid=" .. game.JobId .. "&service=publicfarm" .. "&ispremium=" .. tostring(flag2) .. "&username=" .. name .. "&hwid=" .. str

        if getgenv().PBF_WS then
                pcall(function()
                        getgenv().PBF_WS:Close()
                end)

                getgenv().PBF_WS = nil
        end

        local n9 = 10
        local n10 = 2
        local flag12 = false

        local function fn11(arg)
                local ok, result = pcall(function()
                        return game:GetService("HttpService"):JSONDecode(arg)
                end)

                if not ok or not result then
                        return
                end

                if result.command == "server_hop" then
                        flag = false

                        if getgenv().PBF_WS then
                                pcall(function()
                                        getgenv().PBF_WS:Close()
                                end)

                                getgenv().PBF_WS = nil
                        end

                        print("[Skidbidi] Oh noe someone told us to hop server: " .. name)
                        flag10 = true
                        doHopServer()
                end

                if result.command == "kill_dup_session" then
                        flag = false
                        flag12 = true

                        if getgenv().PBF_WS then
                                pcall(function()
                                        getgenv().PBF_WS:Close()
                                end)

                                getgenv().PBF_WS = nil
                        end

                        game.Players.LocalPlayer:Kick("[Skidbidi] Hey!! too many sessions stop")
                        task.wait(2)
                        game:Shutdown()
                end

                if result.command == "kill_session" then
                        flag = false
                        flag12 = true

                        if getgenv().PBF_WS then
                                pcall(function()
                                        getgenv().PBF_WS:Close()
                                end)

                                getgenv().PBF_WS = nil
                        end

                        game.Players.LocalPlayer:Kick("[Skidbidi] Netanyahu kicked you")
                        task.wait(2)
                        game:Shutdown()
                end
        end

        local function fn12()
                local ok, result = pcall(function()
                        getgenv().PBF_WS = WebSocket.connect(str2)
                end)

                if not ok or not getgenv().PBF_WS then
                        return false, tostring(result)
                end
                flag = true
                print("[Skidbidi] Server connected!!11!")
                getgenv().PBF_WS.OnMessage:Connect(fn11)

                getgenv().PBF_WS.OnClose:Connect(function()
                        flag = false
                        print("[Skidbidi] server closed :sad: ")
                end)

                return true
        end

        task.spawn(function()
                local n11 = 0
                local n12 = 2

                while not flag12 do
                        n11 += 1
                        print("[Skidbidi] Le ~ Connecting... (attempt " .. n11 .. ")")
                        local flag13, flag14

                        if fn12() then
                                while flag do
                                        task.wait(1)
                                end

                                if not flag12 then
                                        print("[Skidbidi] Oh noes! u got disconnected recoonicting " .. n10 .. "s...")
                                        task.wait(2)
                                        n12 = 2
                                        flag13 = n11 >= n9
                                        flag14 = flag13 and not flag

                                        if flag14 then
                                                warn("[Skidbidi] Yeouch! i tried my bets... to retry but i stop... :sad:")
                                                break
                                        else
                                                continue
                                        end
                                end
                        else
                                warn("Skidbidi] Connect failed (attempt " .. n11 .. "), retrying in " .. n12 .. "s...")
                                task.wait(n12)
                                n12 = math.min(n12 * 2, 30)
                                flag13 = n11 >= n9
                                flag14 = flag13 and not flag

                                if flag14 then
                                        warn("[Skidbidi] i tried so many tiems.... i stop now")
                                        break
                                else
                                        continue
                                end
                        end

                        break
                end
        end)

end

deathCounterConns = {}
deathCounterDebounce = {}
hookedChars = {}

do
        local flag9 = false

        local function fn8()
                return 0
        end

        local function fn9(arg)
                return arg:IsA("Accessory") and arg.Name == "Counter"
        end

        local flag10 = false
        local connection = nil

        local function fn10(cFrame2)
                local character = localPlayer.Character
                local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                if not (character and humanoidRootPart) then
                        return
                end

                task.spawn(function()
                        RunService.RenderStepped:Once(function()
                                humanoidRootPart.Velocity = Vector3.new()
                                RunService.Heartbeat:Wait()
                                humanoidRootPart.Velocity = Vector3.new()
                        end)

                        RunService.Heartbeat:Once(function()
                                humanoidRootPart.CFrame = cFrame2
                        end)
                end)
        end

        local function fn11()
                local character = localPlayer.Character
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                if character and humanoid and workspace.CurrentCamera then
                        local cFrame2 = workspace.CurrentCamera.CFrame
                        workspace.CurrentCamera:Destroy()
                        local camera = Instance.new("Camera", workspace)
                        currentCamera = camera
                        camera.CameraType = Enum.CameraType.Custom
                        camera.CameraSubject = humanoid
                        camera.CFrame = cFrame2
                        localPlayer.CameraMode = Enum.CameraMode.Classic
                        local head = character:FindFirstChild("Head")

                        if head then
                                head.Anchored = false
                        end
                end
        end

        local function fn12(arg)
                local ok, result = pcall(function()
                        return arg.DisplayName
                end)

                if not ok or not result or result == "" then
                        return arg.Name
                end

                for _, player in pairs(Players:GetPlayers()) do
                        if player ~= arg and player.DisplayName == result then
                                return arg.Name
                        end
                end

                return result
        end

        local function fn13(arg)
                if connection then
                        connection:Disconnect()
                        connection = nil
                end

                if not arg then
                        return
                end

                connection = arg.AnimationPlayed:Connect(function(arg2)
                        if not arg2.Animation.AnimationId:match("11343250001") then
                                return
                        end
                        flag9 = true

                        task.spawn(function()
                                task.wait(0.2)
                                local v3 = fn8()
                                local flag11 = v3 <= 0

                                if v3 <= 0 then
                                        pcall(function()
                                                arg2:Stop()
                                        end)
                                end

                                task.spawn(fn11)
                                local character = localPlayer.Character
                                character:WaitForChild("AbsoluteImmortal", 1)
                                local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                                local cFrame2 = humanoidRootPart.CFrame
                                local v4 = nil

                                for _, player in pairs(Players:GetPlayers()) do
                                        if player ~= localPlayer then
                                                local character2 = player.Character
                                                local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
                                                local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")

                                                if character2 and humanoidRootPart2 and humanoid then
                                                        for _, v5 in pairs(humanoid:GetPlayingAnimationTracks()) do
                                                                if v5.Animation.AnimationId:match("11343318134") and (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude <= 15 then
                                                                        v4 = player
                                                                end
                                                        end
                                                end
                                        end
                                end

                                local character2

                                if v4 then
                                        character2 = v4.Character
                                        character2 = character2 and character2:FindFirstChildOfClass("Humanoid")
                                        fn12(v4)
                                else
                                        local model = Instance.new("Model")
                                        local humanoid = Instance.new("Humanoid", model)
                                        humanoid.Health = 100
                                        character2 = humanoid

                                        task.delay(v3 + 2, function()
                                                humanoid.Health = 0
                                        end)
                                end

                                if v3 > 0 then
                                        task.wait(v3)
                                        character = localPlayer.Character
                                        local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
                                        if not (character and humanoidRootPart2) then
                                                return
                                        end
                                end

                                local cameraSubject = workspace.CurrentCamera and workspace.CurrentCamera.CameraSubject

                                if workspace.CurrentCamera then
                                        workspace.CurrentCamera.CameraSubject = nil
                                end

                                local humanoid = character:FindFirstChildOfClass("Humanoid")
                                local n9 = CFrame.new(0, -10000, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
                                local now = tick()

                                while true do
                                        fn10(n9)

                                        if v3 > 0 and not flag11 then
                                                pcall(function()
                                                        arg2:Stop()
                                                end)

                                                flag11 = true
                                        end

                                        RunService.RenderStepped:Wait()
                                        if not (character2 and character2.Health <= 0 or humanoid and humanoid.Health <= 0 or tick() >= now + 10) then
                                                continue
                                        end
                                        break
                                end

                                if workspace.CurrentCamera then
                                        workspace.CurrentCamera.CameraSubject = cameraSubject
                                end

                                fn10(cFrame2)
                                task.wait(1)
                                local character3 = localPlayer.Character

                                if character3 then
                                        local freeze = character3:FindFirstChild("Freeze")
                                        local noRotate = character3:FindFirstChild("NoRotate")

                                        if freeze then
                                                freeze:Destroy()
                                        end

                                        if noRotate then
                                                noRotate:Destroy()
                                        end
                                end

                                task.spawn(fn11)
                                flag9 = false
                        end)
                end)
        end

        local function fn14(arg)
                if not arg then
                        return
                end
                local humanoid = arg:FindFirstChildOfClass("Humanoid")

                if humanoid then
                        fn13(humanoid)
                else
                        task.spawn(function()
                                local humanoid2 = arg:WaitForChild("Humanoid", 5)

                                if humanoid2 then
                                        fn13(humanoid2)
                                end
                        end)
                end
        end

        fn14(localPlayer.Character)

        localPlayer.CharacterAdded:Connect(function(character)
                task.wait(0.1)
                fn14(character)
        end)

        local function fn15(arg, arg2)
                if not arg or not arg2 or arg2 == localPlayer then
                        return
                end

                if hookedChars[arg] then
                        return
                end
                hookedChars[arg] = true

                for _, child in pairs(arg:GetChildren()) do
                        if fn9(child) then
                                local flag11 = false

                                if flag10 then
                                        flag11 = not deathCounterDebounce[arg2]
                                end

                                if flag11 then
                                        deathCounterDebounce[arg2] = true
                                end
                        end
                end

                local connection2 = arg.ChildAdded:Connect(function(child)
                        if not flag10 then
                                return
                        end

                        if not fn9(child) then
                                return
                        end

                        if deathCounterDebounce[arg2] then
                                return
                        end
                        deathCounterDebounce[arg2] = true
                end)

                table.insert(deathCounterConns, connection2)
        end

        local function fn16(arg)
                if arg == localPlayer then
                        return
                end

                if arg.Character then
                        task.spawn(fn15, arg.Character, arg)
                end

                local connection2 = arg.CharacterAdded:Connect(function(character)
                        if not flag10 then
                                return
                        end
                        task.wait(0.1)
                        fn15(character, arg)
                end)

                table.insert(deathCounterConns, connection2)
        end

        for _, v3 in pairs(deathCounterConns) do
                pcall(v3.Disconnect, v3)
        end

        for _, player in pairs(Players:GetPlayers()) do
                fn16(player)
        end

        table.insert(deathCounterConns, Players.PlayerAdded:Connect(function(player)
                if flag10 then
                        fn16(player)
                end
        end))

        local tbl4 = {}
        local tbl5 = {}

        localPlayer.CharacterAdded:Connect(function()
                getgenv().desync = nil
        end)

        isCountering = function(arg)
                if not arg then
                        return false
                end
                local model = arg:FindFirstAncestorWhichIsA("Model")
                if model and model:FindFirstChild("Counter") then
                        return true
                end

                for _, v3 in pairs(arg:GetPlayingAnimationTracks()) do
                        local animationId = v3.Animation.AnimationId
                        if animationId:match("13726226905") or animationId:match("13726235415") then
                                return true
                        end
                end

                return false
        end

        local function fn17(arg, arg2)
                if not arg2 then
                        return
                end

                if tbl4[arg] then
                        pcall(function()
                                tbl4[arg]:Disconnect()
                        end)

                        tbl4[arg] = nil
                end

                while true do
                        task.wait()
                        if not (not arg2.Parent or arg2:FindFirstChild("HumanoidRootPart") and arg2:FindFirstChildOfClass("Humanoid")) then
                                continue
                        end
                        break
                end

                if not arg2.Parent then
                        return
                end
                local humanoidRootPart = arg2:FindFirstChild("HumanoidRootPart")
                local humanoid = arg2:FindFirstChildOfClass("Humanoid")
                if not (humanoidRootPart and humanoid) then
                        return
                end

                local function fn18(arg3, arg4)
                        local match = tostring(arg4):match("%d+")

                        for _, v3 in pairs(arg3:GetPlayingAnimationTracks()) do
                                if v3.Animation.AnimationId:match(match) then
                                        return v3
                                end
                        end

                        return nil
                end

                tbl4[arg] = humanoid.AnimationPlayed:Connect(function(arg3)
                        local animationId = arg3.Animation.AnimationId
                        local character = localPlayer.Character
                        local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
                        if not (character and humanoidRootPart2) then
                                return
                        end

                        task.spawn(function()
                                if arg3.WeightTarget == 0 or arg3.Speed == 0 then
                                        return
                                end
                                local cframe = CFrame.new(9e9, 9e9, 9e9)
                                local v3 = character
                                local humanoid2

                                if character then
                                        humanoid2 = character:FindFirstChildOfClass("Humanoid")
                                else
                                        humanoid2 = v3
                                end

                                local function fn19(arg4)
                                        pcall(function()
                                                repeat
                                                        local desync = { CFrame = cframe }
                                                        getgenv().desync = desync
                                                        task.wait()
                                                        local character2 = localPlayer.Character
                                                        local humanoidRootPart3 = character2 and character2:FindFirstChild("HumanoidRootPart")
                                                        local humanoid3 = character2 and character2:FindFirstChildOfClass("Humanoid")
                                                        if not (character2 and humanoidRootPart3 and humanoid3) then
                                                                return
                                                        end
                                                        humanoidRootPart2 = humanoidRootPart3
                                                        humanoid2 = humanoid3
                                                until arg4()
                                        end)

                                        getgenv().desync = nil

                                        if sethiddenproperty then
                                                local humanoidRootPart3 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                                                if humanoidRootPart3 then
                                                        pcall(function()
                                                                sethiddenproperty(humanoidRootPart3, "PhysicsRepRootPart", nil)
                                                        end)
                                                end
                                        end
                                end

                                local function fn20(arg4)
                                        if not arg4 then
                                                return false
                                        end
                                        local model = arg4:FindFirstAncestorWhichIsA("Model")
                                        return model and model:FindFirstChild("Counter") and true or false
                                end

                                local function fn21(size)
                                        local part = Instance.new("Part", workspace)
                                        part.Anchored = true
                                        part.Size = size
                                        part.CanCollide = false
                                        part.Transparency = 1
                                        local flag11 = false

                                        local connection2 = part.Touched:Connect(function(hit)
                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                        flag11 = true
                                                end
                                        end)

                                        local connection3 = part.TouchEnded:Connect(function(hit)
                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                        flag11 = false
                                                end
                                        end)

                                        return part, function()
                                                return flag11
                                        end, function()
                                                pcall(function()
                                                        part:Destroy()
                                                end)

                                                connection2:Disconnect()
                                                connection3:Disconnect()
                                        end
                                end

                                local function fn22()
                                        local invisPart30 = getgenv().InvisPart30
                                        if getgenv().InvisActive and invisPart30 then
                                                return invisPart30.Position
                                        end
                                        return humanoidRootPart2.Position
                                end

                                if animationId:match("12983333733") and arg2:GetAttribute("Ulted") ~= nil then
                                        task.delay(1, function()
                                                if arg2:FindFirstChild("AbsoluteImmortal", true) and arg2:FindFirstChild("Freeze") then
                                                        task.wait(4.25)
                                                        local now = tick()

                                                        fn19(function()
                                                                local position = humanoidRootPart.Position
                                                                local flag11 = (fn22() - position).Magnitude > 150
                                                                local flag12

                                                                if flag11 then
                                                                        flag12 = flag11
                                                                else
                                                                        local n9 = now + 2
                                                                        flag12 = tick() >= n9
                                                                end

                                                                return flag12 or not arg3.IsPlaying
                                                        end)
                                                end
                                        end)
                                end

                                if animationId:match("11365563255") and arg2:GetAttribute("Ulted") ~= nil then
                                        task.delay(1, function()
                                                if arg2:FindFirstChild("AbsoluteImmortal", true) and arg2:FindFirstChild("Freeze") then
                                                        task.wait(3)
                                                        local now = tick()

                                                        fn19(function()
                                                                local n9 = now + 2.5
                                                                return tick() >= n9
                                                        end)
                                                end
                                        end)
                                end

                                if animationId:match("13927612951") and arg2:GetAttribute("Ulted") ~= nil then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 150
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 2.5
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("12342141464") then
                                        task.wait(3.5)
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 125
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 1.25
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("12463072679") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 25
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 0.75
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("13603396939") then
                                        local now = tick()

                                        fn19(function()
                                                local cFrame2 = humanoidRootPart.CFrame
                                                local flag11 = (fn22() - (cFrame2 * CFrame.new(0, 0, -1)).Position).Magnitude > 7.5 or isCountering(humanoid)

                                                if not flag11 then
                                                        local n9 = now + 2.5
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11
                                        end)
                                end

                                if animationId:match("12460977270") then
                                        local v4, v5, v6 = fn21(Vector3.new(12.5, 5, 12.5))
                                        local now = tick()

                                        while true do
                                                v4.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -6.25)

                                                if v5() and not isCountering(humanoid) then
                                                        getgenv().desync = { CFrame = cframe }
                                                else
                                                        getgenv().desync = nil
                                                end

                                                RunService.RenderStepped:Wait()
                                                if not (tick() >= now + 1.85 or not arg3.IsPlaying) then
                                                        continue
                                                end
                                                break
                                        end

                                        getgenv().desync = nil
                                        v6()
                                end

                                if animationId:match("14057231976") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 10
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 0.5
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)

                                        task.wait(0.5)
                                        local now2 = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 10 or isCountering(humanoid)

                                                if not flag11 then
                                                        local n9 = now2 + 1.25
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11
                                        end)
                                end

                                if animationId:match("13630786846") then
                                        local v4, v5, v6 = fn21(Vector3.new(25, 10, 75))
                                        local now = tick()

                                        while true do
                                                v4.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -37.5)

                                                if v5() and not isCountering(humanoid) then
                                                        getgenv().desync = { CFrame = cframe }
                                                else
                                                        getgenv().desync = nil
                                                end

                                                RunService.RenderStepped:Wait()
                                                if not (tick() >= now + 1.5 or not arg3.IsPlaying) then
                                                        continue
                                                end
                                                break
                                        end

                                        getgenv().desync = nil
                                        v6()
                                end

                                if animationId:match("72451715583225") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 15
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 0.75
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("13813955149") then
                                        local position = humanoidRootPart.Position

                                        if (fn22() - position).Magnitude <= 25 then
                                                getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                                task.wait(0.75)
                                                getgenv().desync = nil
                                        end

                                        local connection2 = nil

                                        connection2 = workspace.Thrown.ChildAdded:Connect(function(child)
                                                if child:IsA("MeshPart") and child.Name:lower() == "trash can" then
                                                        connection2:Disconnect()
                                                        local now = tick()

                                                        fn19(function()
                                                                local position2 = child.Position
                                                                local flag11 = (fn22() - position2).Magnitude > 25
                                                                local flag12

                                                                if flag11 then
                                                                        flag12 = flag11
                                                                else
                                                                        local n9 = now + 2
                                                                        flag12 = tick() >= n9
                                                                end

                                                                return flag12
                                                        end)
                                                end
                                        end)
                                end

                                if animationId:match("15128849047") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 100 or fn18(humanoid, "15123665491")

                                                if not flag11 then
                                                        local n9 = now + 3
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11
                                        end)
                                end

                                if animationId:match("15391323441") then
                                        task.wait(5.5)
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 125
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 1
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("16082123712") then
                                        task.wait(2.5)
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 50
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 1.5
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("14719290328") then
                                        local position = humanoidRootPart.Position

                                        if (fn22() - position).Magnitude <= 50 then
                                                getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                        end

                                        task.wait(0.5)

                                        if arg3.IsPlaying then
                                                local now = tick()

                                                fn19(function()
                                                        local position2 = humanoidRootPart.Position
                                                        local flag11 = (fn22() - position2).Magnitude > 50 or fn20(humanoid2)

                                                        if not flag11 then
                                                                local n9 = now + 3.5
                                                                flag11 = tick() >= n9
                                                        end

                                                        return flag11 or not arg3.IsPlaying
                                                end)
                                        end
                                end

                                if animationId:match("15520132233") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 50 or fn20(humanoid2)

                                                if not flag11 then
                                                        local n9 = now + 3.3
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11 or not arg3.IsPlaying
                                        end)

                                        repeat
                                                task.wait()
                                        until now + 5.5 <= tick()

                                        local now2 = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 100 or fn20(humanoid2)

                                                if not flag11 then
                                                        local n9 = now2 + 1
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11 or not arg3.IsPlaying
                                        end)
                                end

                                if animationId:match("15676072469") then
                                        local v4, v5, v6 = fn21(Vector3.new(50, 10, 150))
                                        local now = tick()

                                        while true do
                                                v4.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -75)

                                                if v5() and not fn20(humanoid2) then
                                                        getgenv().desync = { CFrame = cframe }
                                                else
                                                        getgenv().desync = nil
                                                end

                                                RunService.RenderStepped:Wait()
                                                if not (tick() >= now + 2 or not arg3.IsPlaying) then
                                                        continue
                                                end
                                                break
                                        end

                                        getgenv().desync = nil
                                        v6()
                                end

                                if animationId:match("16057411888") then
                                        task.wait(4.25)
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 50
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 2
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("18435535291") then
                                        task.wait(4.25)
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 100
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 1.25
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("17857788598") then
                                        task.wait(0.65)

                                        if arg3.IsPlaying then
                                                local part = Instance.new("Part", workspace)
                                                part.Anchored = true
                                                part.Size = Vector3.new(35, 2048, 35)
                                                part.CanCollide = false
                                                part.Transparency = 1
                                                local flag11 = false

                                                local connection2 = part.Touched:Connect(function(hit)
                                                        if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                flag11 = true
                                                        end
                                                end)

                                                local connection3 = part.TouchEnded:Connect(function(hit)
                                                        if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                flag11 = false
                                                        end
                                                end)

                                                local now = tick()

                                                while true do
                                                        part.CFrame = humanoidRootPart.CFrame

                                                        if flag11 and not fn18(humanoid, "15128849047") then
                                                                getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                                        else
                                                                getgenv().desync = nil
                                                        end

                                                        RunService.RenderStepped:Wait()
                                                        if not (tick() >= now + 0.85 or not arg3.IsPlaying) then
                                                                continue
                                                        end
                                                        break
                                                end

                                                getgenv().desync = nil
                                                connection2:Disconnect()
                                                connection3:Disconnect()

                                                pcall(function()
                                                        part:Destroy()
                                                end)
                                        end
                                end

                                if animationId:match("129651400898906") then
                                        task.wait(0.5)
                                        local cFrame2 = humanoidRootPart.CFrame
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 75

                                                if not flag11 then
                                                        local n9 = now + 1.25
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11 or not arg3.IsPlaying
                                        end)

                                        task.wait(1)
                                        local now2 = tick()

                                        fn19(function()
                                                local position = cFrame2.Position
                                                local flag11 = (fn22() - position).Magnitude > 75
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now2 + 1.75
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("18896229321") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 15 or isCountering(humanoid)
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 3.5
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12 or not arg3.IsPlaying
                                        end)

                                        task.wait(1)

                                        if arg3.IsPlaying then
                                                local position = humanoidRootPart.Position

                                                if (fn22() - position).Magnitude <= 25 then
                                                        local now2 = tick()

                                                        fn19(function()
                                                                local position2 = humanoidRootPart.Position
                                                                local flag11 = (fn22() - position2).Magnitude > 25
                                                                local flag12

                                                                if flag11 then
                                                                        flag12 = flag11
                                                                else
                                                                        local n9 = now2 + 2
                                                                        flag12 = tick() >= n9
                                                                end

                                                                return flag12 or not arg3.IsPlaying
                                                        end)
                                                end
                                        end
                                end

                                if animationId:match("18897119503") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 50
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 1.5
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("106755459092436") or animationId:match("75502010126640") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 50
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 2
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("16515850153") then
                                        task.spawn(function()
                                                local position = humanoidRootPart.Position

                                                if (fn22() - position).Magnitude <= 15 then
                                                        getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                                end

                                                local dotted = workspace.Thrown:WaitForChild("Dotted", 1)

                                                if dotted then
                                                        local dots = dotted:WaitForChild("Dots", 1)
                                                        if not dots then
                                                                getgenv().desync = nil
                                                                return
                                                        end
                                                        local now = tick()
                                                        local position2 = dots.Position

                                                        if (fn22() - position2).Magnitude > 20 then
                                                                getgenv().desync = nil
                                                        end

                                                        fn19(function()
                                                                local position3 = dots.Position
                                                                local flag11 = (fn22() - position3).Magnitude > 20 or fn20(humanoid2)
                                                                local flag12

                                                                if flag11 then
                                                                        flag12 = flag11
                                                                else
                                                                        local n9 = now + 4.25
                                                                        flag12 = tick() >= n9
                                                                end

                                                                return flag12
                                                        end)
                                                else
                                                        getgenv().desync = nil
                                                end
                                        end)
                                end

                                if animationId:match("16431491215") then
                                        local now = tick()

                                        while true do
                                                task.wait()
                                                local cFrame2 = humanoidRootPart.CFrame
                                                if not ((fn22() - (cFrame2 * CFrame.new(0, 0, -25)).Position).Magnitude <= 25 or fn18(humanoid, "15128849047") or tick() >= now + 0.75) then
                                                        continue
                                                end
                                                break
                                        end

                                        if not fn18(humanoid, "15128849047") then
                                                fn19(function()
                                                        local cFrame2 = humanoidRootPart.CFrame
                                                        local flag11 = (fn22() - (cFrame2 * CFrame.new(0, 0, -20)).Position).Magnitude > 25 or fn18(humanoid, "15128849047")

                                                        if not flag11 then
                                                                local n9 = now + 0.75
                                                                flag11 = tick() >= n9
                                                        end

                                                        return flag11
                                                end)
                                        end
                                end

                                if animationId:match("16597912086") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 15 or isCountering(humanoid)
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 0.75
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("17275150809") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 50
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 1
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("17278415853") and arg2:GetAttribute("Character") == "Esper" then
                                        task.wait(11)
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 100
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 6
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("16734584478") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 75
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 5.75
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12
                                        end)
                                end

                                if animationId:match("13376869471") then
                                        local part = Instance.new("Part", workspace)
                                        part.Anchored = true
                                        part.Size = Vector3.new(10, 7.5, 60)
                                        part.CanCollide = false
                                        part.Transparency = 1
                                        local flag11 = false

                                        local connection2 = part.Touched:Connect(function(hit)
                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                        flag11 = true
                                                end
                                        end)

                                        local connection3 = part.TouchEnded:Connect(function(hit)
                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                        flag11 = false
                                                end
                                        end)

                                        local now = tick()

                                        while true do
                                                part.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -part.Size.Z / 2)
                                                RunService.RenderStepped:Wait()
                                                if not (flag11 or tick() >= now + 3 or not arg3.IsPlaying) then
                                                        continue
                                                end
                                                break
                                        end

                                        if flag11 then
                                                local now2 = tick()

                                                fn19(function()
                                                        local flag12 = not flag11

                                                        if not flag12 then
                                                                local n9 = now2 + 1
                                                                flag12 = tick() >= n9
                                                        end

                                                        return flag12 or not arg3.IsPlaying
                                                end)
                                        end

                                        connection2:Disconnect()
                                        connection3:Disconnect()

                                        pcall(function()
                                                part:Destroy()
                                        end)
                                end

                                if animationId:match("13294790250") then
                                        task.wait(0.5)
                                        local now = tick()

                                        fn19(function()
                                                local cFrame2 = humanoidRootPart.CFrame
                                                local flag11 = (fn22() - (cFrame2 * CFrame.new(0, 0, -2.5)).Position).Magnitude > 10 or isCountering(humanoid)

                                                if not flag11 then
                                                        local n9 = now + 0.75
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11
                                        end)
                                end

                                if animationId:match("13632347366") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 75 or fn20(humanoid2)
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 1.75
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12 or not arg3.IsPlaying
                                        end)
                                end

                                if animationId:match("13723174078") then
                                        task.wait(0.5)
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 50
                                                local flag12

                                                if flag11 then
                                                        flag12 = flag11
                                                else
                                                        local n9 = now + 2
                                                        flag12 = tick() >= n9
                                                end

                                                return flag12 or not arg3.IsPlaying
                                        end)
                                end

                                if animationId:match("13881335713") then
                                        task.wait(0.75)

                                        if arg3.IsPlaying then
                                                local part = Instance.new("Part", workspace)
                                                part.Anchored = true
                                                part.Size = Vector3.new(35, 5, 60)
                                                part.CanCollide = false
                                                part.Transparency = 1
                                                local flag11 = false

                                                local connection2 = part.Touched:Connect(function(hit)
                                                        if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                flag11 = true
                                                        end
                                                end)

                                                local connection3 = part.TouchEnded:Connect(function(hit)
                                                        if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                flag11 = false
                                                        end
                                                end)

                                                local now = tick()

                                                while true do
                                                        part.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -part.Size.Z / 2)
                                                        RunService.RenderStepped:Wait()
                                                        if not (flag11 or tick() >= now + 3 or not arg3.IsPlaying) then
                                                                continue
                                                        end
                                                        break
                                                end

                                                if flag11 then
                                                        local now2 = tick()

                                                        fn19(function()
                                                                local flag12 = not flag11

                                                                if not flag12 then
                                                                        local n9 = now2 + 1
                                                                        flag12 = tick() >= n9
                                                                end

                                                                return flag12 or not arg3.IsPlaying
                                                        end)
                                                end

                                                connection2:Disconnect()
                                                connection3:Disconnect()

                                                pcall(function()
                                                        part:Destroy()
                                                end)
                                        end
                                end

                                if animationId:match("14721837245") then
                                        local now = tick()

                                        fn19(function()
                                                local position = humanoidRootPart.Position
                                                local flag11 = (fn22() - position).Magnitude > 25 or fn18(humanoid, "15128849047")

                                                if not flag11 then
                                                        local n9 = now + 1.5
                                                        flag11 = tick() >= n9
                                                end

                                                return flag11 or not arg3.IsPlaying
                                        end)

                                        if now + 1.5 <= tick() then
                                                task.wait(1)
                                                local now2 = tick()

                                                fn19(function()
                                                        local position = humanoidRootPart.Position
                                                        local flag11 = (fn22() - position).Magnitude > 100
                                                        local flag12

                                                        if flag11 then
                                                                flag12 = flag11
                                                        else
                                                                local n9 = now2 + 1.5
                                                                flag12 = tick() >= n9
                                                        end

                                                        return flag12 or not arg3.IsPlaying
                                                end)
                                        end
                                end

                                if animationId:match("13083332742") then
                                        task.wait(1)
                                        local part = Instance.new("Part", workspace)
                                        part.Anchored = true
                                        part.Size = Vector3.new(12.5, 5, 1000)
                                        part.CanCollide = false
                                        part.Transparency = 1

                                        task.delay(0.25, function()
                                                part.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, -part.Size.Z / 2)
                                        end)

                                        local flag11 = false

                                        local connection2 = part.Touched:Connect(function(hit)
                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                        flag11 = true
                                                end
                                        end)

                                        local connection3 = part.TouchEnded:Connect(function(hit)
                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                        flag11 = false
                                                end
                                        end)

                                        local now = tick()

                                        while true do
                                                if flag11 and not fn20(humanoid2) then
                                                        getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                                else
                                                        getgenv().desync = nil
                                                end

                                                RunService.RenderStepped:Wait()
                                                if not (tick() >= now + 4 or not arg3.IsPlaying) then
                                                        continue
                                                end
                                                break
                                        end

                                        getgenv().desync = nil
                                        connection2:Disconnect()
                                        connection3:Disconnect()

                                        pcall(function()
                                                part:Destroy()
                                        end)
                                end

                                if animationId:match("13146710762") then
                                        task.wait(3.25)

                                        if arg3.IsPlaying then
                                                local tbl6 = {}
                                                local tbl7 = {}
                                                local n9 = CFrame.new(50, 0, -200) * CFrame.Angles(0, -0.26179938779914941, 0)
                                                local n10 = CFrame.new(-50, 0, -200) * CFrame.Angles(0, 0.26179938779914941, 0)
                                                local cframe2 = CFrame.new
                                                tbl7[1] = n9
                                                tbl7[2] = n10

                                                do
                                                        local values = table.pack(cframe2(0, 0, -200))
                                                        table.move(values, 1, values.n, 3, tbl7)
                                                end

                                                local flag11 = false
                                                local tbl8 = {}

                                                for _, v4 in ipairs(tbl7) do
                                                        local part = Instance.new("Part", workspace)
                                                        part.Anchored = true
                                                        part.Size = Vector3.new(100, 75, 400)
                                                        part.CanCollide = false
                                                        part.Transparency = 1
                                                        part.CFrame = humanoidRootPart.CFrame * v4
                                                        table.insert(tbl6, part)

                                                        table.insert(tbl8, part.Touched:Connect(function(hit)
                                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                        flag11 = true
                                                                end
                                                        end))

                                                        table.insert(tbl8, part.TouchEnded:Connect(function(hit)
                                                                if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                        flag11 = false
                                                                end
                                                        end))
                                                end

                                                local now = tick()

                                                while true do
                                                        if flag11 and not fn20(humanoid2) then
                                                                getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                                        else
                                                                getgenv().desync = nil
                                                        end

                                                        RunService.RenderStepped:Wait()
                                                        if not (tick() >= now + 6 or not arg3.IsPlaying) then
                                                                continue
                                                        end
                                                        break
                                                end

                                                getgenv().desync = nil

                                                for _, v4 in ipairs(tbl8) do
                                                        v4:Disconnect()
                                                end

                                                for _, v4 in ipairs(tbl6) do
                                                        pcall(function()
                                                                v4:Destroy()
                                                        end)
                                                end
                                        end
                                end

                                if animationId:match("11343318134") then
                                        task.wait(7.5)
                                        if not arg3.IsPlaying then
                                                return
                                        end
                                        local tbl6 = {}
                                        local tbl7 = {}
                                        local n9 = CFrame.new(60, 0, -250) * CFrame.Angles(0, -0.26179938779914941, 0)
                                        local n10 = CFrame.new(-60, 0, -250) * CFrame.Angles(0, 0.26179938779914941, 0)
                                        local cframe2 = CFrame.new
                                        tbl7[1] = n9
                                        tbl7[2] = n10

                                        do
                                                local values = table.pack(cframe2(0, 0, -250))
                                                table.move(values, 1, values.n, 3, tbl7)
                                        end

                                        local tbl8 = { false, false, false }
                                        local tbl9 = {}

                                        for i in ipairs(tbl7) do
                                                local part = Instance.new("Part", workspace)
                                                part.Anchored = true
                                                part.Size = Vector3.new(125, 5, 500)
                                                part.CanCollide = false
                                                part.Transparency = 1
                                                table.insert(tbl6, part)
                                                local v4 = i

                                                table.insert(tbl9, part.Touched:Connect(function(hit)
                                                        if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                tbl8[v4] = true
                                                        end
                                                end))

                                                table.insert(tbl9, part.TouchEnded:Connect(function(hit)
                                                        if hit == humanoidRootPart2 or hit == getgenv().InvisPart30 then
                                                                tbl8[v4] = false
                                                        end
                                                end))
                                        end

                                        local now = tick()

                                        while true do
                                                for i, v4 in ipairs(tbl6) do
                                                        v4.CFrame = humanoidRootPart.CFrame * tbl7[i]
                                                end

                                                if tbl8[1] or tbl8[2] or tbl8[3] then
                                                        getgenv().desync = { CFrame = CFrame.new(9e9, 9e9, 9e9) }
                                                else
                                                        getgenv().desync = nil
                                                end

                                                RunService.RenderStepped:Wait()
                                                if not (tick() >= now + 2.5 or not arg3.IsPlaying) then
                                                        continue
                                                end
                                                break
                                        end

                                        getgenv().desync = nil

                                        for _, v4 in ipairs(tbl9) do
                                                v4:Disconnect()
                                        end

                                        for _, v4 in ipairs(tbl6) do
                                                pcall(function()
                                                        v4:Destroy()
                                                end)
                                        end
                                end
                        end)
                end)
        end

        local function fn18(arg)
                if arg == localPlayer then
                        return
                end

                if arg.Character then
                        task.spawn(fn17, arg, arg.Character)
                end

                tbl5[arg] = arg.CharacterAdded:Connect(function(character)
                        task.spawn(fn17, arg, character)
                end)
        end

        for _, player in pairs(Players:GetPlayers()) do
                task.spawn(fn18, player)
        end

        Players.PlayerAdded:Connect(function(player)
                if player == localPlayer then
                        return
                end

                task.spawn(function()
                        local now = tick()

                        while true do
                                RunService.RenderStepped:Wait()
                                if not (player:GetAttribute("PreloadDone") or tick() >= now + 30) then
                                        continue
                                end
                                break
                        end

                        if player and player.Parent then
                                if player.Character then
                                        task.spawn(fn17, player, player.Character)
                                end

                                tbl5[player] = player.CharacterAdded:Connect(function(character)
                                        task.spawn(fn17, player, character)
                                end)
                        end
                end)
        end)

        Players.PlayerRemoving:Connect(function(player)
                if tbl4[player] then
                        pcall(function()
                                tbl4[player]:Disconnect()
                        end)

                        tbl4[player] = nil
                end

                if tbl5[player] then
                        pcall(function()
                                tbl5[player]:Disconnect()
                        end)

                        tbl5[player] = nil
                end
        end)

        local function fn19()
                local character = localPlayer.Character

                if sethiddenproperty then
                        if character and character.Parent then
                                pcall(function()
                                        sethiddenproperty(character.HumanoidRootPart, "PhysicsRepRootPart", nil)
                                end)
                        end
                end

                if character and character.Parent then
                        pcall(function()
                                if currentCamera then
                                        character:SetAttribute("NoHeadLerp", false)

                                        if character.Humanoid then
                                                currentCamera.CameraSubject = character.Humanoid
                                        end
                                end
                        end)

                        local now = tick()

                        repeat
                                pcall(function()
                                        character.HumanoidRootPart.CFrame = CFrame.new(character.HumanoidRootPart.Position)
                                end)

                                RunService.Heartbeat:Wait()
                        until tick() - now > 0.15

                        pcall(function()
                                character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                        end)

                        pcall(function()
                                character.HumanoidRootPart.AssemblyAngularVelocity = Vector3.zero
                        end)

                        pcall(function()
                                character.HumanoidRootPart.Velocity = Vector3.zero
                        end)

                        pcall(function()
                                character.HumanoidRootPart.RotVelocity = Vector3.zero
                        end)

                        local humanoid = character:FindFirstChildOfClass("Humanoid")

                        if humanoid then
                                pcall(function()
                                        humanoid.AutoRotate = true
                                end)
                        end
                end
        end

        local function fn20()
                local now = nil
                local tbl6 = { { Goal = "LeftClick", MousePos = CFrame.new(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) } }
                local tbl7 = { { Goal = "LeftClickRelease" } }
                local tbl8 = { { Mobile = true, Goal = "LeftClick", MousePos = CFrame.new(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) } }

                local tbl9 = {
                        {
                                Dash = Enum.KeyCode.W,
                                Key = Enum.KeyCode.Q,
                                Goal = "KeyPress",
                                MousePos = CFrame.new(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
                        },
                }

                local tbl10 = {
                        "17799224866",
                        "17838006839",
                        "17838619895",
                        "17857788598",
                        "17857880283",
                        "18179181663",
                        "18182425133",
                        "18464351556",
                        "18464356233",
                        "18464372850",
                        "18464362124",
                        "136370737633649",
                        "130301810149072",
                        "17889290569",
                        "10479335397",
                        "18896229321",
                }

                local function fn21(arg)
                        if not arg then
                                return false
                        end

                        for _, v3 in pairs(arg:GetPlayingAnimationTracks()) do
                                local animationId = v3.Animation.AnimationId

                                for _, v4 in ipairs(tbl10) do
                                        if animationId:match(v4) then
                                                flag5 = true
                                                return true
                                        end
                                end
                        end

                        flag5 = false
                        return false
                end

                local function fn22(arg)
                        if not arg then
                                return false
                        end

                        for _, v3 in pairs(arg:GetPlayingAnimationTracks()) do
                                local animationId = v3.Animation.AnimationId
                                if animationId:match("18435535291") or animationId:match("18435383478") then
                                        return true
                                end
                        end

                        return false
                end

                local flag11 = false
                local lastCrowdSkill3 = 0
                local ultimatePositions = {
                        Vector3.new(3, 441, 88),
                        Vector3.new(204, 440, 157),
                        Vector3.new(321, 441, -38),
                        Vector3.new(103, 440, -86),
                }
                local crowdRadius = 20
                local crowdMinimum = 2

                local function targetIsAtCrowdedPosition(targetCharacter)
                        local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
                        if not targetRoot then
                                return false
                        end

                        for _, spot in ipairs(ultimatePositions) do
                                local count = 0
                                for _, player in ipairs(Players:GetPlayers()) do
                                        if player ~= localPlayer then
                                                local playerCharacter = player.Character
                                                local playerRoot = playerCharacter and playerCharacter:FindFirstChild("HumanoidRootPart")
                                                local playerHumanoid = playerCharacter and playerCharacter:FindFirstChildOfClass("Humanoid")
                                                if playerRoot and playerHumanoid and playerHumanoid.Health > 0 then
                                                        if (playerRoot.Position - spot).Magnitude <= crowdRadius then
                                                                count += 1
                                                        end
                                                end
                                        end
                                end

                                if count >= crowdMinimum and (targetRoot.Position - spot).Magnitude <= crowdRadius then
                                        return true
                                end
                        end

                        return false
                end

                RunService.Heartbeat:Connect(function()
                        if not flag3 then
                                return
                        end

                        if flag11 then
                                return
                        end

                        if getgenv().desync then
                                return
                        end

                        if flag7 then
                                return
                        end

                        if not v2 then
                                return
                        end
                        local character = v2.Character
                        local character2 = localPlayer.Character
                        if not character or not character2 then
                                return
                        end

                        if character2:GetAttribute("Ulted") == true or flag6 then
                                return
                        end

                        if character:FindFirstChildWhichIsA("ForceField") then
                                return
                        end

                        if character:FindFirstChild("AbsoluteImmortal") then
                                return
                        end

                        if character:FindFirstChild("BeingGrabbed") then
                                return
                        end

                        if character:FindFirstChild("HunterCounter") then
                                return
                        end

                        if character:FindFirstChild("AtomicCounter") then
                                return
                        end
                        local humanoid = character2:FindFirstChildOfClass("Humanoid")
                        if fn21(humanoid) then
                                return
                        end
                        local humanoid2 = character:FindFirstChildOfClass("Humanoid")
                        local torso = character:FindFirstChild("Torso")
                        if not humanoid2 or not torso or torso.Transparency == 1 then
                                return
                        end
                        flag11 = true
                        pcall(function()
                            local communicate = character2:FindFirstChild("Communicate")
                            if not communicate then
                                    flag11 = false
                                    return
                            end
    
                            if not character2:GetAttribute("HoldingSpace") then
                                    local communicate2 = character2:FindFirstChild("Communicate")
    
                                    pcall(communicate2.FireServer, communicate2, {
                                            Goal = "KeyPress",
                                            Key = Enum.KeyCode.Space,
                                            MousePos = CFrame.new(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
                                    })
                            end
    
                            if character2:FindFirstChild("Ragdoll") or character2:FindFirstChild("RagdollSim") then
                                    communicate:FireServer({ Dash = Enum.KeyCode.S, Key = Enum.KeyCode.Q, Goal = "KeyPress" })
                            end
    
                            if character2:GetAttribute("Ulted") == true then
                                    if targetIsAtCrowdedPosition(character) then
                                            if tick() - lastCrowdSkill3 >= 0.8 then
                                                    lastCrowdSkill3 = tick()
                                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Three, false, game)
                                                    task.wait(0.001)
                                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Three, false, game)
                                            end
                                    else
                                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                            task.wait(0.001)
                                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    end
                                    task.wait(0.05)
                            elseif character:FindFirstChild("Ragdoll") or character:FindFirstChild("RagdollSim") or humanoid2.Health <= 10 then
                                    if character2:GetAttribute("HoldingM1") then
                                            communicate:FireServer(unpack(tbl7))
                                            task.wait(0.1)
                                    end
    
                                    print("spaming moves")
    
                                    if not (humanoid2.Health <= 10) then
                                            if not now or tick() - now >= 7 then
                                                    communicate:FireServer(unpack(tbl9))
                                                    now = tick()
                                            end
                                    end
    
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    task.wait(0.001)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    task.wait(0.05)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Two, false, game)
                                    task.wait(0.001)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Two, false, game)
                                    task.wait(0.05)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Three, false, game)
                                    task.wait(0.001)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Three, false, game)
                                    task.wait(0.05)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Four, false, game)
                                    task.wait(0.001)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Four, false, game)
                            else
                                    task.wait(0.1)
                                    print("spaming m1")
    
                                    if character2:GetAttribute("mobile") then
                                            communicate:FireServer(unpack(tbl8))
                                    else
                                            communicate:FireServer(unpack(tbl6))
                                    end
    
                                    task.wait(0.1)
                                    communicate:FireServer(unpack(tbl7))
                                    task.wait(0.1)
                            end
    
                        end)
                        flag11 = false
                end)
        end

        local function fn21(arg, arg2, arg3)
                local cframe = CFrame.new(0, 0, 0)
                local v3, v4 = cframe:ToEulerAnglesYXZ()
                local cframe2 = CFrame.fromEulerAnglesYXZ(0, v4, 0)
                return CFrame.new((CFrame.new(cframe.Position) * cframe2 * CFrame.new(0, arg2, arg3)).Position) * cframe2
        end

        local function fn22()
                local now = nil
                local ultimatePositionActive = false
                local ultimatePositions = {
                        Vector3.new(3, 441, 88),
                        Vector3.new(204, 440, 157),
                        Vector3.new(321, 441, -38),
                        Vector3.new(103, 440, -86),
                }
                v2 = fn7()

                RunService.Heartbeat:Connect(function()
                        local ultimateCharacter = localPlayer.Character
                        local ultimateHumanoid = ultimateCharacter and ultimateCharacter:FindFirstChildOfClass("Humanoid")
                        local isUltimateActive = ultimateCharacter and ultimateCharacter:GetAttribute("Ulted") == true

                        if ultimateCharacter and ultimateHumanoid and not isUltimateActive then
                                for _, track in ipairs(ultimateHumanoid:GetPlayingAnimationTracks()) do
                                        local animation = track.Animation
                                        local animationId = animation and animation.AnimationId or ""
                                        if animationId:match("18435535291") or animationId:match("18435383478") then
                                                isUltimateActive = true
                                                break
                                        end
                                end
                        end

                        if isUltimateActive then
                                flag6 = true
                                flag4 = false
                                v2 = nil
                                now = nil

                                if not ultimatePositionActive then
                                        ultimatePositionActive = true
                                        local selectedPosition = ultimatePositions[math.random(1, #ultimatePositions)]

                                        task.spawn(function()
                                                if localPlayer.Character ~= ultimateCharacter then
                                                        return
                                                end

                                                local destination = CFrame.new(selectedPosition)
                                                for attempt = 1, 3 do
                                                        if localPlayer.Character ~= ultimateCharacter then
                                                                return
                                                        end

                                                        local root = ultimateCharacter:FindFirstChild("HumanoidRootPart")
                                                        if root then
                                                                ultimateCharacter:PivotTo(destination)
                                                                root.CFrame = destination
                                                        end
                                                        task.wait(0.12)
                                                end

                                                if localPlayer.Character == ultimateCharacter then
                                                        pcall(function()
                                                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Three, false, game)
                                                                task.wait(0.05)
                                                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Three, false, game)
                                                        end)
                                                end
                                        end)
                                end
                                return
                        elseif ultimatePositionActive then
                                ultimatePositionActive = false
                                flag6 = false
                                flag4 = false
                                v2 = fn7()
                                now = nil
                        end

                        if not flag3 then
                                if flag4 then
                                        flag4 = false
                                        fn19()
                                        v2 = fn7()
                                end
                                return
                        end

                        if flag9 then
                                return
                        end

                        if not v2 then
                                flag4 = false
                                fn19()
                                v2 = fn7()
                                return
                        end

                        if v2.Parent ~= Players then
                                flag4 = false
                                fn19()
                                v2 = fn7()
                                now = nil
                                return
                        end

                        local character = v2.Character
                        local character2 = localPlayer.Character
                        if not character2 then
                                return
                        end

                        local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
                        local magicHealth = playerGui and playerGui:FindFirstChild("MagicHealth", true)
                        local healthContainer = magicHealth and magicHealth:FindFirstChild("Health", true)
                        local healthBar = healthContainer and healthContainer:FindFirstChild("Bar")

                        if healthBar and healthBar.Size.X.Scale >= 1 and healthBar.Size.X.Offset == 0 and not character2:FindFirstChildWhichIsA("ForceField") then
                                if not flag7 then
                                        if flag4 then
                                                flag4 = false
                                        end

                                        fn19()
                                        flag7 = true

                                        task.spawn(function()
                                                local now2 = tick()

                                                while true do
                                                        pcall(function()
                                                                localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(150, -10000, 32)
                                                        end)

                                                        RunService.RenderStepped:Wait()
                                                        if not (tick() - now2 >= 1 or not flag7) then
                                                                continue
                                                        end
                                                        break
                                                end
                                        end)

                                        task.wait(0.5)
                                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.G, false, game)
                                        task.wait(0.001)
                                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.G, false, game)
                                        flag7 = false
                                end

                                return
                        end

                        flag6 = character2:GetAttribute("Ulted") == true
                        if flag8 then
                                return
                        end

                        if not character then
                                if flag4 then
                                        flag4 = false
                                end

                                fn19()
                                v2 = fn7()
                                return
                        end

                        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                        local humanoid = character:FindFirstChildOfClass("Humanoid")
                        local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
                        local humanoid2 = character2:FindFirstChildOfClass("Humanoid")

                        -- Only release the target after their Humanoid confirms death.
                        if humanoid and humanoid.Health <= 0 then
                                if flag4 then
                                        flag4 = false
                                end

                                fn19()
                                v2 = fn7()
                                now = nil
                                return
                        end

                        -- Release targets that become protected or otherwise invalid,
                        -- rather than remaining stuck on them indefinitely.
                        local torso = character:FindFirstChild("Torso")
                        local targetBlocked = character:FindFirstChildWhichIsA("ForceField")
                                or character:FindFirstChild("AbsoluteImmortal")
                                or character:FindFirstChild("BeingGrabbed")
                                or character:FindFirstChild("HunterCounter")
                                or character:FindFirstChild("AtomicCounter")
                                or character:FindFirstChild("Counter")
                                or (torso and torso.Transparency == 1)

                        if targetBlocked then
                                flag4 = false
                                fn19()
                                v2 = nil
                                v2 = fn7()
                                now = nil
                                return
                        end

                        -- Missing character parts can be a short respawn/loading delay.
                        -- Retry briefly, then choose another eligible player.
                        if not humanoidRootPart or not humanoid or not humanoidRootPart2 or not humanoid2 or not torso then
                                if not now then
                                        now = tick()
                                elseif tick() - now >= 3 then
                                        flag4 = false
                                        fn19()
                                        v2 = nil
                                        v2 = fn7()
                                        now = nil
                                end
                                return
                        end

                        now = nil

                        if not flag4 then
                                print("[Skidbidi] Targeting: " .. v2.Name)
                                flag4 = true
                                humanoid2.AutoRotate = false
                        end

                        humanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
                        humanoidRootPart2.AssemblyAngularVelocity = Vector3.zero

                        if currentCamera then
                                character2:SetAttribute("NoHeadLerp", true)
                                currentCamera.CameraSubject = humanoid
                        end

                        if not getgenv().desync then
                                humanoidRootPart2.CFrame = fn21(humanoidRootPart, 0, 5)
                                cFrame = humanoidRootPart2.CFrame
                        else
                                cFrame = fn21(humanoidRootPart, 0, 5)
                        end

                        if sethiddenproperty then
                                sethiddenproperty(humanoidRootPart2, "PhysicsRepRootPart", humanoidRootPart)
                        end
                end)
        end

        local function fn23()
                local VirtualUser = game:GetService("VirtualUser")

                localPlayer.Idled:Connect(function()
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton2(Vector2.new())
                end)
        end

        task.spawn(function()
                while true do
                        local character = localPlayer.Character
                        local attribute = character and character:GetAttribute("Character")
                        character = character and character:FindFirstChild("Communicate")

                        if character and attribute ~= "Bald" then
                                pcall(character.FireServer, character, { Goal = "Change Character", Character = "Bald" })
                        end

                        task.wait(1)
                end
        end)

        task.spawn(function()
                local thrown = workspace:FindFirstChild("Thrown")

                if thrown then
                        for _, child in pairs(thrown:GetChildren()) do
                                if child.Name:lower():find("debris") or child.Name:lower() == "part" then
                                        task.spawn(pcall, _deleteNew, child)
                                end
                        end

                        thrown.ChildAdded:Connect(function(child)
                                if child.Name:lower():find("debris") or child.Name:lower() == "part" then
                                        task.spawn(pcall, _deleteNew, child)
                                end
                        end)
                end
        end)

        task.wait(1)
        fn20()
        fn22()
        fn23()
end

task.spawn(function()
        task.wait(1)

        while true do
                if settings.webhookUrl then
                        pcall(fn6)
                        task.wait(300)
                end
        end
end)

task.spawn(function()
        while true do
                if getgenv().desync then
                        local now = tick()

                        repeat
                                task.wait()
                        until tick() - now >= 20 or not getgenv().desync

                        getgenv().desync = nil
                end

                RunService.RenderStepped:Wait()
        end
end)

task.spawn(function()
        while task.wait(0.1) do
                local character = localPlayer.Character
                local communicate = character and character:FindFirstChild("Communicate")

                if communicate then
                        pcall(communicate.FireServer, communicate, { Goal = "Emote Spin" })
                end
        end
end)

task.spawn(function()
        while true do
                if (#Players:GetPlayers() <= 6 or n8 >= 7) and not flag6 and not flag8 then
                        doHopServer()
                end

                task.wait(1)
        end
end)

sharedEnv.ScriptExecuted = true
sharedEnv.ScriptStarting = nil
