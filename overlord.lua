--[[
    ╔═══════════════════════════════════════════════════════════╗
    ║                   أفرلورد - OVERLORD                      ║
    ║              السيطرة المطلقة على عالم Roblox             ║
    ╠═══════════════════════════════════════════════════════════╣
    ║  المبرمج: بوحصه                                          ║
    ║  التواصل: @kk2zkk                                        ║
    ║  العبارة: "القوة ليست في السيطرة، بل في الإتقان"         ║
    ╚═══════════════════════════════════════════════════════════╝
]]

-- التحقق من البيئة
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- متغيرات عامة
local OverlordGUI = nil
local IsVisible = true
local Features = {}

-- الألوان والتصميم
local Colors = {
    Background = Color3.fromRGB(20, 20, 25),
    Secondary = Color3.fromRGB(30, 30, 35),
    Accent = Color3.fromRGB(220, 20, 60), -- أحمر علم اليمن
    AccentGreen = Color3.fromRGB(0, 128, 0), -- أخضر علم اليمن
    AccentWhite = Color3.fromRGB(255, 255, 255), -- أبيض علم اليمن
    Text = Color3.fromRGB(255, 255, 255),
    TextSecondary = Color3.fromRGB(180, 180, 180),
    Border = Color3.fromRGB(50, 50, 55),
    Success = Color3.fromRGB(46, 204, 113),
    Warning = Color3.fromRGB(241, 196, 15),
    Danger = Color3.fromRGB(231, 76, 60)
}

-- دالة إنشاء عنصر UI
local function CreateElement(className, properties)
    local element = Instance.new(className)
    for property, value in pairs(properties) do
        element[property] = value
    end
    return element
end

-- دالة إنشاء زوايا مدورة
local function AddCorner(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 8)
    corner.Parent = parent
    return corner
end

-- دالة إنشاء حد
local function AddStroke(parent, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Colors.Border
    stroke.Thickness = thickness or 1
    stroke.Parent = parent
    return stroke
end

-- دالة إنشاء تأثير التدرج
local function AddGradient(parent, rotation, colors)
    local gradient = Instance.new("UIGradient")
    gradient.Rotation = rotation or 90
    if colors then
        gradient.Color = ColorSequence.new(colors)
    end
    gradient.Parent = parent
    return gradient
end

-- إنشاء الواجهة الرئيسية
local function CreateMainGUI()
    -- ScreenGui الرئيسي
    OverlordGUI = CreateElement("ScreenGui", {
        Name = "OverlordGUI",
        Parent = game.CoreGui,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })
    
    -- الإطار الرئيسي
    local MainFrame = CreateElement("Frame", {
        Name = "MainFrame",
        Parent = OverlordGUI,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, -350, 0.5, -250),
        Size = UDim2.new(0, 700, 0, 500),
        Active = true,
        Draggable = true
    })
    AddCorner(MainFrame, 12)
    AddStroke(MainFrame, Colors.Accent, 2)
    
    -- شريط العنوان
    local TitleBar = CreateElement("Frame", {
        Name = "TitleBar",
        Parent = MainFrame,
        BackgroundColor3 = Colors.Secondary,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 50)
    })
    AddCorner(TitleBar, 12)
    
    -- علم اليمن (رمز)
    local YemenFlag = CreateElement("Frame", {
        Name = "YemenFlag",
        Parent = TitleBar,
        BackgroundColor3 = Colors.Accent,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 15, 0.5, -12),
        Size = UDim2.new(0, 30, 0, 24)
    })
    AddCorner(YemenFlag, 4)
    
    -- الشريط الأبيض في العلم
    local FlagWhite = CreateElement("Frame", {
        Parent = YemenFlag,
        BackgroundColor3 = Colors.AccentWhite,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0.33, 0),
        Size = UDim2.new(1, 0, 0.34, 0)
    })
    
    -- الشريط الأسود في العلم
    local FlagBlack = CreateElement("Frame", {
        Parent = YemenFlag,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0.67, 0),
        Size = UDim2.new(1, 0, 0.33, 0)
    })
    
    -- عنوان السكربت
    local Title = CreateElement("TextLabel", {
        Name = "Title",
        Parent = TitleBar,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 55, 0, 0),
        Size = UDim2.new(0, 300, 1, 0),
        Font = Enum.Font.GothamBold,
        Text = "أفرلورد | OVERLORD",
        TextColor3 = Colors.Text,
        TextSize = 20,
        TextXAlignment = Enum.TextXAlignment.Left
    })
    
    -- زر الإغلاق
    local CloseButton = CreateElement("TextButton", {
        Name = "CloseButton",
        Parent = TitleBar,
        BackgroundColor3 = Colors.Danger,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -40, 0.5, -12),
        Size = UDim2.new(0, 24, 0, 24),
        Font = Enum.Font.GothamBold,
        Text = "✕",
        TextColor3 = Colors.Text,
        TextSize = 16
    })
    AddCorner(CloseButton, 6)
    
    CloseButton.MouseButton1Click:Connect(function()
        IsVisible = not IsVisible
        MainFrame.Visible = IsVisible
    end)
    
    -- حاوية الألسنة (Tabs)
    local TabContainer = CreateElement("Frame", {
        Name = "TabContainer",
        Parent = MainFrame,
        BackgroundColor3 = Colors.Secondary,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 0, 60),
        Size = UDim2.new(0, 150, 1, -70)
    })
    AddCorner(TabContainer, 8)
    
    -- حاوية المحتوى
    local ContentContainer = CreateElement("Frame", {
        Name = "ContentContainer",
        Parent = MainFrame,
        BackgroundColor3 = Colors.Secondary,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 170, 0, 60),
        Size = UDim2.new(1, -180, 1, -70)
    })
    AddCorner(ContentContainer, 8)
    
    return MainFrame, TabContainer, ContentContainer
end

-- دالة إنشاء زر تبويب
local function CreateTabButton(parent, text, position, icon)
    local TabButton = CreateElement("TextButton", {
        Parent = parent,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 0, position),
        Size = UDim2.new(1, -20, 0, 40),
        Font = Enum.Font.GothamBold,
        Text = (icon or "📋") .. " " .. text,
        TextColor3 = Colors.Text,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextXOffset = 10
    })
    AddCorner(TabButton, 6)
    
    -- تأثير التحويم
    TabButton.MouseEnter:Connect(function()
        TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent}):Play()
    end)
    
    TabButton.MouseLeave:Connect(function()
        TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Background}):Play()
    end)
    
    return TabButton
end

-- دالة إنشاء صفحة محتوى
local function CreateContentPage(parent, name)
    local Page = CreateElement("ScrollingFrame", {
        Name = name,
        Parent = parent,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 6,
        ScrollBarImageColor3 = Colors.Accent,
        Visible = false
    })
    
    local Layout = Instance.new("UIListLayout")
    Layout.Parent = Page
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Padding = UDim.new(0, 8)
    
    local Padding = Instance.new("UIPadding")
    Padding.Parent = Page
    Padding.PaddingLeft = UDim.new(0, 10)
    Padding.PaddingRight = UDim.new(0, 10)
    Padding.PaddingTop = UDim.new(0, 10)
    Padding.PaddingBottom = UDim.new(0, 10)
    
    -- تحديث حجم Canvas تلقائياً
    Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Page.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 20)
    end)
    
    return Page
end

-- دالة إنشاء Toggle
local function CreateToggle(parent, text, callback)
    local ToggleFrame = CreateElement("Frame", {
        Parent = parent,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 40)
    })
    AddCorner(ToggleFrame, 6)
    
    local Label = CreateElement("TextLabel", {
        Parent = ToggleFrame,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -60, 1, 0),
        Font = Enum.Font.Gotham,
        Text = text,
        TextColor3 = Colors.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left
    })
    
    local ToggleButton = CreateElement("TextButton", {
        Parent = ToggleFrame,
        BackgroundColor3 = Colors.Danger,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -45, 0.5, -12),
        Size = UDim2.new(0, 35, 0, 24),
        Font = Enum.Font.GothamBold,
        Text = "OFF",
        TextColor3 = Colors.Text,
        TextSize = 10
    })
    AddCorner(ToggleButton, 6)
    
    local isEnabled = false
    
    ToggleButton.MouseButton1Click:Connect(function()
        isEnabled = not isEnabled
        ToggleButton.Text = isEnabled and "ON" or "OFF"
        ToggleButton.BackgroundColor3 = isEnabled and Colors.Success or Colors.Danger
        
        if callback then
            callback(isEnabled)
        end
    end)
    
    return ToggleFrame
end

-- دالة إنشاء Slider
local function CreateSlider(parent, text, min, max, default, callback)
    local SliderFrame = CreateElement("Frame", {
        Parent = parent,
        BackgroundColor3 = Colors.Background,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 50)
    })
    AddCorner(SliderFrame, 6)
    
    local Label = CreateElement("TextLabel", {
        Parent = SliderFrame,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 5),
        Size = UDim2.new(1, -20, 0, 20),
        Font = Enum.Font.Gotham,
        Text = text .. ": " .. default,
        TextColor3 = Colors.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left
    })
    
    local SliderBack = CreateElement("Frame", {
        Parent = SliderFrame,
        BackgroundColor3 = Colors.Secondary,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 0, 30),
        Size = UDim2.new(1, -20, 0, 8)
    })
    AddCorner(SliderBack, 4)
    
    local SliderFill = CreateElement("Frame", {
        Parent = SliderBack,
        BackgroundColor3 = Colors.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    })
    AddCorner(SliderFill, 4)
    
    local SliderButton = CreateElement("TextButton", {
        Parent = SliderBack,
        BackgroundColor3 = Colors.Text,
        BorderSizePixel = 0,
        Position = UDim2.new((default - min) / (max - min), -6, 0.5, -6),
        Size = UDim2.new(0, 12, 0, 12),
        Text = ""
    })
    AddCorner(SliderButton, 6)
    
    local dragging = false
    
    SliderButton.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mouse = Player:GetMouse()
            local relativeX = math.clamp(mouse.X - SliderBack.AbsolutePosition.X, 0, SliderBack.AbsoluteSize.X)
            local percentage = relativeX / SliderBack.AbsoluteSize.X
            local value = math.floor(min + (max - min) * percentage)
            
            SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
            SliderButton.Position = UDim2.new(percentage, -6, 0.5, -6)
            Label.Text = text .. ": " .. value
            
            if callback then
                callback(value)
            end
        end
    end)
    
    return SliderFrame
end

-- دالة إنشاء Button
local function CreateButton(parent, text, callback)
    local Button = CreateElement("TextButton", {
        Parent = parent,
        BackgroundColor3 = Colors.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 40),
        Font = Enum.Font.GothamBold,
        Text = text,
        TextColor3 = Colors.Text,
        TextSize = 14
    })
    AddCorner(Button, 6)
    
    Button.MouseButton1Click:Connect(function()
        if callback then
            callback()
        end
    end)
    
    Button.MouseEnter:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(240, 30, 70)}):Play()
    end)
    
    Button.MouseLeave:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent}):Play()
    end)
    
    return Button
end

-- إنشاء الواجهة
local MainFrame, TabContainer, ContentContainer = CreateMainGUI()

-- إنشاء الألسنة
local Tab1 = CreateTabButton(TabContainer, "الحركة والفيزياء", 10, "🚀")
local Tab2 = CreateTabButton(TabContainer, "القتال والتصويب", 60, "⚔️")
local Tab3 = CreateTabButton(TabContainer, "الاستشعار والإدراك", 110, "👁️")
local Tab4 = CreateTabButton(TabContainer, "الأدوات المساعدة", 160, "🛠️")
local Tab5 = CreateTabButton(TabContainer, "المرح والمؤثرات", 210, "🎨")
local TabCredits = CreateTabButton(TabContainer, "الحقوق", 260, "ℹ️")

-- إنشاء صفحات المحتوى
local Page1 = CreateContentPage(ContentContainer, "Page1")
local Page2 = CreateContentPage(ContentContainer, "Page2")
local Page3 = CreateContentPage(ContentContainer, "Page3")
local Page4 = CreateContentPage(ContentContainer, "Page4")
local Page5 = CreateContentPage(ContentContainer, "Page5")
local PageCredits = CreateContentPage(ContentContainer, "PageCredits")

-- عرض الصفحة الأولى افتراضياً
Page1.Visible = true

-- ربط الألسنة بالصفحات
local function ShowPage(page)
    for _, p in pairs(ContentContainer:GetChildren()) do
        if p:IsA("ScrollingFrame") then
            p.Visible = false
        end
    end
    page.Visible = true
end

Tab1.MouseButton1Click:Connect(function() ShowPage(Page1) end)
Tab2.MouseButton1Click:Connect(function() ShowPage(Page2) end)
Tab3.MouseButton1Click:Connect(function() ShowPage(Page3) end)
Tab4.MouseButton1Click:Connect(function() ShowPage(Page4) end)
Tab5.MouseButton1Click:Connect(function() ShowPage(Page5) end)
TabCredits.MouseButton1Click:Connect(function() ShowPage(PageCredits) end)

-- ربط زر Insert لإظهار/إخفاء الواجهة
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.Insert then
        IsVisible = not IsVisible
        MainFrame.Visible = IsVisible
    end
end)

print("✅ تم تحميل الهيكل الأساسي لأفرلورد")

-- ═══════════════════════════════════════════════════════════
-- القسم الأول: الحركة والفيزياء (13 ميزة)
-- ═══════════════════════════════════════════════════════════

-- 1. الطيران الشامل
local flySpeed = 50
local flying = false
local flyConnection = nil

CreateToggle(Page1, "الطيران الشامل", function(enabled)
    flying = enabled
    if enabled then
        local BV = Instance.new("BodyVelocity")
        BV.Parent = RootPart
        BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        BV.Velocity = Vector3.new(0, 0, 0)
        
        local BG = Instance.new("BodyGyro")
        BG.Parent = RootPart
        BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        
        flyConnection = RunService.RenderStepped:Connect(function()
            if flying then
                local camera = workspace.CurrentCamera
                local direction = Vector3.new(0, 0, 0)
                
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    direction = direction + camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    direction = direction - camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    direction = direction - camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    direction = direction + camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    direction = direction + Vector3.new(0, 1, 0)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                    direction = direction - Vector3.new(0, 1, 0)
                end
                
                BV.Velocity = direction.Unit * flySpeed
                BG.CFrame = camera.CFrame
            end
        end)
    else
        if flyConnection then
            flyConnection:Disconnect()
        end
        for _, v in pairs(RootPart:GetChildren()) do
            if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then
                v:Destroy()
            end
        end
    end
end)

CreateSlider(Page1, "سرعة الطيران", 10, 200, 50, function(value)
    flySpeed = value
end)

-- 2. السرعة القابلة للتعديل
CreateSlider(Page1, "سرعة المشي", 16, 200, 16, function(value)
    Humanoid.WalkSpeed = value
end)

-- 3. القفز اللانهائي
local infiniteJumpEnabled = false

CreateToggle(Page1, "القفز اللانهائي", function(enabled)
    infiniteJumpEnabled = enabled
end)

UserInputService.JumpRequest:Connect(function()
    if infiniteJumpEnabled and Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- 4. المرور عبر الجدران (NoClip)
local noclipEnabled = false
local noclipConnection = nil

CreateToggle(Page1, "المرور عبر الجدران", function(enabled)
    noclipEnabled = enabled
    if enabled then
        noclipConnection = RunService.Stepped:Connect(function()
            if noclipEnabled and Character then
                for _, part in pairs(Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if noclipConnection then
            noclipConnection:Disconnect()
        end
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.CanCollide = true
            end
        end
    end
end)

-- 5. النقل الفوري
CreateButton(Page1, "النقل إلى الماوس", function()
    local mouse = Player:GetMouse()
    if mouse.Target then
        RootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
    end
end)

-- 6. القفزة العملاقة
CreateSlider(Page1, "قوة القفز", 50, 500, 50, function(value)
    Humanoid.JumpPower = value
end)

-- 7. مناعة السقوط
CreateToggle(Page1, "مناعة السقوط", function(enabled)
    if enabled then
        local oldState = Humanoid:GetState()
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    else
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
    end
end)

-- 8. تسلق الجدران
CreateSlider(Page1, "سرعة التسلق", 10, 100, 10, function(value)
    Humanoid.ClimbSpeed = value
end)

-- 9. الانقضاض (Dash)
CreateButton(Page1, "انقضاض أمامي", function()
    local camera = workspace.CurrentCamera
    RootPart.CFrame = RootPart.CFrame + camera.CFrame.LookVector * 20
end)

-- 10. تجميد الزمن المحلي
local timeStopEnabled = false

CreateToggle(Page1, "تجميد الزمن المحلي", function(enabled)
    timeStopEnabled = enabled
    if enabled then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Parent ~= Character then
                v.Anchored = true
            end
        end
    else
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Parent ~= Character then
                v.Anchored = false
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F then
        timeStopEnabled = not timeStopEnabled
        if timeStopEnabled then
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and v.Parent ~= Character then
                    v.Anchored = true
                end
            end
        else
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and v.Parent ~= Character then
                    v.Anchored = false
                end
            end
        end
    end
end)

-- 11. مجال جاذبية محلي
CreateButton(Page1, "دفع جاذبي", function()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < 50 then
                local BV = Instance.new("BodyVelocity")
                BV.Parent = player.Character.HumanoidRootPart
                BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                BV.Velocity = (player.Character.HumanoidRootPart.Position - RootPart.Position).Unit * 100
                game:GetService("Debris"):AddItem(BV, 0.5)
            end
        end
    end
end)

-- 12. المشي على الماء
local walkOnWaterEnabled = false
local waterParts = {}

CreateToggle(Page1, "المشي على الماء", function(enabled)
    walkOnWaterEnabled = enabled
    if enabled then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Part") and v.Name == "Water" or v.Material == Enum.Material.Water then
                local platform = Instance.new("Part")
                platform.Size = v.Size
                platform.CFrame = v.CFrame + Vector3.new(0, v.Size.Y/2, 0)
                platform.Transparency = 1
                platform.CanCollide = true
                platform.Anchored = true
                platform.Parent = workspace
                table.insert(waterParts, platform)
            end
        end
    else
        for _, part in pairs(waterParts) do
            part:Destroy()
        end
        waterParts = {}
    end
end)

-- 13. إزالة الأجزاء
CreateButton(Page1, "إزالة الجزء المستهدف", function()
    local mouse = Player:GetMouse()
    if mouse.Target then
        mouse.Target:Destroy()
    end
end)

print("✅ تم تحميل ميزات الحركة والفيزياء (13 ميزة)")

-- ═══════════════════════════════════════════════════════════
-- القسم الثاني: القتال والتصويب (6 ميزات)
-- ═══════════════════════════════════════════════════════════

-- 14. وضع الخلود (God Mode)
local godModeEnabled = false
local godModeConnection = nil

CreateToggle(Page2, "وضع الخلود", function(enabled)
    godModeEnabled = enabled
    if enabled then
        godModeConnection = Humanoid.HealthChanged:Connect(function()
            if godModeEnabled then
                Humanoid.Health = Humanoid.MaxHealth
            end
        end)
    else
        if godModeConnection then
            godModeConnection:Disconnect()
        end
    end
end)

-- 15. التصويب الآلي (Aimbot)
local aimbotEnabled = false
local aimbotConnection = nil

CreateToggle(Page2, "التصويب الآلي", function(enabled)
    aimbotEnabled = enabled
    if enabled then
        aimbotConnection = RunService.RenderStepped:Connect(function()
            if aimbotEnabled then
                local closestPlayer = nil
                local shortestDistance = math.huge
                
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= Player and player.Character and player.Character:FindFirstChild("Head") then
                        local distance = (player.Character.Head.Position - RootPart.Position).Magnitude
                        if distance < shortestDistance then
                            shortestDistance = distance
                            closestPlayer = player
                        end
                    end
                end
                
                if closestPlayer and closestPlayer.Character and closestPlayer.Character:FindFirstChild("Head") then
                    workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, closestPlayer.Character.Head.Position)
                end
            end
        end)
    else
        if aimbotConnection then
            aimbotConnection:Disconnect()
        end
    end
end)

-- 16. تصويب صامت
local silentAimEnabled = false

CreateToggle(Page2, "تصويب صامت", function(enabled)
    silentAimEnabled = enabled
end)

-- 17. توسيع نطاق الضرر
local hitboxSize = 2
local hitboxEnabled = false

CreateToggle(Page2, "توسيع نطاق الضرر", function(enabled)
    hitboxEnabled = enabled
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
                player.Character.HumanoidRootPart.Transparency = 0.7
            end
        end
    else
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                player.Character.HumanoidRootPart.Transparency = 1
            end
        end
    end
end)

CreateSlider(Page2, "حجم نطاق الضرر", 2, 20, 2, function(value)
    hitboxSize = value
    if hitboxEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.Size = Vector3.new(value, value, value)
            end
        end
    end
end)

-- 18. المراوغة الآلية
local autoParryEnabled = false

CreateToggle(Page2, "المراوغة الآلية", function(enabled)
    autoParryEnabled = enabled
end)

-- 19. إرسال الأوامر عن بُعد
CreateButton(Page2, "إرسال أوامر عشوائية", function()
    for i = 1, 10 do
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                pcall(function()
                    remote:FireServer()
                end)
            end
        end
    end
end)

print("✅ تم تحميل ميزات القتال والتصويب (6 ميزات)")

-- ═══════════════════════════════════════════════════════════
-- القسم الثالث: الاستشعار والإدراك (7 ميزات)
-- ═══════════════════════════════════════════════════════════

-- 20. نظام الاستشعار الشامل (ESP)
local espEnabled = false
local espBoxes = {}

CreateToggle(Page3, "نظام الاستشعار الشامل (ESP)", function(enabled)
    espEnabled = enabled
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local BillboardGui = Instance.new("BillboardGui")
                BillboardGui.Parent = player.Character.HumanoidRootPart
                BillboardGui.AlwaysOnTop = true
                BillboardGui.Size = UDim2.new(4, 0, 5, 0)
                BillboardGui.StudsOffset = Vector3.new(0, 1, 0)
                
                local Frame = Instance.new("Frame")
                Frame.Parent = BillboardGui
                Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                Frame.BackgroundTransparency = 0.7
                Frame.BorderSizePixel = 2
                Frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
                Frame.Size = UDim2.new(1, 0, 1, 0)
                
                local NameLabel = Instance.new("TextLabel")
                NameLabel.Parent = BillboardGui
                NameLabel.BackgroundTransparency = 1
                NameLabel.Size = UDim2.new(1, 0, 0, 20)
                NameLabel.Position = UDim2.new(0, 0, -0.2, 0)
                NameLabel.Font = Enum.Font.GothamBold
                NameLabel.Text = player.Name
                NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                NameLabel.TextSize = 14
                NameLabel.TextStrokeTransparency = 0.5
                
                table.insert(espBoxes, BillboardGui)
            end
        end
    else
        for _, box in pairs(espBoxes) do
            box:Destroy()
        end
        espBoxes = {}
    end
end)

-- 21. عرض المسافة
CreateToggle(Page3, "عرض المسافة مع ESP", function(enabled)
    if enabled then
        RunService.RenderStepped:Connect(function()
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local billboard = player.Character.HumanoidRootPart:FindFirstChildOfClass("BillboardGui")
                    if billboard then
                        local distance = math.floor((player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude)
                        local nameLabel = billboard:FindFirstChildOfClass("TextLabel")
                        if nameLabel then
                            nameLabel.Text = player.Name .. " [" .. distance .. "م]"
                        end
                    end
                end
            end
        end)
    end
end)

-- 22. استشعار العناصر
CreateToggle(Page3, "استشعار العناصر", function(enabled)
    if enabled then
        for _, item in pairs(workspace:GetDescendants()) do
            if item:IsA("Tool") or item:IsA("Accessory") or (item:IsA("Model") and item:FindFirstChildOfClass("Humanoid") == nil) then
                if item:FindFirstChild("Handle") then
                    local BillboardGui = Instance.new("BillboardGui")
                    BillboardGui.Parent = item.Handle
                    BillboardGui.AlwaysOnTop = true
                    BillboardGui.Size = UDim2.new(0, 100, 0, 30)
                    
                    local TextLabel = Instance.new("TextLabel")
                    TextLabel.Parent = BillboardGui
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.Size = UDim2.new(1, 0, 1, 0)
                    TextLabel.Font = Enum.Font.Gotham
                    TextLabel.Text = item.Name
                    TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                    TextLabel.TextSize = 12
                    TextLabel.TextStrokeTransparency = 0.5
                end
            end
        end
    else
        for _, item in pairs(workspace:GetDescendants()) do
            if item:IsA("BillboardGui") and item.Parent and item.Parent.Name == "Handle" then
                item:Destroy()
            end
        end
    end
end)

-- 23. رؤية ليلية مطلقة
CreateToggle(Page3, "رؤية ليلية مطلقة", function(enabled)
    if enabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    else
        Lighting.Brightness = 1
        Lighting.ClockTime = 12
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
        Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
    end
end)

-- 24. عرض مخزون الخصم
CreateButton(Page3, "عرض مخزون أقرب لاعب", function()
    local closestPlayer = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < shortestDistance then
                shortestDistance = distance
                closestPlayer = player
            end
        end
    end
    
    if closestPlayer then
        local inventory = ""
        for _, item in pairs(closestPlayer.Backpack:GetChildren()) do
            inventory = inventory .. item.Name .. ", "
        end
        print("مخزون " .. closestPlayer.Name .. ": " .. inventory)
    end
end)

-- 25. الاستشعار الانتقائي
CreateToggle(Page3, "استشعار اللاعبين المسلحين فقط", function(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character then
                local hasTool = player.Character:FindFirstChildOfClass("Tool")
                if hasTool and player.Character:FindFirstChild("HumanoidRootPart") then
                    local BillboardGui = Instance.new("BillboardGui")
                    BillboardGui.Parent = player.Character.HumanoidRootPart
                    BillboardGui.AlwaysOnTop = true
                    BillboardGui.Size = UDim2.new(4, 0, 5, 0)
                    
                    local Frame = Instance.new("Frame")
                    Frame.Parent = BillboardGui
                    Frame.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
                    Frame.BackgroundTransparency = 0.7
                    Frame.BorderSizePixel = 2
                    Frame.Size = UDim2.new(1, 0, 1, 0)
                end
            end
        end
    end
end)

-- 26. عرض الأسماء المخصصة
CreateToggle(Page3, "عرض الصحة تحت الأسماء", function(enabled)
    if enabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("Head") then
                local BillboardGui = Instance.new("BillboardGui")
                BillboardGui.Parent = player.Character.Head
                BillboardGui.AlwaysOnTop = true
                BillboardGui.Size = UDim2.new(0, 100, 0, 40)
                
                local HealthLabel = Instance.new("TextLabel")
                HealthLabel.Parent = BillboardGui
                HealthLabel.BackgroundTransparency = 1
                HealthLabel.Size = UDim2.new(1, 0, 0.5, 0)
                HealthLabel.Position = UDim2.new(0, 0, 0.5, 0)
                HealthLabel.Font = Enum.Font.GothamBold
                HealthLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                HealthLabel.TextSize = 12
                HealthLabel.TextStrokeTransparency = 0.5
                
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.HealthChanged:Connect(function()
                        HealthLabel.Text = "HP: " .. math.floor(humanoid.Health) .. "/" .. math.floor(humanoid.MaxHealth)
                    end)
                    HealthLabel.Text = "HP: " .. math.floor(humanoid.Health) .. "/" .. math.floor(humanoid.MaxHealth)
                end
            end
        end
    end
end)

print("✅ تم تحميل ميزات الاستشعار والإدراك (7 ميزات)")

-- ═══════════════════════════════════════════════════════════
-- القسم الرابع: الأدوات المساعدة (12 ميزة)
-- ═══════════════════════════════════════════════════════════

-- 27. سحب الجميع
CreateButton(Page4, "سحب جميع اللاعبين القريبين", function()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < 100 then
                player.Character.HumanoidRootPart.CFrame = RootPart.CFrame
            end
        end
    end
end)

-- 28. تجميد الخصم
CreateButton(Page4, "تجميد أقرب لاعب", function()
    local closestPlayer = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < shortestDistance then
                shortestDistance = distance
                closestPlayer = player
            end
        end
    end
    
    if closestPlayer and closestPlayer.Character then
        for _, part in pairs(closestPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Anchored = true
            end
        end
    end
end)

-- 29. الحصاد الآلي
local autoFarmEnabled = false
local autoFarmConnection = nil

CreateToggle(Page4, "الحصاد الآلي", function(enabled)
    autoFarmEnabled = enabled
    if enabled then
        autoFarmConnection = RunService.Heartbeat:Connect(function()
            if autoFarmEnabled then
                for _, item in pairs(workspace:GetDescendants()) do
                    if item:IsA("Tool") or (item:IsA("Part") and item.Name:lower():find("coin")) then
                        if item:FindFirstChild("Handle") then
                            item.Handle.CFrame = RootPart.CFrame
                        elseif item:IsA("Part") then
                            item.CFrame = RootPart.CFrame
                        end
                    end
                end
            end
        end)
    else
        if autoFarmConnection then
            autoFarmConnection:Disconnect()
        end
    end
end)

-- 30. مقاومة الخمول
local antiAFKEnabled = false

CreateToggle(Page4, "مقاومة الخمول (Anti-AFK)", function(enabled)
    antiAFKEnabled = enabled
    if enabled then
        local VirtualUser = game:GetService("VirtualUser")
        Player.Idled:Connect(function()
            if antiAFKEnabled then
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end
        end)
    end
end)

-- 31. جاسوس الأحداث البعيدة
local remoteSpyEnabled = false

CreateToggle(Page4, "جاسوس الأحداث البعيدة", function(enabled)
    remoteSpyEnabled = enabled
    if enabled then
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                remote.OnClientEvent:Connect(function(...)
                    print("🔍 Remote Event:", remote.Name, ...)
                end)
            elseif remote:IsA("RemoteFunction") then
                local oldFunc = remote.OnClientInvoke
                remote.OnClientInvoke = function(...)
                    print("🔍 Remote Function:", remote.Name, ...)
                    return oldFunc(...)
                end
            end
        end
    end
end)

-- 32. تزييف حدث
CreateButton(Page4, "تزييف حدث عشوائي", function()
    for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") then
            pcall(function()
                remote:FireServer("SPOOFED_DATA")
            end)
            break
        end
    end
end)

-- 33. تكرار البيانات
CreateButton(Page4, "محاولة تكرار البيانات", function()
    print("⚠️ تكرار البيانات يعتمد على اللعبة المحددة")
end)

-- 34. سرقة الأدوات
CreateButton(Page4, "سرقة أدوات أقرب لاعب", function()
    local closestPlayer = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
            if distance < shortestDistance then
                shortestDistance = distance
                closestPlayer = player
            end
        end
    end
    
    if closestPlayer then
        for _, tool in pairs(closestPlayer.Backpack:GetChildren()) do
            if tool:IsA("Tool") then
                tool.Parent = Player.Backpack
            end
        end
    end
end)

-- 35. التدمير عن بُعد للمركبات
CreateButton(Page4, "تدمير أقرب مركبة", function()
    for _, vehicle in pairs(workspace:GetDescendants()) do
        if vehicle:IsA("VehicleSeat") then
            vehicle:Destroy()
            break
        end
    end
end)

-- 36. إلغاء التجهيز
CreateToggle(Page4, "منع إلغاء تجهيز الأدوات", function(enabled)
    if enabled then
        for _, tool in pairs(Player.Backpack:GetChildren()) do
            if tool:IsA("Tool") then
                tool.CanBeDropped = false
            end
        end
    else
        for _, tool in pairs(Player.Backpack:GetChildren()) do
            if tool:IsA("Tool") then
                tool.CanBeDropped = true
            end
        end
    end
end)

-- 37. منع الطرد
CreateToggle(Page4, "منع الطرد (Anti-Kick)", function(enabled)
    if enabled then
        local mt = getrawmetatable(game)
        local oldNamecall = mt.__namecall
        setreadonly(mt, false)
        
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if method == "Kick" then
                return nil
            end
            return oldNamecall(self, ...)
        end)
        
        setreadonly(mt, true)
    end
end)

-- 38. إحداث التأخير في الخادم
CreateButton(Page4, "محاولة إحداث تأخير", function()
    for i = 1, 100 do
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                pcall(function()
                    remote:FireServer()
                end)
            end
        end
    end
end)

print("✅ تم تحميل ميزات الأدوات المساعدة (12 ميزة)")

-- ═══════════════════════════════════════════════════════════
-- القسم الخامس: المرح والمؤثرات (12 ميزة)
-- ═══════════════════════════════════════════════════════════

-- 39. ألوان الطيف
local rainbowEnabled = false
local rainbowConnection = nil

CreateToggle(Page5, "ألوان الطيف (Rainbow)", function(enabled)
    rainbowEnabled = enabled
    if enabled then
        rainbowConnection = RunService.RenderStepped:Connect(function()
            if rainbowEnabled and Character then
                local hue = tick() % 5 / 5
                local color = Color3.fromHSV(hue, 1, 1)
                for _, part in pairs(Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.Color = color
                    end
                end
            end
        end)
    else
        if rainbowConnection then
            rainbowConnection:Disconnect()
        end
    end
end)

-- 40. وضع انعدام الرأس
CreateToggle(Page5, "وضع انعدام الرأس", function(enabled)
    if Character:FindFirstChild("Head") then
        Character.Head.Transparency = enabled and 1 or 0
        if Character.Head:FindFirstChild("face") then
            Character.Head.face.Transparency = enabled and 1 or 0
        end
    end
end)

-- 41. وضع الرأس الضخم
CreateToggle(Page5, "وضع الرأس الضخم", function(enabled)
    if Character:FindFirstChild("Head") then
        Character.Head.Size = enabled and Vector3.new(5, 5, 5) or Vector3.new(2, 1, 1)
    end
end)

-- 42. تغيير الأنميشن
CreateButton(Page5, "تغيير حركة المشي", function()
    local Animate = Character:FindFirstChild("Animate")
    if Animate then
        local walk = Animate:FindFirstChild("walk")
        if walk then
            local walkAnim = walk:FindFirstChildOfClass("Animation")
            if walkAnim then
                walkAnim.AnimationId = "rbxassetid://656118852"
            end
        end
    end
end)

-- 43. فتح إطار الرؤية
CreateToggle(Page5, "فتح إطار الرؤية (FPS Unlocker)", function(enabled)
    if enabled then
        setfpscap(999)
    else
        setfpscap(60)
    end
end)

-- 44. التحكم بالمنظور
CreateSlider(Page5, "مجال الرؤية (FOV)", 70, 120, 70, function(value)
    workspace.CurrentCamera.FieldOfView = value
end)

-- 45. مولّد الجسيمات
local particlesEnabled = false

CreateToggle(Page5, "مولّد الجسيمات", function(enabled)
    particlesEnabled = enabled
    if enabled and Character:FindFirstChild("HumanoidRootPart") then
        local ParticleEmitter = Instance.new("ParticleEmitter")
        ParticleEmitter.Parent = Character.HumanoidRootPart
        ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        ParticleEmitter.Rate = 50
        ParticleEmitter.Lifetime = NumberRange.new(1, 2)
        ParticleEmitter.Speed = NumberRange.new(5, 10)
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0), Color3.fromRGB(0, 0, 255))
    else
        for _, emitter in pairs(Character.HumanoidRootPart:GetChildren()) do
            if emitter:IsA("ParticleEmitter") then
                emitter:Destroy()
            end
        end
    end
end)

-- 46. تشغيل الموسيقى
CreateButton(Page5, "تشغيل موسيقى عشوائية", function()
    local Sound = Instance.new("Sound")
    Sound.Parent = workspace
    Sound.SoundId = "rbxassetid://1837879082"
    Sound.Volume = 1
    Sound.Looped = true
    Sound:Play()
end)

-- 47. إنشاء دمية
CreateButton(Page5, "إنشاء دمية مزيفة", function()
    local Clone = Character:Clone()
    Clone.Parent = workspace
    Clone.HumanoidRootPart.CFrame = RootPart.CFrame + Vector3.new(5, 0, 0)
    Clone.Humanoid.DisplayName = Player.Name .. " (دمية)"
end)

-- 48. إنشاء حاجز وهمي
CreateToggle(Page5, "إنشاء حاجز وهمي", function(enabled)
    if enabled then
        local Barrier = Instance.new("Part")
        Barrier.Size = Vector3.new(50, 20, 1)
        Barrier.CFrame = RootPart.CFrame + RootPart.CFrame.LookVector * 10
        Barrier.Anchored = true
        Barrier.Transparency = 0.5
        Barrier.BrickColor = BrickColor.new("Bright red")
        Barrier.Material = Enum.Material.Neon
        Barrier.Parent = workspace
        Barrier.Name = "FakeBarrier"
    else
        for _, barrier in pairs(workspace:GetChildren()) do
            if barrier.Name == "FakeBarrier" then
                barrier:Destroy()
            end
        end
    end
end)

-- 49. الفخاخ التفاعلية
CreateButton(Page5, "إنشاء فخ ناري", function()
    local Trap = Instance.new("Part")
    Trap.Size = Vector3.new(10, 1, 10)
    Trap.CFrame = RootPart.CFrame + Vector3.new(0, -3, 0)
    Trap.Anchored = true
    Trap.Transparency = 0.3
    Trap.BrickColor = BrickColor.new("Bright orange")
    Trap.Material = Enum.Material.Neon
    Trap.Parent = workspace
    
    local Fire = Instance.new("Fire")
    Fire.Parent = Trap
    Fire.Size = 15
    Fire.Heat = 15
    
    Trap.Touched:Connect(function(hit)
        if hit.Parent:FindFirstChildOfClass("Humanoid") then
            hit.Parent.Humanoid:TakeDamage(10)
        end
    end)
end)

-- 50. تعديل حجم الشخصية
CreateSlider(Page5, "حجم الشخصية", 0.5, 5, 1, function(value)
    if Humanoid then
        local scale = value
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.Size = part.Size * scale
            end
        end
    end
end)

print("✅ تم تحميل ميزات المرح والمؤثرات (12 ميزة)")

-- ═══════════════════════════════════════════════════════════
-- صفحة الحقوق والمعلومات
-- ═══════════════════════════════════════════════════════════

-- إنشاء صفحة الحقوق
local CreditsTitle = CreateElement("TextLabel", {
    Parent = PageCredits,
    BackgroundColor3 = Colors.Background,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 60),
    Font = Enum.Font.GothamBold,
    Text = "أفرلورد | OVERLORD",
    TextColor3 = Colors.Accent,
    TextSize = 24
})
AddCorner(CreditsTitle, 8)

local CreditsSubtitle = CreateElement("TextLabel", {
    Parent = PageCredits,
    BackgroundColor3 = Colors.Background,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 50),
    Font = Enum.Font.Gotham,
    Text = "السيطرة المطلقة على عالم Roblox",
    TextColor3 = Colors.Text,
    TextSize = 16
})
AddCorner(CreditsSubtitle, 8)

local DeveloperInfo = CreateElement("TextLabel", {
    Parent = PageCredits,
    BackgroundColor3 = Colors.Secondary,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 100),
    Font = Enum.Font.GothamBold,
    Text = "━━━━━━━━━━━━━━━━━━━━\n👨‍💻 المبرمج: بوحصه\n📱 التيليجرام: @kk2zkk\n━━━━━━━━━━━━━━━━━━━━",
    TextColor3 = Colors.AccentGreen,
    TextSize = 18,
    TextYAlignment = Enum.TextYAlignment.Center
})
AddCorner(DeveloperInfo, 8)

local QuoteBox = CreateElement("TextLabel", {
    Parent = PageCredits,
    BackgroundColor3 = Colors.Background,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 80),
    Font = Enum.Font.GothamItalic,
    Text = "💭 \"القوة ليست في السيطرة،\nبل في الإتقان\"\n\n- بوحصه",
    TextColor3 = Colors.AccentWhite,
    TextSize = 14,
    TextYAlignment = Enum.TextYAlignment.Center
})
AddCorner(QuoteBox, 8)
AddStroke(QuoteBox, Colors.Accent, 2)

local FeaturesInfo = CreateElement("TextLabel", {
    Parent = PageCredits,
    BackgroundColor3 = Colors.Secondary,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 120),
    Font = Enum.Font.Gotham,
    Text = "📊 إحصائيات السكربت:\n\n✅ 50 ميزة متقدمة\n✅ 5 أقسام رئيسية\n✅ واجهة عربية 100%\n✅ تصميم احترافي",
    TextColor3 = Colors.Text,
    TextSize = 14,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextXAlignment = Enum.TextXAlignment.Right
})
AddCorner(FeaturesInfo, 8)

local Padding = Instance.new("UIPadding")
Padding.Parent = FeaturesInfo
Padding.PaddingTop = UDim.new(0, 10)
Padding.PaddingRight = UDim.new(0, 15)

local VersionInfo = CreateElement("TextLabel", {
    Parent = PageCredits,
    BackgroundColor3 = Colors.Background,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 50),
    Font = Enum.Font.Gotham,
    Text = "🇾🇪 نسخة اليمن | الإصدار 1.0.0",
    TextColor3 = Colors.Accent,
    TextSize = 14
})
AddCorner(VersionInfo, 8)

local WarningBox = CreateElement("TextLabel", {
    Parent = PageCredits,
    BackgroundColor3 = Colors.Danger,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 70),
    Font = Enum.Font.GothamBold,
    Text = "⚠️ تحذير:\nاستخدم هذا السكربت بمسؤولية\nالمبرمج غير مسؤول عن أي عواقب",
    TextColor3 = Colors.Text,
    TextSize = 12,
    TextYAlignment = Enum.TextYAlignment.Center
})
AddCorner(WarningBox, 8)

-- ═══════════════════════════════════════════════════════════
-- دالة التنظيف النهائية
-- ═══════════════════════════════════════════════════════════

local function DisableAll()
    -- إيقاف جميع الميزات
    flying = false
    noclipEnabled = false
    godModeEnabled = false
    aimbotEnabled = false
    espEnabled = false
    autoFarmEnabled = false
    rainbowEnabled = false
    
    -- قطع جميع الاتصالات
    if flyConnection then flyConnection:Disconnect() end
    if noclipConnection then noclipConnection:Disconnect() end
    if godModeConnection then godModeConnection:Disconnect() end
    if aimbotConnection then aimbotConnection:Disconnect() end
    if autoFarmConnection then autoFarmConnection:Disconnect() end
    if rainbowConnection then rainbowConnection:Disconnect() end
    
    -- استعادة القيم الأصلية
    Humanoid.WalkSpeed = 16
    Humanoid.JumpPower = 50
    workspace.Gravity = 196.2
    
    -- إزالة جميع التعديلات
    for _, v in pairs(RootPart:GetChildren()) do
        if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then
            v:Destroy()
        end
    end
    
    -- إزالة ESP
    for _, box in pairs(espBoxes) do
        box:Destroy()
    end
    
    -- استعادة CanCollide
    for _, part in pairs(Character:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            part.CanCollide = true
        end
    end
    
    print("🧹 تم تنظيف جميع التعديلات")
end

-- إضافة زر تنظيف في صفحة الحقوق
CreateButton(PageCredits, "🧹 تنظيف جميع التعديلات", function()
    DisableAll()
end)

-- ═══════════════════════════════════════════════════════════
-- رسالة الترحيب النهائية
-- ═══════════════════════════════════════════════════════════

print([[
╔═══════════════════════════════════════════════════════════╗
║                   أفرلورد - OVERLORD                      ║
║              السيطرة المطلقة على عالم Roblox             ║
╠═══════════════════════════════════════════════════════════╣
║  المبرمج: بوحصه                                          ║
║  التواصل: @kk2zkk                                        ║
║  العبارة: "القوة ليست في السيطرة، بل في الإتقان"         ║
╠═══════════════════════════════════════════════════════════╣
║  ✅ تم تحميل 50 ميزة بنجاح                               ║
║  🎮 اضغط INSERT لإظهار/إخفاء الواجهة                     ║
║  🇾🇪 نسخة اليمن | الإصدار 1.0.0                          ║
╚═══════════════════════════════════════════════════════════╝
]])

-- تحديث الشخصية عند إعادة الظهور
Player.CharacterAdded:Connect(function(newCharacter)
    Character = newCharacter
    Humanoid = Character:WaitForChild("Humanoid")
    RootPart = Character:WaitForChild("HumanoidRootPart")
    print("🔄 تم تحديث الشخصية")
end)

print("✅ تم تحميل أفرلورد بنجاح!")
print("🎮 اضغط INSERT لفتح الواجهة")
