
-- Banana Hub | Blox Fruits (Full)
repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local Player = Players.LocalPlayer

-- Anti AFK
Player.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)

-- Orion UI
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

local Window = OrionLib:MakeWindow({
    Name = "🍌 Banana Hub | Blox Fruits",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "BananaHub"
})

_G.AutoFarm = false

local MainTab = Window:MakeTab({
    Name = "Main",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

MainTab:AddToggle({
    Name = "Auto Farm",
    Default = false,
    Callback = function(v)
        _G.AutoFarm = v
    end
})

function TP(cf)
    local char = Player.Character or Player.CharacterAdded:Wait()
    char:WaitForChild("HumanoidRootPart").CFrame = cf
end

task.spawn(function()
    while task.wait(0.3) do
        if _G.AutoFarm then
            for _,v in pairs(workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("HumanoidRootPart")
                and v:FindFirstChild("Humanoid")
                and v.Humanoid.Health > 0 then
                    repeat
                        TP(v.HumanoidRootPart.CFrame * CFrame.new(0,0,3))
                        task.wait()
                    until v.Humanoid.Health <= 0 or not _G.AutoFarm
                end
            end
        end
    end
end)

OrionLib:Init()
