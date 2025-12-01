local part = script.Parent
local damage = 100

local function onTouch(hit)
	local humanoid = hit.Parent:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid:TakeDamage(damage)
	end
end

part.Touched:Connect(onTouch)