local GamepassID = 1214182364
local MarketplaceService = game:GetService("MarketplaceService")

script.Parent.Touched:Connect(function(hit)
	if hit.Parent:FindFirstChild("Humanoid") then
		local plr = game.Players:GetPlayerFromCharacter(hit.Parent)
		MarketplaceService:PromptGamePassPurchase(plr,GamepassID)
	end
end)