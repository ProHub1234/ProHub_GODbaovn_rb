local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Player = Players.LocalPlayer
local Char = Player.Character or Player.CharacterAdded:Wait()
local HRP = Char:WaitForChild("HumanoidRootPart")
local Humanoid = Char:WaitForChild("Humanoid")

------------------ KEY SYSTEM ------------------
local KEY = "1234"

local KeyGui = Instance.new("ScreenGui", Player.PlayerGui)
KeyGui.ResetOnSpawn = false

local KF = Instance.new("Frame", KeyGui)
KF.Size = UDim2.fromScale(0.3,0.25)
KF.Position = UDim2.fromScale(0.35,0.35)
KF.BackgroundColor3 = Color3.fromRGB(20,20,20)
KF.Active = true
KF.Draggable = true
KF.BorderSizePixel = 0

local KS = Instance.new("UIStroke", KF)
KS.Thickness = 2
task.spawn(function()
	while task.wait() do
		KS.Color = Color3.fromHSV(tick()%5/5,1,1)
	end
end)

local KTitle = Instance.new("TextLabel", KF)
KTitle.Size = UDim2.fromScale(1,0.25)
KTitle.BackgroundTransparency = 1
KTitle.Text = "🔐 ENTER KEY"
KTitle.TextScaled = true
KTitle.TextColor3 = Color3.new(1,1,1)
KTitle.Font = Enum.Font.GothamBold

local KBox = Instance.new("TextBox", KF)
KBox.Size = UDim2.fromScale(0.8,0.25)
KBox.Position = UDim2.fromScale(0.1,0.35)
KBox.PlaceholderText = "Key..."
KBox.TextScaled = true
KBox.Font = Enum.Font.Gotham
KBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
KBox.TextColor3 = Color3.new(1,1,1)
KBox.BorderSizePixel = 0

local KBtn = Instance.new("TextButton", KF)
KBtn.Size = UDim2.fromScale(0.6,0.2)
KBtn.Position = UDim2.fromScale(0.2,0.65)
KBtn.Text = "VERIFY"
KBtn.TextScaled = true
KBtn.Font = Enum.Font.GothamBold
KBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
KBtn.TextColor3 = Color3.new(1,1,1)
KBtn.BorderSizePixel = 0

------------------ MAIN HUB ------------------
local HubGui, Main
local Opened = true

local function CreateHub()
	HubGui = Instance.new("ScreenGui", Player.PlayerGui)
	HubGui.ResetOnSpawn = false

	Main = Instance.new("Frame", HubGui)
	Main.Size = UDim2.fromScale(0.42,0.5)
	Main.Position = UDim2.fromScale(0.29,0.25)
	Main.BackgroundColor3 = Color3.fromRGB(15,15,15)
	Main.Active = true
	Main.Draggable = true
	Main.BorderSizePixel = 0

	local S = Instance.new("UIStroke", Main)
	S.Thickness = 2
	task.spawn(function()
		while task.wait() do
			S.Color = Color3.fromHSV(tick()%5/5,1,1)
		end
	end)

	local Title = Instance.new("TextLabel", Main)
	Title.Size = UDim2.fromScale(1,0.12)
	Title.BackgroundTransparency = 1
	Title.Text = "🔥 BLOX FRUITS PRO HUB"
	Title.TextScaled = true
	Title.TextColor3 = Color3.new(1,1,1)
	Title.Font = Enum.Font.GothamBold

	local function Btn(text,y)
		local b = Instance.new("TextButton", Main)
		b.Size = UDim2.fromScale(0.9,0.085)
		b.Position = UDim2.fromScale(0.05,y)
		b.Text = text
		b.TextScaled = true
		b.Font = Enum.Font.Gotham
		b.BackgroundColor3 = Color3.fromRGB(30,30,30)
		b.TextColor3 = Color3.new(1,1,1)
		b.BorderSizePixel = 0
		return b
	end

	local AutoFarmBtn = Btn("🔥 Auto Farm",0.14)
	local BringBtn    = Btn("🧲 Auto Bring Quái",0.24)
	local AimBtn      = Btn("🎯 Auto Aim",0.34)
	local AttackBtn   = Btn("⚔️ Auto Attack (Fast)",0.44)
	local TPSea1      = Btn("🌊 TP Sea 1",0.54)
	local TPSea2      = Btn("🌊 TP Sea 2",0.64)
	local TPSea3      = Btn("🌊 TP Sea 3",0.74)
	local ToggleBtn   = Btn("🔘 Đóng / Mở Hub",0.84)

	------------------ FEATURES ------------------local AutoFarm,Bring,Aim,Attack = false,false,false,false

	-- Auto Attack (FAST)
	task.spawn(function()
		while task.wait() do
			if Attack then
				pcall(function()
					for _,tool in pairs(Player.Backpack:GetChildren()) do
						if tool:IsA("Tool") then
							Humanoid:EquipTool(tool)
							tool:Activate()
						end
					end
				end)
			end
		end
	end)

	-- Auto Farm + Bring + Aim
	RunService.Heartbeat:Connect(function()
		if AutoFarm or Bring or Aim then
			for _,v in pairs(workspace.Enemies:GetChildren()) do
				if v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
					if Bring then
						v.HumanoidRootPart.CFrame = HRP.CFrame * CFrame.new(0,0,-3)
					end
					if AutoFarm then
						HRP.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
					end
					if Aim then
						HRP.CFrame = CFrame.new(
							HRP.Position,
							Vector3.new(
								v.HumanoidRootPart.Position.X,
								HRP.Position.Y,
								v.HumanoidRootPart.Position.Z
							)
						)
					end
					break
				end
			end
		end
	end)

	AutoFarmBtn.MouseButton1Click:Connect(function()
		AutoFarm = not AutoFarm
		AutoFarmBtn.Text = AutoFarm and "🔥 Auto Farm [ON]" or "🔥 Auto Farm [OFF]"
	end)

	BringBtn.MouseButton1Click:Connect(function()
		Bring = not Bring
		BringBtn.Text = Bring and "🧲 Auto Bring [ON]" or "🧲 Auto Bring [OFF]"
	end)

	AimBtn.MouseButton1Click:Connect(function()
		Aim = not Aim
		AimBtn.Text = Aim and "🎯 Auto Aim [ON]" or "🎯 Auto Aim [OFF]"
	end)

	AttackBtn.MouseButton1Click:Connect(function()
		Attack = not Attack
		AttackBtn.Text = Attack and "⚔️ Auto Attack [ON]" or "⚔️ Auto Attack [OFF]"
	end)

	-- Teleport Seas
	TPSea1.MouseButton1Click:Connect(function()
		HRP.CFrame = CFrame.new(1060,16,1547) -- Sea 1
	end)
	TPSea2.MouseButton1Click:Connect(function()
		HRP.CFrame = CFrame.new(-284,44,2167) -- Sea 2
	end)
	TPSea3.MouseButton1Click:Connect(function()
		HRP.CFrame = CFrame.new(-12548,337, -7483) -- Sea 3
	end)

	-- Toggle Hub
	ToggleBtn.MouseButton1Click:Connect(function()
		Opened = not Opened
		Main.Visible = Opened
	end)
end

------------------ VERIFY ------------------
KBtn.MouseButton1Click:Connect(function()
	if KBox.Text == KEY then
		KeyGui:Destroy()
		CreateHub()
	else
		KBtn.Text = "❌ WRONG KEY"
		task.wait(1)
		KBtn.Text = "VERIFY"
	end
end)
