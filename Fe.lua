--[[
    ULTIMATE REMOTE SNIPER (V2) - BRAINROT EDITION
    Feature: Collects all items by firing TouchInterests remotely.
]]

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ToggleBtn = Instance.new("TextButton")
local Status = Instance.new("TextLabel")

-- إعدادات الواجهة (Design)
ScreenGui.Parent = game.CoreGui
MainFrame.Name = "SniperGui"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.05, 0, 0.4, 0)
MainFrame.Size = UDim2.new(0, 200, 0, 150)
MainFrame.Active = true
MainFrame.Draggable = true -- يمكنك تحريكها بالماوس

Title.Parent = MainFrame
Title.Text = "BRAIN SNIPER V2"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold

ToggleBtn.Parent = MainFrame
ToggleBtn.Text = "START SNIPING"
ToggleBtn.Position = UDim2.new(0.1, 0, 0.4, 0)
ToggleBtn.Size = UDim2.new(0.8, 0, 0.3, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)

Status.Parent = MainFrame
Status.Text = "Status: Idle"
Status.Position = UDim2.new(0, 0, 0.8, 0)
Status.Size = UDim2.new(1, 0, 0, 20)
Status.TextColor3 = Color3.new(0.7, 0.7, 0.7)
Status.BackgroundTransparency = 1

-- المنطق البرمجي (The Power)
local isSniping = false
local player = game.Players.LocalPlayer

local function fireTouch(part)
    local touchInterest = part:FindFirstChildOfClass("TouchTransmitter")
    if touchInterest and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        -- إيهام السيرفر باللمس (Fire Touch)
        firetouchinterest(player.Character.HumanoidRootPart, part, 0) -- لمس
        task.wait(0.01)
        firetouchinterest(player.Character.HumanoidRootPart, part, 1) -- ترك
    end
end

ToggleBtn.MouseButton1Click:Connect(function()
    isSniping = not isSniping
    if isSniping then
        ToggleBtn.Text = "STOP SNIPING"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
        Status.Text = "Status: SNIPING..."
        
        -- حلقة الجمع السريع
        task.spawn(function()
            while isSniping do
                for _, obj in ipairs(workspace:GetDescendants()) do
                    -- البحث عن أي شيء يمكن جمعه (غالباً يحتوي على TouchTransmitter)
                    if obj:IsA("TouchTransmitter") then
                        local parent = obj.Parent
                        if parent and parent:IsA("BasePart") then
                            fireTouch(parent)
                        end
                    end
                end
                task.wait(0.5) -- تأخير بسيط لتجنب الطرد من السيرفر
            end
        end)
    else
        ToggleBtn.Text = "START SNIPING"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        Status.Text = "Status: Idle"
    end
end)

print("Brain Sniper GUI Loaded. Press 'START' to dominate.")
