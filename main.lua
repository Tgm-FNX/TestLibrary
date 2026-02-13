local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local Library = {}
Library.__index = Library
local GOLD1 = Color3.fromRGB(255, 200, 80)
local GOLD2 = Color3.fromRGB(200, 140, 30)
local GOLD3 = Color3.fromRGB(255, 220, 120)
local DARK1 = Color3.fromRGB(12, 11, 14)
local DARK2 = Color3.fromRGB(18, 17, 21)
local DARK3 = Color3.fromRGB(26, 24, 30)
local DARK4 = Color3.fromRGB(35, 32, 40)
local TEXTW = Color3.fromRGB(255, 255, 255)
local TEXTS = Color3.fromRGB(140, 130, 150)

local GlobalCorner = UDim.new(0, 8)
local FullSize = UDim2.new(0, 600, 0, 360)
local MiniSize = UDim2.new(0, 140, 0, 44)

local function GoldGradient(obj)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, GOLD1),
        ColorSequenceKeypoint.new(0.5, GOLD3),
        ColorSequenceKeypoint.new(1, GOLD2),
    })
    g.Rotation = 90
    g.Parent = obj
    return g
end

local function MakeStroke(parent, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or GOLD2
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0.5
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = parent
    return s
end

function Library:CreateWindow(config)
    local Window = {}
    Window.Tabs = {}
    Window.FirstTab = nil

    local OldUI = CoreGui:FindFirstChild("Zebonize_UI")
    if OldUI then OldUI:Destroy() end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Zebonize_UI"
    ScreenGui.Parent = CoreGui
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = DARK1
    MainFrame.Position = UDim2.new(0.5, -300, 0.5, -180)
    MainFrame.Size = FullSize
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.ClipsDescendants = true
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
    local OuterStroke = Instance.new("UIStroke")
    OuterStroke.Thickness = 1.5
    OuterStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    OuterStroke.Parent = MainFrame
    local OuterGrad = Instance.new("UIGradient")
    OuterGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, GOLD1),
        ColorSequenceKeypoint.new(0.5, GOLD3),
        ColorSequenceKeypoint.new(1, GOLD2),
    })
    OuterGrad.Rotation = 45
    OuterGrad.Parent = OuterStroke
    local Topbar = Instance.new("Frame")
    Topbar.Name = "Topbar"
    Topbar.Parent = MainFrame
    Topbar.BackgroundColor3 = DARK2
    Topbar.Size = UDim2.new(1, 0, 0, 44)
    Topbar.BorderSizePixel = 0
    Instance.new("UICorner", Topbar).CornerRadius = UDim.new(0, 10)
    local TopFill = Instance.new("Frame")
    TopFill.Parent = Topbar
    TopFill.BackgroundColor3 = DARK2
    TopFill.Position = UDim2.new(0, 0, 1, -8)
    TopFill.Size = UDim2.new(1, 0, 0, 8)
    TopFill.BorderSizePixel = 0
    local TopLine = Instance.new("Frame")
    TopLine.Parent = Topbar
    TopLine.Size = UDim2.new(1, 0, 0, 1)
    TopLine.Position = UDim2.new(0, 0, 1, -1)
    TopLine.BackgroundColor3 = GOLD2
    TopLine.BackgroundTransparency = 0.3
    TopLine.BorderSizePixel = 0
    GoldGradient(TopLine)
    local ZLogo = Instance.new("TextButton")
    ZLogo.Parent = Topbar
    ZLogo.Text = "Z"
    ZLogo.Size = UDim2.new(0, 24, 0, 24)
    ZLogo.Position = UDim2.new(0, 12, 0.5, -12)
    ZLogo.BackgroundColor3 = DARK4
    ZLogo.Font = Enum.Font.GothamBlack
    ZLogo.TextSize = 13
    ZLogo.TextColor3 = GOLD1
    ZLogo.BorderSizePixel = 0
    ZLogo.ZIndex = 3
    Instance.new("UICorner", ZLogo).CornerRadius = UDim.new(0, 5)
    MakeStroke(ZLogo, GOLD2, 1, 0.3)
    local Title = Instance.new("TextLabel")
    Title.Parent = Topbar
    Title.Text = config.Title or "Zebonize UI"
    Title.TextColor3 = GOLD1
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 14
    Title.Size = UDim2.new(0, 200, 1, 0)
    Title.Position = UDim2.new(0, 42, 0, 0)
    Title.BackgroundTransparency = 1
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.ZIndex = 2
    local isMainOpen = true
    ZLogo.MouseButton1Click:Connect(function()
        isMainOpen = not isMainOpen
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {
            Size = isMainOpen and FullSize or MiniSize
        }):Play()
        Container.Visible = isMainOpen
        TopFill.Visible = isMainOpen
        TweenService:Create(ZLogo, TweenInfo.new(0.15), {
            BackgroundColor3 = isMainOpen and DARK4 or Color3.fromRGB(60, 50, 20)
        }):Play()
    end)
    local dragToggle, dragStart, startPos, dragTouchObject
    Topbar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragToggle = true
            dragStart = input.Position
            startPos = MainFrame.Position
            dragTouchObject = input
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragToggle = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragToggle and input == dragTouchObject then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    local SidebarWidth = 120
    local Container = Instance.new("Frame")
    Container.Parent = MainFrame
    Container.Size = UDim2.new(1, 0, 1, -44)
    Container.Position = UDim2.new(0, 0, 0, 44)
    Container.BackgroundTransparency = 1
    local SidebarBG = Instance.new("Frame")
    SidebarBG.Parent = Container
    SidebarBG.Size = UDim2.new(0, SidebarWidth, 1, 0)
    SidebarBG.BackgroundColor3 = DARK2
    SidebarBG.BorderSizePixel = 0
    local SepLine = Instance.new("Frame")
    SepLine.Parent = Container
    SepLine.Size = UDim2.new(0, 1, 1, 0)
    SepLine.Position = UDim2.new(0, SidebarWidth, 0, 0)
    SepLine.BackgroundColor3 = GOLD2
    SepLine.BackgroundTransparency = 0.5
    SepLine.BorderSizePixel = 0
    GoldGradient(SepLine)

    local Sidebar = Instance.new("Frame")
    Sidebar.Name = "Sidebar"
    Sidebar.Parent = Container
    Sidebar.Size = UDim2.new(0, SidebarWidth, 1, 0)
    Sidebar.BackgroundTransparency = 1

    local SidebarLayout = Instance.new("UIListLayout")
    SidebarLayout.Parent = Sidebar
    SidebarLayout.Padding = UDim.new(0, 4)
    SidebarLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local SidebarPadding = Instance.new("UIPadding")
    SidebarPadding.Parent = Sidebar
    SidebarPadding.PaddingTop = UDim.new(0, 10)

    local Pages = Instance.new("Frame")
    Pages.Name = "Pages"
    Pages.Parent = Container
    Pages.Size = UDim2.new(1, -SidebarWidth - 1, 1, 0)
    Pages.Position = UDim2.new(0, SidebarWidth + 1, 0, 0)
    Pages.BackgroundTransparency = 1

    Window.ScreenGui = ScreenGui
    Window.MainFrame = MainFrame
    Window.Sidebar = Sidebar
    Window.Pages = Pages

    function Window:Tab(config)
        local Tab = {}
        local tabName = config.Title or "Tab"
        local imageId = config.Icon or ""
        local TabBtn = Instance.new("TextButton")
        TabBtn.Name = tabName .. "_Tab"
        TabBtn.Parent = Sidebar
        TabBtn.Size = UDim2.new(0.88, 0, 0, 36)
        TabBtn.BackgroundColor3 = DARK3
        TabBtn.Text = ""
        TabBtn.BorderSizePixel = 0
        TabBtn.LayoutOrder = #Window.Tabs + 1
        Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 7)
        local TabStroke = MakeStroke(TabBtn, GOLD2, 1, 0.8)

        local TabIcon = Instance.new("ImageLabel")
        TabIcon.Parent = TabBtn
        TabIcon.Size = UDim2.new(0, 18, 0, 18)
        TabIcon.Position = UDim2.new(0, 9, 0.5, -9)
        TabIcon.BackgroundTransparency = 1
        TabIcon.Image = imageId
        TabIcon.ImageColor3 = TEXTS

        local TabText = Instance.new("TextLabel")
        TabText.Parent = TabBtn
        TabText.Text = tabName
        TabText.Size = UDim2.new(1, -32, 1, 0)
        TabText.Position = UDim2.new(0, 30, 0, 0)
        TabText.TextColor3 = TEXTS
        TabText.Font = Enum.Font.GothamBold
        TabText.TextSize = 11
        TabText.BackgroundTransparency = 1
        TabText.TextXAlignment = Enum.TextXAlignment.Left
        local ActiveBar = Instance.new("Frame")
        ActiveBar.Parent = TabBtn
        ActiveBar.Size = UDim2.new(0, 3, 0.6, 0)
        ActiveBar.Position = UDim2.new(0, 0, 0.2, 0)
        ActiveBar.BackgroundColor3 = GOLD1
        ActiveBar.BorderSizePixel = 0
        ActiveBar.Visible = false
        Instance.new("UICorner", ActiveBar).CornerRadius = UDim.new(1, 0)
        GoldGradient(ActiveBar)
        local Page = Instance.new("ScrollingFrame")
        Page.Name = tabName .. "_Page"
        Page.Parent = Pages
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.BorderSizePixel = 0
        Page.ScrollBarThickness = 2
        Page.ScrollBarImageColor3 = GOLD2
        Page.Visible = false
        Page.AutomaticCanvasSize = Enum.AutomaticSize.Y

        local LeftCol = Instance.new("Frame")
        LeftCol.Name = "Left"
        LeftCol.Parent = Page
        LeftCol.Size = UDim2.new(0.5, -8, 1, 0)
        LeftCol.Position = UDim2.new(0, 6, 0, 0)
        LeftCol.BackgroundTransparency = 1

        local RightCol = Instance.new("Frame")
        RightCol.Name = "Right"
        RightCol.Parent = Page
        RightCol.Size = UDim2.new(0.5, -8, 1, 0)
        RightCol.Position = UDim2.new(0.5, 2, 0, 0)
        RightCol.BackgroundTransparency = 1

        for _, col in pairs({LeftCol, RightCol}) do
            local l = Instance.new("UIListLayout")
            l.Parent = col
            l.Padding = UDim.new(0, 10)
            l.HorizontalAlignment = Enum.HorizontalAlignment.Center
            local p = Instance.new("UIPadding")
            p.Parent = col
            p.PaddingTop = UDim.new(0, 12)
            p.PaddingBottom = UDim.new(0, 12)
        end

        local function setActive(active)
            if active then
                TweenService:Create(TabBtn, TweenInfo.new(0.2), {BackgroundColor3 = DARK4}):Play()
                TweenService:Create(TabText, TweenInfo.new(0.2), {TextColor3 = GOLD1}):Play()
                TweenService:Create(TabIcon, TweenInfo.new(0.2), {ImageColor3 = GOLD1}):Play()
                TabStroke.Transparency = 0.3
                ActiveBar.Visible = true
                Page.Visible = true
            else
                TweenService:Create(TabBtn, TweenInfo.new(0.2), {BackgroundColor3 = DARK3}):Play()
                TweenService:Create(TabText, TweenInfo.new(0.2), {TextColor3 = TEXTS}):Play()
                TweenService:Create(TabIcon, TweenInfo.new(0.2), {ImageColor3 = TEXTS}):Play()
                TabStroke.Transparency = 0.8
                ActiveBar.Visible = false
                Page.Visible = false
            end
        end

        TabBtn.MouseButton1Click:Connect(function()
            for _, v in ipairs(Window.Tabs) do
                if v.setActive then v.setActive(false) end
            end
            setActive(true)
        end)

        Window.Tabs[#Window.Tabs + 1] = {
            Btn = TabBtn,
            Page = Page,
            Text = TabText,
            Icon = TabIcon,
            Left = LeftCol,
            Right = RightCol,
            setActive = setActive,
        }

        if not Window.FirstTab then
            Window.FirstTab = tabName
            setActive(true)
        end

        Tab.Name = tabName
        Tab.LeftCol = LeftCol
        Tab.RightCol = RightCol

        function Tab:Select()
            for _, v in ipairs(Window.Tabs) do
                if v.setActive then v.setActive(false) end
            end
            setActive(true)
        end

        function Tab:GetSide(section)
            if section then
                if section:lower() == "left" then return self.LeftCol
                elseif section:lower() == "right" then return self.RightCol end
            end
            return nil
        end
        function Tab:Toggle(config)
            local parent = self:GetSide(config.Section)
            if not parent then return end
            local hasSlider = config.Min and config.Max
            local min = config.Min or 0
            local max = config.Max or 100
            local currentVal = config.Default or min
            if hasSlider then
                currentVal = math.clamp(currentVal, min, max)
            end

            local ToggleFrame = Instance.new("Frame")
            ToggleFrame.Parent = parent
            ToggleFrame.Size = UDim2.new(1, 0, 0, hasSlider and 88 or 58)
            ToggleFrame.BackgroundColor3 = DARK3
            ToggleFrame.BorderSizePixel = 0
            Instance.new("UICorner", ToggleFrame).CornerRadius = GlobalCorner
            MakeStroke(ToggleFrame, GOLD2, 1, 0.7)

            local ToggleText = Instance.new("TextLabel")
            ToggleText.Parent = ToggleFrame
            ToggleText.Text = config.Title or "Toggle"
            ToggleText.Size = UDim2.new(1, -55, 0, 22)
            ToggleText.Position = UDim2.new(0, 12, 0, 10)
            ToggleText.TextColor3 = TEXTW
            ToggleText.Font = Enum.Font.GothamBold
            ToggleText.TextSize = 12
            ToggleText.BackgroundTransparency = 1
            ToggleText.TextXAlignment = Enum.TextXAlignment.Left

            local DescText = Instance.new("TextLabel")
            DescText.Parent = ToggleFrame
            DescText.Text = config.Description or ""
            DescText.Size = UDim2.new(1, -55, 0, 14)
            DescText.Position = UDim2.new(0, 12, 0, 33)
            DescText.TextColor3 = TEXTS
            DescText.Font = Enum.Font.Gotham
            DescText.TextSize = 9
            DescText.BackgroundTransparency = 1
            DescText.TextXAlignment = Enum.TextXAlignment.Left
            local Switch = Instance.new("Frame")
            Switch.Parent = ToggleFrame
            Switch.Size = UDim2.new(0, 36, 0, 20)
            Switch.Position = UDim2.new(1, -48, 0, 19)
            Switch.BackgroundColor3 = DARK4
            Switch.BorderSizePixel = 0
            Instance.new("UICorner", Switch).CornerRadius = UDim.new(1, 0)
            MakeStroke(Switch, GOLD2, 1, 0.6)

            local Dot = Instance.new("Frame")
            Dot.Parent = Switch
            Dot.Size = UDim2.new(0, 14, 0, 14)
            Dot.Position = UDim2.new(0, 3, 0.5, -7)
            Dot.BackgroundColor3 = TEXTS
            Dot.BorderSizePixel = 0
            Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

            local toggled = type(config.Default) == "boolean" and config.Default or false
            if toggled then
                Dot.Position = UDim2.new(0, 19, 0.5, -7)
                Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            end

            local Btn = Instance.new("TextButton")
            Btn.Parent = ToggleFrame
            Btn.Size = UDim2.new(1, 0, 0, 55)
            Btn.BackgroundTransparency = 1
            Btn.Text = ""
            Btn.ZIndex = 5

            Btn.MouseButton1Click:Connect(function()
                toggled = not toggled
                if toggled then
                    TweenService:Create(Dot, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
                        Position = UDim2.new(0, 19, 0.5, -7),
                        BackgroundColor3 = GOLD1,
                    }):Play()
                    TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = Color3.fromRGB(60, 50, 20)}):Play()
                else
                    TweenService:Create(Dot, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
                        Position = UDim2.new(0, 3, 0.5, -7),
                        BackgroundColor3 = TEXTS,
                    }):Play()
                    TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = DARK4}):Play()
                end
                if config.Callback then config.Callback(toggled, currentVal) end
            end)

            local Fill, SliderDot, ValLabel
            if hasSlider then
                local initialPos = (currentVal - min) / (max - min)

                local SliderLabel = Instance.new("TextLabel")
                SliderLabel.Parent = ToggleFrame
                SliderLabel.Text = config.SliderDescription or ""
                SliderLabel.Size = UDim2.new(0.6, 0, 0, 12)
                SliderLabel.Position = UDim2.new(0, 12, 0, 56)
                SliderLabel.TextColor3 = TEXTS
                SliderLabel.Font = Enum.Font.Gotham
                SliderLabel.TextSize = 9
                SliderLabel.BackgroundTransparency = 1
                SliderLabel.TextXAlignment = Enum.TextXAlignment.Left

                ValLabel = Instance.new("TextLabel")
                ValLabel.Parent = ToggleFrame
                ValLabel.Text = tostring(currentVal)
                ValLabel.Size = UDim2.new(0, 38, 0, 12)
                ValLabel.Position = UDim2.new(1, -50, 0, 56)
                ValLabel.TextColor3 = GOLD1
                ValLabel.Font = Enum.Font.GothamBold
                ValLabel.TextSize = 10
                ValLabel.BackgroundTransparency = 1
                ValLabel.TextXAlignment = Enum.TextXAlignment.Right

                local SliderTrack = Instance.new("Frame")
                SliderTrack.Parent = ToggleFrame
                SliderTrack.Size = UDim2.new(1, -24, 0, 4)
                SliderTrack.Position = UDim2.new(0, 12, 0, 73)
                SliderTrack.BackgroundColor3 = DARK4
                SliderTrack.BorderSizePixel = 0
                Instance.new("UICorner", SliderTrack).CornerRadius = UDim.new(1, 0)

                Fill = Instance.new("Frame")
                Fill.Parent = SliderTrack
                Fill.Size = UDim2.new(initialPos, 0, 1, 0)
                Fill.BackgroundColor3 = GOLD2
                Fill.BorderSizePixel = 0
                Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
                GoldGradient(Fill)

                SliderDot = Instance.new("Frame")
                SliderDot.Parent = SliderTrack
                SliderDot.Size = UDim2.new(0, 13, 0, 13)
                SliderDot.Position = UDim2.new(initialPos, 0, 0.5, 0)
                SliderDot.AnchorPoint = Vector2.new(0.5, 0.5)
                SliderDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                SliderDot.ZIndex = 5
                SliderDot.BorderSizePixel = 0
                Instance.new("UICorner", SliderDot).CornerRadius = UDim.new(1, 0)
                MakeStroke(SliderDot, GOLD2, 1.5, 0.2)

                local drag = false
                local function move(input)
                    local pos = math.clamp((input.Position.X - SliderTrack.AbsolutePosition.X) / SliderTrack.AbsoluteSize.X, 0, 1)
                    currentVal = math.floor(min + (max - min) * pos)
                    ValLabel.Text = tostring(currentVal)
                    TweenService:Create(Fill, TweenInfo.new(0.1), {Size = UDim2.new(pos, 0, 1, 0)}):Play()
                    TweenService:Create(SliderDot, TweenInfo.new(0.1), {Position = UDim2.new(pos, 0, 0.5, 0)}):Play()
                    if config.Callback and toggled then config.Callback(toggled, currentVal) end
                end

                SliderTrack.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        drag = true; move(i)
                    end
                end)
                UIS.InputChanged:Connect(function(i)
                    if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                        move(i)
                    end
                end)
                UIS.InputEnded:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        drag = false
                    end
                end)
            end

            return {
                GetState = function() return toggled end,
                GetValue = function() return currentVal end,
                SetState = function(state)
                    toggled = state
                    if toggled then
                        TweenService:Create(Dot, TweenInfo.new(0.18), {Position = UDim2.new(0, 19, 0.5, -7), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
                        TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = Color3.fromRGB(60, 50, 20)}):Play()
                    else
                        TweenService:Create(Dot, TweenInfo.new(0.18), {Position = UDim2.new(0, 3, 0.5, -7), BackgroundColor3 = TEXTS}):Play()
                        TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = DARK4}):Play()
                    end
                    if config.Callback then config.Callback(toggled, currentVal) end
                end,
                SetValue = function(value)
                    if hasSlider then
                        currentVal = math.clamp(value, min, max)
                        local pos = (currentVal - min) / (max - min)
                        if ValLabel then ValLabel.Text = tostring(currentVal) end
                        if Fill then TweenService:Create(Fill, TweenInfo.new(0.1), {Size = UDim2.new(pos, 0, 1, 0)}):Play() end
                        if SliderDot then TweenService:Create(SliderDot, TweenInfo.new(0.1), {Position = UDim2.new(pos, 0, 0.5, 0)}):Play() end
                        if config.Callback and toggled then config.Callback(toggled, currentVal) end
                    end
                end
            }
        end
        function Tab:Dropdown(config)
            local parent = self:GetSide(config.Section)
            if not parent then return end
            local options = config.Options or {"Option 1"}
            local selectedOption = config.Default or options[1]

            local DropFrame = Instance.new("Frame")
            DropFrame.Parent = parent
            DropFrame.Size = UDim2.new(1, 0, 0, 60)
            DropFrame.BackgroundColor3 = DARK3
            DropFrame.ClipsDescendants = false
            DropFrame.ZIndex = 5
            DropFrame.BorderSizePixel = 0
            Instance.new("UICorner", DropFrame).CornerRadius = GlobalCorner
            MakeStroke(DropFrame, GOLD2, 1, 0.7)

            local TitleText = Instance.new("TextLabel")
            TitleText.Parent = DropFrame
            TitleText.Text = config.Title or "Dropdown"
            TitleText.Size = UDim2.new(1, -12, 0, 20)
            TitleText.Position = UDim2.new(0, 12, 0, 8)
            TitleText.TextColor3 = TEXTW
            TitleText.Font = Enum.Font.GothamBold
            TitleText.TextSize = 12
            TitleText.BackgroundTransparency = 1
            TitleText.TextXAlignment = Enum.TextXAlignment.Left
            TitleText.ZIndex = 6

            local SelBox = Instance.new("Frame")
            SelBox.Parent = DropFrame
            SelBox.Size = UDim2.new(1, -20, 0, 20)
            SelBox.Position = UDim2.new(0, 10, 0, 32)
            SelBox.BackgroundColor3 = DARK4
            SelBox.ZIndex = 6
            SelBox.BorderSizePixel = 0
            Instance.new("UICorner", SelBox).CornerRadius = UDim.new(0, 5)
            MakeStroke(SelBox, GOLD2, 1, 0.5)
            local Arrow = Instance.new("TextLabel")
            Arrow.Parent = SelBox
            Arrow.Text = "▾"
            Arrow.Size = UDim2.new(0, 16, 1, 0)
            Arrow.Position = UDim2.new(1, -18, 0, 0)
            Arrow.TextColor3 = GOLD2
            Arrow.Font = Enum.Font.GothamBold
            Arrow.TextSize = 11
            Arrow.BackgroundTransparency = 1
            Arrow.ZIndex = 8

            local SelText = Instance.new("TextLabel")
            SelText.Parent = SelBox
            SelText.Text = selectedOption
            SelText.Size = UDim2.new(1, -22, 1, 0)
            SelText.Position = UDim2.new(0, 8, 0, 0)
            SelText.TextColor3 = GOLD3
            SelText.Font = Enum.Font.GothamBold
            SelText.TextSize = 10
            SelText.BackgroundTransparency = 1
            SelText.TextXAlignment = Enum.TextXAlignment.Left
            SelText.ZIndex = 7

            local DropBtn = Instance.new("TextButton")
            DropBtn.Parent = SelBox
            DropBtn.Size = UDim2.new(1, 0, 1, 0)
            DropBtn.BackgroundTransparency = 1
            DropBtn.Text = ""
            DropBtn.ZIndex = 10

            local OptionsHolder = Instance.new("Frame")
            OptionsHolder.Parent = DropFrame
            OptionsHolder.Size = UDim2.new(1, 0, 0, 0)
            OptionsHolder.Position = UDim2.new(0, 0, 0, 62)
            OptionsHolder.BackgroundColor3 = DARK2
            OptionsHolder.Visible = false
            OptionsHolder.ZIndex = 100
            OptionsHolder.ClipsDescendants = true
            OptionsHolder.BorderSizePixel = 0
            Instance.new("UICorner", OptionsHolder).CornerRadius = UDim.new(0, 7)
            MakeStroke(OptionsHolder, GOLD2, 1, 0.4)

            local OptionsScroll = Instance.new("ScrollingFrame")
            OptionsScroll.Parent = OptionsHolder
            OptionsScroll.Size = UDim2.new(1, -8, 1, -8)
            OptionsScroll.Position = UDim2.new(0, 4, 0, 4)
            OptionsScroll.BackgroundTransparency = 1
            OptionsScroll.ScrollBarThickness = 2
            OptionsScroll.ScrollBarImageColor3 = GOLD2
            OptionsScroll.ZIndex = 101
            OptionsScroll.CanvasSize = UDim2.new(0, 0, 0, #options * 26)
            local OL = Instance.new("UIListLayout", OptionsScroll)
            OL.Padding = UDim.new(0, 3)

            local isOpen = false
            for _, option in ipairs(options) do
                local OBtn = Instance.new("TextButton")
                OBtn.Parent = OptionsScroll
                OBtn.Size = UDim2.new(1, 0, 0, 23)
                OBtn.BackgroundColor3 = DARK3
                OBtn.Text = "  " .. option
                OBtn.TextColor3 = TEXTW
                OBtn.Font = Enum.Font.GothamBold
                OBtn.TextSize = 10
                OBtn.TextXAlignment = Enum.TextXAlignment.Left
                OBtn.ZIndex = 102
                OBtn.BorderSizePixel = 0
                Instance.new("UICorner", OBtn).CornerRadius = UDim.new(0, 5)

                OBtn.MouseEnter:Connect(function()
                    TweenService:Create(OBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(50, 45, 30)}):Play()
                    OBtn.TextColor3 = GOLD1
                end)
                OBtn.MouseLeave:Connect(function()
                    TweenService:Create(OBtn, TweenInfo.new(0.12), {BackgroundColor3 = DARK3}):Play()
                    OBtn.TextColor3 = TEXTW
                end)

                OBtn.MouseButton1Click:Connect(function()
                    selectedOption = option
                    SelText.Text = option
                    isOpen = false
                    OptionsHolder.Visible = false
                    Arrow.Rotation = 0
                    TweenService:Create(OptionsHolder, TweenInfo.new(0.18), {Size = UDim2.new(1, 0, 0, 0)}):Play()
                    if config.Callback then config.Callback(option) end
                end)
            end

            DropBtn.MouseButton1Click:Connect(function()
                isOpen = not isOpen
                OptionsHolder.Visible = isOpen
                Arrow.Rotation = isOpen and 180 or 0
                TweenService:Create(OptionsHolder, TweenInfo.new(0.18, Enum.EasingStyle.Quart), {
                    Size = isOpen and UDim2.new(1, 0, 0, math.min(120, #options * 26 + 8)) or UDim2.new(1, 0, 0, 0)
                }):Play()
            end)

            return {
                GetValue = function() return selectedOption end,
                SetValue = function(value)
                    selectedOption = value
                    SelText.Text = value
                    if config.Callback then config.Callback(value) end
                end
            }
        end
        function Tab:Checkbox(config)
            local parent = self:GetSide(config.Section)
            if not parent then return end

            local CheckFrame = Instance.new("Frame")
            CheckFrame.Parent = parent
            CheckFrame.Size = UDim2.new(1, 0, 0, 38)
            CheckFrame.BackgroundColor3 = DARK3
            CheckFrame.BorderSizePixel = 0
            Instance.new("UICorner", CheckFrame).CornerRadius = GlobalCorner
            MakeStroke(CheckFrame, GOLD2, 1, 0.7)

            local Label = Instance.new("TextLabel")
            Label.Parent = CheckFrame
            Label.Text = config.Title or "Checkbox"
            Label.Size = UDim2.new(1, -45, 1, 0)
            Label.Position = UDim2.new(0, 12, 0, 0)
            Label.TextColor3 = TEXTW
            Label.Font = Enum.Font.GothamBold
            Label.TextSize = 11
            Label.BackgroundTransparency = 1
            Label.TextXAlignment = Enum.TextXAlignment.Left

            if config.Description and config.Description ~= "" then
                Label.Size = UDim2.new(1, -45, 0, 20)
                Label.Position = UDim2.new(0, 12, 0, 5)
                local Desc = Instance.new("TextLabel")
                Desc.Parent = CheckFrame
                Desc.Text = config.Description
                Desc.Size = UDim2.new(1, -45, 0, 12)
                Desc.Position = UDim2.new(0, 12, 0, 23)
                Desc.TextColor3 = TEXTS
                Desc.Font = Enum.Font.Gotham
                Desc.TextSize = 9
                Desc.BackgroundTransparency = 1
                Desc.TextXAlignment = Enum.TextXAlignment.Left
            end

            local BoxBG = Instance.new("Frame")
            BoxBG.Parent = CheckFrame
            BoxBG.Size = UDim2.new(0, 20, 0, 20)
            BoxBG.Position = UDim2.new(1, -30, 0.5, -10)
            BoxBG.BackgroundColor3 = DARK4
            BoxBG.BorderSizePixel = 0
            Instance.new("UICorner", BoxBG).CornerRadius = UDim.new(0, 5)
            MakeStroke(BoxBG, GOLD2, 1, 0.5)

            local BoxFill = Instance.new("Frame")
            BoxFill.Parent = BoxBG
            BoxFill.Size = UDim2.new(0, 0, 0, 0)
            BoxFill.Position = UDim2.new(0.5, 0, 0.5, 0)
            BoxFill.AnchorPoint = Vector2.new(0.5, 0.5)
            BoxFill.BackgroundColor3 = GOLD1
            BoxFill.ZIndex = 2
            BoxFill.BorderSizePixel = 0
            Instance.new("UICorner", BoxFill).CornerRadius = UDim.new(0, 3)
            GoldGradient(BoxFill)

            local checked = config.Default or false
            if checked then BoxFill.Size = UDim2.new(0.75, 0, 0.75, 0) end

            local Btn = Instance.new("TextButton")
            Btn.Parent = CheckFrame
            Btn.Size = UDim2.new(1, 0, 1, 0)
            Btn.BackgroundTransparency = 1
            Btn.Text = ""
            Btn.ZIndex = 3

            Btn.MouseButton1Click:Connect(function()
                checked = not checked
                TweenService:Create(BoxFill, TweenInfo.new(0.15, Enum.EasingStyle.Back), {
                    Size = checked and UDim2.new(0.75, 0, 0.75, 0) or UDim2.new(0, 0, 0, 0)
                }):Play()
                if config.Callback then config.Callback(checked) end
            end)

            return {
                GetState = function() return checked end,
                SetState = function(state)
                    checked = state
                    TweenService:Create(BoxFill, TweenInfo.new(0.15), {
                        Size = checked and UDim2.new(0.75, 0, 0.75, 0) or UDim2.new(0, 0, 0, 0)
                    }):Play()
                end
            }
        end
        function Tab:Group(config)
            local parent = self:GetSide(config.Section)
            if not parent then return end

            local checkboxes = config.Checkboxes or {}
            local hasSlider = config.Min and config.Max
            local hasDropdown = config.Dropdown ~= nil
            local min = config.Min or 0
            local max = config.Max or 100
            local currentVal = config.SliderDefault or min
            if hasSlider then currentVal = math.clamp(currentVal, min, max) end

            local baseHeight = 58
            if hasDropdown then baseHeight = baseHeight + 30 end
            if hasSlider then baseHeight = baseHeight + 38 end
            if #checkboxes > 0 then baseHeight = baseHeight + (#checkboxes * 28) + 6 end

            local GroupFrame = Instance.new("Frame")
            GroupFrame.Parent = parent
            GroupFrame.Size = UDim2.new(1, 0, 0, baseHeight)
            GroupFrame.BackgroundColor3 = DARK3
            GroupFrame.BorderSizePixel = 0
            GroupFrame.ZIndex = 5
            Instance.new("UICorner", GroupFrame).CornerRadius = GlobalCorner
            MakeStroke(GroupFrame, GOLD2, 1, 0.6)
            local AccentBar = Instance.new("Frame")
            AccentBar.Parent = GroupFrame
            AccentBar.Size = UDim2.new(0, 3, 0.85, 0)
            AccentBar.Position = UDim2.new(0, 0, 0.075, 0)
            AccentBar.BackgroundColor3 = GOLD1
            AccentBar.BorderSizePixel = 0
            Instance.new("UICorner", AccentBar).CornerRadius = UDim.new(1, 0)
            GoldGradient(AccentBar)

            local TitleText = Instance.new("TextLabel")
            TitleText.Parent = GroupFrame
            TitleText.Text = config.Title or "Group"
            TitleText.Size = UDim2.new(1, -55, 0, 22)
            TitleText.Position = UDim2.new(0, 12, 0, 9)
            TitleText.TextColor3 = TEXTW
            TitleText.Font = Enum.Font.GothamBold
            TitleText.TextSize = 12
            TitleText.BackgroundTransparency = 1
            TitleText.TextXAlignment = Enum.TextXAlignment.Left
            TitleText.ZIndex = 6

            local DescText = Instance.new("TextLabel")
            DescText.Parent = GroupFrame
            DescText.Text = config.Description or ""
            DescText.Size = UDim2.new(1, -55, 0, 13)
            DescText.Position = UDim2.new(0, 12, 0, 32)
            DescText.TextColor3 = TEXTS
            DescText.Font = Enum.Font.Gotham
            DescText.TextSize = 9
            DescText.BackgroundTransparency = 1
            DescText.TextXAlignment = Enum.TextXAlignment.Left
            DescText.ZIndex = 6
            local Switch = Instance.new("Frame")
            Switch.Parent = GroupFrame
            Switch.Size = UDim2.new(0, 36, 0, 20)
            Switch.Position = UDim2.new(1, -48, 0, 19)
            Switch.BackgroundColor3 = DARK4
            Switch.BorderSizePixel = 0
            Switch.ZIndex = 6
            Instance.new("UICorner", Switch).CornerRadius = UDim.new(1, 0)
            MakeStroke(Switch, GOLD2, 1, 0.6)

            local Dot = Instance.new("Frame")
            Dot.Parent = Switch
            Dot.Size = UDim2.new(0, 14, 0, 14)
            Dot.Position = UDim2.new(0, 3, 0.5, -7)
            Dot.BackgroundColor3 = TEXTS
            Dot.ZIndex = 7
            Dot.BorderSizePixel = 0
            Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

            local toggled = type(config.Default) == "boolean" and config.Default or false
            local checkboxStates = {}
            local selectedOption = hasDropdown and (config.Dropdown.Default or config.Dropdown.Options[1]) or nil
            local Fill, SliderDot, ValLabel

            if toggled then
                Dot.Position = UDim2.new(0, 19, 0.5, -7)
                Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Switch.BackgroundColor3 = Color3.fromRGB(60, 50, 20)
            end

            local MainBtn = Instance.new("TextButton")
            MainBtn.Parent = GroupFrame
            MainBtn.Size = UDim2.new(1, 0, 0, 52)
            MainBtn.BackgroundTransparency = 1
            MainBtn.Text = ""
            MainBtn.ZIndex = 10

            MainBtn.MouseButton1Click:Connect(function()
                toggled = not toggled
                if toggled then
                    TweenService:Create(Dot, TweenInfo.new(0.18, Enum.EasingStyle.Back), {Position = UDim2.new(0, 19, 0.5, -7), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
                    TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = Color3.fromRGB(60, 50, 20)}):Play()
                else
                    TweenService:Create(Dot, TweenInfo.new(0.18, Enum.EasingStyle.Back), {Position = UDim2.new(0, 3, 0.5, -7), BackgroundColor3 = TEXTS}):Play()
                    TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = DARK4}):Play()
                end
                if config.Callback then config.Callback(toggled, selectedOption, currentVal, checkboxStates) end
            end)

            local currentYPos = 55
            if hasDropdown then
                local dropOpts = config.Dropdown.Options or {}
                local dropDesc = config.Dropdown.Description or ""

                if dropDesc ~= "" then
                    local DL = Instance.new("TextLabel")
                    DL.Parent = GroupFrame
                    DL.Text = dropDesc
                    DL.Size = UDim2.new(1, -20, 0, 11)
                    DL.Position = UDim2.new(0, 12, 0, currentYPos)
                    DL.TextColor3 = TEXTS
                    DL.Font = Enum.Font.Gotham
                    DL.TextSize = 9
                    DL.BackgroundTransparency = 1
                    DL.TextXAlignment = Enum.TextXAlignment.Left
                    DL.ZIndex = 6
                    currentYPos = currentYPos + 13
                    baseHeight = baseHeight + 13
                    GroupFrame.Size = UDim2.new(1, 0, 0, baseHeight)
                end

                local SelBox = Instance.new("Frame")
                SelBox.Parent = GroupFrame
                SelBox.Size = UDim2.new(1, -20, 0, 20)
                SelBox.Position = UDim2.new(0, 10, 0, currentYPos)
                SelBox.BackgroundColor3 = DARK4
                SelBox.ZIndex = 6
                SelBox.BorderSizePixel = 0
                Instance.new("UICorner", SelBox).CornerRadius = UDim.new(0, 5)
                MakeStroke(SelBox, GOLD2, 1, 0.5)

                local Arrow = Instance.new("TextLabel")
                Arrow.Parent = SelBox
                Arrow.Text = "▾"
                Arrow.Size = UDim2.new(0, 16, 1, 0)
                Arrow.Position = UDim2.new(1, -18, 0, 0)
                Arrow.TextColor3 = GOLD2
                Arrow.Font = Enum.Font.GothamBold
                Arrow.TextSize = 10
                Arrow.BackgroundTransparency = 1
                Arrow.ZIndex = 8

                local SelText = Instance.new("TextLabel")
                SelText.Parent = SelBox
                SelText.Text = selectedOption
                SelText.Size = UDim2.new(1, -22, 1, 0)
                SelText.Position = UDim2.new(0, 8, 0, 0)
                SelText.TextColor3 = GOLD3
                SelText.Font = Enum.Font.GothamBold
                SelText.TextSize = 10
                SelText.BackgroundTransparency = 1
                SelText.TextXAlignment = Enum.TextXAlignment.Left
                SelText.ZIndex = 7

                local DropBtn = Instance.new("TextButton")
                DropBtn.Parent = SelBox
                DropBtn.Size = UDim2.new(1, 0, 1, 0)
                DropBtn.BackgroundTransparency = 1
                DropBtn.Text = ""
                DropBtn.ZIndex = 11

                local OptionsHolder = Instance.new("Frame")
                OptionsHolder.Parent = GroupFrame
                OptionsHolder.Size = UDim2.new(1, 0, 0, 0)
                OptionsHolder.Position = UDim2.new(0, 0, 0, currentYPos + 22)
                OptionsHolder.BackgroundColor3 = DARK2
                OptionsHolder.Visible = false
                OptionsHolder.ZIndex = 100
                OptionsHolder.ClipsDescendants = true
                OptionsHolder.BorderSizePixel = 0
                Instance.new("UICorner", OptionsHolder).CornerRadius = UDim.new(0, 6)
                MakeStroke(OptionsHolder, GOLD2, 1, 0.4)

                local OScroll = Instance.new("ScrollingFrame")
                OScroll.Parent = OptionsHolder
                OScroll.Size = UDim2.new(1, -8, 1, -6)
                OScroll.Position = UDim2.new(0, 4, 0, 3)
                OScroll.BackgroundTransparency = 1
                OScroll.ScrollBarThickness = 2
                OScroll.ScrollBarImageColor3 = GOLD2
                OScroll.ZIndex = 101
                OScroll.CanvasSize = UDim2.new(0, 0, 0, #dropOpts * 26)
                local OL2 = Instance.new("UIListLayout", OScroll)
                OL2.Padding = UDim.new(0, 3)

                local isOpen = false
                for _, opt in ipairs(dropOpts) do
                    local OB = Instance.new("TextButton")
                    OB.Parent = OScroll
                    OB.Size = UDim2.new(1, 0, 0, 23)
                    OB.BackgroundColor3 = DARK3
                    OB.Text = "  " .. opt
                    OB.TextColor3 = TEXTW
                    OB.Font = Enum.Font.GothamBold
                    OB.TextSize = 10
                    OB.TextXAlignment = Enum.TextXAlignment.Left
                    OB.ZIndex = 102
                    OB.BorderSizePixel = 0
                    Instance.new("UICorner", OB).CornerRadius = UDim.new(0, 4)

                    OB.MouseEnter:Connect(function() OB.TextColor3 = GOLD1 end)
                    OB.MouseLeave:Connect(function() OB.TextColor3 = TEXTW end)

                    OB.MouseButton1Click:Connect(function()
                        selectedOption = opt
                        SelText.Text = opt
                        isOpen = false
                        OptionsHolder.Visible = false
                        Arrow.Rotation = 0
                        TweenService:Create(OptionsHolder, TweenInfo.new(0.18), {Size = UDim2.new(1, 0, 0, 0)}):Play()
                        if config.Callback then config.Callback(toggled, selectedOption, currentVal, checkboxStates) end
                    end)
                end

                DropBtn.MouseButton1Click:Connect(function()
                    isOpen = not isOpen
                    OptionsHolder.Visible = isOpen
                    Arrow.Rotation = isOpen and 180 or 0
                    TweenService:Create(OptionsHolder, TweenInfo.new(0.18), {
                        Size = isOpen and UDim2.new(1, 0, 0, math.min(110, #dropOpts * 26 + 6)) or UDim2.new(1, 0, 0, 0)
                    }):Play()
                end)

                currentYPos = currentYPos + 30
            end
            if hasSlider then
                local sliderDesc = config.SliderDescription or ""
                local initialPos = (currentVal - min) / (max - min)

                if sliderDesc ~= "" then
                    local SL = Instance.new("TextLabel")
                    SL.Parent = GroupFrame
                    SL.Text = sliderDesc
                    SL.Size = UDim2.new(0.6, 0, 0, 11)
                    SL.Position = UDim2.new(0, 12, 0, currentYPos + 2)
                    SL.TextColor3 = TEXTS
                    SL.Font = Enum.Font.Gotham
                    SL.TextSize = 9
                    SL.BackgroundTransparency = 1
                    SL.TextXAlignment = Enum.TextXAlignment.Left
                    SL.ZIndex = 6
                end

                ValLabel = Instance.new("TextLabel")
                ValLabel.Parent = GroupFrame
                ValLabel.Text = tostring(currentVal)
                ValLabel.Size = UDim2.new(0, 38, 0, 11)
                ValLabel.Position = UDim2.new(1, -50, 0, currentYPos + 2)
                ValLabel.TextColor3 = GOLD1
                ValLabel.Font = Enum.Font.GothamBold
                ValLabel.TextSize = 10
                ValLabel.BackgroundTransparency = 1
                ValLabel.TextXAlignment = Enum.TextXAlignment.Right
                ValLabel.ZIndex = 6

                local SliderTrack = Instance.new("Frame")
                SliderTrack.Parent = GroupFrame
                SliderTrack.Size = UDim2.new(1, -24, 0, 4)
                SliderTrack.Position = UDim2.new(0, 12, 0, currentYPos + (sliderDesc ~= "" and 17 or 10))
                SliderTrack.BackgroundColor3 = DARK4
                SliderTrack.ZIndex = 6
                SliderTrack.BorderSizePixel = 0
                Instance.new("UICorner", SliderTrack).CornerRadius = UDim.new(1, 0)

                Fill = Instance.new("Frame")
                Fill.Parent = SliderTrack
                Fill.Size = UDim2.new(initialPos, 0, 1, 0)
                Fill.BackgroundColor3 = GOLD2
                Fill.ZIndex = 6
                Fill.BorderSizePixel = 0
                Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
                GoldGradient(Fill)

                SliderDot = Instance.new("Frame")
                SliderDot.Parent = SliderTrack
                SliderDot.Size = UDim2.new(0, 13, 0, 13)
                SliderDot.Position = UDim2.new(initialPos, 0, 0.5, 0)
                SliderDot.AnchorPoint = Vector2.new(0.5, 0.5)
                SliderDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                SliderDot.ZIndex = 11
                SliderDot.BorderSizePixel = 0
                Instance.new("UICorner", SliderDot).CornerRadius = UDim.new(1, 0)
                MakeStroke(SliderDot, GOLD2, 1.5, 0.2)

                local drag = false
                local function move(input)
                    local pos = math.clamp((input.Position.X - SliderTrack.AbsolutePosition.X) / SliderTrack.AbsoluteSize.X, 0, 1)
                    currentVal = math.floor(min + (max - min) * pos)
                    ValLabel.Text = tostring(currentVal)
                    TweenService:Create(Fill, TweenInfo.new(0.1), {Size = UDim2.new(pos, 0, 1, 0)}):Play()
                    TweenService:Create(SliderDot, TweenInfo.new(0.1), {Position = UDim2.new(pos, 0, 0.5, 0)}):Play()
                    if config.Callback and toggled then config.Callback(toggled, selectedOption, currentVal, checkboxStates) end
                end

                SliderTrack.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        drag = true; move(i)
                    end
                end)
                UIS.InputChanged:Connect(function(i)
                    if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                        move(i)
                    end
                end)
                UIS.InputEnded:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        drag = false
                    end
                end)

                currentYPos = currentYPos + 38
            end
            if #checkboxes > 0 then
                local cbDesc = config.CheckboxesDescription or ""
                if cbDesc ~= "" then
                    local CL = Instance.new("TextLabel")
                    CL.Parent = GroupFrame
                    CL.Text = cbDesc
                    CL.Size = UDim2.new(1, -20, 0, 11)
                    CL.Position = UDim2.new(0, 12, 0, currentYPos)
                    CL.TextColor3 = TEXTS
                    CL.Font = Enum.Font.Gotham
                    CL.TextSize = 9
                    CL.BackgroundTransparency = 1
                    CL.TextXAlignment = Enum.TextXAlignment.Left
                    CL.ZIndex = 6
                    currentYPos = currentYPos + 13
                    baseHeight = baseHeight + 13
                    GroupFrame.Size = UDim2.new(1, 0, 0, baseHeight)
                end

                local CC = Instance.new("Frame")
                CC.Parent = GroupFrame
                CC.Size = UDim2.new(1, -20, 0, #checkboxes * 28)
                CC.Position = UDim2.new(0, 10, 0, currentYPos)
                CC.BackgroundTransparency = 1
                CC.ZIndex = 6

                local CCLayout = Instance.new("UIListLayout")
                CCLayout.Parent = CC
                CCLayout.Padding = UDim.new(0, 4)

                for _, name in ipairs(checkboxes) do
                    checkboxStates[name] = false

                    local CF = Instance.new("Frame")
                    CF.Parent = CC
                    CF.Size = UDim2.new(1, 0, 0, 24)
                    CF.BackgroundTransparency = 1
                    CF.ZIndex = 6

                    local CLabel = Instance.new("TextLabel")
                    CLabel.Parent = CF
                    CLabel.Text = name
                    CLabel.Size = UDim2.new(1, -30, 1, 0)
                    CLabel.Position = UDim2.new(0, 5, 0, 0)
                    CLabel.TextColor3 = TEXTS
                    CLabel.Font = Enum.Font.Gotham
                    CLabel.TextSize = 10
                    CLabel.BackgroundTransparency = 1
                    CLabel.TextXAlignment = Enum.TextXAlignment.Left
                    CLabel.ZIndex = 6

                    local CBox = Instance.new("Frame")
                    CBox.Parent = CF
                    CBox.Size = UDim2.new(0, 16, 0, 16)
                    CBox.Position = UDim2.new(1, -20, 0.5, -8)
                    CBox.BackgroundColor3 = DARK4
                    CBox.ZIndex = 6
                    CBox.BorderSizePixel = 0
                    Instance.new("UICorner", CBox).CornerRadius = UDim.new(0, 4)
                    MakeStroke(CBox, GOLD2, 1, 0.55)

                    local CFill = Instance.new("Frame")
                    CFill.Parent = CBox
                    CFill.Size = UDim2.new(0, 0, 0, 0)
                    CFill.Position = UDim2.new(0.5, 0, 0.5, 0)
                    CFill.AnchorPoint = Vector2.new(0.5, 0.5)
                    CFill.BackgroundColor3 = GOLD1
                    CFill.ZIndex = 7
                    CFill.BorderSizePixel = 0
                    Instance.new("UICorner", CFill).CornerRadius = UDim.new(0, 2)
                    GoldGradient(CFill)

                    local CBtn = Instance.new("TextButton")
                    CBtn.Parent = CF
                    CBtn.Size = UDim2.new(1, 0, 1, 0)
                    CBtn.BackgroundTransparency = 1
                    CBtn.Text = ""
                    CBtn.ZIndex = 8

                    CBtn.MouseButton1Click:Connect(function()
                        checkboxStates[name] = not checkboxStates[name]
                        TweenService:Create(CFill, TweenInfo.new(0.15, Enum.EasingStyle.Back), {
                            Size = checkboxStates[name] and UDim2.new(0.72, 0, 0.72, 0) or UDim2.new(0, 0, 0, 0)
                        }):Play()
                        if checkboxStates[name] then
                            CLabel.TextColor3 = GOLD3
                        else
                            CLabel.TextColor3 = TEXTS
                        end
                        if config.Callback then config.Callback(toggled, selectedOption, currentVal, checkboxStates) end
                    end)
                end
            end

            return {
                GetToggleState = function() return toggled end,
                GetDropdownValue = function() return selectedOption end,
                GetSliderValue = function() return currentVal end,
                GetCheckboxStates = function() return checkboxStates end,
                SetToggleState = function(state)
                    toggled = state
                    if toggled then
                        TweenService:Create(Dot, TweenInfo.new(0.18), {Position = UDim2.new(0, 19, 0.5, -7), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
                        TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = Color3.fromRGB(60, 50, 20)}):Play()
                    else
                        TweenService:Create(Dot, TweenInfo.new(0.18), {Position = UDim2.new(0, 3, 0.5, -7), BackgroundColor3 = TEXTS}):Play()
                        TweenService:Create(Switch, TweenInfo.new(0.18), {BackgroundColor3 = DARK4}):Play()
                    end
                    if config.Callback then config.Callback(toggled, selectedOption, currentVal, checkboxStates) end
                end,
                SetSliderValue = function(value)
                    currentVal = math.clamp(value, min, max)
                    if hasSlider and Fill and SliderDot and ValLabel then
                        local pos = (currentVal - min) / (max - min)
                        ValLabel.Text = tostring(currentVal)
                        TweenService:Create(Fill, TweenInfo.new(0.1), {Size = UDim2.new(pos, 0, 1, 0)}):Play()
                        TweenService:Create(SliderDot, TweenInfo.new(0.1), {Position = UDim2.new(pos, 0, 0.5, 0)}):Play()
                        if config.Callback and toggled then config.Callback(toggled, selectedOption, currentVal, checkboxStates) end
                    end
                end,
                SetCheckboxState = function(name, state)
                    if checkboxStates[name] ~= nil then
                        checkboxStates[name] = state
                        if config.Callback then config.Callback(toggled, selectedOption, currentVal, checkboxStates) end
                    end
                end
            }
        end

        return Tab
    end

    return Window
end

return Library
