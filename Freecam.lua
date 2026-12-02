local Input = game:GetService("UserInputService")
local Player = game:GetService("Players").LocalPlayer

local Speed = 100
local Scroll = 20

local Enabled = false
local Look = Vector3.zero
local Zoom = 0
local OldMax

game:GetService("ContextActionService"):BindAction("Freecam",function(_,v)
 if v ~= Enum.UserInputState.Begin or not (Input.TouchEnabled or Input:IsKeyDown(Enum.KeyCode.LeftControl)) then return Enum.ContextActionResult.Pass end
 Enabled, Zoom = not Enabled, 0
 if Enabled then
  OldMax = Player.CameraMaxZoomDistance
  while Enabled and Player.CameraMaxZoomDistance > Player.CameraMinZoomDistance do task.wait()
   Player.CameraMaxZoomDistance = math.max(Player.CameraMinZoomDistance, math.min(Player.CameraMaxZoomDistance, (workspace.CurrentCamera.CFrame.Position - workspace.CurrentCamera.Focus.Position).Magnitude) * 0.9)
  end
  task.wait(0.25)
 else Player.CameraMaxZoomDistance = OldMax end
 workspace.CurrentCamera.CameraType = Enabled and Enum.CameraType.Scriptable or Enum.CameraType.Custom
 Input.MouseBehavior = Enabled and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
 if not Enabled then return end

 local Target = workspace.CurrentCamera.CFrame
 repeat
  local Step = task.wait()
  local Char = Player.Character if not Char then continue end
  local Root = Char:FindFirstChild("HumanoidRootPart") if not Root then continue end
  Root.Anchored = Enabled
  if Enabled then
   local Pitch, Yaw = Target:ToOrientation()
   Target = CFrame.fromOrientation(
    math.clamp(Pitch - (Input:GetMouseDelta().Y + Look.Y) * UserSettings():GetService("UserGameSettings").MouseSensitivity * math.rad(0.5) * 0.77, -1.5, 1.5),
    Yaw - (Input:GetMouseDelta().X + Look.X) * UserSettings():GetService("UserGameSettings").MouseSensitivity * math.rad(0.5),
    0) + Target.Position + Target.LookVector * Zoom * 0.1 + (CFrame.fromAxisAngle(Target.RightVector, Pitch) * Char.Humanoid.MoveDirection + Vector3.new(0, (Input:IsKeyDown(Enum.KeyCode.Space) and 1 or 0) - (Input:IsKeyDown(Enum.KeyCode.LeftShift) and 1 or 0), 0)) * Speed * Step
   workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(Target, 0.25)
   Look, Zoom = Vector3.zero, Zoom * 0.9
  end
 until not Enabled
end,true,Enum.KeyCode.E)
game:GetService("ContextActionService"):SetTitle("Freecam","Freecam")

Input.InputChanged:Connect(function(v,p)
 if not Enabled then return end
 if v.UserInputType == Enum.UserInputType.Touch and not p then Look += v.Delta end
 if v.UserInputType == Enum.UserInputType.MouseWheel then Zoom += v.Position.Z * Scroll end
end)
