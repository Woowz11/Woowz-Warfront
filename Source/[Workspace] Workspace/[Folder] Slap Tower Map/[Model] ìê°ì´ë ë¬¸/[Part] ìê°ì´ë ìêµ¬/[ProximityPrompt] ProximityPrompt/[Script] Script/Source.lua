local TeleportService = game:GetService("TeleportService")
local proximityPrompt = script.Parent
local placeID = 86082995079744 -- ID игры, куда телепортируем

proximityPrompt.Triggered:Connect(function(player)
	TeleportService:Teleport(placeID, player)
end)