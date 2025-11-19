-- Complete Script (Place inside StarterPlayerScripts)

local Players = game:GetService("Players")  
local LocalPlayer = Players.LocalPlayer  
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()  
local Humanoid = Character:WaitForChild("Humanoid")

-- GUI Creation  
local ScreenGui = Instance.new("ScreenGui")  
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")  
ScreenGui.Name = "FootballFusionGUI"

local MainFrame = Instance.new("Frame")  
MainFrame.Parent = ScreenGui  
MainFrame.Size = UDim2.new(0.4, 0, 0.3, 0)  
MainFrame.Position = UDim2.new(0.3, 0, 0.35, 0)  
MainFrame.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)

local TitleLabel = Instance.new("TextLabel")  
TitleLabel.Parent = MainFrame  
TitleLabel.Size = UDim2.new(1, 0, 0.1, 0)  
TitleLabel.Text = "Football Fusion - Enhancements"  
TitleLabel.Font = Enum.Font.SourceSansBold  
TitleLabel.TextScaled = true  
TitleLabel.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)  
TitleLabel.TextColor3 = Color3.new(1, 1, 1)

local CatchingRangeLabel = Instance.new("TextLabel")  
CatchingRangeLabel.Parent = MainFrame  
CatchingRangeLabel.Size = UDim2.new(0.4, 0, 0.1, 0)  
CatchingRangeLabel.Position = UDim2.new(0, 0, 0.15, 0)  
CatchingRangeLabel.Text = "Catching Range"  
CatchingRangeLabel.Font = Enum.Font.SourceSans  
CatchingRangeLabel.TextScaled = true  
CatchingRangeLabel.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)  
CatchingRangeLabel.TextColor3 = Color3.new(1, 1, 1)

local CatchingRangeSlider = Instance.new("Slider")  
CatchingRangeSlider.Parent = MainFrame  
CatchingRangeSlider.Size = UDim2.new(0.6, 0, 0.1, 0)  
CatchingRangeSlider.Position = UDim2.new(0.2, 0, 0.25, 0)  
CatchingRangeSlider.Min = 10  
CatchingRangeSlider.Max = 200  
CatchingRangeSlider.Value = 100

local SpeedModifierLabel = Instance.new("TextLabel")  
SpeedModifierLabel.Parent = MainFrame  
SpeedModifierLabel.Size = UDim2.new(0.4, 0, 0.1, 0)  
SpeedModifierLabel.Position = UDim2.new(0, 0, 0.4, 0)  
SpeedModifierLabel.Text = "Speed Modifier"  
SpeedModifierLabel.Font = Enum.Font.SourceSans  
SpeedModifierLabel.TextScaled = true  
SpeedModifierLabel.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)  
SpeedModifierLabel.TextColor3 = Color3.new(1, 1, 1)

local SpeedModifierSlider = Instance.new("Slider")  
SpeedModifierSlider.Parent = MainFrame  
SpeedModifierSlider.Size = UDim2.new(0.6, 0, 0.1, 0)  
SpeedModifierSlider.Position = UDim2.new(0.2, 0, 0.5, 0)  
SpeedModifierSlider.Min = 1  
SpeedModifierSlider.Max = 5  
SpeedModifierSlider.Value = 1

local AlwaysCatchButton = Instance.new("ToggleButton")  
AlwaysCatchButton.Parent = MainFrame  
AlwaysCatchButton.Size = UDim2.new(0.4, 0, 0.1, 0)  
AlwaysCatchButton.Position = UDim2.new(0, 0, 0.65, 0)  
AlwaysCatchButton.Text = "Always Catch"

-- Variable Initialization  
local catchRange = 100  
local speedModifier = 1  
local alwaysCatch = false

-- Event Handling  
CatchingRangeSlider.Changed:Connect(function()  
catchRange = CatchingRangeSlider.Value  
print("Catching Range updated to: " .. catchRange)  
end)

SpeedModifierSlider.Changed:Connect(function()  
speedModifier = SpeedModifierSlider.Value  
Humanoid.WalkSpeed = 16 * speedModifier  
print("Speed Modifier updated to: " .. speedModifier)  
end)

AlwaysCatchButton.Changed:Connect(function()  
alwaysCatch = AlwaysCatchButton.Value  
print("Always Catch toggled to: " .. alwaysCatch)  
end)

-- Always Catch Logic  
local function AlwaysCatchLogic()  
if alwaysCatch then  
local closestBall = nil  
local closestDistance = math.huge

for i, part in pairs(workspace:GetDescendants()) do  
if part:IsA("Part") and part.Name == "Football" then  
local distance = (Character.HumanoidRootPart.Position - part.Position).Magnitude  
if distance < closestDistance then  
closestDistance = distance  
closestBall = part  
end  
end  
end

if closestBall then  
local direction = (closestBall.Position - Character.HumanoidRootPart.Position).Unit  
local predictionTime = closestDistance / closestBall.Velocity.Magnitude  
local predictedPosition = closestBall.Position + closestBall.Velocity * predictionTime

Character.Humanoid:SetState(Enum.HumanoidStateType.Jumping)  
local interceptVector = (predictedPosition - Character.HumanoidRootPart.Position).Unit  
Character.Humanoid.MoveDirection = interceptVector * 20  
end  
end

game:GetService("RunService").Heartbeat:Connect(function()  
AlwaysCatchLogic()  
end)  
