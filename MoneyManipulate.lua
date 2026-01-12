local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. ELITE BLACK UI (Draggable & Stable)
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "BruteForceV40"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 300, 0, 180)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.Active = true
main.Draggable = true

local corner = Instance.new("UICorner", main)

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 50)
status.Text = "SYSTEM: READY\nWAITING FOR PAYLOAD"
status.TextColor3 = Color3.new(1, 1, 1)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code
status.TextSize = 13

local inputVal = Instance.new("TextBox", main)
inputVal.Size = UDim2.new(0, 260, 0, 40)
inputVal.Position = UDim2.new(0, 20, 0, 60)
inputVal.PlaceholderText = "JUMLAH (Contoh: 10000000)"
inputVal.Text = ""
inputVal.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
inputVal.TextColor3 = Color3.new(1, 1, 1)

local btnBrute = Instance.new("TextButton", main)
btnBrute.Size = UDim2.new(0, 260, 0, 50)
btnBrute.Position = UDim2.new(0, 20, 0, 110)
btnBrute.Text = "START BRUTE-FORCE INJECTION"
btnBrute.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
btnBrute.TextColor3 = Color3.new(1, 1, 1)
btnBrute.Font = Enum.Font.GothamBold

-- 2. BRUTE-FORCE LOGIC
btnBrute.MouseButton1Click:Connect(function()
    local amount = tonumber(inputVal.Text)
    if not amount then status.Text = "ERR: MASUKKAN ANGKA!"; return end
    
    status.Text = "SCANNING & INJECTING..."
    btnBrute.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    
    -- Mencari semua RemoteEvent di seluruh game
    local allRemotes = ReplicatedStorage:GetDescendants()
    local hitCount = 0

    for _, v in pairs(allRemotes) do
        if v:IsA("RemoteEvent") then
            local name = v.Name:lower()
            -- Filter Remote yang berhubungan dengan ekonomi
            if name:match("reward") or name:match("sell") or name:match("add") or name:match("claim") or name:match("give") or name:match("create") then
                hitCount = hitCount + 1
                
                -- Kirim Payload (Hacker Logic: Coba berbagai kombinasi argumen)
                task.spawn(function()
                    pcall(function()
                        v:FireServer(amount) -- Pattern 1: Raw Number
                        v:FireServer(tostring(amount)) -- Pattern 2: String
                        v:FireServer("Money", amount) -- Pattern 3: Key-Value
                        v:FireServer(true, amount) -- Pattern 4: Auth-Value
                    end)
                end)
            end
        end
    end
    
    status.Text = "INJECTED TO " .. hitCount .. " REMOTES!\nCHECK YOUR SHOP."
    status.TextColor3 = Color3.new(0, 1, 0)
    btnBrute.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
end)