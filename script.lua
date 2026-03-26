print([[ 
  ███╗   ██╗███████╗██████╗ ██╗   ██╗██╗      █████╗ 
  ████╗  ██║██╔════╝██╔══██╗██║   ██║██║     ██╔══██╗
  ██╔██╗ ██║█████╗  ██████╔╝██║   ██║██║     ███████║
  ██║╚██╗██║██╔══╝  ██╔══██╗██║   ██║██║     ██╔══██║
  ██║ ╚████║███████╗██████╔╝╚██████╔╝███████╗██║  ██║
  ╚═╝  ╚═══╝╚══════╝╚═════╝  ╚═════╝ ╚══════╝╚═╝  ╚═╝
    MADI HUB V32 | COSMIC MOBILE
    OPTIMIZED FOR TOUCH & STYLE 📱⚡
]])

local startupTime = os.clock()
local plr = game:GetService("Players").LocalPlayer
local mouse = plr:GetMouse()
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local PlayerGui = plr:WaitForChild("PlayerGui")

-- [1. CORE CONFIG]
local Hub = {
    Config = {
        Theme = Color3.fromRGB(110, 130, 255),
        ToggleKey = Enum.KeyCode.RightControl,
        WalkSpeed = 16,
        InfJump = false
    },
    IsOpen = false,
    OpenedDropdown = nil
}

-- [2. MOBILE UTILS: RIPPLE & SMOOTH DRAG]
local function createRipple(obj)
    local circle = Instance.new("ImageLabel", obj)
    circle.BackgroundTransparency = 1; circle.Image = "rbxassetid://266543268"
    circle.ImageColor3 = Color3.new(1,1,1); circle.ImageTransparency = 0.8
    circle.Size = UDim2.new(0,0,0,0)
    -- Центрируем по касанию/клику
    circle.Position = UDim2.new(0, mouse.X - obj.AbsolutePosition.X, 0, mouse.Y - obj.AbsolutePosition.Y)
    TS:Create(circle, TweenInfo.new(0.5), {Size = UDim2.new(0, 250, 0, 250), Position = circle.Position - UDim2.new(0, 125, 0, 125), ImageTransparency = 1}):Play()
    task.delay(0.5, function() circle:Destroy() end)
end

local function makeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = frame.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            TS:Create(frame, TweenInfo.new(0.15, Enum.EasingStyle.Quart), {
                Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            }):Play()
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- [3. NOTIFY SYSTEM 3.0]
local notifyGui = Instance.new("ScreenGui", PlayerGui); notifyGui.Name = "MadiNotify"
local notifyStack = Instance.new("Frame", notifyGui); notifyStack.Size = UDim2.new(0, 200, 1, 0); notifyStack.Position = UDim2.new(1, -210, 0, 20); notifyStack.BackgroundTransparency = 1
Instance.new("UIListLayout", notifyStack).VerticalAlignment = "Top"; notifyStack.ChildAdded:Connect(function() task.wait() end)

function Hub:Notify(title, desc)
    local f = Instance.new("Frame", notifyStack); f.Size = UDim2.new(1, 0, 0, 50); f.BackgroundColor3 = Color3.fromRGB(15, 15, 20); f.BackgroundTransparency = 1; Instance.new("UICorner", f); local s = Instance.new("UIStroke", f); s.Color = Hub.Config.Theme; s.Transparency = 1
    local t = Instance.new("TextLabel", f); t.Size = UDim2.new(1, -10, 0, 20); t.Position = UDim2.new(0, 10, 0, 5); t.Text = title; t.TextColor3 = Hub.Config.Theme; t.Font = "GothamBold"; t.BackgroundTransparency = 1; t.TextXAlignment = "Left"; t.TextTransparency = 1
    local d = Instance.new("TextLabel", f); d.Size = UDim2.new(1, -10, 0, 20); d.Position = UDim2.new(0, 10, 0, 25); d.Text = desc; d.TextColor3 = Color3.new(1, 1, 1); d.Font = "Gotham"; d.BackgroundTransparency = 1; d.TextXAlignment = "Left"; d.TextTransparency = 1
    TS:Create(f, TweenInfo.new(0.4), {BackgroundTransparency = 0.1}):Play(); TS:Create(s, TweenInfo.new(0.4), {Transparency = 0}):Play(); TS:Create(t, TweenInfo.new(0.4), {TextTransparency = 0}):Play(); TS:Create(d, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    task.delay(3, function() TS:Create(f, TweenInfo.new(0.4), {BackgroundTransparency = 1, Size = UDim2.new(0,0,0,0)}):Play(); task.wait(0.4); f:Destroy() end)
end

-- [4. UI FOUNDATION]
local gui = Instance.new("ScreenGui", PlayerGui); gui.Name = "MadiCosmic_V32"; gui.ResetOnSpawn = false
local main = Instance.new("Frame", gui); main.Size = UDim2.new(0, 0, 0, 0); main.Position = UDim2.new(0.5, -180, 0.5, -125); main.BackgroundColor3 = Color3.fromRGB(10, 10, 12); main.ClipsDescendants = true; Instance.new("UICorner", main); makeDraggable(main)
local mStroke = Instance.new("UIStroke", main); mStroke.Color = Hub.Config.Theme; mStroke.Thickness = 2

local sidebar = Instance.new("Frame", main); sidebar.Size = UDim2.new(0, 100, 1, -10); sidebar.Position = UDim2.new(0, 5, 0, 5); sidebar.BackgroundColor3 = Color3.fromRGB(14, 14, 18); Instance.new("UICorner", sidebar)
local container = Instance.new("Frame", main); container.Size = UDim2.new(1, -115, 1, -10); container.Position = UDim2.new(0, 110, 0, 5); container.BackgroundTransparency = 1

local mobBtn = Instance.new("TextButton", gui); mobBtn.Size = UDim2.new(0, 50, 0, 50); mobBtn.Position = UDim2.new(0, 10, 0, 10); mobBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 20); mobBtn.Text = "⚡"; mobBtn.TextColor3 = Hub.Config.Theme; mobBtn.TextSize = 25; Instance.new("UICorner", mobBtn); Instance.new("UIStroke", mobBtn).Color = Hub.Config.Theme

-- [5. MOBILE ADAPTED API]
function Hub:CreateTab(name)
    local btn = Instance.new("TextButton", sidebar); btn.Size = UDim2.new(1, -10, 0, 40); btn.Position = UDim2.new(0, 5, 0, #sidebar:GetChildren()*45); btn.BackgroundColor3 = Color3.fromRGB(20, 20, 25); btn.Text = name; btn.TextColor3 = Color3.new(0.6, 0.6, 0.6); btn.Font = "GothamBold"; Instance.new("UICorner", btn)
    local page = Instance.new("ScrollingFrame", container); page.Size = UDim2.new(1, 0, 1, 0); page.Visible = false; page.BackgroundTransparency = 1; page.ScrollBarThickness = 0
    local list = Instance.new("UIListLayout", page); list.Padding = UDim.new(0, 8)
    list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() page.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 10) end)
    
    btn.MouseButton1Click:Connect(function()
        createRipple(btn)
        for _, p in pairs(container:GetChildren()) do p.Visible = false end
        for _, b in pairs(sidebar:GetChildren()) do if b:IsA("TextButton") then b.TextColor3 = Color3.new(0.6, 0.6, 0.6) end end
        page.Visible = true; btn.TextColor3 = Hub.Config.Theme
    end)
    return page
end

function Hub:CreateToggle(parent, text, default, callback)
    local btn = Instance.new("TextButton", parent); btn.Size = UDim2.new(0.96, 0, 0, 40); btn.BackgroundColor3 = Color3.fromRGB(18, 18, 22); btn.Text = "  " .. text; btn.TextColor3 = Color3.new(0.8, 0.8, 0.8); btn.Font = "GothamBold"; btn.TextXAlignment = "Left"; Instance.new("UICorner", btn)
    local dot = Instance.new("Frame", btn); dot.Size = UDim2.new(0, 24, 0, 24); dot.Position = UDim2.new(1, -34, 0, 8); dot.BackgroundColor3 = default and Hub.Config.Theme or Color3.fromRGB(40, 40, 45); Instance.new("UICorner", dot)
    local state = default
    btn.MouseButton1Click:Connect(function()
        createRipple(btn); state = not state
        TS:Create(dot, TweenInfo.new(0.3), {BackgroundColor3 = state and Hub.Config.Theme or Color3.fromRGB(40, 40, 45)}):Play()
        callback(state)
    end)
end

function Hub:CreateSlider(parent, text, min, max, default, callback)
    local f = Instance.new("Frame", parent); f.Size = UDim2.new(0.96, 0, 0, 50); f.BackgroundColor3 = Color3.fromRGB(18, 18, 22); Instance.new("UICorner", f)
    local l = Instance.new("TextLabel", f); l.Size = UDim2.new(1, -10, 0, 20); l.Position = UDim2.new(0, 10, 0, 5); l.Text = text .. ": " .. default; l.TextColor3 = Color3.new(0.8, 0.8, 0.8); l.Font = "GothamBold"; l.BackgroundTransparency = 1; l.TextXAlignment = "Left"
    local bar = Instance.new("Frame", f); bar.Size = UDim2.new(0.9, 0, 0, 6); bar.Position = UDim2.new(0.05, 0, 0, 35); bar.BackgroundColor3 = Color3.fromRGB(35, 35, 40); Instance.new("UICorner", bar)
    local fill = Instance.new("Frame", bar); fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0); fill.BackgroundColor3 = Hub.Config.Theme; Instance.new("UICorner", fill)
    
    local dragging = false
    local function update(input)
        local p = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(min + (max - min) * p)
        TS:Create(fill, TweenInfo.new(0.1), {Size = UDim2.new(p, 0, 1, 0)}):Play()
        l.Text = text .. ": " .. v; callback(v)
    end
    f.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true; update(i) end end)
    UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then update(i) end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
end

-- [6. LOGIC & INIT]
local pTab = Hub:CreateTab("Player")
Hub:CreateSlider(pTab, "WalkSpeed", 16, 250, 16, function(v) Hub.Config.WalkSpeed = v end)
Hub:CreateToggle(pTab, "Inf Jump", false, function(v) Hub.Config.InfJump = v end)

local function toggle()
    Hub.IsOpen = not Hub.IsOpen
    TS:Create(main, TweenInfo.new(0.5, Enum.EasingStyle.Quart), {Size = Hub.IsOpen and UDim2.new(0, 360, 0, 250) or UDim2.new(0, 0, 0, 0)}):Play()
end

mobBtn.MouseButton1Click:Connect(toggle)
UIS.JumpRequest:Connect(function() if Hub.Config.InfJump then plr.Character.Humanoid:ChangeState("Jumping") end end)

task.spawn(function()
    while task.wait(0.1) do
        pcall(function() if plr.Character then plr.Character.Humanoid.WalkSpeed = Hub.Config.WalkSpeed end end)
    end
end)

task.wait(0.1); toggle(); Hub:Notify("COSMIC MOBILE", "V32 Initialized! Tap icon to toggle.")
if sidebar:FindFirstChildOfClass("TextButton") then sidebar:FindFirstChildOfClass("TextButton"):MouseButton1Click:Fire() end
