local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminButtonGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Name = "GetAdminButton"
button.Size = UDim2.new(0, 200, 0, 50)
button.Position = UDim2.new(1, -210, 0, 10)
button.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
button.Text = "Get Admin"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextSize = 20
button.Font = Enum.Font.GothamBold
button.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = button

button.MouseButton1Click:Connect(function()
	local touchPart = workspace:FindFirstChild("Ungroup Me")
	if touchPart then
		touchPart = touchPart:FindFirstChild("RankGiverPads")
		if touchPart then
			touchPart = touchPart:FindFirstChild("Model")
			if touchPart then
				touchPart = touchPart:FindFirstChild("TouchPart")
			end
		end
	end
	
	if not touchPart then
		return
	end
	
	local savedPosition = humanoidRootPart.CFrame
	
	humanoidRootPart.CFrame = touchPart.CFrame + Vector3.new(0, 18, 0)
	
	wait(1)
	
	humanoidRootPart.CFrame = savedPosition
end)

-- ImA_Programmer404 waz here :]
