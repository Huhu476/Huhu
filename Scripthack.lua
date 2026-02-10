        loadstring(game:HttpGet("https://raw.githubusercontent.com/daucobonhi/Ui-Redz-V2/main/UiREDzV2.lua"))()

local Window = MakeWindow({
    Hub = {
        Title = "Cube Game",
        Animation = "Youtube: Vinh Inoxur"
    },
    Key = {
        KeySystem = false
    }
})

MinimizeButton({
    Image = "http://www.roblox.com/asset/?id=83190276951914",
    Size = {60, 60},
    Color = Color3.fromRGB(10, 10, 10),
    Corner = true,
    Stroke = false,
    StrokeColor = Color3.fromRGB(255, 0, 0)
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Tab1 = MakeTab({Name = "Auto Farm"})
local AutoTP = false
local TP_CF = CFrame.new(
    24.1219921,
    23.7067757,
   -0.209543303,
    0.870388865,
    1.66377738e-08,
   -0.492364973,
    4.13727186e-09,
    1,
    4.11052987e-08,
    0.492364973,
   -4.11052987e-08,
    0.870388865
)

AddButton(Tab1,{
    Name = "Bật / Tắt Auto TP",
    Callback = function()
        AutoTP = not AutoTP
        if AutoTP then
            task.spawn(function()
                while AutoTP do
                    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                    local hrp = char:WaitForChild("HumanoidRootPart")
                    hrp.CFrame = TP_CF
                    task.wait(0.2)
                end
            end)
        end
    end
})

AddButton(Tab1,{
    Name = "TP 1 Lần",
    Callback = function()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        hrp.CFrame = TP_CF
    end
})

local Tab2 = MakeTab({Name = "Chống Hồi Chiêu"})
local AntiCD = false

AddButton(Tab2,{
    Name = "Bật / Tắt Anti Cooldown",
    Callback = function()
        AntiCD = not AntiCD
        if AntiCD then
            task.spawn(function()
                while AntiCD do
                    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                    for _,v in pairs(char:GetDescendants()) do
                        if v:IsA("NumberValue") and string.find(string.lower(v.Name),"cooldown") then
                            v.Value = 0
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end
})