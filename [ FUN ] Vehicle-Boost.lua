--Ctrl+E toggles the boost. Boost = target speed (studs/s), Accel = max acceleration (studs/s²)
local Boost = 150
local Accel = 100

local Box = Instance.new("TextBox", Instance.new("ScreenGui", gethui()))

Box.Size = UDim2.new(0,100,0,25)
Box.Position = UDim2.new(0,10,0,10)
Box.BackgroundColor3 = Color3.fromRGB(15,15,15)
Box.TextColor3 = Color3.fromRGB(200,200,200)
Box.Font = Enum.Font.Code
Box.TextSize = 14
Box.Text = tostring(Boost)
Box.PlaceholderText = "Boost"

Box.FocusLost:Connect(function() Boost = tonumber(Box.Text) or Boost end)

game:GetService("UserInputService").InputBegan:Connect(function(v)
 if v.KeyCode == Enum.KeyCode.E and (game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftControl) or game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.RightControl)) then Box:SetAttribute("On", not Box:GetAttribute("On")) end
end)

game.RunService.Heartbeat:Connect(function(dt)
 if not Box:GetAttribute("On") then return end
 local Char = game:GetService("Players").LocalPlayer.Character if not Char then return end
 local Humanoid = Char:FindFirstChild("Humanoid") if not Humanoid then return end
 local Seat = Humanoid.SeatPart if not Seat then return end
 if (Seat:IsA("VehicleSeat") and Seat.ThrottleFloat or Humanoid.MoveDirection:Dot(Seat.CFrame.LookVector)) <= 0 then return end
 Seat:ApplyImpulse(Seat.CFrame.LookVector * Seat.AssemblyMass * math.clamp(Boost - Seat.AssemblyLinearVelocity:Dot(Seat.CFrame.LookVector), 0, Accel * dt))
end)
