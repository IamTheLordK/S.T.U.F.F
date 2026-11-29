-- "E" for impulse.
local Char = game.Players.LocalPlayer.Character
local Root = Char.HumanoidRootPart
local Clone = Root:Clone()
local Speed = Vector3.zero
local Dir = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1)
local Angle = 0

Root.Parent = Clone
Root.RootJoint.Part0 = nil
Clone.Parent = Char
Char.Humanoid.AutoRotate = false

local Animation = Instance.new("Animation")
Animation.AnimationId = "rbxassetid://180391962"
local Track = Char.Humanoid:LoadAnimation(Animation)
Track:Play(0, 1, 0)
Track.TimePosition = 1

game:GetService("UserInputService").InputBegan:Connect(function(v, p)
 if p or v.KeyCode ~= Enum.KeyCode.E then return end
 Speed += Char.Humanoid.MoveDirection * 100
end)

while Char.Parent do local v = game.RunService.PostSimulation:Wait()
 if Char.Humanoid.MoveDirection.Magnitude > 0 then Dir = Dir:Lerp(Char.Humanoid.MoveDirection, 1 - math.exp(-10 * v))
  if Dir.Magnitude < 0.1 then Dir = Char.Humanoid.MoveDirection end
 end
 Angle += Clone.AssemblyLinearVelocity:Dot(Dir.Unit) * v / 3
 Clone.RootJoint.C0 = Clone.CFrame.Rotation:Inverse() * CFrame.lookAt(Vector3.zero, Dir.Unit:Cross(Vector3.yAxis)) * CFrame.Angles(0, 0, Angle) * Clone.RootJoint.C1

 Speed = Speed:Lerp(Char.Humanoid.MoveDirection * 30, 1 - math.exp(-5 * v))
 Clone.AssemblyLinearVelocity = Vector3.new(Speed.X, Clone.AssemblyLinearVelocity.Y, Speed.Z)

 Root.CFrame = Char.Torso.CFrame
 Root.AssemblyLinearVelocity = Clone.AssemblyLinearVelocity
end
