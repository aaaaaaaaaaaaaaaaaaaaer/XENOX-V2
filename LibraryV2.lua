local XELIB = {}
XELIB.__index = XELIB

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = nil
if LocalPlayer then
    PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
end

local function getPlayerGui()
    if PlayerGui and PlayerGui.Parent then
        return PlayerGui
    end
    if LocalPlayer and LocalPlayer.Parent then
        PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    end
    return PlayerGui
end

local HEADER_HEIGHT = 54
local SIDEBAR_WIDTH = 174
local PAGE_HEADER_HEIGHT = 58

local FONT_BOLD = Enum.Font.GothamBold
local FONT_MEDIUM = Enum.Font.GothamMedium
local FONT_REGULAR = Enum.Font.Gotham
local FONT_MONO = Enum.Font.Code

local ANIM = {
    Fast = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Normal = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Slow = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Linear = TweenInfo.new(0.25, Enum.EasingStyle.Linear),
}

local DEFAULT_THEME = {
    Window = Color3.fromRGB(17, 18, 22),
    Sidebar = Color3.fromRGB(13, 14, 17),
    Surface = Color3.fromRGB(23, 25, 30),
    SurfaceAlt = Color3.fromRGB(31, 34, 41),
    Stroke = Color3.fromRGB(45, 48, 57),
    Accent = Color3.fromRGB(124, 96, 255),
    Text = Color3.fromRGB(235, 236, 240),
    Muted = Color3.fromRGB(138, 143, 155),
    Danger = Color3.fromRGB(237, 96, 96),
    Success = Color3.fromRGB(84, 201, 145),
}

local RNG = Random.new()

local function randomString(length)
    length = length or 12
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local out = {}
    for index = 1, length do
        local at = RNG:NextInteger(1, #chars)
        out[index] = chars:sub(at, at)
    end
    return table.concat(out)
end

local function clampChannel(value)
    return math.clamp(math.floor(value + 0.5), 0, 255)
end

local function roundTo(value, step)
    if type(step) ~= "number" or step <= 0 then
        return value
    end
    return math.floor(value / step + 0.5) * step
end

local function formatNumber(value, format)
    if type(format) == "function" then
        local ok, text = pcall(format, value)
        if ok and text ~= nil then
            return tostring(text)
        end
    end
    if value == math.floor(value) then
        return string.format("%d", value)
    end
    local text = string.format("%.2f", value)
    text = text:gsub("0+$", ""):gsub("%\.$", "")
    return text
end

local function shiftColor(color, amount)
    return Color3.fromRGB(
        clampChannel(color.R * 255 + amount),
        clampChannel(color.G * 255 + amount),
        clampChannel(color.B * 255 + amount)
    )
end

local function getSafeParent()
    local ok, hui = pcall(function()
        return gethui and gethui()
    end)
    if ok and typeof(hui) == "Instance" then
        return hui
    end
    local playerGui = getPlayerGui()
    if playerGui and playerGui.Parent then
        return playerGui
    end
    local okCore, core = pcall(function()
        return CoreGui
    end)
    if okCore and core then
        return core
    end
    return playerGui or CoreGui
end

local function protectGui(gui)
    if not gui then
        return false
    end

    return (pcall(function()
        local synLib = syn
        if type(synLib) == "table" and type(synLib.protect_gui) == "function" then
            synLib.protect_gui(gui)
            return
        end
        if type(protectgui) == "function" then
            protectgui(gui)
            return
        end
        if type(protect_gui) == "function" then
            protect_gui(gui)
        end
    end))
end

local function create(className, properties, parent)
    local object = Instance.new(className)
    for property, value in pairs(properties or {}) do
        object[property] = value
    end
    if parent then
        object.Parent = parent
    end
    return object
end

local function addCorner(object, radius)
    local corner = create("UICorner", { CornerRadius = UDim.new(0, radius) }, object)
    return corner
end

local function addStroke(object, color, thickness, transparency)
    local stroke = create("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, object)
    return stroke
end

local function safeTween(object, info, properties)
    if not object or not object.Parent then
        return nil
    end
    local ok, tween = pcall(function()
        return TweenService:Create(object, info, properties)
    end)
    if ok and tween then
        pcall(function()
            tween:Play()
        end)
        return tween
    end
    return nil
end

local function colorToHex(color)
    return string.format(
        "#%02X%02X%02X",
        clampChannel(color.R * 255),
        clampChannel(color.G * 255),
        clampChannel(color.B * 255)
    )
end

local function isInside(object, point)
    if not object or not object.Parent or not object.Visible then
        return false
    end
    local position = object.AbsolutePosition
    local size = object.AbsoluteSize
    return point.X >= position.X and point.X <= position.X + size.X
        and point.Y >= position.Y and point.Y <= position.Y + size.Y
end

local function mergeTheme(base, override)
    local merged = {}
    for key, value in pairs(base) do
        merged[key] = value
    end
    if type(override) == "table" then
        for key, value in pairs(override) do
            if merged[key] ~= nil and typeof(value) == typeof(merged[key]) then
                merged[key] = value
            end
        end
    end
    return merged
end

local function makeDraggable(frame, handle, gui, connections)
    if not frame or not handle then
        return
    end

    local dragging = false
    local startMouse = nil
    local startPosition = nil
    local moveConnection = nil

    local function stopDragging()
        dragging = false
        if moveConnection then
            pcall(function()
                moveConnection:Disconnect()
            end)
            moveConnection = nil
        end
    end

    local press = handle.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local absolute = frame.AbsolutePosition
        frame.Position = UDim2.fromOffset(absolute.X, absolute.Y)
        dragging = true
        startMouse = input.Position
        startPosition = frame.Position

        if moveConnection then
            moveConnection:Disconnect()
        end

        moveConnection = UserInputService.InputChanged:Connect(function(changed)
            if not dragging then
                return
            end
            if changed.UserInputType ~= Enum.UserInputType.MouseMovement
                and changed.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            local delta = changed.Position - startMouse
            local limitX = math.max(0, gui.AbsoluteSize.X - frame.AbsoluteSize.X)
            local limitY = math.max(0, gui.AbsoluteSize.Y - frame.AbsoluteSize.Y)

            frame.Position = UDim2.fromOffset(
                math.clamp(startPosition.X.Offset + delta.X, 0, limitX),
                math.clamp(startPosition.Y.Offset + delta.Y, 0, limitY)
            )
        end)
        table.insert(connections, moveConnection)
    end)

    local release = UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            stopDragging()
        end
    end)

    table.insert(connections, press)
    table.insert(connections, release)
    table.insert(connections, frame.AncestryChanged:Connect(function(_, parent)
        if not parent then
            stopDragging()
        end
    end))
end

function XELIB:MakeWindow(config)
    config = config or {}

    if getgenv then
        pcall(function()
            local previous = getgenv().XELIB_SINGLETON
            if type(previous) == "table" then
                if type(previous.Destroy) == "function" then
                    previous.Destroy()
                end
                if typeof(previous.Gui) == "Instance" and previous.Gui.Parent then
                    previous.Gui:Destroy()
                end
                if typeof(previous.Toggle) == "Instance" and previous.Toggle.Parent then
                    previous.Toggle:Destroy()
                end
            end
            getgenv().XELIB_SINGLETON = nil
        end)
    end

    local Window = {}
    setmetatable(Window, { __index = XELIB })
    Window._connections = {}
    Window._destroyed = false

    local theme = mergeTheme(DEFAULT_THEME, config.Theme)

    local windowName = tostring(config.Name or "Interface")
    local subTitle = tostring(config.SubTitle or "")
    local iconAsset = config.Icon
    local introEnabled = config.Intro == true or config.LoadIntro == true
    local introText = tostring(config.IntroText or "Loading")
    local introSpeed = math.clamp(tonumber(config.IntroSpeed) or 1, 0.3, 5)
    local toggleKey = config.ToggleKey or config.Keybind or Enum.KeyCode.RightControl
    if typeof(toggleKey) ~= "EnumItem" then
        toggleKey = Enum.KeyCode.RightControl
    end
    local closeCallback = config.CloseCallback
    local windowSize = config.Size
    if typeof(windowSize) ~= "UDim2" then
        windowSize = UDim2.fromOffset(720, 470)
    end

    local function detectMobileDevice()
        local ok, mobile = pcall(function()
            if not UserInputService.TouchEnabled then
                return false
            end
            if UserInputService:IsTenFootInterface() then
                return false
            end
            return not UserInputService.MouseEnabled or not UserInputService.KeyboardEnabled
        end)
        return ok and mobile == true
    end
    local isMobile = config.Mobile ~= false and detectMobileDevice()

    local isOpen = true
    local isMinimized = false
    local minimizedSize = nil
    local activeTabId = 0
    local tabs = {}
    local tabCount = 0
    local notifications = {}
    local notificationOrder = 0
    local themeBindings = {}
    local popovers = {}
    local keyCaptureCount = 0

    local screenGui = nil
    local toggleButton = nil

    local innerWidth = math.max(160, windowSize.X.Offset - SIDEBAR_WIDTH - 58)

    local function bindTheme(callback)
        table.insert(themeBindings, callback)
        pcall(callback, theme)
    end

    local function refreshTheme()
        for _, callback in ipairs(themeBindings) do
            pcall(callback, theme)
        end
    end

    local function closePopovers(except)
        for _, close in ipairs(popovers) do
            if close ~= except then
                pcall(close)
            end
        end
    end

    local function attachTooltip(target, text)
        if type(text) ~= "string" or text == "" then
            return
        end

        local tip = create("Frame", {
            Name = "Tooltip",
            BackgroundColor3 = theme.SurfaceAlt,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 9000,
            BackgroundTransparency = 1,
        }, screenGui)
        addCorner(tip, 6)
        local tipStroke = addStroke(tip, theme.Stroke, 1, 1)
        local tipLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(9, 7),
            Size = UDim2.new(1, -18, 1, -14),
            Font = FONT_REGULAR,
            Text = text,
            TextSize = 11,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextColor3 = theme.Text,
            TextTransparency = 1,
            ZIndex = 9001,
        }, tip)

        bindTheme(function(active)
            tip.BackgroundColor3 = active.SurfaceAlt
            tipStroke.Color = active.Stroke
            tipLabel.TextColor3 = active.Text
        end)

        local function show()
            if not target.Parent or screenGui.AbsoluteSize.X < 20 then
                return
            end

            local bounds = TextService:GetTextSize(
                text,
                11,
                FONT_REGULAR,
                Vector2.new(202, 1000)
            )
            local height = math.clamp(bounds.Y + 18, 28, 130)
            local width = 220
            local absolute = target.AbsolutePosition
            local size = target.AbsoluteSize

            local x = math.clamp(
                absolute.X + size.X * 0.5 - width * 0.5,
                8,
                math.max(8, screenGui.AbsoluteSize.X - width - 8)
            )
            local y = absolute.Y - height - 8
            if y < 8 then
                y = absolute.Y + size.Y + 8
            end
            y = math.clamp(y, 8, math.max(8, screenGui.AbsoluteSize.Y - height - 8))

            tip.Size = UDim2.fromOffset(width, height)
            tip.Position = UDim2.fromOffset(x, y)
            tip.Visible = true
            safeTween(tip, ANIM.Fast, { BackgroundTransparency = 0.04 })
            safeTween(tipStroke, ANIM.Fast, { Transparency = 0 })
            safeTween(tipLabel, ANIM.Fast, { TextTransparency = 0 })
        end

        local function hide()
            if not tip.Parent then
                return
            end
            safeTween(tip, ANIM.Fast, { BackgroundTransparency = 1 })
            safeTween(tipStroke, ANIM.Fast, { Transparency = 1 })
            safeTween(tipLabel, ANIM.Fast, { TextTransparency = 1 })
            task.delay(0.16, function()
                if tip.Parent then
                    tip.Visible = false
                end
            end)
        end

        table.insert(Window._connections, target.MouseEnter:Connect(show))
        table.insert(Window._connections, target.MouseLeave:Connect(hide))
    end

    screenGui = create("ScreenGui", {
        Name = randomString(14),
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        DisplayOrder = 50,
    })
    protectGui(screenGui)
    screenGui.Parent = getSafeParent()
    if not screenGui.Parent then
        screenGui.Parent = getPlayerGui() or CoreGui
    end

    local displayOrder = 50
    local singleton = { Gui = screenGui }
    XELIB.ActiveWindow = Window
    XELIB.ActiveGui = screenGui
    if getgenv then
        pcall(function()
            getgenv().XELIB_SINGLETON = singleton
        end)
    end

    local function restoreGui()
        if Window._destroyed or screenGui.Parent then
            return
        end
        protectGui(screenGui)
        local parent = getSafeParent()
        if not parent then
            return
        end
        pcall(function()
            screenGui.Parent = parent
            screenGui.DisplayOrder = displayOrder
        end)
    end

    table.insert(Window._connections, screenGui.AncestryChanged:Connect(function(_, parent)
        if Window._destroyed or parent ~= nil then
            return
        end
        task.defer(restoreGui)
    end))

    local introGuiRef = nil

    local function runIntro()
        local introGui = create("ScreenGui", {
            Name = randomString(10),
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 90,
        })
        protectGui(introGui)
        introGui.Parent = getSafeParent()
        introGuiRef = introGui

        local backdrop = create("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(10, 11, 14),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, introGui)

        local introIcon = config.IntroIcon or config.Icon
        local hasIntroIcon = type(introIcon) == "string" and introIcon ~= ""
        local iconOffset = hasIntroIcon and 38 or 0

        local stack = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.fromOffset(240, 112 + iconOffset),
            BackgroundTransparency = 1,
        }, backdrop)

        local introImage = nil
        if hasIntroIcon then
            introImage = create("ImageLabel", {
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 0),
                Size = UDim2.fromOffset(26, 26),
                BackgroundTransparency = 1,
                Image = introIcon,
                ImageTransparency = 1,
            }, stack)
        end

        local title = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 26 + iconOffset),
            Size = UDim2.new(1, 0, 0, 18),
            Font = FONT_BOLD,
            Text = string.upper(introText),
            TextSize = 13,
            TextColor3 = Color3.fromRGB(235, 236, 240),
            TextTransparency = 1,
        }, stack)

        local caption = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 46 + iconOffset),
            Size = UDim2.new(1, 0, 0, 14),
            Font = FONT_REGULAR,
            Text = windowName,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(120, 125, 138),
            TextTransparency = 1,
        }, stack)

        local track = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 76 + iconOffset),
            Size = UDim2.fromOffset(160, 2),
            BackgroundColor3 = Color3.fromRGB(38, 41, 49),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
        }, stack)
        addCorner(track, 1)

        local fill = create("Frame", {
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = theme.Accent,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
        }, track)
        addCorner(fill, 1)

        safeTween(backdrop, ANIM.Slow, { BackgroundTransparency = 0 })
        task.wait(0.12)
        if introImage then
            safeTween(introImage, ANIM.Slow, { ImageTransparency = 0 })
        end
        safeTween(title, ANIM.Slow, { TextTransparency = 0 })
        safeTween(caption, ANIM.Slow, { TextTransparency = 0 })
        safeTween(track, ANIM.Slow, { BackgroundTransparency = 0.45 })
        safeTween(fill, ANIM.Slow, { BackgroundTransparency = 0 })
        task.wait(0.08)
        safeTween(fill, TweenInfo.new(introSpeed, Enum.EasingStyle.Linear), {
            Size = UDim2.new(1, 0, 1, 0),
        })
        task.wait(introSpeed + 0.12)
        safeTween(backdrop, ANIM.Slow, { BackgroundTransparency = 1 })
        if introImage then
            safeTween(introImage, ANIM.Slow, { ImageTransparency = 1 })
        end
        safeTween(title, ANIM.Slow, { TextTransparency = 1 })
        safeTween(caption, ANIM.Slow, { TextTransparency = 1 })
        safeTween(track, ANIM.Slow, { BackgroundTransparency = 1 })
        safeTween(fill, ANIM.Slow, { BackgroundTransparency = 1 })
        task.wait(0.32)
        if introGui.Parent then
            introGui:Destroy()
        end
        if introGuiRef == introGui then
            introGuiRef = nil
        end
    end

    if introEnabled then
        task.spawn(function()
            local ok, err = pcall(runIntro)
            if not ok then
                warn("[XELIB] intro failed: " .. tostring(err))
            end
        end)
    end

    local main = create("Frame", {
        Name = randomString(12),
        Size = windowSize,
        Position = UDim2.new(0.5, -windowSize.X.Offset * 0.5, 0.5, -windowSize.Y.Offset * 0.5),
        BackgroundColor3 = theme.Window,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Active = true,
        ZIndex = 1,
    }, screenGui)
    addCorner(main, 10)

    local mainStroke = addStroke(main, theme.Stroke, 1, 0)
    local uiScale = create("UIScale", { Scale = 1 }, main)

    bindTheme(function(active)
        main.BackgroundColor3 = active.Window
        mainStroke.Color = active.Stroke
    end)

    local header = create("Frame", {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, HEADER_HEIGHT),
        BackgroundTransparency = 1,
        Active = true,
        ZIndex = 3,
    }, main)

    local titleX = 18
    if type(iconAsset) == "string" and iconAsset ~= "" then
        local icon = create("ImageLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(18, (HEADER_HEIGHT - 20) * 0.5),
            Size = UDim2.fromOffset(20, 20),
            Image = iconAsset,
            ZIndex = 4,
        }, header)
        icon.Name = "WindowIcon"
        titleX = 46
    end

    local title = create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(titleX, subTitle ~= "" and 10 or 0),
        Size = UDim2.new(1, -140, 0, subTitle ~= "" and 18 or HEADER_HEIGHT),
        Font = FONT_BOLD,
        Text = windowName,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = subTitle ~= "" and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 4,
    }, header)

    local subtitle = nil
    if subTitle ~= "" then
        subtitle = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(titleX, 29),
            Size = UDim2.new(1, -140, 0, 14),
            Font = FONT_REGULAR,
            Text = subTitle,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 4,
        }, header)
    end

    bindTheme(function(active)
        title.TextColor3 = active.Text
        if subtitle then
            subtitle.TextColor3 = active.Muted
        end
    end)

    local function makeWindowButton(offsetX, iconKind)
        local button = create("TextButton", {
            Size = UDim2.fromOffset(26, 26),
            Position = UDim2.new(1, offsetX, 0, 14),
            BackgroundColor3 = theme.SurfaceAlt,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 6,
        }, header)
        addCorner(button, 6)

        local bar = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.fromOffset(10, 1),
            BackgroundColor3 = theme.Muted,
            BorderSizePixel = 0,
            ZIndex = 7,
        }, button)

        local second = nil
        if iconKind == "close" then
            bar.Rotation = 45
            second = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.fromOffset(10, 1),
                BackgroundColor3 = theme.Muted,
                BorderSizePixel = 0,
                Rotation = -45,
                ZIndex = 7,
            }, button)
        elseif iconKind == "hide" then
            bar.Position = UDim2.new(0.5, -3, 0.5, -1)
            bar.Size = UDim2.fromOffset(7, 1)
            bar.Rotation = 45
            second = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 3, 0.5, -1),
                Size = UDim2.fromOffset(7, 1),
                BackgroundColor3 = theme.Muted,
                BorderSizePixel = 0,
                Rotation = -45,
                ZIndex = 7,
            }, button)
        else
            second = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.fromOffset(1, 10),
                BackgroundColor3 = theme.Muted,
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 7,
            }, button)
        end

        bindTheme(function(active)
            bar.BackgroundColor3 = active.Muted
            second.BackgroundColor3 = active.Muted
        end)

        button.MouseEnter:Connect(function()
            safeTween(button, ANIM.Fast, { BackgroundTransparency = 0 })
            safeTween(bar, ANIM.Fast, {
                BackgroundColor3 = iconKind == "close" and theme.Danger or theme.Text,
            })
            safeTween(second, ANIM.Fast, {
                BackgroundColor3 = iconKind == "close" and theme.Danger or theme.Text,
            })
        end)
        button.MouseLeave:Connect(function()
            safeTween(button, ANIM.Fast, { BackgroundTransparency = 1 })
            safeTween(bar, ANIM.Fast, { BackgroundColor3 = theme.Muted })
            safeTween(second, ANIM.Fast, { BackgroundColor3 = theme.Muted })
        end)

        return button, second
    end

    local closeButton = makeWindowButton(-36, "close")
    local minimizeButton, minimizeSecond = makeWindowButton(-68, "minimize")
    local hideButton = nil
    if isMobile then
        hideButton = makeWindowButton(-100, "hide")
        hideButton.Name = "HideMenu"
    end

    local headerDivider = create("Frame", {
        Position = UDim2.fromOffset(0, HEADER_HEIGHT - 1),
        Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = theme.Stroke,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        ZIndex = 3,
    }, main)
    bindTheme(function(active)
        headerDivider.BackgroundColor3 = active.Stroke
    end)

    local sidebar = create("Frame", {
        Name = "Sidebar",
        Position = UDim2.fromOffset(0, HEADER_HEIGHT),
        Size = UDim2.new(0, SIDEBAR_WIDTH, 1, -HEADER_HEIGHT),
        BackgroundColor3 = theme.Sidebar,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, main)
    addCorner(sidebar, 10)
    bindTheme(function(active)
        sidebar.BackgroundColor3 = active.Sidebar
    end)

    local sidebarDivider = create("Frame", {
        Position = UDim2.new(1, -1, 0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        BackgroundColor3 = theme.Stroke,
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
    }, sidebar)
    bindTheme(function(active)
        sidebarDivider.BackgroundColor3 = active.Stroke
    end)

    local tabHolder = create("Frame", {
        Position = UDim2.fromOffset(11, 14),
        Size = UDim2.new(0, SIDEBAR_WIDTH - 22, 0, 0),
        BackgroundTransparency = 1,
    }, sidebar)
    local tabLayout = create("UIListLayout", {
        Padding = UDim.new(0, 4),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, tabHolder)
    tabLayout.Name = "TabLayout"

    local footer = create("Frame", {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
    }, sidebar)

    local footerLine = create("Frame", {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -24, 0, 1),
        BackgroundColor3 = theme.Stroke,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
    }, footer)

    local footerLabel = create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(12, 12),
        Size = UDim2.new(1, -24, 0, 14),
        Font = FONT_REGULAR,
        Text = isMobile and "Mobile: tap circle to open" or ("Toggle  " .. tostring(toggleKey.Name)),
        TextSize = 10,
        TextColor3 = theme.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, footer)

    bindTheme(function(active)
        footerLine.BackgroundColor3 = active.Stroke
        footerLabel.TextColor3 = active.Muted
    end)

    local content = create("Frame", {
        Name = "Content",
        Position = UDim2.fromOffset(SIDEBAR_WIDTH, HEADER_HEIGHT),
        Size = UDim2.new(1, -SIDEBAR_WIDTH, 1, -HEADER_HEIGHT),
        BackgroundTransparency = 1,
    }, main)

    local pageTitle = create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(18, 20),
        Size = UDim2.new(1, -200, 0, 18),
        Font = FONT_BOLD,
        Text = "",
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, content)

    local pageDescription = create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(18, 38),
        Size = UDim2.new(1, -200, 0, 14),
        Font = FONT_REGULAR,
        Text = "",
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Visible = false,
    }, content)

    local searchFrame = create("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -16, 0, 16),
        Size = UDim2.fromOffset(150, 26),
        BackgroundColor3 = theme.Surface,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, content)
    addCorner(searchFrame, 6)
    local searchStroke = addStroke(searchFrame, theme.Stroke, 1, 0.25)

    local searchBox = create("TextBox", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(9, 0),
        Size = UDim2.new(1, -18, 1, 0),
        Font = FONT_REGULAR,
        Text = "",
        PlaceholderText = "Search",
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        TextColor3 = theme.Text,
        PlaceholderColor3 = theme.Muted,
        ZIndex = 3,
    }, searchFrame)

    local pageDivider = create("Frame", {
        Position = UDim2.fromOffset(0, PAGE_HEADER_HEIGHT - 1),
        Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = theme.Stroke,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
    }, content)

    bindTheme(function(active)
        pageTitle.TextColor3 = active.Text
        pageDescription.TextColor3 = active.Muted
        searchFrame.BackgroundColor3 = active.Surface
        searchStroke.Color = active.Stroke
        searchBox.TextColor3 = active.Text
        searchBox.PlaceholderColor3 = active.Muted
        pageDivider.BackgroundColor3 = active.Stroke
    end)

    searchBox.Focused:Connect(function()
        safeTween(searchStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })
    end)
    searchBox.FocusLost:Connect(function()
        safeTween(searchStroke, ANIM.Fast, { Color = theme.Stroke, Transparency = 0.25 })
    end)

    local pageHolder = create("Frame", {
        Position = UDim2.fromOffset(0, PAGE_HEADER_HEIGHT),
        Size = UDim2.new(1, 0, 1, -PAGE_HEADER_HEIGHT),
        BackgroundTransparency = 1,
    }, content)

    local function applyFilter(tab, query)
        if not tab then
            return
        end
        query = tostring(query or ""):lower()

        for _, entry in ipairs(tab.entries) do
            if entry.frame and entry.frame.Parent then
                if query == "" then
                    entry.frame.Visible = true
                elseif entry.section then
                    entry.frame.Visible = false
                else
                    entry.frame.Visible = entry.text:lower():find(query, 1, true) ~= nil
                end
            end
        end
    end

    local function activateTab(id)
        local tab = tabs[id]
        if not tab then
            return
        end

        activeTabId = id
        for otherId, other in pairs(tabs) do
            other.page.Visible = otherId == id
            other.setActive(otherId == id)
        end

        pageTitle.Text = tab.name
        pageDescription.Text = tab.description
        pageDescription.Visible = tab.description ~= ""
        pageTitle.Position = UDim2.fromOffset(
            18,
            tab.description ~= "" and 12 or 20
        )

        applyFilter(tab, searchBox.Text)

        tab.page.Position = UDim2.fromOffset(0, 6)
        safeTween(tab.page, ANIM.Normal, { Position = UDim2.fromOffset(0, 0) })
    end

    local function createTab(name, icon, description)
        tabCount = tabCount + 1
        local id = tabCount
        name = tostring(name or ("Tab " .. id))
        description = tostring(description or "")

        local button = create("TextButton", {
            Name = name .. "Tab",
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundColor3 = theme.SurfaceAlt,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = id,
            ZIndex = 2,
        }, tabHolder)
        addCorner(button, 6)
        local buttonStroke = addStroke(button, theme.Stroke, 1, 1)

        local indicator = create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.fromOffset(2, 14),
            BackgroundColor3 = theme.Accent,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 4,
        }, button)
        addCorner(indicator, 1)

        local hasIcon = type(icon) == "string" and icon ~= ""
        if hasIcon then
            create("ImageLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(11, 10),
                Size = UDim2.fromOffset(14, 14),
                Image = icon,
                ZIndex = 4,
            }, button)
        end

        local label = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(hasIcon and 33 or 12, 0),
            Size = UDim2.new(1, hasIcon and -43 or -22, 1, 0),
            Font = FONT_MEDIUM,
            Text = name,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = theme.Muted,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 4,
        }, button)

        local isActive = false

        local function setActive(active)
            isActive = active
            safeTween(button, ANIM.Fast, { BackgroundTransparency = active and 0 or 1 })
            safeTween(buttonStroke, ANIM.Fast, { Transparency = active and 0.35 or 1 })
            safeTween(indicator, ANIM.Fast, { BackgroundTransparency = active and 0 or 1 })
            safeTween(label, ANIM.Fast, { TextColor3 = active and theme.Text or theme.Muted })
        end

        bindTheme(function(active)
            button.BackgroundColor3 = active.SurfaceAlt
            buttonStroke.Color = active.Stroke
            indicator.BackgroundColor3 = active.Accent
            label.TextColor3 = isActive and active.Text or active.Muted
        end)

        button.MouseEnter:Connect(function()
            if not isActive then
                safeTween(button, ANIM.Fast, { BackgroundTransparency = 0.7 })
                safeTween(label, ANIM.Fast, { TextColor3 = theme.Text })
            end
        end)
        button.MouseLeave:Connect(function()
            if not isActive then
                safeTween(button, ANIM.Fast, { BackgroundTransparency = 1 })
                safeTween(label, ANIM.Fast, { TextColor3 = theme.Muted })
            end
        end)

        local page = create("ScrollingFrame", {
            Name = name .. "Page",
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = theme.Stroke,
            ScrollBarImageTransparency = 0.3,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ClipsDescendants = true,
            Visible = false,
        }, pageHolder)
        create("UIPadding", {
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 16),
        }, page)
        create("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
        }, page)

        bindTheme(function(active)
            page.ScrollBarImageColor3 = active.Stroke
        end)

        local tab = {
            page = page,
            button = button,
            name = name,
            description = description,
            entries = {},
            setActive = setActive,
        }
        tabs[id] = tab

        button.MouseButton1Click:Connect(function()
            activateTab(id)
        end)

        if tabCount == 1 then
            activateTab(id)
        end

        local function addEntry(frame, searchText, section)
            table.insert(tab.entries, {
                frame = frame,
                text = tostring(searchText or ""),
                section = section == true,
            })
            if searchBox.Text ~= "" then
                applyFilter(tab, searchBox.Text)
            end
        end

        local function makeRow(height, className)
            local row = create(className or "Frame", {
                Size = UDim2.new(1, 0, 0, height),
                BackgroundColor3 = theme.Surface,
                BorderSizePixel = 0,
                LayoutOrder = #tab.entries + 1,
            }, page)
            addCorner(row, 8)
            local rowStroke = addStroke(row, theme.Stroke, 1, 0.25)

            bindTheme(function(active)
                row.BackgroundColor3 = active.Surface
                rowStroke.Color = active.Stroke
            end)
            return row, rowStroke
        end

        local function makeRowTitle(row, text, rightPadding)
            local labelObject = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 0),
                Size = UDim2.new(1, -(24 + (rightPadding or 0)), 1, 0),
                Font = FONT_MEDIUM,
                Text = tostring(text),
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, row)
            bindTheme(function(active)
                labelObject.TextColor3 = active.Text
            end)
            return labelObject
        end

        local function bindHover(row, rowStroke)
            row.MouseEnter:Connect(function()
                safeTween(row, ANIM.Fast, {
                    BackgroundColor3 = shiftColor(theme.Surface, 7),
                })
                safeTween(rowStroke, ANIM.Fast, { Transparency = 0.05 })
            end)
            row.MouseLeave:Connect(function()
                safeTween(row, ANIM.Fast, { BackgroundColor3 = theme.Surface })
                safeTween(rowStroke, ANIM.Fast, { Transparency = 0.25 })
            end)
        end

        function tab:AddSection(text)
            local frame = create("Frame", {
                Size = UDim2.new(1, 0, 0, 26),
                BackgroundTransparency = 1,
                LayoutOrder = #tab.entries + 1,
            }, page)

            local line = create("Frame", {
                Position = UDim2.fromOffset(0, 24),
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = theme.Stroke,
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
            }, frame)

            local label = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 5),
                Size = UDim2.new(1, 0, 0, 13),
                Font = FONT_BOLD,
                Text = string.upper(tostring(text)),
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Muted,
            }, frame)

            bindTheme(function(active)
                line.BackgroundColor3 = active.Stroke
                label.TextColor3 = active.Muted
            end)

            addEntry(frame, text, true)
            return frame
        end

        function tab:AddDivider()
            local frame = create("Frame", {
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = theme.Stroke,
                BackgroundTransparency = 0.55,
                BorderSizePixel = 0,
                LayoutOrder = #tab.entries + 1,
            }, page)
            bindTheme(function(active)
                frame.BackgroundColor3 = active.Stroke
            end)
            addEntry(frame, "", true)
            return frame
        end

        function tab:AddLabel(text)
            local label = create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 20),
                BackgroundTransparency = 1,
                Font = FONT_MEDIUM,
                Text = tostring(text),
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Text,
                LayoutOrder = #tab.entries + 1,
            }, page)
            bindTheme(function(active)
                label.TextColor3 = active.Text
            end)
            addEntry(label, text)
            return label
        end

        function tab:AddParagraph(text, content)
            local body = tostring(content or "")
            local bounds = TextService:GetTextSize(
                body,
                11,
                FONT_REGULAR,
                Vector2.new(math.max(120, innerWidth - 24), 1000)
            )
            local height = 34 + bounds.Y + 14

            local row = makeRow(height)

            local titleLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 10),
                Size = UDim2.new(1, -24, 0, 14),
                Font = FONT_BOLD,
                Text = tostring(text),
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Text,
            }, row)

            local bodyLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 28),
                Size = UDim2.new(1, -24, 0, bounds.Y + 2),
                Font = FONT_REGULAR,
                Text = body,
                TextSize = 11,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextColor3 = theme.Muted,
            }, row)

            bindTheme(function(active)
                titleLabel.TextColor3 = active.Text
                bodyLabel.TextColor3 = active.Muted
            end)

            addEntry(row, tostring(text) .. " " .. body)
            return row
        end

        function tab:AddButton(text, callback, description, style)
            local primary = style == "primary"
            local button = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 34),
                BackgroundColor3 = primary and theme.Accent or theme.SurfaceAlt,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                LayoutOrder = #tab.entries + 1,
            }, page)
            addCorner(button, 8)
            local buttonStroke = addStroke(
                button,
                primary and theme.Accent or theme.Stroke,
                1,
                primary and 0 or 0.25
            )

            local label = create("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -20, 1, 0),
                Position = UDim2.fromOffset(10, 0),
                Font = FONT_MEDIUM,
                Text = tostring(text),
                TextSize = 12,
                TextColor3 = primary and Color3.new(1, 1, 1) or theme.Text,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, button)

            bindTheme(function(active)
                button.BackgroundColor3 = primary and active.Accent or active.SurfaceAlt
                buttonStroke.Color = primary and active.Accent or active.Stroke
                label.TextColor3 = primary and Color3.new(1, 1, 1) or active.Text
            end)

            button.MouseEnter:Connect(function()
                safeTween(button, ANIM.Fast, {
                    BackgroundColor3 = primary
                        and shiftColor(theme.Accent, 12)
                        or shiftColor(theme.SurfaceAlt, 8),
                })
                safeTween(buttonStroke, ANIM.Fast, { Transparency = primary and 0 or 0.05 })
            end)
            button.MouseLeave:Connect(function()
                safeTween(button, ANIM.Fast, {
                    BackgroundColor3 = primary and theme.Accent or theme.SurfaceAlt,
                })
                safeTween(buttonStroke, ANIM.Fast, { Transparency = primary and 0 or 0.25 })
            end)
            button.MouseButton1Click:Connect(function()
                if type(callback) == "function" then
                    pcall(callback)
                end
            end)

            attachTooltip(button, description)
            addEntry(button, text)
            return button
        end

        function tab:AddToggle(text, default, callback, description, stateLabels)
            local key = tostring(text)
            local enabled = default == true

            local row, rowStroke = makeRow(46, "TextButton")
            row.Text = ""
            row.AutoButtonColor = false

            local label = makeRowTitle(row, key, 74)

            local switch = create("Frame", {
                Size = UDim2.fromOffset(38, 20),
                Position = UDim2.new(1, -50, 0.5, -10),
                BackgroundColor3 = enabled and theme.Accent or theme.SurfaceAlt,
                BorderSizePixel = 0,
            }, row)
            addCorner(switch, 10)

            local knob = create("Frame", {
                Size = UDim2.fromOffset(14, 14),
                Position = UDim2.new(0, enabled and 21 or 3, 0.5, -7),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
            }, switch)
            addCorner(knob, 7)

            local function syncLabels()
                if type(stateLabels) == "table" then
                    label.Text = enabled
                        and tostring(stateLabels.On or key)
                        or tostring(stateLabels.Off or key)
                elseif type(stateLabels) == "string" then
                    label.Text = stateLabels .. (enabled and " · On" or " · Off")
                end
            end

            local function setState(value, fire)
                enabled = value == true
                safeTween(switch, ANIM.Normal, {
                    BackgroundColor3 = enabled and theme.Accent or theme.SurfaceAlt,
                })
                safeTween(knob, ANIM.Normal, {
                    Position = UDim2.new(0, enabled and 21 or 3, 0.5, -7),
                })
                syncLabels()
                if fire and type(callback) == "function" then
                    pcall(callback, enabled)
                end
            end

            bindTheme(function(active)
                switch.BackgroundColor3 = enabled and active.Accent or active.SurfaceAlt
            end)

            bindHover(row, rowStroke)
            row.MouseButton1Click:Connect(function()
                setState(not enabled, true)
            end)

            attachTooltip(row, description)
            syncLabels()
            addEntry(row, key)

            if enabled and type(callback) == "function" then
                task.defer(function()
                    pcall(callback, true)
                end)
            end

            return {
                Set = function(state, silent)
                    setState(state == true, not silent)
                end,
                Get = function()
                    return enabled
                end,
                Row = row,
            }
        end

        function tab:AddSlider(text, min, max, default, callback, description, step, format)
            local key = tostring(text)
            min = tonumber(min) or 0
            max = tonumber(max) or 100
            if min > max then
                min, max = max, min
            end

            step = tonumber(step)
            if step and step <= 0 then
                step = nil
            end

            local value = math.clamp(roundTo(tonumber(default) or min, step), min, max)

            local row = makeRow(58)
            local label = makeRowTitle(row, key, 90)
            label.Size = UDim2.new(1, -110, 0, 16)
            label.Position = UDim2.fromOffset(12, 11)
            label.TextYAlignment = Enum.TextYAlignment.Top

            local valueLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -96, 0, 11),
                Size = UDim2.fromOffset(84, 16),
                Font = FONT_MEDIUM,
                Text = formatNumber(value, format),
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = theme.Accent,
            }, row)
            bindTheme(function(active)
                valueLabel.TextColor3 = active.Accent
            end)

            local track = create("Frame", {
                Position = UDim2.fromOffset(12, 39),
                Size = UDim2.new(1, -24, 0, 4),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
            }, row)
            addCorner(track, 2)
            bindTheme(function(active)
                track.BackgroundColor3 = active.SurfaceAlt
            end)

            local fill = create("Frame", {
                Size = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = theme.Accent,
                BorderSizePixel = 0,
            }, track)
            addCorner(fill, 2)
            bindTheme(function(active)
                fill.BackgroundColor3 = active.Accent
            end)

            local knob = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                Size = UDim2.fromOffset(2, 12),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = 2,
            }, track)
            addCorner(knob, 2)

            local hitbox = create("TextButton", {
                Position = UDim2.fromOffset(12, 31),
                Size = UDim2.new(1, -24, 0, 18),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
            }, row)

            local function setValue(newValue, fire)
                value = math.clamp(roundTo(tonumber(newValue) or min, step), min, max)
                local alpha = (max == min) and 0 or (value - min) / (max - min)
                valueLabel.Text = formatNumber(value, format)
                fill.Size = UDim2.new(alpha, 0, 1, 0)
                knob.Position = UDim2.new(alpha, 0, 0.5, 0)
                if fire and type(callback) == "function" then
                    pcall(callback, value)
                end
            end

            local dragging = false

            local function updateFromInput(input)
                if hitbox.AbsoluteSize.X < 1 then
                    return
                end
                local alpha = math.clamp(
                    (input.Position.X - hitbox.AbsolutePosition.X) / hitbox.AbsoluteSize.X,
                    0,
                    1
                )
                local raw = min + alpha * (max - min)
                if not step and math.floor(min) == min and math.floor(max) == max then
                    raw = math.floor(raw + 0.5)
                end
                setValue(raw, true)
            end

            table.insert(Window._connections, hitbox.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                dragging = true
                updateFromInput(input)
                safeTween(knob, ANIM.Fast, { Size = UDim2.fromOffset(4, 14) })
            end))

            table.insert(Window._connections, UserInputService.InputChanged:Connect(function(input)
                if not dragging then
                    return
                end
                if input.UserInputType ~= Enum.UserInputType.MouseMovement
                    and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                updateFromInput(input)
            end))

            table.insert(Window._connections, UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                    or input.UserInputType == Enum.UserInputType.Touch then
                    if dragging then
                        dragging = false
                        safeTween(knob, ANIM.Fast, { Size = UDim2.fromOffset(2, 12) })
                    end
                end
            end))

            setValue(value, false)
            attachTooltip(row, description)
            addEntry(row, key)

            if type(callback) == "function" then
                task.defer(function()
                    pcall(callback, value)
                end)
            end

            return {
                Set = function(newValue, silent)
                    setValue(newValue, not silent)
                end,
                Get = function()
                    return value
                end,
                Row = row,
            }
        end

        function tab:AddDropdown(text, options, callback, description)
            local key = tostring(text)
            local items = {}
            if type(options) == "table" then
                for _, option in ipairs(options) do
                    table.insert(items, tostring(option))
                end
            end
            if #items == 0 then
                items = { "None" }
            end

            local selected = items[1]

            local row = makeRow(46)
            makeRowTitle(row, key, 158)

            local button = create("TextButton", {
                Position = UDim2.new(1, -146, 0.5, -13),
                Size = UDim2.fromOffset(134, 26),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 20,
            }, row)
            addCorner(button, 6)
            local buttonStroke = addStroke(button, theme.Stroke, 1, 0.2)

            local buttonLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(9, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Font = FONT_MEDIUM,
                Text = selected,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Text,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 21,
            }, button)

            local chevron = create("Frame", {
                Position = UDim2.new(1, -19, 0.5, -3),
                Size = UDim2.fromOffset(10, 7),
                BackgroundTransparency = 1,
                ZIndex = 21,
            }, button)
            local chevronLeft = create("Frame", {
                Position = UDim2.fromOffset(0, 3),
                Size = UDim2.fromOffset(6, 1),
                BackgroundColor3 = theme.Muted,
                BorderSizePixel = 0,
                Rotation = 45,
                ZIndex = 22,
            }, chevron)
            local chevronRight = create("Frame", {
                Position = UDim2.fromOffset(4, 3),
                Size = UDim2.fromOffset(6, 1),
                BackgroundColor3 = theme.Muted,
                BorderSizePixel = 0,
                Rotation = -45,
                ZIndex = 22,
            }, chevron)

            bindTheme(function(active)
                button.BackgroundColor3 = active.SurfaceAlt
                buttonStroke.Color = active.Stroke
                buttonLabel.TextColor3 = active.Text
                chevronLeft.BackgroundColor3 = active.Muted
                chevronRight.BackgroundColor3 = active.Muted
            end)

            button.MouseEnter:Connect(function()
                safeTween(button, ANIM.Fast, {
                    BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7),
                })
            end)
            button.MouseLeave:Connect(function()
                safeTween(button, ANIM.Fast, { BackgroundColor3 = theme.SurfaceAlt })
            end)

            local popup = create("Frame", {
                Name = "DropdownPopup",
                Size = UDim2.fromOffset(150, 0),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Visible = false,
                ZIndex = 1000,
            }, screenGui)
            addCorner(popup, 8)
            local popupStroke = addStroke(popup, theme.Stroke, 1, 0)

            local list = create("ScrollingFrame", {
                Position = UDim2.fromOffset(4, 4),
                Size = UDim2.new(1, -8, 1, -8),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 2,
                ScrollBarImageColor3 = theme.Stroke,
                ScrollBarImageTransparency = 0.3,
                ZIndex = 1001,
            }, popup)
            create("UIListLayout", {
                Padding = UDim.new(0, 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, list)

            bindTheme(function(active)
                popup.BackgroundColor3 = active.SurfaceAlt
                popupStroke.Color = active.Stroke
                list.ScrollBarImageColor3 = active.Stroke
            end)

            local optionButtons = {}

            local function refreshOptions()
                for _, entry in ipairs(optionButtons) do
                    local isSelected = entry.value == selected
                    entry.label.TextColor3 = isSelected and theme.Accent or theme.Text
                    entry.button.BackgroundColor3 = isSelected
                        and shiftColor(theme.SurfaceAlt, 10)
                        or theme.SurfaceAlt
                    entry.button.BackgroundTransparency = isSelected and 0 or 1
                end
            end

            local isOpen = false
            local function close()
                if not isOpen then
                    return
                end
                isOpen = false
                safeTween(popup, ANIM.Fast, { Size = UDim2.fromOffset(150, 0) })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 1 })
                safeTween(chevron, ANIM.Fast, { Rotation = 0 })
                safeTween(buttonStroke, ANIM.Fast, { Color = theme.Stroke, Transparency = 0.2 })
                task.delay(0.16, function()
                    if not isOpen and popup.Parent then
                        popup.Visible = false
                    end
                end)
            end
            table.insert(popovers, close)

            local function open()
                closePopovers(close)
                isOpen = true

                local position = button.AbsolutePosition
                local size = button.AbsoluteSize
                local wanted = math.min(#items * 28 + 8, 184)
                local screen = screenGui.AbsoluteSize

                local x = math.clamp(
                    position.X + size.X - 150,
                    8,
                    math.max(8, screen.X - 158)
                )
                local y = position.Y + size.Y + 4
                if y + wanted > screen.Y - 8 then
                    y = math.max(8, position.Y - wanted - 4)
                end

                popup.Position = UDim2.fromOffset(x, y)
                popup.Size = UDim2.fromOffset(150, 0)
                popup.Visible = true
                safeTween(popup, ANIM.Fast, { Size = UDim2.fromOffset(150, wanted) })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 0 })
                safeTween(chevron, ANIM.Normal, { Rotation = 180 })
                safeTween(buttonStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })
            end

            button.MouseButton1Click:Connect(function()
                if isOpen then
                    close()
                else
                    open()
                end
            end)

            local function buildOption(option, index)
                local optionButton = create("TextButton", {
                    Name = "Option_" .. tostring(index),
                    Size = UDim2.new(1, 0, 0, 26),
                    BackgroundColor3 = theme.SurfaceAlt,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = "",
                    AutoButtonColor = false,
                    LayoutOrder = index,
                    ZIndex = 1002,
                    Active = true,
                }, list)
                addCorner(optionButton, 5)

                local optionLabel = create("TextLabel", {
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(8, 0),
                    Size = UDim2.new(1, -16, 1, 0),
                    Font = FONT_REGULAR,
                    Text = option,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = theme.Muted,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    ZIndex = 1003,
                }, optionButton)

                optionButton.MouseEnter:Connect(function()
                    if selected ~= option then
                        safeTween(optionButton, ANIM.Fast, {
                            BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7),
                            BackgroundTransparency = 0,
                        })
                        safeTween(optionLabel, ANIM.Fast, { TextColor3 = theme.Text })
                    end
                end)
                optionButton.MouseLeave:Connect(function()
                    if selected ~= option then
                        safeTween(optionButton, ANIM.Fast, { BackgroundTransparency = 1 })
                        safeTween(optionLabel, ANIM.Fast, { TextColor3 = theme.Muted })
                    end
                end)

                optionButton.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        selected = option
                        buttonLabel.Text = selected
                        refreshOptions()
                        close()
                        if type(callback) == "function" then
                            pcall(callback, selected)
                        end
                    end
                end)

                table.insert(optionButtons, {
                    button = optionButton,
                    label = optionLabel,
                    value = option,
                })
            end

            local function rebuildOptions()
                for _, entry in ipairs(optionButtons) do
                    if entry.button and entry.button.Parent then
                        entry.button:Destroy()
                    end
                end
                table.clear(optionButtons)
                for index, option in ipairs(items) do
                    buildOption(option, index)
                end
                refreshOptions()
            end

            rebuildOptions()
            bindTheme(function()
                refreshOptions()
            end)

            table.insert(Window._connections, UserInputService.InputBegan:Connect(function(input)
                if not isOpen then
                    return
                end
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                
                task.defer(function()
                    if not isOpen then return end
                    local rawMouse = UserInputService:GetMouseLocation()
                    local inset = GuiService:GetGuiInset()
                    local mouse = Vector2.new(rawMouse.X - inset.X, rawMouse.Y - inset.Y)

                    if not isInside(popup, mouse) and not isInside(button, mouse) then
                        close()
                    end
                end)
            end))

            local handle = {
                Set = function(option, silent)
                    local wanted = tostring(option)
                    local exists = false
                    for _, item in ipairs(items) do
                        if item == wanted then
                            exists = true
                            break
                        end
                    end
                    if not exists then
                        return false
                    end
                    selected = wanted
                    buttonLabel.Text = selected
                    refreshOptions()
                    if not silent and type(callback) == "function" then
                        pcall(callback, selected)
                    end
                    return true
                end,
                Get = function()
                    return selected
                end,
                SetOptions = function(list, silent)
                    local nextItems = {}
                    if type(list) == "table" then
                        for _, option in ipairs(list) do
                            table.insert(nextItems, tostring(option))
                        end
                    end
                    if #nextItems == 0 then
                        nextItems = { "None" }
                    end
                    items = nextItems

                    local stillValid = false
                    for _, item in ipairs(items) do
                        if item == selected then
                            stillValid = true
                            break
                        end
                    end
                    if not stillValid then
                        selected = items[1]
                    end

                    buttonLabel.Text = selected
                    rebuildOptions()
                    if isOpen then
                        close()
                    end
                    if not silent and type(callback) == "function" then
                        pcall(callback, selected)
                    end
                end,
                Open = function()
                    if not isOpen then
                        open()
                    end
                end,
                Close = function()
                    close()
                end,
                Row = row,
            }

            attachTooltip(row, description)
            addEntry(row, key)

            if type(callback) == "function" then
                task.defer(function()
                    pcall(callback, selected)
                end)
            end

            return handle
        end

        function tab:AddInput(text, default, callback, description)
            local key = tostring(text)
            local current = tostring(default or "")

            local row = makeRow(46)
            makeRowTitle(row, key, 166)

            local box = create("TextBox", {
                Position = UDim2.new(1, -150, 0.5, -13),
                Size = UDim2.fromOffset(138, 26),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                Font = FONT_REGULAR,
                Text = current,
                PlaceholderText = "Enter value",
                PlaceholderColor3 = theme.Muted,
                TextSize = 11,
                TextColor3 = theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                ClearTextOnFocus = false,
                ZIndex = 2,
            }, row)
            addCorner(box, 6)
            create("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
            }, box)
            local boxStroke = addStroke(box, theme.Stroke, 1, 0.2)

            bindTheme(function(active)
                box.BackgroundColor3 = active.SurfaceAlt
                box.TextColor3 = active.Text
                box.PlaceholderColor3 = active.Muted
                boxStroke.Color = active.Stroke
            end)

            box.Focused:Connect(function()
                safeTween(boxStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })
            end)
            box.FocusLost:Connect(function(enterPressed)
                current = box.Text
                safeTween(boxStroke, ANIM.Fast, { Color = theme.Stroke, Transparency = 0.2 })
                if type(callback) == "function" then
                    pcall(callback, current, enterPressed)
                end
            end)

            local function setText(newText, silent)
                current = tostring(newText or "")
                box.Text = current
                if not silent and type(callback) == "function" then
                    pcall(callback, current, false)
                end
            end

            attachTooltip(row, description)
            addEntry(row, key)

            if type(callback) == "function" and current ~= "" then
                task.defer(function()
                    pcall(callback, current)
                end)
            end

            return {
                Set = function(newText)
                    setText(newText, true)
                end,
                Get = function()
                    return current
                end,
                Row = row,
            }
        end

        function tab:AddKeybind(text, defaultKey, callback, description)
            local key = tostring(text)
            local currentKey = defaultKey
            if type(currentKey) == "string" then
                local ok, resolved = pcall(function()
                    return Enum.KeyCode[currentKey]
                end)
                currentKey = ok and resolved or nil
            end
            if typeof(currentKey) ~= "EnumItem" then
                currentKey = Enum.KeyCode.Unknown
            end

            local row = makeRow(46)
            makeRowTitle(row, key, 126)

            local button = create("TextButton", {
                Position = UDim2.new(1, -112, 0.5, -13),
                Size = UDim2.fromOffset(100, 26),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
            }, row)
            addCorner(button, 6)
            local buttonStroke = addStroke(button, theme.Stroke, 1, 0.2)

            local label = create("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Font = FONT_MEDIUM,
                Text = currentKey.Name,
                TextSize = 11,
                TextColor3 = theme.Text,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 3,
            }, button)

            bindTheme(function(active)
                button.BackgroundColor3 = active.SurfaceAlt
                buttonStroke.Color = active.Stroke
                label.TextColor3 = active.Text
            end)

            local listening = false

            button.MouseEnter:Connect(function()
                if not listening then
                    safeTween(button, ANIM.Fast, {
                        BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7),
                    })
                end
            end)
            button.MouseLeave:Connect(function()
                if not listening then
                    safeTween(button, ANIM.Fast, { BackgroundColor3 = theme.SurfaceAlt })
                end
            end)

            button.MouseButton1Click:Connect(function()
                if listening then
                    return
                end
                listening = true
                keyCaptureCount = keyCaptureCount + 1
                label.Text = "Press a key"
                label.TextColor3 = theme.Accent
                safeTween(buttonStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })

                local connection
                local finished = false

                local function finish(newKey)
                    if finished then
                        return
                    end
                    finished = true
                    listening = false
                    keyCaptureCount = math.max(0, keyCaptureCount - 1)
                    if connection then
                        pcall(function()
                            connection:Disconnect()
                        end)
                        connection = nil
                    end

                    if newKey then
                        currentKey = newKey
                    end

                    label.Text = currentKey.Name
                    label.TextColor3 = theme.Text
                    safeTween(buttonStroke, ANIM.Fast, {
                        Color = theme.Stroke,
                        Transparency = 0.2,
                    })

                    if newKey and type(callback) == "function" then
                        pcall(callback, newKey)
                    end
                end

                connection = UserInputService.InputBegan:Connect(function(input, processed)
                    if processed then
                        return
                    end
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        finish(input.KeyCode)
                    end
                end)
                table.insert(Window._connections, connection)
                task.delay(5, function()
                    finish(nil)
                end)
            end)

            local function setKey(newKey, silent)
                if type(newKey) == "string" then
                    local ok, resolved = pcall(function()
                        return Enum.KeyCode[newKey]
                    end)
                    newKey = ok and resolved or nil
                end
                if typeof(newKey) ~= "EnumItem" then
                    return false
                end

                currentKey = newKey
                label.Text = currentKey.Name
                if not silent and type(callback) == "function" then
                    pcall(callback, currentKey)
                end
                return true
            end

            attachTooltip(row, description)
            addEntry(row, key)

            if type(callback) == "function" and currentKey ~= Enum.KeyCode.Unknown then
                task.defer(function()
                    pcall(callback, currentKey)
                end)
            end

            return {
                Set = function(newKey)
                    return setKey(newKey, true)
                end,
                Get = function()
                    return currentKey
                end,
                Row = row,
            }
        end

        function tab:AddColorPicker(text, defaultColor, callback, description)
            local key = tostring(text)
            if typeof(defaultColor) ~= "Color3" then
                defaultColor = Color3.fromRGB(255, 255, 255)
            end

            local hue, saturation, value = defaultColor:ToHSV()

            local row = makeRow(46)
            makeRowTitle(row, key, 66)

            local swatch = create("TextButton", {
                Position = UDim2.new(1, -50, 0.5, -13),
                Size = UDim2.fromOffset(38, 26),
                BackgroundColor3 = defaultColor,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
            }, row)
            addCorner(swatch, 6)
            local swatchStroke = addStroke(swatch, theme.Stroke, 1, 0.1)

            local popup = create("Frame", {
                Size = UDim2.fromOffset(224, 0),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Visible = false,
                ZIndex = 1200,
            }, screenGui)
            addCorner(popup, 8)
            local popupStroke = addStroke(popup, theme.Stroke, 1, 0)

            local saturationBox = create("ImageLabel", {
                Position = UDim2.fromOffset(12, 12),
                Size = UDim2.fromOffset(156, 156),
                BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
                Image = "rbxassetid://4155801252",
                BorderSizePixel = 0,
                ZIndex = 1201,
            }, popup)
            addCorner(saturationBox, 4)
            addStroke(saturationBox, theme.Stroke, 1, 0.6)

            local saturationCursor = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(saturation, 0, 1 - value, 0),
                Size = UDim2.fromOffset(10, 10),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = 1202,
            }, saturationBox)
            addCorner(saturationCursor, 5)
            addStroke(saturationCursor, Color3.new(0, 0, 0), 1, 0.25)

            local hueBar = create("Frame", {
                Position = UDim2.fromOffset(180, 12),
                Size = UDim2.fromOffset(12, 156),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = 1201,
            }, popup)
            addCorner(hueBar, 6)
            create("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                    ColorSequenceKeypoint.new(0.167, Color3.fromRGB(255, 255, 0)),
                    ColorSequenceKeypoint.new(0.333, Color3.fromRGB(0, 255, 0)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
                    ColorSequenceKeypoint.new(0.667, Color3.fromRGB(0, 0, 255)),
                    ColorSequenceKeypoint.new(0.833, Color3.fromRGB(255, 0, 255)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
                }),
            }, hueBar)

            local hueCursor = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, hue, 0),
                Size = UDim2.fromOffset(18, 4),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = 1202,
            }, hueBar)
            addCorner(hueCursor, 2)
            addStroke(hueCursor, Color3.new(0, 0, 0), 1, 0.3)

            local hexLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 178),
                Size = UDim2.new(1, -24, 0, 16),
                Font = FONT_MONO,
                Text = colorToHex(defaultColor),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Muted,
                ZIndex = 1201,
            }, popup)

            bindTheme(function(active)
                popup.BackgroundColor3 = active.SurfaceAlt
                popupStroke.Color = active.Stroke
                swatchStroke.Color = active.Stroke
                hexLabel.TextColor3 = active.Muted
            end)

            local function render(fire)
                local color = Color3.fromHSV(hue, saturation, value)

                saturationBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
                saturationCursor.Position = UDim2.new(saturation, 0, 1 - value, 0)
                hueCursor.Position = UDim2.new(0.5, 0, hue, 0)
                swatch.BackgroundColor3 = color
                hexLabel.Text = colorToHex(color)

                if fire and type(callback) == "function" then
                    pcall(callback, color)
                end
            end

            local isOpen = false
            local activeDrag = nil

            local function close()
                if not isOpen then
                    return
                end
                isOpen = false
                activeDrag = nil
                safeTween(popup, ANIM.Fast, {
                    Size = UDim2.fromOffset(224, 0),
                })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 1 })
                task.delay(0.16, function()
                    if not isOpen and popup.Parent then
                        popup.Visible = false
                    end
                end)
            end
            table.insert(popovers, close)

            local function open()
                closePopovers(close)
                isOpen = true

                local position = swatch.AbsolutePosition
                local size = swatch.AbsoluteSize
                local screen = screenGui.AbsoluteSize
                local wantedHeight = 208

                local x = math.clamp(
                    position.X + size.X - 224,
                    8,
                    math.max(8, screen.X - 232)
                )
                local y = position.Y + size.Y + 6
                if y + wantedHeight > screen.Y - 8 then
                    y = math.max(8, position.Y - wantedHeight - 6)
                end

                popup.Position = UDim2.fromOffset(x, y)
                popup.Size = UDim2.fromOffset(224, 0)
                popup.Visible = true
                safeTween(popup, ANIM.Normal, {
                    Size = UDim2.fromOffset(224, wantedHeight),
                })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 0 })
            end

            swatch.MouseButton1Click:Connect(function()
                if isOpen then
                    close()
                else
                    open()
                end
            end)

            create("TextButton", {
                Position = UDim2.fromOffset(12, 12),
                Size = UDim2.fromOffset(156, 156),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 1203,
            }, popup).MouseButton1Down:Connect(function()
                activeDrag = "saturation"
            end)

            create("TextButton", {
                Position = UDim2.fromOffset(180, 12),
                Size = UDim2.fromOffset(12, 156),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 1203,
            }, popup).MouseButton1Down:Connect(function()
                activeDrag = "hue"
            end)

            table.insert(Window._connections, RunService.RenderStepped:Connect(function()
                if not activeDrag or not isOpen or not popup.Parent then
                    return
                end

                local rawMouse = UserInputService:GetMouseLocation()
                local inset = GuiService:GetGuiInset()
                local mouse = Vector2.new(rawMouse.X - inset.X, rawMouse.Y - inset.Y)

                if activeDrag == "hue" then
                    hue = math.clamp(
                        (mouse.Y - hueBar.AbsolutePosition.Y)
                            / math.max(hueBar.AbsoluteSize.Y, 1),
                        0,
                        1
                    )
                else
                    saturation = math.clamp(
                        (mouse.X - saturationBox.AbsolutePosition.X)
                            / math.max(saturationBox.AbsoluteSize.X, 1),
                        0,
                        1
                    )
                    value = 1 - math.clamp(
                        (mouse.Y - saturationBox.AbsolutePosition.Y)
                            / math.max(saturationBox.AbsoluteSize.Y, 1),
                        0,
                        1
                    )
                end

                render(true)
            end))

            table.insert(Window._connections, UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    activeDrag = nil
                end
            end))

            table.insert(Window._connections, UserInputService.InputBegan:Connect(function(input)
                if not isOpen or (input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch) then
                    return
                end
                task.defer(function()
                    if not isOpen then return end
                    local rawMouse = UserInputService:GetMouseLocation()
                    local inset = GuiService:GetGuiInset()
                    local mouse = Vector2.new(rawMouse.X - inset.X, rawMouse.Y - inset.Y)
                    if not isInside(popup, mouse) and not isInside(swatch, mouse) then
                        close()
                    end
                end)
            end))

            local function setColor(color, silent)
                if typeof(color) ~= "Color3" then
                    return false
                end
                hue, saturation, value = color:ToHSV()
                render(false)
                if not silent and type(callback) == "function" then
                    pcall(callback, color)
                end
                return true
            end

            render(false)
            attachTooltip(row, description)
            addEntry(row, key)

            if type(callback) == "function" then
                task.defer(function()
                    pcall(callback, defaultColor)
                end)
            end

            return {
                Set = function(color)
                    return setColor(color, true)
                end,
                Get = function()
                    return Color3.fromHSV(hue, saturation, value)
                end,
                Row = row,
            }
        end

        return tab
    end

    Window._tabs = tabs
    Window._theme = theme

    function Window:AddTab(name, description)
        return createTab(name, nil, description)
    end

    function Window:MakeTab(cfg)
        cfg = cfg or {}
        return createTab(cfg.Name or "Tab", cfg.Icon, cfg.Description)
    end

    local notificationContainer = create("Frame", {
        Name = "Notifications",
        Position = UDim2.new(1, -296, 0, 12),
        Size = UDim2.new(0, 280, 1, -24),
        BackgroundTransparency = 1,
        ZIndex = 2000,
    }, screenGui)
    create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
    }, notificationContainer)

    function Window:Notify(titleText, message, duration)
        if Window._destroyed then
            return nil
        end
        duration = math.clamp(tonumber(duration) or 3, 1, 10)
        notificationOrder = notificationOrder + 1

        if #notifications >= 4 then
            local oldest = table.remove(notifications, 1)
            if oldest then
                pcall(function()
                    oldest.dismiss()
                end)
            end
        end

        local card = create("TextButton", {
            Size = UDim2.new(1, 0, 0, 58),
            BackgroundColor3 = theme.Surface,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            ClipsDescendants = true,
            LayoutOrder = notificationOrder,
            ZIndex = 2001,
        }, notificationContainer)
        addCorner(card, 8)
        local cardStroke = addStroke(card, theme.Stroke, 1, 1)
        local cardScale = create("UIScale", { Scale = 0.96 }, card)

        local accent = create("Frame", {
            Position = UDim2.fromOffset(10, 14),
            Size = UDim2.fromOffset(3, 30),
            BackgroundColor3 = theme.Accent,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 2002,
        }, card)
        addCorner(accent, 1.5)

        local titleLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(22, 10),
            Size = UDim2.new(1, -34, 0, 16),
            Font = FONT_BOLD,
            Text = tostring(titleText),
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = theme.Text,
            TextTransparency = 1,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 2002,
        }, card)

        local messageLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(22, 28),
            Size = UDim2.new(1, -34, 0, 15),
            Font = FONT_REGULAR,
            Text = tostring(message or ""),
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = theme.Muted,
            TextTransparency = 1,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 2002,
        }, card)

        local progress = create("Frame", {
            Position = UDim2.new(0, 0, 1, -2),
            Size = UDim2.new(1, 0, 0, 2),
            BackgroundColor3 = theme.Accent,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 2002,
        }, card)

        bindTheme(function(active)
            card.BackgroundColor3 = active.Surface
            cardStroke.Color = active.Stroke
            accent.BackgroundColor3 = active.Accent
            titleLabel.TextColor3 = active.Text
            messageLabel.TextColor3 = active.Muted
            progress.BackgroundColor3 = active.Accent
        end)

        local entry
        local closed = false

        local function dismiss()
            if closed then
                return
            end
            closed = true

            for index, item in ipairs(notifications) do
                if item == entry then
                    table.remove(notifications, index)
                    break
                end
            end

            if not card.Parent then
                return
            end

            safeTween(card, ANIM.Fast, { BackgroundTransparency = 1 })
            safeTween(cardScale, ANIM.Fast, { Scale = 0.96 })
            safeTween(cardStroke, ANIM.Fast, { Transparency = 1 })
            safeTween(accent, ANIM.Fast, { BackgroundTransparency = 1 })
            safeTween(titleLabel, ANIM.Fast, { TextTransparency = 1 })
            safeTween(messageLabel, ANIM.Fast, { TextTransparency = 1 })
            safeTween(progress, ANIM.Fast, { BackgroundTransparency = 1 })
            task.delay(0.25, function()
                if card.Parent then
                    card:Destroy()
                end
            end)
        end

        entry = { dismiss = dismiss }
        table.insert(notifications, entry)

        card.MouseButton1Click:Connect(dismiss)

        safeTween(card, ANIM.Normal, { BackgroundTransparency = 0.04 })
        safeTween(cardScale, ANIM.Normal, { Scale = 1 })
        safeTween(cardStroke, ANIM.Normal, { Transparency = 0.15 })
        safeTween(accent, ANIM.Normal, { BackgroundTransparency = 0 })
        safeTween(titleLabel, ANIM.Normal, { TextTransparency = 0 })
        safeTween(messageLabel, ANIM.Normal, { TextTransparency = 0 })
        safeTween(progress, ANIM.Normal, { BackgroundTransparency = 0 })
        safeTween(progress, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
            Size = UDim2.new(0, 0, 0, 2),
        })

        task.delay(duration, dismiss)
        return entry
    end

    function Window:Toggle(force)
        if Window._destroyed then
            return
        end
        local nextState = force
        if nextState == nil then
            nextState = not isOpen
        end
        isOpen = nextState == true

        if isOpen then
            main.Visible = true
            if toggleButton and isMobile then
                toggleButton.Visible = false
            end
            uiScale.Scale = 0.97
            safeTween(uiScale, ANIM.Normal, { Scale = 1 })
        else
            closePopovers()
            if toggleButton then
                toggleButton.Visible = true
            end
            uiScale.Scale = 1
            safeTween(uiScale, ANIM.Fast, { Scale = 0.97 })
            task.delay(0.12, function()
                if not isOpen then
                    main.Visible = false
                end
            end)
        end
    end

    function Window:IsOpen()
        return isOpen
    end

    function Window:SelectTab(target)
        if target == nil then
            return false
        end
        if type(target) == "number" then
            if tabs[target] then
                activateTab(target)
                return true
            end
            return false
        end
        local wanted = tostring(target):lower()
        for id, tab in pairs(tabs) do
            if tostring(id) == wanted or tab.name:lower() == wanted then
                activateTab(id)
                return true
            end
        end
        return false
    end

    function Window:GetActiveTab()
        local tab = tabs[activeTabId]
        return tab and tab.name or nil
    end

    function Window:SetDisplayOrder(order)
        order = tonumber(order)
        if not order then
            return
        end
        displayOrder = math.clamp(math.floor(order), 0, 1000)
        screenGui.DisplayOrder = displayOrder
    end

    function Window:SetTheme(newTheme)
        if type(newTheme) ~= "table" then
            return
        end
        theme = mergeTheme(theme, newTheme)
        Window._theme = theme
        refreshTheme()
    end

    function Window:SetAccent(color)
        if typeof(color) ~= "Color3" then
            return
        end
        Window:SetTheme({ Accent = color })
    end

    function Window:GetTheme()
        local copy = {}
        for key, value in pairs(theme) do
            copy[key] = value
        end
        return copy
    end

    function Window:SetToggleKey(key)
        if typeof(key) == "EnumItem" then
            toggleKey = key
            if not isMobile then
                footerLabel.Text = "Toggle  " .. tostring(key.Name)
            end
        end
    end

    function Window:Destroy()
        if Window._destroyed then
            return
        end
        Window._destroyed = true

        closePopovers()
        for _, connection in ipairs(Window._connections) do
            pcall(function()
                connection:Disconnect()
            end)
        end
        table.clear(Window._connections)

        if introGuiRef and introGuiRef.Parent then
            pcall(function()
                introGuiRef:Destroy()
            end)
        end
        introGuiRef = nil

        if type(closeCallback) == "function" then
            pcall(closeCallback)
        end
        singleton.Gui = nil
        if singleton.Toggle == toggleButton then
            singleton.Toggle = nil
        end
        singleton.Destroy = nil
        if getgenv then
            pcall(function()
                if getgenv().XELIB_SINGLETON == singleton then
                    getgenv().XELIB_SINGLETON = nil
                end
            end)
        end
        if XELIB.ActiveWindow == Window then
            XELIB.ActiveWindow = nil
            XELIB.ActiveGui = nil
        end
        pcall(function()
            screenGui:Destroy()
        end)
        pcall(function()
            if toggleButton and toggleButton.Parent then
                toggleButton:Destroy()
            end
        end)
    end

    Window.Close = Window.Destroy

    closeButton.MouseButton1Click:Connect(function()
        Window:Destroy()
    end)

    local function setMinimized(state)
        isMinimized = state

        if isMinimized then
            minimizedSize = main.Size
            sidebar.Visible = false
            content.Visible = false
            headerDivider.Visible = false
            minimizeSecond.Visible = true
            safeTween(main, ANIM.Normal, {
                Size = UDim2.new(minimizedSize.X.Scale, minimizedSize.X.Offset, 0, HEADER_HEIGHT),
            })
        else
            sidebar.Visible = true
            content.Visible = true
            headerDivider.Visible = true
            minimizeSecond.Visible = false
            safeTween(main, ANIM.Normal, {
                Size = minimizedSize or windowSize,
            })
        end
    end

    minimizeButton.MouseButton1Click:Connect(function()
        setMinimized(not isMinimized)
    end)

    if hideButton then
        hideButton.MouseButton1Click:Connect(function()
            Window:Toggle(false)
        end)
    end

    makeDraggable(main, header, screenGui, Window._connections)

    if isMobile or UserInputService.TouchEnabled or UserInputService.GamepadEnabled or config.Toggle == true then
        local toggleSize = isMobile and 38 or 40
        toggleButton = create("TextButton", {
            Name = "Toggle",
            Size = UDim2.fromOffset(toggleSize, toggleSize),
            AnchorPoint = isMobile and Vector2.new(1, 0.5) or Vector2.new(0, 0),
            Position = isMobile and UDim2.new(1, -14, 0.5, 0) or UDim2.fromOffset(24, 24),
            BackgroundColor3 = theme.Surface,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 700,
        }, screenGui)
        addCorner(toggleButton, isMobile and 999 or 10)
        local toggleStroke = addStroke(toggleButton, theme.Stroke, 1, 0.1)

        local iconImage = config.ToggleIcon
        if type(iconImage) == "string" and iconImage ~= "" then
            local iconSize = isMobile and 16 or 18
            local iconOffset = (toggleSize - iconSize) * 0.5
            create("ImageLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(iconOffset, iconOffset),
                Size = UDim2.fromOffset(iconSize, iconSize),
                Image = iconImage,
                ZIndex = 702,
            }, toggleButton)
        elseif isMobile then
            for index = 1, 3 do
                create("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, (index - 2) * 7),
                    Size = UDim2.fromOffset(16, 2),
                    BackgroundColor3 = theme.Text,
                    BorderSizePixel = 0,
                    ZIndex = 702,
                }, toggleButton)
            end
        else
            for index = 1, 3 do
                create("Frame", {
                    Position = UDim2.fromOffset(13, 12 + (index - 1) * 7),
                    Size = UDim2.fromOffset(14, 1),
                    BackgroundColor3 = theme.Text,
                    BorderSizePixel = 0,
                    ZIndex = 702,
                }, toggleButton)
            end
        end

        if isMobile then
            toggleButton.Visible = not isOpen
        end

        bindTheme(function(active)
            toggleButton.BackgroundColor3 = active.Surface
            toggleStroke.Color = active.Stroke
        end)

        toggleButton.MouseEnter:Connect(function()
            safeTween(toggleButton, ANIM.Fast, { BackgroundColor3 = theme.SurfaceAlt })
        end)
        toggleButton.MouseLeave:Connect(function()
            safeTween(toggleButton, ANIM.Fast, { BackgroundColor3 = theme.Surface })
        end)
        toggleButton.MouseButton1Click:Connect(function()
            Window:Toggle()
        end)

        singleton.Toggle = toggleButton
    end

    table.insert(Window._connections, UserInputService.InputBegan:Connect(function(input, processed)
        if processed then
            return
        end
        if Window._destroyed or keyCaptureCount > 0 then
            return
        end
        if input.KeyCode == toggleKey then
            Window:Toggle()
        end
    end))

    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        applyFilter(tabs[activeTabId], searchBox.Text)
    end)

    uiScale.Scale = 0.97
    safeTween(uiScale, ANIM.Normal, { Scale = 1 })

    Window._destroyHook = function()
        Window:Destroy()
    end
    singleton.Destroy = Window._destroyHook

    return Window
end

local function Create(config)
    return XELIB:MakeWindow(config)
end

XELIB.Create = Create

return XELIB
