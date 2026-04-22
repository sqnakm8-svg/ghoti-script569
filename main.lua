-- إنشاء الواجهة البرمجية (GUI)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local ToggleButton = Instance.new("TextButton")
local UICorner = Instance.new("UICorner")

-- إعدادات الواجهة (صغيرة وقابلة للتحريك)
ScreenGui.Parent = game.CoreGui
MainFrame.Name = "AutoParryFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.5, -50, 0.5, -25)
MainFrame.Size = UDim2.new(0, 100, 0, 50)
MainFrame.Active = true
MainFrame.Draggable = true -- يجعل الواجهة قابلة للتحريك

UICorner.Parent = MainFrame

ToggleButton.Parent = MainFrame
ToggleButton.Size = UDim2.new(1, 0, 1, 0)
ToggleButton.Text = "تفعيل"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.BackgroundTransparency = 1
ToggleButton.TextSize = 18

-- المتغيرات الأساسية
local active = false
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local ballsFolder = workspace:WaitForChild("Balls") -- تأكد من مسار الكرات في اللعبة

-- وظيفة التبديل (تفعيل/إلغاء)
ToggleButton.MouseButton1Click:Connect(function()
    active = not active
    if active then
        ToggleButton.Text = "إلغاء التفعيل"
        ToggleButton.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        ToggleButton.Text = "تفعيل"
        ToggleButton.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)

-- منطق الصد التلقائي (Auto Parry)
game:GetService("RunService").RenderStepped:Connect(function()
    if active then
        for _, ball in pairs(ballsFolder:GetChildren()) do
            -- حساب المسافة والسرعة
            if ball:GetAttribute("target") == player.Name then
                local distance = (ball.Position - character.PrimaryPart.Position).Magnitude
                local velocity = ball.Velocity.Magnitude
                
                -- معادلة توقيت الصد بناءً على سرعة الكرة
                -- كلما زادت السرعة، قلّت المسافة المطلوبة للضغط
                local threshold = math.max(10, velocity * 0.5) 
                
                if distance <= threshold then
                    -- محاكاة الضغط على زر الصد (افتراضياً F أو Mouse Button)
                    game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.F, false, game)
                end
            end
        end
    end
end)
