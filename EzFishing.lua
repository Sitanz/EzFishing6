local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")

-- 1. Membuat UI Minimalis untuk Testing
local screenGui = Instance.new("ScreenGui", pgui)
screenGui.Name = "DevStressTool"

local frame = Instance.new("Frame", screenGui)
frame.Size = UDim2.new(0, 200, 0, 100)
frame.Position = UDim2.new(0.05, 0, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(1, -20, 0, 40)
btn.Position = UDim2.new(0, 10, 0, 10)
btn.Text = "TEST VISUAL DUPE"
btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
btn.TextColor3 = Color3.new(1, 1, 1)

local status = Instance.new("TextLabel", frame)
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 0, 60)
status.Text = "Status: Idle"
status.BackgroundTransparency = 1
status.TextColor3 = Color3.new(1, 1, 1)

-- 2. Fungsi Scanner & Replicator
btn.MouseButton1Click:Connect(function()
    status.Text = "Scanning UI..."
    local found = false
    
    -- Mencari semua ScreenGui di PlayerGui
    for _, gui in pairs(pgui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "DevStressTool" then
            -- Mencari ImageLabel (Ikan) di dalam Inventory
            for _, item in pairs(gui:GetDescendants()) do
                -- Deteksi berdasarkan Class ImageLabel dan apakah dia tampak seperti slot ikan
                if item:IsA("ImageLabel") and item.Visible == true and item.Parent:IsA("Frame") then
                    found = true
                    status.Text = "Fish Slot Found! Duplicating..."
                    
                    -- Mencoba menduplikasi secara visual 10x
                    for i = 1, 10 do
                        local clone = item.Parent:Clone()
                        clone.Parent = item.Parent.Parent
                    end
                    break
                end
            end
        end
    end
    
    if not found then
        status.Text = "Error: Fish Slot not found."
    else
        status.Text = "Success: 10 Visual Dupes Created."
    end
end)