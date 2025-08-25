local player = game.Players.LocalPlayer
local badgeId = ...
local developerName = game:GetService("Players"):GetNameFromUserIdAsync(game.CreatorId)
local badgeInfo = game:GetService("BadgeService"):GetBadgeInfoAsync(game.CreatorId, badgeId)
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "Badge Awarded";
    Text = player.Name.." won "..developerName.."'s "..badgeInfo.Name.." award!";
    Duration = 5;
    Icon = "rbxassetid://7577357898";
})
