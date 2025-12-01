function newSound(id)
	local sound = Instance.new("Sound", script.Parent["Floppa cube"])
	sound.SoundId = id
	return sound
end

script.Parent["Floppa cube"].ClickDetector.MouseClick:Connect(function()
	local meow = newSound("rbxassetid://8772968188")
	local money = script.Parent.money:Clone()
	money.Parent = workspace
	money.Script.Disabled = false
	money.Money:Destroy()
	money.Position = script.Parent["Floppa cube"].Position
	meow:Play()
	wait(meow.TimeLength * 2)
	meow:Destroy()
end)

local velocity = Instance.new("BodyAngularVelocity", script.Parent["Floppa cube"])
while wait(math.random(2, 3)) do
	velocity.AngularVelocity = Vector3.new(math.random(-7, 7), 0, math.random(-7, 7))
end