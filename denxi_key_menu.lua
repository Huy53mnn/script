-- Standalone demo key menu for a menu you own.
-- This does NOT bypass or replace Quantum Onyx / Luarmor authentication.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local KEY = "denxi"

local gui = Instance.new("ScreenGui")
gui.Name = "DenxiKeyMenu"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 180)
frame.Position = UDim2.new(0.5, -160, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(24, 20, 35)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 35)
title.Position = UDim2.fromOffset(10, 10)
title.BackgroundTransparency = 1
title.Text = "NHẬP KEY DENXI ĐỂ VÀO MENU"
title.TextColor3 = Color3.fromRGB(225, 210, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -40, 0, 36)
input.Position = UDim2.fromOffset(20, 58)
input.BackgroundColor3 = Color3.fromRGB(42, 35, 58)
input.TextColor3 = Color3.new(1, 1, 1)
input.PlaceholderText = "Nhập key..."
input.Text = ""
input.ClearTextOnFocus = false
input.Font = Enum.Font.Gotham
input.TextSize = 14
input.Parent = frame
Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -40, 0, 20)
status.Position = UDim2.fromOffset(20, 100)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(255, 110, 110)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -40, 0, 34)
button.Position = UDim2.fromOffset(20, 130)
button.BackgroundColor3 = Color3.fromRGB(115, 65, 200)
button.Text = "XÁC NHẬN"
button.TextColor3 = Color3.new(1, 1, 1)
button.Font = Enum.Font.GothamBold
button.TextSize = 13
button.Parent = frame
Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

local function openDemoMenu()
    frame:Destroy()

    local menu = Instance.new("Frame")
    menu.Size = UDim2.fromOffset(320, 150)
    menu.Position = UDim2.new(0.5, -160, 0.5, -75)
    menu.BackgroundColor3 = Color3.fromRGB(24, 20, 35)
    menu.Parent = gui
    Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 12)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 1, -20)
    label.Position = UDim2.fromOffset(10, 10)
    label.BackgroundTransparency = 1
    label.Text = "ĐÃ MỞ MENU DENXI\nThêm các chức năng do bạn sở hữu vào đây."
    label.TextColor3 = Color3.fromRGB(225, 210, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextWrapped = true
    label.Parent = menu
end

local function verify()
    if string.lower((input.Text or ""):gsub("%s+", "")) == KEY then
        status.TextColor3 = Color3.fromRGB(120, 235, 150)
        status.Text = "Key chính xác! Đang mở menu..."
        openDemoMenu()
    else
        status.TextColor3 = Color3.fromRGB(255, 110, 110)
        status.Text = "Key không hợp lệ!"
    end
end

button.MouseButton1Click:Connect(verify)
input.FocusLost:Connect(function(enterPressed)
    if enterPressed then verify() end
end)
