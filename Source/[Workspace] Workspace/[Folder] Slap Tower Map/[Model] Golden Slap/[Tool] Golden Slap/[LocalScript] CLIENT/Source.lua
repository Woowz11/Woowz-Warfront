-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/wyButjTMhM)
-- Decompiled on 2025-05-30 08:44:11
-- Luau version 6, Types version 3
-- Time taken: 0.002340 seconds

local Parent_upvr = script.Parent
local var2_upvw = false
local var3_upvw = false
local var4_upvw = false
local AbilityActivateButton_upvr = Parent_upvr:WaitForChild("AbilityActivateButton")
AbilityActivateButton_upvr:WaitForChild("Button").MouseButton1Down:Connect(function() -- Line 10
	--[[ Upvalues[3]:
		[1]: var4_upvw (read and write)
		[2]: var3_upvw (read and write)
		[3]: Parent_upvr (readonly)
	]]
	if var4_upvw == true and var3_upvw == false then
		var3_upvw = true
		Parent_upvr:WaitForChild("Event"):FireServer("glove")
		wait(1000)
		var3_upvw = false
	end
end)
Parent_upvr.Equipped:Connect(function() -- Line 20
	--[[ Upvalues[2]:
		[1]: var4_upvw (read and write)
		[2]: AbilityActivateButton_upvr (readonly)
	]]
	var4_upvw = true
	AbilityActivateButton_upvr.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
end)
Parent_upvr.Unequipped:Connect(function() -- Line 24
	--[[ Upvalues[3]:
		[1]: var4_upvw (read and write)
		[2]: AbilityActivateButton_upvr (readonly)
		[3]: Parent_upvr (readonly)
	]]
	var4_upvw = false
	AbilityActivateButton_upvr.Parent = Parent_upvr
end)
local var10_upvw = false
Parent_upvr.Activated:Connect(function() -- Line 28
	--[[ Upvalues[3]:
		[1]: var10_upvw (read and write)
		[2]: Parent_upvr (readonly)
		[3]: var2_upvw (read and write)
	]]
	if var10_upvw == false then
		var10_upvw = true
		game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):LoadAnimation(Parent_upvr:WaitForChild("Swing")):Play()
		var2_upvw = true
		wait(Parent_upvr:WaitForChild("Speed").Value / 2.25)
		var2_upvw = false
		wait(Parent_upvr:WaitForChild("Speed").Value - Parent_upvr:WaitForChild("Speed").Value / 2.25)
		var10_upvw = false
	end
end)
game.Players.LocalPlayer:GetMouse().KeyDown:Connect(function(arg1) -- Line 41
	--[[ Upvalues[3]:
		[1]: var4_upvw (read and write)
		[2]: var3_upvw (read and write)
		[3]: Parent_upvr (readonly)
	]]
	if arg1 == 'e' and var4_upvw == true and var3_upvw == false then
		var3_upvw = true
		Parent_upvr:WaitForChild("Event"):FireServer("glove")
		wait(1000)
		var3_upvw = false
	end
end)
Parent_upvr:WaitForChild("Handle").Touched:Connect(function(arg1) -- Line 53
	--[[ Upvalues[2]:
		[1]: var2_upvw (read and write)
		[2]: Parent_upvr (readonly)
	]]
	if var2_upvw == true and arg1.Parent:FindFirstChildOfClass("Humanoid") then
		var2_upvw = false
		Parent_upvr:WaitForChild("Event"):FireServer("slash", arg1.Parent, game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart").CFrame.LookVector * Parent_upvr:WaitForChild("Power").Value)
	end
end)