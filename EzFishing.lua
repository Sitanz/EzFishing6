local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")

-- 1. Membuat UI Minimalis (Draggable)
local screenGui = Instance.new("ScreenGui", pgui)
screenGui.Name = "InventoryTester"

local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 220, 0, 120)
mainFrame.Position = UDim2.new(0.4, 0, 0.4, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 2
mainFrame.Active = true
mainFrame.Draggable = true -- Agar gampang digeser saat ngetes

local title = Instance.new("TextLabel", mainFrame)
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "INVENTORY STRESS TEST"
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)

local btnDupe = Instance.new("TextButton", mainFrame)
btnDupe.Size = UDim2.new(0, 200, 0, 40)
btnDupe.Position = UDim2.new(0, 10, 0, 45)
btnDupe.Text = "DUPLICATE VISUAL SLOT"
btnDupe.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
btnDupe.TextColor3 = Color3.new(1, 1, 1)

local status = Instance.new("TextLabel", mainFrame)
status.Size = UDim2.new(1, 0, 0, 25)
status.Position = UDim2.new(0, 0, 0, 90)
status.Text = "Status: Ready"
status.TextColor3 = Color3.new(0.7, 0.7, 0.7)
status.BackgroundTransparency = 1

-- 2. Fungsi Pencarian Root Slot
local function findItemSlotRoot(element)
    -- Kita mencari parent yang merupakan anak langsung dari 'ScrollingFrame' atau 'UIGridLayout'
    local current = element
    while current.Parent do
        if current.Parent:IsA("ScrollingFrame") or current.Parent:FindFirstChildOfClass("UIGridLayout") then
            return current
        end
        current = current.Parent
        if current:IsA("ScreenGui") then break end
    end
    return nil
end

-- 3. Eksekusi Duplikasi
btnDupe.MouseButton1Click:Connect(function()
    status.Text = "Scanning for Fish..."
    local foundSlot = nil
    
    for _, gui in pairs(pgui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "InventoryTester" then
            -- Mencari ImageLabel yang menampilkan ikan (biasanya punya rarity atau berat)
            for _, v in pairs(gui:GetDescendants()) do
                if v:IsA("ImageLabel") and v.Visible and v.Parent then
                    -- Kita cari apakah ini slot item
                    local root = findItemSlotRoot(v)
                    if root then
                        foundSlot = root
                        break
                    end
                end
            end
        end
        if foundSlot then break end
    end
    
    if foundSlot then
        status.Text = "Cloning 10 Slots..."
        for i = 1, 10 do
            local clone = foundSlot:Clone()
            clone.Parent = foundSlot.Parent
            -- Jika ada script didalamnya, biasanya akan ikut ter-copy
        end
        status.Text = "Success: Check Inventory!"
    else
        status.Text = "Fail: Open Inventory First!"
    end
end)
