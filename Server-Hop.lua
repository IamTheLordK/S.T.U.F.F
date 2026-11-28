game:GetService("StarterGui"):SetCore("SendNotification", {Title = "[ Server hop ]", Text = "Searching for a server...", Duration = 50})

task.spawn(function()
 while task.wait() do
  local Servers = game:GetService("HttpService"):JSONDecode(request({Url = "https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true"}).Body).data or {}
  local Server = #Servers > 0 and Servers[math.random(#Servers)]
  if Server and Server.id ~= game.JobId then
   game:GetService("StarterGui"):SetCore("SendNotification", {Title = "[ Server hop ]", Text = "Server found!", Duration = 5})
   game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, Server.id)
   game:GetService("GuiService").ErrorMessageChanged:Wait()
  end
 end
end)
