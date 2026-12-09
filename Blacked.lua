--// Services & Definitions
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local plr = Players.LocalPlayer

--// ScreenGui
local ui = Instance.new("ScreenGui")
ui.Name = "fax"
ui.ResetOnSpawn = false
ui.Parent = plr:WaitForChild("PlayerGui")

--// Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 500)
frame.Position = UDim2.fromOffset(50, 50)
frame.BackgroundTransparency = 0.4
frame.Active = true
frame.Parent = ui

local title = Instance.new("TextLabel")
title.Parent = frame
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextStrokeTransparency = 0
title.Text = "BLACKED v0.1 by @retelile"
title.Position = UDim2.fromOffset(75, -15)
title.Size = UDim2.fromOffset(200, 25) -- Adjusted width so text fits nicely
title.TextSize = 35

-- Modern dragging
local drag = Instance.new("UIDragDetector")
drag.Parent = frame

--// Template Button
local button1 = Instance.new("TextButton")
button1.Size = UDim2.fromOffset(180, 50)
button1.BackgroundTransparency = 0.3
button1.Text = "Example"
button1.Visible = false
button1.Parent = frame



--// Magneto Button
local magneto = button1:Clone()
magneto.Visible = true
magneto.Text = "Magneto/Telekinesis"
magneto.Parent = frame 
magneto.Position = UDim2.fromOffset(60, 30)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local plr = Players.LocalPlayer

magneto.MouseButton1Click:Connect(function()
	local backpack = plr:WaitForChild("Backpack")
	local character = plr.Character

	if backpack:FindFirstChild("Telekinesis") or (character and character:FindFirstChild("Telekinesis")) then
		return
	end

	local mouse = plr:GetMouse()
	local tool = Instance.new("Tool")
	tool.Name = "Telekinesis"
	tool.RequiresHandle = false
	tool.Parent = backpack

	local heldPart = nil
	local attachment = nil
	local alignPos = nil
	local alignOri = nil

	local holdDistance = 20
	local verticalOffset = 0

	local function releasePart()
		if alignPos then alignPos:Destroy() alignPos = nil end
		if alignOri then alignOri:Destroy() alignOri = nil end
		if attachment then attachment:Destroy() attachment = nil end
		if heldPart and heldPart.Parent then

			heldPart.AssemblyLinearVelocity = Vector3.zero
			heldPart.AssemblyAngularVelocity = Vector3.zero
		end
		heldPart = nil
		verticalOffset = 0
	end

	tool.Activated:Connect(function()
		if heldPart then
			releasePart()
			return
		end

		local target = mouse.Target
		if target and not target.Anchored and not target:IsDescendantOf(plr.Character) then

			local root = target.AssemblyRootPart or target
			if root.Anchored then return end

			heldPart = root

			local camPos = workspace.CurrentCamera.CFrame.Position
			holdDistance = math.clamp((root.Position - camPos).Magnitude, 10, 45)
			verticalOffset = 0

			local totalMass = math.max(root.AssemblyMass, 1)
			local safeForce = totalMass * 600

			attachment = Instance.new("Attachment")
			attachment.Name = "TelekinesisAttachment"
			attachment.Parent = heldPart

			alignPos = Instance.new("AlignPosition")
			alignPos.Name = "TelekinesisPos"
			alignPos.Mode = Enum.PositionAlignmentMode.OneAttachment
			alignPos.Attachment0 = attachment
			alignPos.ApplyAtCenterOfMass = true
			alignPos.MaxForce = safeForce
			alignPos.MaxVelocity = 80 
			alignPos.Responsiveness = 18
			alignPos.Parent = heldPart

			alignOri = Instance.new("AlignOrientation")
			alignOri.Name = "TelekinesisOri"
			alignOri.Mode = Enum.OrientationAlignmentMode.OneAttachment
			alignOri.Attachment0 = attachment
			alignOri.MaxTorque = totalMass * 400
			alignOri.Responsiveness = 12
			alignOri.CFrame = heldPart.CFrame
			alignOri.Parent = heldPart
		end
	end)

	tool.Unequipped:Connect(releasePart)

	local connection
	connection = RunService.Heartbeat:Connect(function(dt)
		if not tool.Parent then
			releasePart()
			connection:Disconnect()
			return
		end

		if heldPart and heldPart.Parent and alignPos then
			if not UserInputService:GetFocusedTextBox() then
				local speed = 25 * dt
				if UserInputService:IsKeyDown(Enum.KeyCode.E) then
					verticalOffset = math.clamp(verticalOffset + speed, -40, 60)
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
					verticalOffset = math.clamp(verticalOffset - speed, -40, 60)
				end
			end

			local cam = workspace.CurrentCamera
			local ray = cam:ScreenPointToRay(mouse.X, mouse.Y)
			local targetPosition = ray.Origin + (ray.Direction * holdDistance) + Vector3.new(0, verticalOffset, 0)

			alignPos.Position = targetPosition

			local vel = heldPart.AssemblyLinearVelocity
			if vel.Magnitude > 100 then
				heldPart.AssemblyLinearVelocity = vel.Unit * 100
			end
		elseif heldPart then
			releasePart()
		end
	end)
end)



--// IY button

local iy = button1:Clone()
iy.Parent = frame
iy.Visible = true
iy.Text = "Infinite Yield"
iy.Position = UDim2.fromOffset(60, 100)

iy.MouseButton1Click:Connect(function()
 loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

local dex = button1:Clone()
dex.Parent = frame
dex.Visible = true
dex.Text = "DexC"
dex.Position = UDim2.fromOffset(60, 170)

dex.MouseButton1Click:Connect(function()
 loadstring(game:HttpGet("https://raw.githubusercontent.com/retelile/DexC/main/DexC.lua"))()
end)


local remotes = button1:Clone()
remotes.Parent = frame
remotes.Visible = true
remotes.Text = "Fire All Remotes Ingame"
remotes.Position = UDim2.fromOffset(60, 240)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

remotes.MouseButton1Click:Connect(function()
	local containers = {ReplicatedStorage, playerGui}

	for _, container in ipairs(containers) do
		for _, item in ipairs(container:GetDescendants()) do
			if item:IsA("RemoteEvent") then
				item:FireServer()
				print(item.Name .. " Is Fired!")
			end
		end
	end
end)

local hat = button1:Clone()
local rs = game:GetService("RunService")
hat.Parent = frame
hat.Visible = true
hat.Text = "Penis"
hat.Position = UDim2.fromOffset(60, 310)
hat.MouseButton1Click:Connect(function()
 if game.GameId == 155615604 then
  hat:Destroy()
end

	local character = plr.Character
	if not character then return end

	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end

	for _, accessory in ipairs(character:GetChildren()) do
		if accessory:IsA("Accessory") then
			local handle = accessory:FindFirstChild("Handle")
			if handle then
				local weld = handle:FindFirstChildOfClass("Weld")
				if weld then
					weld:Destroy()
				end

				handle.CanCollide = false

				rs.RenderStepped:Connect(function()
					handle.CFrame = rootPart.CFrame * CFrame.new(0, -1, -0.9)
				end)
			end
		end
	end
end)


local hat2 = button1:Clone()

 if game.GameId == 155615604 then
  hat2.Visible = true
end

hat2.Parent = frame
hat2.Visible = true
hat2.Text = "Penis / Prison Life (buy ak-47 first)"
hat2.Position = UDim2.fromOffset(60, 310)
hat2.MouseButton1Click:Connect(function()
	local character = plr.Character
	if not character then return end

	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end

	for _, gun in ipairs(character:GetChildren()) do
		if gun:IsA("Tool") and gun.Name == "AK-47" then
			local targetPart = gun:FindFirstChild("Meshes/AK47_7")
			if targetPart then
				for _, part in ipairs(gun:GetDescendants()) do
					if part:IsA("BasePart") then
						part.CanCollide = false
						part.Massless = true
					end
				end

				for _, joint in ipairs(character:GetDescendants()) do
					if joint:IsA("WeldConstraint") or joint:IsA("JointInstance") then
						if joint.Part0 == targetPart or joint.Part1 == targetPart then
							joint:Destroy()
						end
					end
				end

				local conn
				conn = rs.RenderStepped:Connect(function()
					if not gun.Parent or not targetPart.Parent then
						conn:Disconnect()
						return
					end
					targetPart.CFrame = rootPart.CFrame * CFrame.new(0, -1, -1.7) 
                    
				end)
			end
		end
	end
end)

local fly = button1:Clone()


fly.Parent = frame
fly.Visible = true
fly.Text = "SeatPart Flight"
fly.Position = UDim2.fromOffset(60, 380)

fly.MouseButton1Click:Connect(function()

local spart = plr.Character.Humanoid.SeatPart

if spart == nil then return end

local attachment = Instance.new("Attachment", spart)
local linear = Instance.new("LinearVelocity", spart)
linear.Attachment0 = attachment
linear.MaxForce = math.huge
linear.ForceLimitsEnabled = false
linear.RelativeTo = Enum.ActuatorRelativeTo.Attachment0
linear.VectorVelocity = Vector3.new(0, 5, -300)
end)
