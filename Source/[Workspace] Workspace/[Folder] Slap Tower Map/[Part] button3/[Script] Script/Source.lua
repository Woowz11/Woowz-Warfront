local triggerPart = game.Workspace:WaitForChild("button3")
local disappearingPart = game.Workspace:WaitForChild("Pyong3")
local debounce = true

triggerPart.Touched:Connect(function(hit)
	local humanoid = hit.Parent:FindFirstChildWhichIsA("Humanoid")
	if humanoid and debounce then
		debounce = false

		triggerPart.BrickColor = BrickColor.new("Really red")

		disappearingPart.Transparency = 1
		disappearingPart.CanCollide = false

		wait(5)

		triggerPart.BrickColor = BrickColor.new("Lime green")

		disappearingPart.Transparency = 0
		disappearingPart.CanCollide = true

		debounce = true
	end
end)