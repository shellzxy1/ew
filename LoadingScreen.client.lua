-- LocalScript: ponlo dentro de ReplicatedFirst en Roblox Studio.
-- Pantalla negra con un círculo de carga girando en la esquina inferior derecha.

local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local gui = Instance.new("ScreenGui")
gui.Name = "LoadingScreen"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 1000

local background = Instance.new("Frame")
background.Size = UDim2.fromScale(1, 1)
background.BackgroundColor3 = Color3.new(0, 0, 0)
background.BorderSizePixel = 0
background.Parent = gui

local spinner = Instance.new("Frame")
spinner.AnchorPoint = Vector2.new(1, 1)
spinner.Position = UDim2.new(1, -30, 1, -30)
spinner.Size = UDim2.fromOffset(40, 40)
spinner.BackgroundTransparency = 1
spinner.Parent = background

Instance.new("UICorner", spinner).CornerRadius = UDim.new(0.5, 0)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.new(1, 1, 1)
stroke.Thickness = 4
stroke.Parent = spinner

-- El degradado oculta parte del aro para que parezca un arco girando
local gradient = Instance.new("UIGradient")
gradient.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.5001, 1),
	NumberSequenceKeypoint.new(1, 1),
})
gradient.Parent = stroke

gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
ReplicatedFirst:RemoveDefaultLoadingScreen()

local spin = RunService.RenderStepped:Connect(function(dt)
	spinner.Rotation = (spinner.Rotation + dt * 360) % 360
end)

if not game:IsLoaded() then
	game.Loaded:Wait()
end
task.wait(1) -- un segundo extra para que no parpadee si carga muy rápido

local info = TweenInfo.new(0.5)
TweenService:Create(background, info, { BackgroundTransparency = 1 }):Play()
local fade = TweenService:Create(stroke, info, { Transparency = 1 })
fade:Play()
fade.Completed:Wait()

spin:Disconnect()
gui:Destroy()
