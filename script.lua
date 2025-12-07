local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local API = ReplicatedStorage:WaitForChild("API"):WaitForChild("WinterEventAPI")
local pickup = API:WaitForChild("PickUpGingerbread")
local redeem = API:WaitForChild("RedeemPendingGingerbread")
local markers = ReplicatedStorage.Resources.IceSkating.GingerbreadMarkers

local farming = false

-- GUI
local sg = Instance.new("ScreenGui", player.PlayerGui)
sg.Name = "GingerFarm"
local frame = Instance.new("Frame", sg)
frame.Size = UDim2.new(0,260,0,140)
frame.Position = UDim2.new(0.5,-130,0.5,-70)
frame.BackgroundColor3 = Color3.fromRGB(30,30,40)
frame.Active = true
frame.Draggable = true
Instance.new("UICorner",frame).CornerRadius = UDim.new(0,10)

local title = Instance.new("TextLabel",frame)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "Пряники 2025 | Только лёд"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

local tp = Instance.new("TextButton",frame)
tp.Size = UDim2.new(0.9,0,0,35)
tp.Position = UDim2.new(0.05,0,0,50)
tp.BackgroundColor3 = Color3.fromRGB(0,170,255)
tp.Text = "Телепорт на лёд"
tp.TextColor3 = Color3.new(1,1,1)
tp.Font = Enum.Font.GothamBold
Instance.new("UICorner",tp).CornerRadius = UDim.new(0,8)
tp.MouseButton1Click:Connect(function()
    player.Character.HumanoidRootPart.CFrame = CFrame.new(-634, 2, 382)
end)

local btn = Instance.new("TextButton",frame)
btn.Size = UDim2.new(0.9,0,0,35)
btn.Position = UDim2.new(0.05,0,0,95)
btn.BackgroundColor3 = Color3.fromRGB(220,20,60)
btn.Text = "AutoFarm OFF"
btn.TextColor3 = Color3.new(1,1,1)
btn.Font = Enum.Font.GothamBold
Instance.new("UICorner",btn).CornerRadius = UDim.new(0,8)

btn.MouseButton1Click:Connect(function()
    farming = not farming
    btn.Text = farming and "AutoFarm ON | ~1920 за цикл" or "AutoFarm OFF"
    btn.BackgroundColor3 = farming and Color3.fromRGB(50,205,50) or Color3.fromRGB(220,20,60)
    
    while farming do
        for _,v in pairs(markers:GetChildren()) do
            if v:IsA("BasePart") then
                pcall(function()
                    pickup:InvokeServer(v.Name)
                end)
            end
        end
        pcall(function() redeem:FireServer() end)
        wait(1.8)
    end
end)

print("Пряники 2025 — загружено! Нажми Телепорт → AutoFarm ON")
