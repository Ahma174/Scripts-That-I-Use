local badgeId = ...
local player = game.Players.LocalPlayer
local developerName = game:GetService("Players"):GetNameFromUserIdAsync(game.CreatorId)
local response = game:HttpGet("https://api.roblox.com/marketplace/productinfo?assetId="..badgeId)
local data = game:GetService("HttpService"):JSONDecode(response)
local badgeName = data.Name or "Unknown Badge"

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "Badge Awarded";
    Text = player.Name.." won "..developerName.."'s "..badgeName.." award!";
    Duration = 5;
    Icon = "rbxassetid://7577357898";
})
