-- ============================================================
-- Loop Scripts v2.8
-- Works on: Delta, Solara, Xeno, Synapse, Fluxus, AWP, Wave, Volt
-- ============================================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer

local function SafeParent()
    local ok, gui = pcall(function() return CoreGui end)
    if ok and gui then
        local ex = gui:FindFirstChild("LoopScripts")
        if ex then ex:Destroy() end
        return gui
    end
    local pg = Player:WaitForChild("PlayerGui")
    local ex = pg:FindFirstChild("LoopScripts")
    if ex then ex:Destroy() end
    return pg
end

local ParentGui = SafeParent()

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LoopScripts"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = ParentGui

local Theme = {
    Background = Color3.fromRGB(20, 14, 24),
    Sidebar = Color3.fromRGB(15, 10, 19),
    Panel = Color3.fromRGB(27, 19, 32),
    Accent = Color3.fromRGB(168, 85, 247),
    Text = Color3.fromRGB(246, 244, 250),
    TextDim = Color3.fromRGB(155, 145, 168),
    ToggleOff = Color3.fromRGB(44, 32, 52),
    Stroke = Color3.fromRGB(72, 48, 92),
    SearchBg = Color3.fromRGB(34, 24, 41),
}
local FontMain = Enum.Font.GothamMedium
local FontBold = Enum.Font.GothamBold

local function Create(className, props)
    local inst = Instance.new(className)
    for k, v in pairs(props) do inst[k] = v end
    return inst
end

-- ============================================================
-- LOADING
-- ============================================================
local LoadingFrame = Create("Frame", {
    Parent = ScreenGui, Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(8, 5, 11), ZIndex = 100
})

local LoadBgGrad = Create("UIGradient", {
    Parent = LoadingFrame,
    Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 5, 11)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(24, 14, 34)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 5, 11)),
    },
    Rotation = 45
})

local GlowContainer = Create("Frame", {
    Parent = LoadingFrame, Size = UDim2.new(0, 200, 0, 200),
    Position = UDim2.new(0.5, -100, 0.5, -100),
    BackgroundTransparency = 1, ZIndex = 101
})
Create("UICorner", {Parent = GlowContainer, CornerRadius = UDim.new(1, 0)})

local OuterGlow = Create("Frame", {
    Parent = GlowContainer, Size = UDim2.new(1, 40, 1, 40),
    Position = UDim2.new(0, -20, 0, -20),
    BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.85,
    BorderSizePixel = 0, ZIndex = 100
})
Create("UICorner", {Parent = OuterGlow, CornerRadius = UDim.new(1, 0)})

local Ring = Create("Frame", {
    Parent = GlowContainer, Size = UDim2.new(0, 90, 0, 90),
    Position = UDim2.new(0.5, -45, 0.5, -45),
    BackgroundTransparency = 1, ZIndex = 102
})
Create("UICorner", {Parent = Ring, CornerRadius = UDim.new(1, 0)})
local RingGrad = Create("UIGradient", {
    Parent = Ring,
    Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Theme.Accent),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(220, 140, 255)),
        ColorSequenceKeypoint.new(0.66, Color3.fromRGB(120, 60, 200)),
        ColorSequenceKeypoint.new(1, Theme.Accent),
    }
})
local RingStroke = Create("UIStroke", {Parent = Ring, Color = Theme.Accent, Thickness = 4, Transparency = 0})

local CenterDot = Create("Frame", {
    Parent = GlowContainer, Size = UDim2.new(0, 16, 0, 16),
    Position = UDim2.new(0.5, -8, 0.5, -8),
    BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 104
})
Create("UICorner", {Parent = CenterDot, CornerRadius = UDim.new(1, 0)})

local LoadingText = Create("TextLabel", {
    Parent = LoadingFrame, Size = UDim2.new(0, 400, 0, 50),
    Position = UDim2.new(0.5, -200, 0.5, 120),
    BackgroundTransparency = 1, Text = "LOOP SCRIPTS",
    Font = FontBold, TextSize = 36,
    TextColor3 = Theme.Text, TextTransparency = 1, ZIndex = 102
})
local LoadingTextStroke = Create("UIStroke", {Parent = LoadingText, Color = Theme.Accent, Thickness = 1.5, Transparency = 1})

local TextGlow = Create("TextLabel", {
    Parent = LoadingFrame, Size = UDim2.new(0, 400, 0, 50),
    Position = UDim2.new(0.5, -200, 0.5, 120),
    BackgroundTransparency = 1, Text = "LOOP SCRIPTS",
    Font = FontBold, TextSize = 36,
    TextColor3 = Theme.Accent, TextTransparency = 1, ZIndex = 101
})

local SubtitleText = Create("TextLabel", {
    Parent = LoadingFrame, Size = UDim2.new(0, 400, 0, 20),
    Position = UDim2.new(0.5, -200, 0.5, 172),
    BackgroundTransparency = 1, Text = "LOADING · v2.8",
    Font = FontMain, TextSize = 13,
    TextColor3 = Theme.TextDim, TextTransparency = 1, ZIndex = 102
})

local ProgressBg = Create("Frame", {
    Parent = LoadingFrame, Size = UDim2.new(0, 300, 0, 3),
    Position = UDim2.new(0.5, -150, 0.5, 210),
    BackgroundColor3 = Color3.fromRGB(40, 30, 50), BorderSizePixel = 0,
    BackgroundTransparency = 1, ZIndex = 102
})
Create("UICorner", {Parent = ProgressBg, CornerRadius = UDim.new(1, 0)})
local ProgressFill = Create("Frame", {
    Parent = ProgressBg, Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 103
})
Create("UICorner", {Parent = ProgressFill, CornerRadius = UDim.new(1, 0)})

task.spawn(function()
    while LoadingFrame.Parent do
        TweenService:Create(OuterGlow, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {BackgroundTransparency = 0.65}):Play()
        task.wait(1.5)
        TweenService:Create(OuterGlow, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {BackgroundTransparency = 0.9}):Play()
        task.wait(1.5)
    end
end)

task.spawn(function()
    while LoadingFrame.Parent do
        local startRot = RingGrad.Rotation
        TweenService:Create(RingGrad, TweenInfo.new(2, Enum.EasingStyle.Linear), {Rotation = startRot + 360}):Play()
        task.wait(2)
    end
end)

task.spawn(function()
    while LoadingFrame.Parent do
        TweenService:Create(CenterDot, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(0.5, -11, 0.5, -11)}):Play()
        task.wait(0.6)
        TweenService:Create(CenterDot, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(0.5, -6, 0.5, -6)}):Play()
        task.wait(0.6)
    end
end)

TweenService:Create(ProgressBg, TweenInfo.new(0.3), {BackgroundTransparency = 0.3}):Play()
TweenService:Create(ProgressFill, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 1, 0)}):Play()

task.wait(0.2)
TweenService:Create(LoadingText, TweenInfo.new(0.7, Enum.EasingStyle.Back), {TextTransparency = 0}):Play()
TweenService:Create(LoadingTextStroke, TweenInfo.new(0.7), {Transparency = 0.4}):Play()
TweenService:Create(SubtitleText, TweenInfo.new(0.9), {TextTransparency = 0}):Play()

task.spawn(function()
    while LoadingFrame.Parent do
        TweenService:Create(TextGlow, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {TextTransparency = 0.75}):Play()
        task.wait(0.8)
        TweenService:Create(TextGlow, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {TextTransparency = 0.95}):Play()
        task.wait(0.8)
    end
end)

task.wait(1.6)

TweenService:Create(LoadingFrame, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
TweenService:Create(LoadingText, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
TweenService:Create(LoadingTextStroke, TweenInfo.new(0.4), {Transparency = 1}):Play()
TweenService:Create(TextGlow, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
TweenService:Create(SubtitleText, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
TweenService:Create(RingStroke, TweenInfo.new(0.4), {Transparency = 1}):Play()
TweenService:Create(CenterDot, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
TweenService:Create(OuterGlow, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
TweenService:Create(ProgressBg, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
TweenService:Create(ProgressFill, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()

task.wait(0.55)
LoadingFrame:Destroy()

-- Main
local baseW, baseH = 780, 540
local Outline = Create("Frame", {
    Parent = ScreenGui, Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0, ZIndex = 9
})
Create("UICorner", {Parent = Outline, CornerRadius = UDim.new(0, 12)})
local MainFrame = Create("Frame", {
    Parent = ScreenGui, Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = Theme.Background, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 10
})
Create("UICorner", {Parent = MainFrame, CornerRadius = UDim.new(0, 11)})

TweenService:Create(Outline, TweenInfo.new(0.45, Enum.EasingStyle.Back), {
    Size = UDim2.new(0, baseW+2, 0, baseH+2), Position = UDim2.new(0.5, -(baseW+2)/2, 0.5, -(baseH+2)/2)
}):Play()
TweenService:Create(MainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back), {
    Size = UDim2.new(0, baseW, 0, baseH), Position = UDim2.new(0.5, -baseW/2, 0.5, -baseH/2)
}):Play()

local DragBar = Create("TextButton", {
    Parent = MainFrame, Size = UDim2.new(1, 0, 0, 45), BackgroundTransparency = 1,
    Text = "", AutoButtonColor = false, ZIndex = 50
})

-- Background
local BgLayer = Create("Frame", {
    Parent = MainFrame, Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(11, 7, 15), BorderSizePixel = 0, ZIndex = 1, ClipsDescendants = true
})
local BgThreads = {}
local CurrentBg = "Starfield"
local BgEnabled = true
local AccentElements = {}

local function RegisterAccent(inst, prop) table.insert(AccentElements, {obj = inst, prop = prop}) end
local function ApplyAccentColor(newColor)
    Theme.Accent = newColor
    RingStroke.Color = newColor
    LoadingTextStroke.Color = newColor
    for _, item in ipairs(AccentElements) do
        if item.obj and item.obj.Parent then item.obj[item.prop] = newColor end
    end
end
local function StopBg()
    for _, t in ipairs(BgThreads) do pcall(function() task.cancel(t) end) end
    BgThreads = {}
    for _, v in ipairs(BgLayer:GetChildren()) do
        if v:IsA("Frame") or v:IsA("ImageLabel") or v:IsA("UIGradient") then v:Destroy() end
    end
end
local function PlayBg(name)
    StopBg()
    CurrentBg = name
    if not BgEnabled then return end
    table.insert(BgThreads, task.spawn(function()
        if name == "Starfield" then
            while CurrentBg == "Starfield" and BgEnabled do
                local s = Create("Frame", {
                    Parent = BgLayer, Size = UDim2.new(0, 3, 0, 3),
                    Position = UDim2.new(math.random(), 0, 1.1, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 1
                })
                TweenService:Create(s, TweenInfo.new(math.random(1, 3), Enum.EasingStyle.Linear), {Position = UDim2.new(math.random(), 0, -0.1, 0)}):Play()
                task.delay(3, function() if s then s:Destroy() end end)
                task.wait(0.03)
            end
        elseif name == "Matrix Rain" then
            while CurrentBg == "Matrix Rain" and BgEnabled do
                local f = Create("Frame", {
                    Parent = BgLayer, Size = UDim2.new(0, 2, 0, math.random(22, 65)),
                    Position = UDim2.new(math.random(), 0, -0.2, 0),
                    BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 1
                })
                TweenService:Create(f, TweenInfo.new(math.random(2, 4), Enum.EasingStyle.Linear), {Position = UDim2.new(f.Position.X.Scale, 0, 1.2, 0), BackgroundTransparency = 1}):Play()
                task.delay(4, function() if f then f:Destroy() end end)
                task.wait(0.06)
            end
        end
    end))
end
PlayBg("Starfield")

-- Sidebar
local Sidebar = Create("Frame", {
    Parent = MainFrame, Size = UDim2.new(0, 200, 1, 0),
    BackgroundColor3 = Theme.Sidebar, BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 11
})
local brandTitle = Create("TextLabel", {
    Parent = Sidebar, Size = UDim2.new(1, -30, 0, 30),
    Position = UDim2.new(0, 20, 0, 24), BackgroundTransparency = 1,
    Text = "LOOP SCRIPTS", Font = FontBold, TextSize = 21,
    TextColor3 = Theme.Accent, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 12
})
RegisterAccent(brandTitle, "TextColor3")
Create("TextLabel", {
    Parent = Sidebar, Size = UDim2.new(1, -30, 0, 15), Position = UDim2.new(0, 20, 0, 50),
    BackgroundTransparency = 1, Text = "v2.8 • Tap dot or RShift", Font = FontMain, TextSize = 11,
    TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 12
})
Create("TextLabel", {
    Parent = Sidebar, Size = UDim2.new(1, -30, 0, 15), Position = UDim2.new(0, 20, 0, 88),
    BackgroundTransparency = 1, Text = "MODULES", Font = FontBold, TextSize = 11,
    TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 12
})

-- Tab System
local Tabs = {}
local ActiveTab = nil

local function CreateTab(name, yPos)
    local btn = Create("TextButton", {
        Parent = Sidebar, Size = UDim2.new(1, -20, 0, 34), Position = UDim2.new(0, 10, 0, yPos),
        BackgroundColor3 = Theme.Accent, BackgroundTransparency = 1, Text = "",
        AutoButtonColor = false, ZIndex = 12
    })
    RegisterAccent(btn, "BackgroundColor3")
    Create("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 6)})
    local indicator = Create("Frame", {
        Parent = btn, Size = UDim2.new(0, 3, 0, 16), Position = UDim2.new(0, 12, 0.5, -8),
        BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, BackgroundTransparency = 1, ZIndex = 13
    })
    RegisterAccent(indicator, "BackgroundColor3")
    Create("UICorner", {Parent = indicator, CornerRadius = UDim.new(1, 0)})
    local textLbl = Create("TextLabel", {
        Parent = btn, Size = UDim2.new(1, -30, 1, 0), Position = UDim2.new(0, 25, 0, 0),
        BackgroundTransparency = 1, Text = name, Font = FontMain, TextSize = 13,
        TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 13
    })
    btn.MouseEnter:Connect(function()
        if ActiveTab ~= name then
            TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0.9}):Play()
            TweenService:Create(textLbl, TweenInfo.new(0.2), {TextColor3 = Theme.Text}):Play()
        end
    end)
    btn.MouseLeave:Connect(function()
        if ActiveTab ~= name then
            TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
            TweenService:Create(textLbl, TweenInfo.new(0.2), {TextColor3 = Theme.TextDim}):Play()
        end
    end)
    btn.MouseButton1Click:Connect(function()
        if ActiveTab ~= name then
            if ActiveTab and Tabs[ActiveTab] then
                local prev = Tabs[ActiveTab]
                TweenService:Create(prev.btn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
                TweenService:Create(prev.text, TweenInfo.new(0.2), {TextColor3 = Theme.TextDim}):Play()
                TweenService:Create(prev.indicator, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
                prev.frame.Visible = false
            end
            ActiveTab = name
            local cur = Tabs[name]
            TweenService:Create(cur.btn, TweenInfo.new(0.2), {BackgroundTransparency = 0.85}):Play()
            TweenService:Create(cur.text, TweenInfo.new(0.2), {TextColor3 = Theme.Text}):Play()
            TweenService:Create(cur.indicator, TweenInfo.new(0.2), {BackgroundTransparency = 0}):Play()
            cur.frame.Visible = true
        end
    end)
    return btn, textLbl, indicator
end

-- Content
local Content = Create("Frame", {
    Parent = MainFrame, Size = UDim2.new(1, -210, 1, -20), Position = UDim2.new(0, 210, 0, 10),
    BackgroundColor3 = Theme.Panel, BackgroundTransparency = 0.2, BorderSizePixel = 0,
    ZIndex = 11, ClipsDescendants = true
})
Create("UICorner", {Parent = Content, CornerRadius = UDim.new(0, 8)})
local TopBar = Create("Frame", {
    Parent = Content, Size = UDim2.new(1, -20, 0, 38), Position = UDim2.new(0, 10, 0, 10),
    BackgroundColor3 = Theme.SearchBg, BackgroundTransparency = 0.2, BorderSizePixel = 0, ZIndex = 12
})
Create("UICorner", {Parent = TopBar, CornerRadius = UDim.new(0, 6)})
local SearchBox = Create("TextBox", {
    Parent = TopBar, Size = UDim2.new(1, -24, 1, 0), Position = UDim2.new(0, 14, 0, 0),
    BackgroundTransparency = 1, Text = "", PlaceholderText = "Search features...",
    Font = FontMain, TextSize = 13, TextColor3 = Theme.Text, PlaceholderColor3 = Theme.TextDim,
    TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, ZIndex = 13
})
local TabContainer = Create("Frame", {
    Parent = Content, Size = UDim2.new(1, -20, 1, -62), Position = UDim2.new(0, 10, 0, 56),
    BackgroundTransparency = 1, ZIndex = 12, ClipsDescendants = true
})

-- Components
local SearchableItems = {}

local function CreateSectionHeader(parent, order, titleText)
    local lbl = Create("TextLabel", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 18), LayoutOrder = order,
        BackgroundTransparency = 1, Text = titleText, Font = FontBold, TextSize = 12,
        TextColor3 = Theme.Accent, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14
    })
    RegisterAccent(lbl, "TextColor3")
    return lbl
end

local function CreateToggle(parent, order, text, defaultState, callback)
    local frame = Create("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 28), LayoutOrder = order,
        BackgroundTransparency = 1, ZIndex = 13
    })
    Create("TextLabel", {
        Parent = frame, Size = UDim2.new(1, -56, 1, 0), BackgroundTransparency = 1,
        Text = text, Font = FontMain, TextSize = 13, TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14
    })
    local toggleBg = Create("Frame", {
        Parent = frame, Size = UDim2.new(0, 36, 0, 18), Position = UDim2.new(1, -36, 0.5, -9),
        BackgroundColor3 = defaultState and Theme.Accent or Theme.ToggleOff,
        BorderSizePixel = 0, ZIndex = 14
    })
    if defaultState then RegisterAccent(toggleBg, "BackgroundColor3") end
    Create("UICorner", {Parent = toggleBg, CornerRadius = UDim.new(1, 0)})
    local toggleKnob = Create("Frame", {
        Parent = toggleBg, Size = UDim2.new(0, 12, 0, 12),
        Position = defaultState and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 15
    })
    Create("UICorner", {Parent = toggleKnob, CornerRadius = UDim.new(1, 0)})
    local isToggled = defaultState
    toggleBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isToggled = not isToggled
            local targetPos = isToggled and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
            local targetColor = isToggled and Theme.Accent or Theme.ToggleOff
            TweenService:Create(toggleKnob, TweenInfo.new(0.18), {Position = targetPos}):Play()
            TweenService:Create(toggleBg, TweenInfo.new(0.18), {BackgroundColor3 = targetColor}):Play()
            if callback then callback(isToggled) end
        end
    end)
    table.insert(SearchableItems, {frame = frame, label = string.lower(text)})
    return frame
end

local function CreateActionButton(parent, order, text, buttonLabel, callback)
    local frame = Create("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 28), LayoutOrder = order,
        BackgroundTransparency = 1, ZIndex = 13
    })
    Create("TextLabel", {
        Parent = frame, Size = UDim2.new(0.65, 0, 1, 0), BackgroundTransparency = 1,
        Text = text, Font = FontMain, TextSize = 13, TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14
    })
    local btn = Create("TextButton", {
        Parent = frame, Size = UDim2.new(0.32, 0, 0, 22), Position = UDim2.new(0.68, 0, 0.5, -11),
        BackgroundColor3 = Theme.SearchBg, Text = buttonLabel or "Execute",
        Font = FontBold, TextSize = 11, TextColor3 = Theme.Text, AutoButtonColor = false, ZIndex = 14
    })
    Create("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 6)})
    btn.MouseButton1Click:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Theme.Accent}):Play()
        task.delay(0.15, function()
            if btn then TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Theme.SearchBg}):Play() end
        end)
        if callback then callback() end
    end)
    table.insert(SearchableItems, {frame = frame, label = string.lower(text)})
    return frame
end

local function CreateSlider(parent, order, text, defaultValue, minVal, maxVal, callback)
    local frame = Create("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 40), LayoutOrder = order,
        BackgroundTransparency = 1, ZIndex = 13
    })
    Create("TextLabel", {
        Parent = frame, Size = UDim2.new(0.7, 0, 0, 18), BackgroundTransparency = 1,
        Text = text, Font = FontMain, TextSize = 13, TextColor3 = Theme.TextDim,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14
    })
    local valueLabel = Create("TextLabel", {
        Parent = frame, Size = UDim2.new(0.3, 0, 0, 18), Position = UDim2.new(0.7, 0, 0, 0),
        BackgroundTransparency = 1, Text = string.format("%.2f", defaultValue),
        Font = FontMain, TextSize = 12, TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 14
    })
    local sliderBg = Create("Frame", {
        Parent = frame, Size = UDim2.new(1, 0, 0, 5), Position = UDim2.new(0, 0, 0, 25),
        BackgroundColor3 = Theme.ToggleOff, BorderSizePixel = 0, ZIndex = 14
    })
    Create("UICorner", {Parent = sliderBg, CornerRadius = UDim.new(1, 0)})
    local initPct = math.clamp((defaultValue - minVal) / (maxVal - minVal), 0, 1)
    local fill = Create("Frame", {
        Parent = sliderBg, Size = UDim2.new(initPct, 0, 1, 0),
        BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 15
    })
    RegisterAccent(fill, "BackgroundColor3")
    Create("UICorner", {Parent = fill, CornerRadius = UDim.new(1, 0)})
    local knob = Create("Frame", {
        Parent = sliderBg, Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(initPct, -6, 0.5, -6),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 16
    })
    Create("UICorner", {Parent = knob, CornerRadius = UDim.new(1, 0)})
    local dragging = false
    sliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local mouseX = input.Position.X
            local rel = math.clamp((mouseX - sliderBg.AbsolutePosition.X) / math.max(sliderBg.AbsoluteSize.X, 1), 0, 1)
            local val = minVal + (maxVal - minVal) * rel
            fill.Size = UDim2.new(rel, 0, 1, 0)
            knob.Position = UDim2.new(rel, -6, 0.5, -6)
            valueLabel.Text = string.format("%.2f", val)
            if callback then callback(val) end
        end
    end)
    table.insert(SearchableItems, {frame = frame, label = string.lower(text)})
    return frame
end

local function CreateStatus(parent, order, labelText, initialValue)
    local frame = Create("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 18), LayoutOrder = order,
        BackgroundTransparency = 1, ZIndex = 13
    })
    Create("TextLabel", {
        Parent = frame, Size = UDim2.new(0.5, 0, 1, 0), BackgroundTransparency = 1,
        Text = labelText, Font = FontMain, TextSize = 12, TextColor3 = Theme.TextDim,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14
    })
    local valueLbl = Create("TextLabel", {
        Parent = frame, Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0),
        BackgroundTransparency = 1, Text = tostring(initialValue),
        Font = FontBold, TextSize = 12, TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 14
    })
    return function(newVal) valueLbl.Text = tostring(newVal) end
end

local function CreateModeSelector(parent, order, options, defaultIndex, callback)
    local frame = Create("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 30), LayoutOrder = order,
        BackgroundTransparency = 1, ZIndex = 13
    })
    local btnCount = #options
    local btnWidth = 1 / btnCount
    local buttons = {}
    local current = defaultIndex
    local function refresh()
        for i, b in ipairs(buttons) do
            if i == current then
                TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = Theme.Accent}):Play()
                b.TextColor3 = Theme.Text
            else
                TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = Theme.SearchBg}):Play()
                b.TextColor3 = Theme.TextDim
            end
        end
    end
    for i, label in ipairs(options) do
        local btn = Create("TextButton", {
            Parent = frame, Size = UDim2.new(btnWidth, -2, 1, 0),
            Position = UDim2.new((i - 1) * btnWidth, (i == 1) and 0 or 2, 0, 0),
            BackgroundColor3 = (i == defaultIndex) and Theme.Accent or Theme.SearchBg,
            Text = label, Font = FontBold, TextSize = 11,
            TextColor3 = (i == defaultIndex) and Theme.Text or Theme.TextDim,
            AutoButtonColor = false, ZIndex = 14
        })
        Create("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 6)})
        btn.MouseButton1Click:Connect(function()
            current = i
            refresh()
            if callback then callback(i, label) end
        end)
        buttons[i] = btn
    end
    table.insert(SearchableItems, {frame = frame, label = "mode " .. table.concat(options, " ")})
    return frame
end

local function CreateDropdown(parent, order, text, options, callback)
    local frame = Create("Frame", {
        Parent = parent, Size = UDim2.new(1, -6, 0, 28), LayoutOrder = order,
        BackgroundTransparency = 1, ZIndex = 13
    })
    Create("TextLabel", {
        Parent = frame, Size = UDim2.new(0.5, 0, 1, 0), BackgroundTransparency = 1,
        Text = text, Font = FontMain, TextSize = 13, TextColor3 = Theme.TextDim,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 14
    })
    local btn = Create("TextButton", {
        Parent = frame, Size = UDim2.new(0.45, 0, 0, 22), Position = UDim2.new(0.55, 0, 0.5, -11),
        BackgroundColor3 = Theme.SearchBg, Text = options[1],
        Font = FontMain, TextSize = 12, TextColor3 = Theme.Text, AutoButtonColor = false, ZIndex = 14
    })
    Create("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 6)})
    local menu = Create("Frame", {
        Parent = frame, Size = UDim2.new(0.45, 0, 0, #options * 24),
        Position = UDim2.new(0.55, 0, 1, 2),
        BackgroundColor3 = Theme.SearchBg, BorderSizePixel = 0, Visible = false, ZIndex = 25
    })
    Create("UICorner", {Parent = menu, CornerRadius = UDim.new(0, 6)})
    local isOpen = false
    btn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        menu.Visible = isOpen
    end)
    for i, opt in ipairs(options) do
        local optBtn = Create("TextButton", {
            Parent = menu, Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, (i - 1) * 24),
            BackgroundTransparency = 1, Text = opt, Font = FontMain, TextSize = 12,
            TextColor3 = Theme.Text, ZIndex = 26
        })
        optBtn.MouseButton1Click:Connect(function()
            btn.Text = opt
            isOpen = false
            menu.Visible = false
            if callback then callback(opt) end
        end)
    end
    table.insert(SearchableItems, {frame = frame, label = string.lower(text)})
    return frame
end

local function MakeTabScrollFrame(name)
    local sf = Create("ScrollingFrame", {
        Parent = TabContainer, Name = name, Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ScrollBarThickness = 6,
        ScrollBarImageColor3 = Theme.Accent,
        ScrollBarImageTransparency = 0.2,
        ScrollingEnabled = true,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = Enum.ElasticBehavior.Never,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false, ZIndex = 13,
        ClipsDescendants = true,
    })
    RegisterAccent(sf, "ScrollBarImageColor3")
    Create("UIListLayout", {Parent = sf, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder})
    Create("UIPadding", {Parent = sf, PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 20)})
    
    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseWheel then
            if not MainFrame.Visible then return end
            if ActiveTab and Tabs[ActiveTab] and Tabs[ActiveTab].frame == sf and sf.Visible then
                local newY = math.clamp(sf.CanvasPosition.Y - input.Position.Z * 60, 0, math.max(0, sf.AbsoluteCanvasSize.Y - sf.AbsoluteSize.Y))
                sf.CanvasPosition = Vector2.new(0, newY)
            end
        end
    end)
    return sf
end

-- ============================================================
-- FEATURES
-- ============================================================
local SoundEnabled = true
local function beep()
    if not SoundEnabled then return end
    pcall(function()
        local s = Instance.new("Sound")
        s.SoundId = "rbxassetid://12221967"
        s.Volume = 0.2
        s.Parent = game:GetService("SoundService")
        s:Play()
        game:GetService("Debris"):AddItem(s, 2)
    end)
end

local function getSimpleRemote(name)
    local nr = ReplicatedStorage:FindFirstChild("Nameroll")
    if not nr then return nil, "Nameroll missing" end
    local remotes = nr:FindFirstChild("Remotes")
    if not remotes then return nil, "Remotes missing" end
    local r = remotes:FindFirstChild(name)
    if not r then return nil, name .. " missing" end
    return r, nil
end

-- Cached remote/plot refs (refreshed every 0.5s)
local cachedEvent = nil
local cachedPlot = nil
local cachedLegacy = nil

local function refreshCaches()
    do
        local packages = ReplicatedStorage:FindFirstChild("Packages")
        local index = packages and packages:FindFirstChild("_Index")
        local net
        if index then
            for _, c in ipairs(index:GetChildren()) do
                if c.Name:match("^leifstout_networker") then net = c; break end
            end
        end
        local event
        if net then
            local networker = net:FindFirstChild("networker")
            local remotes = networker and networker:FindFirstChild("_remotes")
            local roll = remotes and remotes:FindFirstChild("Roll")
            event = roll and roll:FindFirstChild("RemoteEvent")
        end
        cachedEvent = event
    end
    do
        local map = workspace:FindFirstChild("Map")
        local plots = map and map:FindFirstChild("Plots")
        cachedPlot = plots and plots:FindFirstChild("Plot")
    end
    cachedLegacy = getSimpleRemote("Roll")
end
refreshCaches()

task.spawn(function()
    while ScreenGui.Parent do
        task.wait(0.5)
        pcall(refreshCaches)
    end
end)

-- ROLL
local RollState = {
    running = false, count = 0, errors = 0, interval = 0,
    mode = 1, minGap = 0.02, maxInflight = 10, inflight = 0,
    startTime = 0, lastError = "None", source = "—",
}

local function updateRollLimits()
    if RollState.mode == 1 then
        RollState.minGap = 0.02   -- SAFE mode pace floor
    elseif RollState.mode == 2 then
        RollState.minGap = 0      -- FAST mode max speed
    end
end
updateRollLimits()

local function fireRoll()
    local event = cachedEvent
    if not event or not event.Parent then
        refreshCaches()
        event = cachedEvent
    end
    if event then
        local plot = cachedPlot
        if not plot or not plot.Parent then
            refreshCaches()
            plot = cachedPlot
        end
        if not plot then
            RollState.lastError = "Plot missing"
            return false
        end
        local ok, invokeErr = pcall(function()
            event:FireServer("RollUnit", "Roll", plot)
        end)
        if ok then
            RollState.count = RollState.count + 1
            RollState.lastError = "None"
            RollState.source = "networker"
            return true
        else
            RollState.errors = RollState.errors + 1
            RollState.lastError = "Fire: " .. tostring(invokeErr):sub(1, 45)
            return false
        end
    end
    local r = cachedLegacy
    if not r or not r.Parent then
        r = getSimpleRemote("Roll")
    end
    if not r then
        RollState.lastError = "Networker + legacy missing"
        return false
    end
    local ok, invokeErr = pcall(function() r:InvokeServer(1, {}) end)
    if ok then
        RollState.count = RollState.count + 1
        RollState.lastError = "None (legacy)"
        RollState.source = "Remotes.Roll"
        return true
    else
        RollState.errors = RollState.errors + 1
        RollState.lastError = "Legacy: " .. tostring(invokeErr):sub(1, 45)
        return false
    end
end

local function rollLoop()
    while RollState.running do
        if RollState.mode == 2 then
            -- FAST MODE: non-blocking inflight workers up to maxInflight
            while RollState.running and RollState.inflight < RollState.maxInflight do
                RollState.inflight = RollState.inflight + 1
                task.spawn(function()
                    pcall(fireRoll)
                    RollState.inflight = math.max(0, RollState.inflight - 1)
                end)
                if RollState.interval > 0 then
                    local t0 = tick()
                    while RollState.running and (tick() - t0) < RollState.interval do
                        task.wait()
                    end
                end
            end
            task.wait()
        else
            -- SAFE MODE: single paced call
            pcall(fireRoll)
            local delaySec = math.max(RollState.interval, RollState.minGap)
            if delaySec <= 0 then
                task.wait()
            else
                local t0 = tick()
                while RollState.running and (tick() - t0) < delaySec do
                    task.wait()
                end
            end
        end
    end
    RollState.inflight = 0
end

-- EQUIP
local EquipState = { running = false, count = 0, interval = 300, nextAt = 0, lastError = "None" }
local function fireEquip()
    local r, err = getSimpleRemote("InventoryAction")
    if not r then EquipState.lastError = err or "unknown"; return false end
    local ok, invokeErr = pcall(function() r:InvokeServer("autoEquip") end)
    if ok then
        EquipState.count = EquipState.count + 1
        EquipState.lastError = "None"
        return true
    else
        EquipState.lastError = tostring(invokeErr):sub(1, 60)
        return false
    end
end
local function equipLoop()
    while EquipState.running do
        EquipState.nextAt = os.time() + EquipState.interval
        pcall(fireEquip)
        local w = 0
        while EquipState.running and w < EquipState.interval do task.wait(1); w = w + 1 end
    end
end

-- QUEST
local QuestState = { running = false, count = 0, interval = 60, nextAt = 0, status = "Idle" }
local function fireQuests()
    local r = getSimpleRemote("ClaimQuest")
    local q = getSimpleRemote("GetQuests")
    if not r then QuestState.status = "Remote missing"; return false end
    if q then pcall(function() q:InvokeServer() end) end
    local c = 0
    for i = 1, 3 do
        if pcall(function() r:InvokeServer("daily", i) end) then c = c + 1 end
    end
    QuestState.count = QuestState.count + c
    QuestState.status = "Claimed " .. c .. "/3"
    return true
end

-- ANTI-AFK
local AfkState = { enabled = false, jumps = 0, minSec = 60, maxSec = 660, nextAt = 0 }

local function doAntiJump()
    if not AfkState.enabled then return end
    local char = Player.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local state = hum:GetState()
    if state == Enum.HumanoidStateType.Dead or state == Enum.HumanoidStateType.Seated then return end
    hum.Jump = true
    AfkState.jumps = AfkState.jumps + 1
end

task.spawn(function()
    while true do
        if AfkState.enabled then
            local waitTime = math.random(AfkState.minSec, AfkState.maxSec)
            AfkState.nextAt = os.time() + waitTime
            local w = 0
            while AfkState.enabled and w < waitTime do task.wait(1); w = w + 1 end
            doAntiJump()
        else
            AfkState.nextAt = 0
            task.wait(3)
        end
    end
end)

-- Player Mods
local PlayerMods = { infJump = false, noclip = false, autoHeal = false, antiVoid = false, transparency = nil }

RunService.Stepped:Connect(function()
    local char = Player.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if PlayerMods.infJump and hum and hum:GetState() == Enum.HumanoidStateType.Freefall then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
    if PlayerMods.noclip then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
    if PlayerMods.autoHeal and hum and hum.Health < hum.MaxHealth then
        hum.Health = hum.MaxHealth
    end
    if PlayerMods.antiVoid then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp and hrp.Position.Y < -100 then hrp.CFrame = CFrame.new(0, 10, 0) end
    end
    if PlayerMods.transparency then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.LocalTransparencyModifier = PlayerMods.transparency end
        end
    end
end)

-- PANIC
local PanicGui = Create("ScreenGui", {
    Parent = ParentGui, Name = "PanicGui",
    ResetOnSpawn = false, DisplayOrder = 2147483647, IgnoreGuiInset = true
})
local PanicFrame = Create("Frame", {
    Parent = PanicGui, Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 1,
    BorderSizePixel = 0, Visible = false
})
local panicFired = false
local function PANIC()
    if panicFired then return end
    panicFired = true
    PanicFrame.Visible = true
    PanicFrame.BackgroundTransparency = 0
    pcall(function() RunService.RenderStepped:Wait() end)
    pcall(function() Player:Kick("") end)
end

-- FREECAM
local Freecam = { active = false, pos = Vector3.new(), yaw = 0, pitch = 0, camType = nil, subject = nil }
local function toggleFreecam()
    local cam = workspace.CurrentCamera
    if not cam then return end
    if Freecam.active then
        Freecam.active = false
        cam.CameraType = Freecam.camType or Enum.CameraType.Custom
        if Freecam.subject then pcall(function() cam.CameraSubject = Freecam.subject end) end
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    else
        Freecam.active = true
        Freecam.camType = cam.CameraType
        Freecam.subject = cam.CameraSubject
        Freecam.pos = cam.CFrame.Position
        local look = cam.CFrame.LookVector
        Freecam.yaw = math.atan2(-look.X, -look.Z)
        Freecam.pitch = math.asin(math.clamp(look.Y, -1, 1))
        cam.CameraType = Enum.CameraType.Scriptable
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    end
end

UserInputService.InputChanged:Connect(function(input)
    if Freecam.active and input.UserInputType == Enum.UserInputType.MouseMovement then
        Freecam.yaw = Freecam.yaw - input.Delta.X * 0.003
        Freecam.pitch = math.clamp(Freecam.pitch - input.Delta.Y * 0.003, -math.pi/2+0.01, math.pi/2-0.01)
    end
end)

RunService.RenderStepped:Connect(function(dt)
    if not Freecam.active then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local rot = CFrame.fromEulerAnglesYXZ(Freecam.pitch, Freecam.yaw, 0)
    local move = Vector3.new()
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + rot.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - rot.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - rot.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + rot.RightVector end
    if move.Magnitude > 0 then move = move.Unit end
    local speed = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and 120 or 50
    Freecam.pos = Freecam.pos + move * speed * dt
    cam.CFrame = CFrame.new(Freecam.pos) * rot
end)

-- ============================================================
-- TABS
-- ============================================================

-- 1: AUTO ROLL
local RollTab = MakeTabScrollFrame("RollTab")
CreateSectionHeader(RollTab, 1, "Auto Roll")
CreateToggle(RollTab, 2, "Enable Auto Roll", false, function(s)
    RollState.running = s
    if s then
        RollState.startTime = tick()
        task.spawn(function() pcall(rollLoop) end)
        beep()
        task.delay(0.1, function() pcall(fireRoll) end)
    end
end)

CreateSectionHeader(RollTab, 3, "Speed Mode")
CreateModeSelector(RollTab, 4, {"SAFE", "FAST"}, 1, function(idx, label)
    RollState.mode = idx
    updateRollLimits()
    beep()
end)

CreateSlider(RollTab, 5, "Roll Delay (sec)", 0, 0, 2.0, function(v)
    RollState.interval = v
end)

CreateSectionHeader(RollTab, 6, "Actions")
CreateActionButton(RollTab, 7, "Test Roll", "Test", function() fireRoll(); beep() end)
CreateActionButton(RollTab, 8, "Roll Once", "Roll", function() pcall(fireRoll); beep() end)
CreateActionButton(RollTab, 9, "Stop Roll", "Stop", function() RollState.running = false; beep() end)

CreateSectionHeader(RollTab, 10, "Stats")
local updateRollCount = CreateStatus(RollTab, 11, "Total Rolls", 0)
local updateRollErrors = CreateStatus(RollTab, 12, "Errors", 0)
local updateRollSource = CreateStatus(RollTab, 13, "Source", "—")
local updateRollElapsed = CreateStatus(RollTab, 14, "Elapsed", "—")
local updateRollRate = CreateStatus(RollTab, 15, "Rate", "0/s")
local updateRollError = CreateStatus(RollTab, 16, "Last Error", "None")

-- 2: AUTO EQUIP
local EquipTab = MakeTabScrollFrame("EquipTab")
CreateSectionHeader(EquipTab, 1, "Auto Equip Best")
CreateToggle(EquipTab, 2, "Enable Auto Equip", false, function(s)
    EquipState.running = s
    if s then task.spawn(function() pcall(equipLoop) end); beep() end
end)
CreateSlider(EquipTab, 3, "Equip Interval (sec)", 300, 30, 1800, function(v)
    EquipState.interval = math.floor(v)
    if EquipState.running then EquipState.nextAt = os.time() + EquipState.interval end
end)
CreateSectionHeader(EquipTab, 4, "Actions")
CreateActionButton(EquipTab, 5, "Equip Now", "Equip", function() pcall(fireEquip); beep() end)
CreateActionButton(EquipTab, 6, "Stop Equip", "Stop", function() EquipState.running = false; beep() end)
CreateSectionHeader(EquipTab, 7, "Stats")
local updateEquipCount = CreateStatus(EquipTab, 8, "Total Equips", 0)
local updateEquipNext = CreateStatus(EquipTab, 9, "Next Fire", "—")
local updateEquipError = CreateStatus(EquipTab, 10, "Last Error", "None")

-- 3: AUTO QUESTS
local QuestTab = MakeTabScrollFrame("QuestTab")
CreateSectionHeader(QuestTab, 1, "Auto Claim Quests")
CreateToggle(QuestTab, 2, "Enable Auto Quests", false, function(s)
    QuestState.running = s
    if s then QuestState.nextAt = 0 end
    beep()
end)
CreateSlider(QuestTab, 3, "Claim Interval (sec)", 60, 10, 300, function(v)
    QuestState.interval = math.floor(v)
    if QuestState.running then QuestState.nextAt = os.time() + QuestState.interval end
end)
CreateSectionHeader(QuestTab, 4, "Actions")
CreateActionButton(QuestTab, 5, "Claim Now", "Claim", function() task.spawn(function() pcall(fireQuests) end); beep() end)
CreateActionButton(QuestTab, 6, "Stop Quests", "Stop", function() QuestState.running = false; beep() end)
CreateSectionHeader(QuestTab, 7, "Stats")
local updateQuestCount = CreateStatus(QuestTab, 8, "Total Claims", 0)
local updateQuestNext = CreateStatus(QuestTab, 9, "Next Fire", "—")
local updateQuestStatus = CreateStatus(QuestTab, 10, "Status", "Idle")

-- 4: ANTI-AFK
local AfkTab = MakeTabScrollFrame("AfkTab")
CreateSectionHeader(AfkTab, 1, "Anti-AFK (Jump)")
CreateToggle(AfkTab, 2, "Enable Anti-AFK", false, function(s) AfkState.enabled = s; beep() end)
CreateSlider(AfkTab, 3, "Min Interval (sec)", 60, 30, 600, function(v)
    AfkState.minSec = math.floor(v)
    if AfkState.maxSec < AfkState.minSec + 30 then AfkState.maxSec = AfkState.minSec + 30 end
end)
CreateSlider(AfkTab, 4, "Max Interval (sec)", 660, 60, 1200, function(v)
    AfkState.maxSec = math.floor(v)
    if AfkState.maxSec < AfkState.minSec + 30 then AfkState.maxSec = AfkState.minSec + 30 end
end)
CreateActionButton(AfkTab, 5, "Test Jump Now", "Jump", function()
    doAntiJump()
    beep()
end)
CreateSectionHeader(AfkTab, 6, "Stats")
local updateAfkJumps = CreateStatus(AfkTab, 7, "Total Jumps", 0)
local updateAfkNext = CreateStatus(AfkTab, 8, "Next Jump", "—")

-- 5: MISC
local MiscTab = MakeTabScrollFrame("MiscTab")
CreateSectionHeader(MiscTab, 1, "Stream & Privacy")
CreateToggle(MiscTab, 2, "Stream Mode (hide GUI)", false, function(s)
    if s then MainFrame.Visible = false; Outline.Visible = false end
end)
CreateActionButton(MiscTab, 3, "Hide GUI Now", "Hide", function()
    MainFrame.Visible = false; Outline.Visible = false
end)
CreateToggle(MiscTab, 4, "Character Invisible", false, function(s)
    PlayerMods.transparency = s and 0.9 or nil
end)
CreateSlider(MiscTab, 5, "Character Transparency", 0, 0, 1, function(v)
    if v > 0.05 then PlayerMods.transparency = v else PlayerMods.transparency = nil end
end)
CreateSectionHeader(MiscTab, 6, "Panic & Safety")
CreateActionButton(MiscTab, 7, "Panic Leave (Kick)", "LEAVE", function() PANIC() end)
CreateActionButton(MiscTab, 8, "Blackout Screen", "Toggle", function()
    PanicFrame.Visible = not PanicFrame.Visible
    PanicFrame.BackgroundTransparency = PanicFrame.Visible and 0 or 1
end)
CreateSectionHeader(MiscTab, 9, "Player Mods")
CreateToggle(MiscTab, 10, "Speed Boost (WalkSpeed 32)", false, function(s)
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = s and 32 or 16 end
end)
CreateSlider(MiscTab, 11, "WalkSpeed (16-100)", 16, 16, 100, function(v)
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v end
end)
CreateSlider(MiscTab, 12, "Jump Power (50-200)", 50, 50, 200, function(v)
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower = v end
end)
CreateToggle(MiscTab, 13, "Infinite Jump", false, function(s) PlayerMods.infJump = s end)
CreateToggle(MiscTab, 14, "Noclip (walls)", false, function(s) PlayerMods.noclip = s end)
CreateToggle(MiscTab, 15, "Auto Heal", false, function(s) PlayerMods.autoHeal = s end)
CreateToggle(MiscTab, 16, "Anti-Void (teleport up)", false, function(s) PlayerMods.antiVoid = s end)
CreateSectionHeader(MiscTab, 17, "Camera & Movement")
CreateToggle(MiscTab, 18, "Freecam (WASD + Mouse)", false, function(s)
    if s and not Freecam.active then toggleFreecam() end
    if not s and Freecam.active then toggleFreecam() end
end)
CreateSectionHeader(MiscTab, 19, "Utility")
CreateActionButton(MiscTab, 20, "Teleport to Origin", "TP", function()
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(0, 5, 0) end
end)
CreateActionButton(MiscTab, 21, "Reset Character", "Reset", function()
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
end)
CreateActionButton(MiscTab, 22, "Copy Job ID", "Copy", function()
    pcall(function()
        if setclipboard then setclipboard(game.JobId)
        elseif toclipboard then toclipboard(game.JobId) end
    end)
end)
CreateActionButton(MiscTab, 23, "Rejoin Server", "Rejoin", function()
    pcall(function() TeleportService:Teleport(game.PlaceId, Player) end)
end)
CreateActionButton(MiscTab, 24, "Server Hop", "Hop", function()
    pcall(function()
        local resp = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
        for _, server in ipairs(resp.data) do
            if server.playing < server.maxPlayers and server.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Player)
                return
            end
        end
    end)
end)

-- 6: SETTINGS
local SettingsTab = MakeTabScrollFrame("SettingsTab")
CreateSectionHeader(SettingsTab, 1, "Window")
CreateSlider(SettingsTab, 2, "Window Scale", 1.0, 0.75, 1.3, function(val)
    local w = math.floor(baseW * val)
    local h = math.floor(baseH * val)
    MainFrame.Size = UDim2.new(0, w, 0, h)
    MainFrame.Position = UDim2.new(0.5, -w/2, 0.5, -h/2)
    Outline.Size = UDim2.new(0, w + 2, 0, h + 2)
    Outline.Position = UDim2.new(0.5, -(w + 2)/2, 0.5, -(h + 2)/2)
end)
CreateSlider(SettingsTab, 3, "Panel Transparency", 0.2, 0.0, 0.7, function(val)
    Content.BackgroundTransparency = val
end)
CreateSectionHeader(SettingsTab, 4, "Background Effect")
CreateDropdown(SettingsTab, 5, "Effect", {"Starfield", "Matrix Rain"}, function(opt) PlayBg(opt) end)
CreateToggle(SettingsTab, 6, "Animated Background", true, function(state)
    BgEnabled = state
    if state then PlayBg(CurrentBg) else StopBg() end
end)
CreateSectionHeader(SettingsTab, 7, "Accent Color")
local rgb = {R = 168, G = 85, B = 247}
local function UpdateRGB() ApplyAccentColor(Color3.fromRGB(rgb.R, rgb.G, rgb.B)) end
CreateSlider(SettingsTab, 8, "Red (0-255)", 168, 0, 255, function(val) rgb.R = math.floor(val); UpdateRGB() end)
CreateSlider(SettingsTab, 9, "Green (0-255)", 85, 0, 255, function(val) rgb.G = math.floor(val); UpdateRGB() end)
CreateSlider(SettingsTab, 10, "Blue (0-255)", 247, 0, 255, function(val) rgb.B = math.floor(val); UpdateRGB() end)
CreateSectionHeader(SettingsTab, 11, "Behavior")
CreateToggle(SettingsTab, 12, "Sound Effects", true, function(state) SoundEnabled = state end)

-- SEARCH
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(SearchBox.Text)
    for _, item in ipairs(SearchableItems) do
        item.frame.Visible = (q == "" or string.find(item.label, q, 1, true) ~= nil)
    end
end)

-- REGISTER TABS
local tabNames = {"Auto Roll", "Auto Equip", "Auto Quests", "Anti-AFK", "Misc", "Settings"}
local tabFrames = {RollTab, EquipTab, QuestTab, AfkTab, MiscTab, SettingsTab}
local startY = 118
for i, name in ipairs(tabNames) do
    local btn, txt, ind = CreateTab(name, startY + (i - 1) * 42)
    Tabs[name] = {btn = btn, text = txt, indicator = ind, frame = tabFrames[i]}
end

ActiveTab = "Auto Roll"
local firstTab = Tabs["Auto Roll"]
firstTab.btn.BackgroundTransparency = 0.85
firstTab.text.TextColor3 = Theme.Text
firstTab.indicator.BackgroundTransparency = 0
firstTab.frame.Visible = true

-- User Card
local UserFrame = Create("Frame", {
    Parent = Sidebar, Size = UDim2.new(1, -20, 0, 44), Position = UDim2.new(0, 10, 1, -54),
    BackgroundColor3 = Theme.Background, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 12
})
Create("UICorner", {Parent = UserFrame, CornerRadius = UDim.new(0, 8)})
Create("ImageLabel", {
    Parent = UserFrame, Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 8, 0.5, -15),
    BackgroundTransparency = 1,
    Image = "rbxthumb://type=Avatar&id=" .. Player.UserId .. "&w=150&h=150", ZIndex = 13
})
Create("TextLabel", {
    Parent = UserFrame, Size = UDim2.new(1, -48, 0, 15), Position = UDim2.new(0, 44, 0.5, -15),
    BackgroundTransparency = 1, Text = Player.DisplayName, Font = FontBold, TextSize = 12,
    TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 13
})
Create("TextLabel", {
    Parent = UserFrame, Size = UDim2.new(1, -48, 0, 14), Position = UDim2.new(0, 44, 0.5, 1),
    BackgroundTransparency = 1, Text = "@" .. Player.Name, Font = FontMain, TextSize = 10,
    TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 13
})

-- DRAG
local dragging = false
local dragStart, mainStart, outlineStart
DragBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        mainStart = MainFrame.Position
        outlineStart = Outline.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(mainStart.X.Scale, mainStart.X.Offset + delta.X, mainStart.Y.Scale, mainStart.Y.Offset + delta.Y)
        Outline.Position = UDim2.new(outlineStart.X.Scale, outlineStart.X.Offset + delta.X, outlineStart.Y.Scale, outlineStart.Y.Offset + delta.Y)
    end
end)

-- ============================================================
-- TOGGLE FIX: Floating dot + debounced hotkey
-- ============================================================
local lastToggle = 0

local function doToggle()
    local now = tick()
    if now - lastToggle < 0.4 then return end
    lastToggle = now
    MainFrame.Visible = not MainFrame.Visible
    Outline.Visible = MainFrame.Visible
end

-- Floating dot (works on mobile — tap to toggle)
local ToggleDot = Create("TextButton", {
    Parent = ScreenGui, Size = UDim2.fromOffset(44, 44),
    Position = UDim2.new(1, -58, 1, -100),
    BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.25,
    BorderSizePixel = 0, Text = "LS",
    Font = FontBold, TextSize = 13, TextColor3 = Color3.fromRGB(255, 255, 255),
    AutoButtonColor = false, ZIndex = 500
})
Create("UICorner", {Parent = ToggleDot, CornerRadius = UDim.new(1, 0)})
Create("UIStroke", {Parent = ToggleDot, Color = Color3.fromRGB(255, 255, 255), Thickness = 2, Transparency = 0.5})

ToggleDot.MouseButton1Click:Connect(doToggle)

-- Drag the dot around
local dotDragging = false
local dotStart, dotPosStart
ToggleDot.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dotDragging = true
        dotStart = input.Position
        dotPosStart = ToggleDot.Position
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dotDragging = false
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dotDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dotStart
        ToggleDot.Position = UDim2.new(dotPosStart.X.Scale, dotPosStart.X.Offset + delta.X, dotPosStart.Y.Scale, dotPosStart.Y.Offset + delta.Y)
    end
end)

-- Debounced hotkey (RightShift OR RightControl)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift or input.KeyCode == Enum.KeyCode.RightControl then
        doToggle()
    end
end)

-- ============================================================
-- MAIN UPDATE
-- ============================================================
local rollRateSamples = {}
task.spawn(function()
    while ScreenGui.Parent do
        pcall(function()
            updateRollCount(RollState.count)
            updateRollErrors(RollState.errors)
            updateRollSource(RollState.source)
            updateRollError(RollState.lastError)
            if RollState.running then
                local elapsed = tick() - RollState.startTime
                updateRollElapsed(string.format("%dm %02ds", math.floor(elapsed/60), math.floor(elapsed)%60))
                local now = tick()
                table.insert(rollRateSamples, {t = now, n = RollState.count})
                while #rollRateSamples > 0 and now - rollRateSamples[1].t > 3 do
                    table.remove(rollRateSamples, 1)
                end
                local rate = 0
                if #rollRateSamples >= 2 then
                    local dn = rollRateSamples[#rollRateSamples].n - rollRateSamples[1].n
                    local dt = math.max(0.1, rollRateSamples[#rollRateSamples].t - rollRateSamples[1].t)
                    rate = dn / dt
                end
                updateRollRate(string.format("%.1f/s", rate))
            else
                updateRollElapsed("—")
                updateRollRate("0/s")
            end
            updateEquipCount(EquipState.count)
            updateEquipError(EquipState.lastError)
            if EquipState.running and EquipState.nextAt > 0 then
                local rem = math.max(0, EquipState.nextAt - os.time())
                updateEquipNext(string.format("%dm %02ds", math.floor(rem/60), rem%60))
            else
                updateEquipNext("—")
            end
            updateQuestCount(QuestState.count)
            if QuestState.running then
                if QuestState.nextAt == 0 or os.time() >= QuestState.nextAt then
                    QuestState.nextAt = os.time() + QuestState.interval
                    task.spawn(function() pcall(fireQuests) end)
                end
                updateQuestNext(math.max(0, QuestState.nextAt - os.time()) .. "s")
                updateQuestStatus(QuestState.status)
            else
                QuestState.nextAt = 0
                updateQuestNext("—")
            end
            updateAfkJumps(AfkState.jumps)
            if AfkState.enabled and AfkState.nextAt > 0 then
                local rem = math.max(0, AfkState.nextAt - os.time())
                updateAfkNext(string.format("%dm %02ds", math.floor(rem/60), rem%60))
            else
                updateAfkNext("—")
            end
        end)
        task.wait(0.5)
    end
end)

print("[Loop Scripts v2.8] loaded — RightShift or RightControl or tap the LS dot")