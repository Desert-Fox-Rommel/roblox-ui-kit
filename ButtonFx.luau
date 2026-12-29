--!strict
local ButtonFx = {}

function ButtonFx.target(hovered: boolean, selected: boolean, pressed: boolean): number
	if pressed then return 0.95 end
	return if hovered or selected then 1.04 else 1
end

function ButtonFx.attach(button: GuiButton): () -> ()
	assert(not button:FindFirstChildOfClass("UIScale"), "Button already has a UIScale")
	local service = game:GetService("TweenService")
	local scale = Instance.new("UIScale")
	scale.Parent = button
	local hovered = false
	local selected = game:GetService("GuiService").SelectedObject == button
	local pressed = false
	local current: Tween? = nil
	local connections: {RBXScriptConnection} = {}
	local detached = false

	local function update()
		if detached then return end
		if current then current:Cancel() end
		local goal = ButtonFx.target(hovered, selected, pressed)
		local tween = service:Create(scale, TweenInfo.new(0.12, Enum.EasingStyle.Quad), {Scale = goal})
		current = tween
		tween:Play()
	end

	local function detach()
		if detached then return end
		detached = true
		for _, connection in connections do connection:Disconnect() end
		if current then current:Cancel() end
		scale:Destroy()
	end

	table.insert(connections, button.MouseEnter:Connect(function()
		hovered = true
		update()
	end))
	table.insert(connections, button.MouseLeave:Connect(function()
		hovered = false
		update()
	end))
	table.insert(connections, button.SelectionGained:Connect(function()
		selected = true
		update()
	end))
	table.insert(connections, button.SelectionLost:Connect(function()
		selected = false
		update()
	end))
	local pulse = 0
	table.insert(connections, button.Activated:Connect(function()
		pulse += 1
		local id = pulse
		pressed = true
		update()
		task.delay(0.12, function()
			if id == pulse then
				pressed = false
				update()
			end
		end)
	end))
	table.insert(connections, button.Destroying:Connect(detach))
	update()
	return detach
end

return ButtonFx
