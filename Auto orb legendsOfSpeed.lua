print("🌀 AUTO ORBS")
if not game:IsLoaded() then game.Loaded:Wait() end
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield', true))()
if not Rayfield then return end
local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local running = false
local loop = nil
local function toggleAutoOrbs()
    running = not running
    if running then
        loop = RunService.RenderStepped:Connect(function()
            if not player.Character then return end
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("TouchTransmitter") then
                    local part = v.Parent
                    if part and part:IsA("BasePart") then
                        pcall(function()
                            firetouchinterest(hrp, part, 0)
                            firetouchinterest(hrp, part, 1)
                        end)
                    end
                end
            end
        end)
    else
        if loop then loop:Disconnect() loop = nil end
    end
end
local Window = Rayfield:CreateWindow({
    Name = "🌀 AUTO ORBS",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "by laf4zi",
    ConfigurationSaving = {Enabled = true, FolderName = "AutoOrbs", FileName = "Settings"},
    KeySystem = false
})
local MainTab = Window:CreateTab("🎯 Главная")
local SettingsTab = Window:CreateTab("⚙ Настройки")
local statusLabel = MainTab:CreateLabel("Статус: 🔴 ВЫКЛЮЧЕН")
MainTab:CreateButton({
    Name = "🔄 ВКЛЮЧИТЬ",
    Callback = function()
        toggleAutoOrbs()
        statusLabel:Set(running and "Статус: 🟢 ВКЛЮЧЕН" or "Статус: 🔴 ВЫКЛЮЧЕН")
    end
})
MainTab:CreateParagraph({
    Title = "Информация",
    Content = "Сбор орбов через TouchTransmitter.\nF4 - включить/выключить"
})
SettingsTab:CreateParagraph({
    Title = "Горячие клавиши",
    Content = "F4 - Включить/выключить\nF3 - Открыть/закрыть меню"
})
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F4 then
        toggleAutoOrbs()
        statusLabel:Set(running and "Статус: 🟢 ВКЛЮЧЕН" or "Статус: 🔴 ВЫКЛЮЧЕН")
    end
    if input.KeyCode == Enum.KeyCode.F3 then
        Window:Toggle()
    end
end)
_G.toggleAutoOrbs = toggleAutoOrbs
