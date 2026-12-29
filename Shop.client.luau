local Players = game:GetService("Players")
local effects = require(script.Parent:WaitForChild("ButtonFx"))
local screen = Instance.new("ScreenGui")
screen.Name = "TrailShop"
screen.ResetOnSpawn = false
screen.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.Size = UDim2.new(0.9, 0, 0, 272)
panel.BackgroundColor3 = Color3.fromRGB(20, 25, 42)
panel.Parent = screen
Instance.new("UISizeConstraint", panel).MaxSize = Vector2.new(380, 272)
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 18)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, 0, 0, 66)
title.Text = "Trail shop  /  Try a color"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = panel

local colors = {
	{"Seafoam", Color3.fromRGB(104, 238, 200)},
	{"Apricot", Color3.fromRGB(255, 190, 127)},
	{"Lilac", Color3.fromRGB(198, 173, 255)},
}
for index, item in colors do
	local button = Instance.new("TextButton")
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Position = UDim2.new(0.5, 0, 0, 90 + (index - 1) * 62)
	button.Size = UDim2.new(1, -48, 0, 48)
	button.BackgroundColor3 = item[2]
	button.TextColor3 = panel.BackgroundColor3
	button.Text = item[1]
	button.TextSize = 17
	button.Font = Enum.Font.GothamBold
	button.AutoButtonColor = false
	button.Selectable = true
	button.Parent = panel
	Instance.new("UICorner", button).CornerRadius = UDim.new(0, 12)
	effects.attach(button)
	button.Activated:Connect(function()
		title.Text = "Selected  /  " .. item[1]
		title.TextColor3 = item[2]
	end)
end
