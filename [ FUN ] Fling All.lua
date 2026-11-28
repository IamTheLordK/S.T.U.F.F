local Player = game:GetService("Players").LocalPlayer

workspace.FallenPartsDestroyHeight = 0/0

local Char = Player.Character if not Char then return end
local Root = Char:FindFirstChild("HumanoidRootPart") if not Root then return end
local Old = Root.CFrame

for _, Target in game:GetService("Players"):GetPlayers() do if Target == Player then continue end
 local TChar = Target.Character if not TChar then continue end
 local TRoot = TChar:FindFirstChild("HumanoidRootPart") if not TRoot then continue end
 sethiddenproperty(Root, "PhysicsRepRootRef", InstanceHandle.new(TRoot))

 local Flinging = true
 task.delay(0.5, function() Flinging = false end)

 while Flinging do game.RunService.PostSimulation:Wait()
  Char = Player.Character if not Char then continue end
  Root = Char:FindFirstChild("HumanoidRootPart") if not Root then continue end
  TChar = Target.Character if not TChar then continue end
  TRoot = TChar:FindFirstChild("HumanoidRootPart") if not TRoot then continue end

  local V = Root.Velocity
  Root.Velocity = Vector3.one * 2^63

  sethiddenproperty(Root, "PhysicsRepRootRef", InstanceHandle.new(TRoot))
  Root.CFrame = TRoot.CFrame

  TRoot.AssemblyLinearVelocity = Vector3.zero
  TRoot.AssemblyAngularVelocity = Vector3.zero

  game.RunService.PreRender:Wait()
  Root.Velocity = V
 end
end

Char = Player.Character if not Char then return end
Root = Char:FindFirstChild("HumanoidRootPart") if not Root then return end
Char.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
Root.CFrame = Old
