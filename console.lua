-- Roblox Console Button
-- Floating round button on the right side of screen

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ConsoleButton"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Try to parent to CoreGui, fallback to PlayerGui
local success = pcall(function()
    screenGui.Parent = game:GetService("CoreGui")
end)

if not success then
    screenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- Create the button frame
local button = Instance.new("ImageButton")
button.Name = "ConsoleButton"
button.AnchorPoint = Vector2.new(1, 0.5)
button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
button.BorderSizePixel = 0
button.Position = UDim2.new(1, -20, 0.5, 0)
button.Size = UDim2.fromOffset(60, 60)
button.AutoButtonColor = false
button.Parent = screenGui

-- Add corner radius
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = button

-- Add stroke
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = 2
stroke.Transparency = 0.7
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = button

-- Add icon (terminal/console icon)
local icon = Instance.new("TextLabel")
icon.Name = "Icon"
icon.BackgroundTransparency = 1
icon.Size = UDim2.fromScale(1, 1)
icon.Font = Enum.Font.GothamBold
icon.Text = ">"
icon.TextColor3 = Color3.fromRGB(255, 255, 255)
icon.TextSize = 28
icon.TextTransparency = 0.2
icon.Parent = button

-- Dragging functionality
local dragging = false
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    button.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

button.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = button.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

button.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Hover effects
button.MouseEnter:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    }):Play()
    
    TweenService:Create(stroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        Transparency = 0.3
    }):Play()
    
    TweenService:Create(icon, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        TextTransparency = 0
    }):Play()
end)

button.MouseLeave:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    }):Play()
    
    TweenService:Create(stroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        Transparency = 0.7
    }):Play()
    
    TweenService:Create(icon, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        TextTransparency = 0.2
    }):Play()
end)

-- Click effect
button.MouseButton1Down:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
        Size = UDim2.fromOffset(55, 55)
    }):Play()
end)

button.MouseButton1Up:Connect(function()
    TweenService:Create(button, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
        Size = UDim2.fromOffset(60, 60)
    }):Play()
end)

-- Open console on click
button.MouseButton1Click:Connect(function()
    local success, err = pcall(function()
        StarterGui:SetCore("DevConsoleVisible", true)
    end)
    
    if not success then
        warn("Failed to open console:", err)
        -- Alternative method for some executors
        pcall(function()
            game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Visible = true
        end)
    end
end)

-- Entrance animation
button.Size = UDim2.fromOffset(0, 0)
button.BackgroundTransparency = 1
icon.TextTransparency = 1
stroke.Transparency = 1

wait(0.1)

TweenService:Create(button, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.fromOffset(60, 60),
    BackgroundTransparency = 0
}):Play()

TweenService:Create(icon, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
    TextTransparency = 0.2
}):Play()

TweenService:Create(stroke, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
    Transparency = 0.7
}):Play()

print("[Console Button] Loaded! Click the button to open the console.")
print("[Console Button] You can drag the button to reposition it.")
