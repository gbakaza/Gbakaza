local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AkazaFreeze"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0,320,0,220)
Frame.Position = UDim2.new(0.5,-160,0.5,-110)
Frame.BackgroundColor3 = Color3.fromRGB(15,15,15)
Frame.BorderSizePixel = 0

Instance.new("UICorner",Frame).CornerRadius = UDim.new(0,12)

local Stroke = Instance.new("UIStroke")
Stroke.Parent = Frame
Stroke.Color = Color3.fromRGB(255,0,0)
Stroke.Thickness = 2

local Title = Instance.new("TextLabel")
Title.Parent = Frame
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundTransparency = 1
Title.Text = "AKAZA FREEZEE"
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.TextColor3 = Color3.fromRGB(255,255,255)

local Close = Instance.new("TextButton")
Close.Parent = Frame
Close.Size = UDim2.new(0,30,0,30)
Close.Position = UDim2.new(1,-35,0,5)
Close.Text = "X"
Close.Font = Enum.Font.GothamBold
Close.TextScaled = true
Close.BackgroundColor3 = Color3.fromRGB(170,0,0)
Close.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner",Close).CornerRadius = UDim.new(0,8)

local Freeze = Instance.new("TextButton")
Freeze.Parent = Frame
Freeze.Size = UDim2.new(0.9,0,0,45)
Freeze.Position = UDim2.new(0.05,0,0.30,0)
Freeze.BackgroundColor3 = Color3.fromRGB(35,35,35)
Freeze.Text = "FREEZE TRADE : OFF"
Freeze.TextColor3 = Color3.new(1,1,1)
Freeze.Font = Enum.Font.GothamBold
Freeze.TextScaled = true
Instance.new("UICorner",Freeze).CornerRadius = UDim.new(0,8)

local Force = Instance.new("TextButton")
Force.Parent = Frame
Force.Size = UDim2.new(0.9,0,0,45)
Force.Position = UDim2.new(0.05,0,0.58,0)
Force.BackgroundColor3 = Color3.fromRGB(35,35,35)
Force.Text = "FORCE ACCEPT : OFF"
Force.TextColor3 = Color3.new(1,1,1)
Force.Font = Enum.Font.GothamBold
Force.TextScaled = true
Instance.new("UICorner",Force).CornerRadius = UDim.new(0,8)

local freezeOn = false
Freeze.MouseButton1Click:Connect(function()
	freezeOn = not freezeOn
	Freeze.Text = "FREEZE TRADE : "..(freezeOn and "ON" or "OFF")
	Freeze.BackgroundColor3 = freezeOn and Color3.fromRGB(0,170,0) or Color3.fromRGB(35,35,35)
end)

local forceOn = false
Force.MouseButton1Click:Connect(function()
	forceOn = not forceOn
	Force.Text = "FORCE ACCEPT : "..(forceOn and "ON" or "OFF")
	Force.BackgroundColor3 = forceOn and Color3.fromRGB(0,170,0) or Color3.fromRGB(35,35,35)
end)

Close.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

local dragging = false
local dragStart
local startPos

Title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = Frame.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		Frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)
