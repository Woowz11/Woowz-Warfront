script.Parent.Touched:Connect(function(player)
	if (player.Parent:FindFirstChild("Humanoid") ~= nil) then
		local sound = Instance.new("Sound", script.Parent)
		sound.SoundId = "rbxassetid://4525871712"
		sound:Play()
		script.Parent.Transparency = 1
		script.Disabled = true
		wait(sound.TimeLength)
		sound:remove()
		script.Parent:remove()
	end
end)