local INCLUDE_TEST_API = false
--!nonstrict
-- Gradual type aliases for editor checking. They do not change runtime behavior.
-- Use --!strict in your own scripts when calling this library.

export type Theme = {
    Window: Color3,
    Sidebar: Color3,
    Surface: Color3,
    SurfaceAlt: Color3,
    Stroke: Color3,
    Accent: Color3,
    Text: Color3,
    Muted: Color3,
    Danger: Color3,
    Success: Color3,
    Warn: Color3,
}

-- Control handles accept both colon calls (handle:Set(value)) and dot calls
-- (handle.Set(value)). Set(value, silent) skips the callback when silent = true.
export type ControlHandle = {
    Set: (self: ControlHandle, value: any, silent: boolean?) -> any,
    Get: (self: ControlHandle) -> any,
    Row: Instance,
    SetVisible: (self: ControlHandle, visible: boolean) -> ControlHandle,
    Show: (self: ControlHandle) -> ControlHandle,
    Hide: (self: ControlHandle) -> ControlHandle,
    Flag: string?,
}

export type ToggleHandle = ControlHandle & {
    Set: (self: ToggleHandle, value: boolean, silent: boolean?) -> (),
    Get: (self: ToggleHandle) -> boolean,
}

export type SliderHandle = ControlHandle & {
    Set: (self: SliderHandle, value: number, silent: boolean?) -> (),
    Get: (self: SliderHandle) -> number,
}

export type InputHandle = ControlHandle & {
    Set: (self: InputHandle, value: string, silent: boolean?) -> (),
    Get: (self: InputHandle) -> string,
}

-- AddDropdown.Get returns a string in single mode and a map
-- ({ [string]: boolean }) in multi mode. GetSelected always returns a list.
export type DropdownHandle = ControlHandle & {
    Set: (self: DropdownHandle, value: (string | { string } | { [string]: boolean }), silent: boolean?) -> boolean,
    Get: (self: DropdownHandle) -> (string | { [string]: boolean }),
    IsSelected: (self: DropdownHandle, value: string) -> boolean,
    GetSelected: (self: DropdownHandle) -> { string },
    SetOptions: (self: DropdownHandle, list: { string }, silent: boolean?) -> (),
    SetValues: (self: DropdownHandle, values: ({ string } | { [string]: boolean }), silent: boolean?) -> boolean,
    Clear: (self: DropdownHandle, silent: boolean?) -> boolean,
    SelectAll: (self: DropdownHandle, silent: boolean?) -> boolean,
    RefreshPlayers: (self: DropdownHandle, silent: boolean?) -> (),
    Open: (self: DropdownHandle) -> (),
    Close: (self: DropdownHandle) -> (),
    Multi: boolean,
}

-- Keybind keys may be keyboard keys (Enum.KeyCode) or mouse buttons
-- (Enum.UserInputType.MouseButton1 / 2 / 3). Use Enum.KeyCode.Unknown for None.
export type KeybindHandle = ControlHandle & {
    Set: (self: KeybindHandle, value: (EnumItem | string | nil), silent: boolean?) -> boolean,
    Get: (self: KeybindHandle) -> EnumItem,
    SetMode: (self: KeybindHandle, mode: string) -> string,
    GetMode: (self: KeybindHandle) -> string,
    GetActive: (self: KeybindHandle) -> boolean,
    IsActive: (self: KeybindHandle) -> boolean,
}

-- Color picker handles carry a Color3 and a transparency from 0 to 1.
-- The callback receives (color, transparency).
export type ColorPickerHandle = ControlHandle & {
    Set: (self: ColorPickerHandle, value: (Color3 | string), silent: boolean?) -> boolean,
    Get: (self: ColorPickerHandle) -> Color3,
    GetTransparency: (self: ColorPickerHandle) -> number,
    SetTransparency: (self: ColorPickerHandle, value: number, silent: boolean?) -> boolean,
}

-- Handles from AddSection, AddDivider, AddLabel, AddParagraph and AddButton.
-- Use handle.Instance for the real GuiObject. Property and method access on
-- the handle forwards to that instance (for example handle.Text = "...").
export type ElementHandle = {
    Instance: Instance,
    SetVisible: (self: ElementHandle, visible: boolean) -> any,
    Show: (self: ElementHandle) -> any,
    Hide: (self: ElementHandle) -> any,
}

export type ToggleStateLabels = string | { On: string?, Off: string? }
export type ValueFormat = (number) -> string

export type Tab = {
    page: ScrollingFrame,
    button: TextButton,
    name: string,
    description: string,
    entries: { any },
    emptyLabel: TextLabel?,
    setActive: (boolean) -> (),
    AddSection: (self: any, text: string) -> ElementHandle,
    AddDivider: (self: any) -> ElementHandle,
    AddLabel: (self: any, text: string, richText: boolean?, copyable: boolean?) -> ElementHandle,
    AddParagraph: (self: any, text: string, content: string?, richText: boolean?) -> ElementHandle,
    AddButton: (self: any, text: string, callback: (() -> ())?, description: string?, style: string?) -> ElementHandle,
    AddToggle: (self: any, text: string, default: boolean?, callback: ((boolean) -> ())?, description: string?, stateLabels: ToggleStateLabels?, flag: string?) -> ToggleHandle,
    AddSlider: (self: any, text: string, min: number?, max: number?, default: number?, callback: ((number) -> ())?, description: string?, step: number?, format: ValueFormat?, flag: string?) -> SliderHandle,
    AddDropdown: (self: any, text: string, options: { string }, callback: ((any) -> ())?, description: string?, multiSelect: (boolean | { Multi: boolean })?, flag: string?) -> DropdownHandle,
    AddInput: (self: any, text: string, default: string?, callback: ((string, boolean?) -> ())?, description: string?, flag: string?) -> InputHandle,
    AddKeybind: (self: any, text: string, defaultKey: (EnumItem | string)?, callback: ((EnumItem, boolean?) -> ())?, description: string?, mode: string?, flag: string?) -> KeybindHandle,
    AddColorPicker: (self: any, text: string, defaultColor: Color3?, callback: ((Color3, number) -> ())?, description: string?, flag: string?) -> ColorPickerHandle,
    AddDependencyBox: (self: any) -> any,
    AddColumns: (self: any) -> (any, any),
}

export type DependencyBox = {
    Add: (self: any, ...any) -> any,
    DependsOn: (self: any, handle: any, expected: any?) -> any,
    Refresh: (self: any) -> any,
}

export type WindowConfig = {
    Name: string?,
    SubTitle: string?,
    Icon: string?,
    Size: UDim2?,
    Theme: { [string]: Color3 }?,
    ToggleKey: EnumItem?,
    Keybind: EnumItem?,
    Toggle: boolean?,
    ToggleIcon: string?,
    Mobile: boolean?,
    Resizable: boolean?,
    FireOnInit: boolean?,
    Intro: boolean?,
    LoadIntro: boolean?,
    IntroText: string?,
    IntroIcon: string?,
    IntroSpeed: number?,
    CloseCallback: (() -> ())?,
    Environment: { [string]: any }?,
    Config: string?,
    Autoload: (boolean | string)?,
    Scale: number?,
    Watermark: (boolean | string)?,
    KeybindList: boolean?,
}

local XELIB = {}
XELIB.__index = XELIB

-- One table of ZIndex layers. Popovers sit above HUDs and notifications,
-- and tooltips sit above everything. Children add small offsets to a layer.
local LAYERS = {
    Window = 1,
    HUD = 2000,
    Notification = 4000,
    Popover = 6000,
    Shader = 8000,
    Tooltip = 9000,
}
XELIB.Layers = LAYERS

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = nil

-- Always read PlayerGui fresh. A respawn replaces the PlayerGui object,
-- so a cached reference can point to a destroyed instance.
local function getPlayerGui()
    if not LocalPlayer or not LocalPlayer.Parent then
        LocalPlayer = Players.LocalPlayer
    end
    if not LocalPlayer then
        return nil
    end
    local existing = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if existing then
        PlayerGui = existing
        return existing
    end
    -- PlayerGui may not exist yet right after a respawn. Wait a short time.
    local ok, waited = pcall(function()
        return LocalPlayer:WaitForChild("PlayerGui", 1)
    end)
    if ok and waited then
        PlayerGui = waited
        return waited
    end
    PlayerGui = nil
    return nil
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

local DEFAULT_THEME: Theme = {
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
    Warn = Color3.fromRGB(240, 190, 80),
}

-- Built-in theme presets. Apply them with Window:SetTheme("Midnight").
local THEME_PRESETS = {
    Dark = {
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
        Warn = Color3.fromRGB(240, 190, 80),
    },
    Midnight = {
        Window = Color3.fromRGB(10, 13, 22),
        Sidebar = Color3.fromRGB(8, 10, 18),
        Surface = Color3.fromRGB(15, 20, 33),
        SurfaceAlt = Color3.fromRGB(23, 30, 48),
        Stroke = Color3.fromRGB(36, 46, 70),
        Accent = Color3.fromRGB(78, 132, 255),
        Text = Color3.fromRGB(230, 236, 248),
        Muted = Color3.fromRGB(128, 140, 166),
        Danger = Color3.fromRGB(240, 98, 98),
        Success = Color3.fromRGB(80, 200, 150),
        Warn = Color3.fromRGB(245, 200, 100),
    },
    Catppuccin = {
        Window = Color3.fromRGB(30, 30, 46),
        Sidebar = Color3.fromRGB(24, 24, 37),
        Surface = Color3.fromRGB(49, 50, 68),
        SurfaceAlt = Color3.fromRGB(69, 71, 90),
        Stroke = Color3.fromRGB(88, 91, 112),
        Accent = Color3.fromRGB(203, 166, 247),
        Text = Color3.fromRGB(205, 214, 244),
        Muted = Color3.fromRGB(166, 173, 200),
        Danger = Color3.fromRGB(243, 139, 168),
        Success = Color3.fromRGB(166, 227, 161),
        Warn = Color3.fromRGB(249, 226, 175),
    },
    RosePine = {
        Window = Color3.fromRGB(25, 23, 36),
        Sidebar = Color3.fromRGB(31, 29, 46),
        Surface = Color3.fromRGB(38, 35, 58),
        SurfaceAlt = Color3.fromRGB(64, 61, 82),
        Stroke = Color3.fromRGB(110, 106, 134),
        Accent = Color3.fromRGB(196, 167, 231),
        Text = Color3.fromRGB(224, 222, 244),
        Muted = Color3.fromRGB(144, 140, 170),
        Danger = Color3.fromRGB(235, 111, 146),
        Success = Color3.fromRGB(49, 116, 143),
        Warn = Color3.fromRGB(246, 193, 119),
    },
    Nord = {
        Window = Color3.fromRGB(46, 52, 64),
        Sidebar = Color3.fromRGB(36, 41, 51),
        Surface = Color3.fromRGB(59, 66, 82),
        SurfaceAlt = Color3.fromRGB(67, 76, 94),
        Stroke = Color3.fromRGB(76, 86, 106),
        Accent = Color3.fromRGB(136, 192, 208),
        Text = Color3.fromRGB(236, 239, 244),
        Muted = Color3.fromRGB(180, 190, 208),
        Danger = Color3.fromRGB(191, 97, 106),
        Success = Color3.fromRGB(163, 190, 140),
        Warn = Color3.fromRGB(235, 203, 139),
    },
    Amoled = {
        Window = Color3.fromRGB(0, 0, 0),
        Sidebar = Color3.fromRGB(0, 0, 0),
        Surface = Color3.fromRGB(10, 10, 12),
        SurfaceAlt = Color3.fromRGB(22, 22, 26),
        Stroke = Color3.fromRGB(45, 45, 52),
        Accent = Color3.fromRGB(124, 96, 255),
        Text = Color3.fromRGB(240, 240, 245),
        Muted = Color3.fromRGB(140, 140, 150),
        Danger = Color3.fromRGB(237, 96, 96),
        Success = Color3.fromRGB(84, 201, 145),
        Warn = Color3.fromRGB(240, 190, 80),
    },
}

XELIB.Themes = THEME_PRESETS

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

-- Returns the number when it is a finite number, otherwise nil.
-- Guards sliders and other numeric controls against NaN and inf.
local function finiteNumber(value)
    value = tonumber(value)
    if value == nil or value ~= value or value == math.huge or value == -math.huge then
        return nil
    end
    return value
end

local function roundTo(value, step)
    value = finiteNumber(value)
    if value == nil then
        return nil
    end
    -- Reject negative, non-finite and tiny (subnormal) steps.
    if type(step) ~= "number" or step ~= step or step == math.huge
        or step < 1e-9 then
        return value
    end
    local result = math.floor(value / step + 0.5) * step
    if result ~= result or result == math.huge or result == -math.huge then
        return value
    end
    -- Clean floating point drift such as 0.30000000000000004.
    return tonumber(string.format("%.12g", result))
end

local function formatNumber(value, format)
    if type(value) ~= "number" or value ~= value
        or value == math.huge or value == -math.huge then
        return "0"
    end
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
    text = text:gsub("0+$", ""):gsub("%.$", "")
    return text
end

-- Moves a color toward white (positive) or black (negative). This keeps
-- hue and saturation, unlike adding the amount to raw RGB channels.
local function shiftColor(color, amount)
    local alpha = math.clamp(math.abs(amount) / 255, 0, 1)
    if amount >= 0 then
        return color:Lerp(Color3.new(1, 1, 1), alpha)
    end
    return color:Lerp(Color3.new(0, 0, 0), alpha)
end


-- module: core/environment.lua
-- Executor globals this library looks up: getgenv, gethui, protectgui,
-- protect_gui and syn (with syn.protect_gui). getfenv is not touched.
-- Lookup order: the direct global, then the getgenv() table, then _G.
local DIRECT_GLOBAL_GETTERS = {
    getgenv = function()
        return getgenv
    end,
    gethui = function()
        return gethui
    end,
    syn = function()
        return syn
    end,
    protectgui = function()
        return protectgui
    end,
    protect_gui = function()
        return protect_gui
    end,
    readfile = function()
        return readfile
    end,
    writefile = function()
        return writefile
    end,
    isfile = function()
        return isfile
    end,
    makefolder = function()
        return makefolder
    end,
    delfile = function()
        return delfile
    end,
    listfiles = function()
        return listfiles
    end,
    setclipboard = function()
        return setclipboard
    end,
    getclipboard = function()
        return getclipboard
    end,
}

local function readExecutorGlobal(name)
    local getter = DIRECT_GLOBAL_GETTERS[name]
    if getter then
        local ok, value = pcall(getter)
        if ok and value ~= nil then
            return value
        end
    end

    local okGenv, genvFn = pcall(DIRECT_GLOBAL_GETTERS.getgenv)
    if okGenv and type(genvFn) == "function" then
        local okEnv, env = pcall(genvFn)
        if okEnv and type(env) == "table" and env[name] ~= nil then
            return env[name]
        end
    end

    local okGlobal, value = pcall(function()
        return _G[name]
    end)
    if okGlobal and value ~= nil then
        return value
    end
    return nil
end

-- Executor-specific globals live here. Override any function through
-- config.Environment to run in Studio without executor APIs.
local Environment = {}

function Environment.GetGenv()
    local fn = readExecutorGlobal("getgenv")
    if type(fn) == "function" then
        local ok, env = pcall(fn)
        if ok and type(env) == "table" then
            return env
        end
    end
    return nil
end

function Environment.GetHui()
    local fn = readExecutorGlobal("gethui")
    if type(fn) == "function" then
        local ok, hui = pcall(fn)
        if ok and typeof(hui) == "Instance" then
            return hui
        end
    end
    return nil
end

local function callExecutor(name, ...)
    local fn = readExecutorGlobal(name)
    if type(fn) ~= "function" then
        return false, nil
    end
    local args = table.pack(...)
    local ok, result = pcall(function()
        return fn(table.unpack(args, 1, args.n))
    end)
    if ok then
        return true, result
    end
    return false, nil
end

-- File APIs. In Studio these return nil / false, so saving is a no-op.
function Environment.ReadFile(path)
    local ok, result = callExecutor("readfile", path)
    if ok and type(result) == "string" then
        return result
    end
    return nil
end

function Environment.WriteFile(path, content)
    local ok, result = callExecutor("writefile", path, tostring(content))
    return ok and result ~= false
end

function Environment.IsFile(path)
    local ok, result = callExecutor("isfile", path)
    return ok and result == true
end

function Environment.MakeFolder(path)
    local ok, result = callExecutor("makefolder", path)
    return ok and result ~= false
end

function Environment.DeleteFile(path)
    local ok, result = callExecutor("delfile", path)
    return ok and result ~= false
end

function Environment.ListFiles(path)
    local ok, result = callExecutor("listfiles", path)
    if ok and type(result) == "table" then
        return result
    end
    return nil
end

function Environment.SetClipboard(text)
    local ok = callExecutor("setclipboard", tostring(text))
    return ok
end

function Environment.ReadClipboard()
    local ok, result = callExecutor("getclipboard")
    if ok and type(result) == "string" then
        return result
    end
    return nil
end

function Environment.ProtectGui(gui)
    if not gui then
        return false
    end
    local synLib = readExecutorGlobal("syn")
    if type(synLib) == "table" and type(synLib.protect_gui) == "function" then
        local ok = pcall(synLib.protect_gui, gui)
        return ok
    end
    local protectFn = readExecutorGlobal("protectgui")
    if type(protectFn) == "function" then
        local ok = pcall(protectFn, gui)
        return ok
    end
    protectFn = readExecutorGlobal("protect_gui")
    if type(protectFn) == "function" then
        local ok = pcall(protectFn, gui)
        return ok
    end
    return false
end

-- Merges config.Environment over a copy of the defaults. Only known keys
-- with the correct type are accepted, so a partial table cannot break calls.
local function resolveEnvironment(overrides)
    if type(overrides) ~= "table" then
        return Environment
    end
    local env = {}
    for key, value in pairs(Environment) do
        env[key] = value
    end
    for key, fallback in pairs(Environment) do
        local override = overrides[key]
        if override ~= nil then
            if type(override) == type(fallback) then
                env[key] = override
            else
                warn(
                    "[XELIB] Environment." .. tostring(key) .. " ignored: expected "
                        .. type(fallback) .. ", got " .. type(override)
                )
            end
        end
    end
    return env
end

XELIB.Environment = Environment

-- Parents a gui into the first container that accepts it:
-- the executor container (gethui) first, then PlayerGui.
-- CoreGui is only a candidate in Studio or when an executor is present,
-- because client scripts cannot parent into CoreGui on modern Roblox.
-- Warns and returns false when no container accepts the gui.
local function attachGui(gui, env)
    env = env or Environment
    local hui = type(env.GetHui) == "function" and env.GetHui() or nil
    local playerGui = getPlayerGui()

    local candidates = {}
    if hui then
        table.insert(candidates, hui)
    end
    if playerGui then
        table.insert(candidates, playerGui)
    end
    -- Fall back to CoreGui only when no other container accepted the gui.
    -- This keeps Studio and sandboxed environments working without forcing
    -- CoreGui parenting in normal clients where it is blocked.
    if #candidates == 0 then
        local okCore, core = pcall(function()
            return CoreGui
        end)
        if okCore and core then
            table.insert(candidates, core)
        end
    end

    for _, parent in ipairs(candidates) do
        local ok = pcall(function()
            gui.Parent = parent
        end)
        if ok and gui.Parent then
            return true
        end
    end

    warn(
        "[XELIB] attachGui failed: no container accepted the ScreenGui"
            .. " (PlayerGui=" .. tostring(playerGui ~= nil)
            .. ", executor=" .. tostring(hasExecutor)
            .. ", studio=" .. tostring(isStudio) .. ")"
    )
    return false
end

local function protectGui(gui, env)
    env = env or Environment
    if type(env.ProtectGui) ~= "function" then
        return false
    end
    return env.ProtectGui(gui) == true
end

-- Properties are set in a fixed order. CanvasSize comes before
-- AutomaticCanvasSize. Size and Position are set last, before Parent.
local PROPERTY_ORDER = {
    CanvasSize = 1,
    Size = 3,
    Position = 3,
}

local function create(className, properties, parent)
    local object = Instance.new(className)
    if properties then
        local keys = {}
        for property in pairs(properties) do
            table.insert(keys, property)
        end
        table.sort(keys, function(a, b)
            local pa = PROPERTY_ORDER[a] or 2
            local pb = PROPERTY_ORDER[b] or 2
            if pa ~= pb then
                return pa < pb
            end
            return tostring(a) < tostring(b)
        end)
        for _, property in ipairs(keys) do
            object[property] = properties[property]
        end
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

-- Active tweens are recorded on the active window. Destroy() cancels
-- them before the gui is removed.
local function trackTween(tween)
    local window = XELIB.ActiveWindow
    if window and window._destroyed then
        XELIB.ActiveWindow = nil
        window = nil
    end
    local list = window and window._tweens
    if not list then
        return
    end
    table.insert(list, tween)

    -- Drop finished tweens now and then so the list stays small.
    if #list > 256 then
        local kept = {}
        for _, item in ipairs(list) do
            local finished = false
            pcall(function()
                local state = item.PlaybackState
                finished = state == Enum.PlaybackState.Completed
                    or state == Enum.PlaybackState.Cancelled
            end)
            if not finished then
                table.insert(kept, item)
            end
        end
        table.clear(list)
        for _, item in ipairs(kept) do
            table.insert(list, item)
        end
    end
end

local function safeTween(object, info, properties)
    if not object or not object.Parent then
        return nil
    end
    local ok, tween = pcall(function()
        return TweenService:Create(object, info, properties)
    end)
    if ok and tween then
        trackTween(tween)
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

local function hexToColor(text)
    if type(text) ~= "string" then
        return nil
    end
    local hex = text:match("^#?(%x%x%x%x%x%x)$")
    if not hex then
        return nil
    end
    local r = tonumber(string.sub(hex, 1, 2), 16)
    local g = tonumber(string.sub(hex, 3, 4), 16)
    local b = tonumber(string.sub(hex, 5, 6), 16)
    if not r or not g or not b then
        return nil
    end
    return Color3.fromRGB(r, g, b)
end

-- Parses #RRGGBB or #RRGGBBAA. Returns the color and a transparency from
-- 0 (opaque) to 1 (clear), or nil for bad input.
local function parseHexColor(text)
    if type(text) ~= "string" then
        return nil, nil
    end
    local trimmed = text:match("^%s*(.-)%s*$"):gsub("^#", "")
    if #trimmed == 8 then
        local color = hexToColor(trimmed:sub(1, 6))
        if not color then
            return nil, nil
        end
        local alpha = tonumber(trimmed:sub(7, 8), 16)
        if not alpha then
            return nil, nil
        end
        return color, 1 - alpha / 255
    end
    local color = hexToColor(trimmed)
    if not color then
        return nil, nil
    end
    return color, 0
end


-- module: core/json.lua
-- Small JSON encoder and decoder for config files.
local function jsonEscape(text)
    text = tostring(text)
    text = text:gsub("\\", "\\\\"):gsub('"', '\\"')
    text = text:gsub("\n", "\\n"):gsub("\r", "\\r")
    text = text:gsub("\t", "\\t")
    text = text:gsub("[%z\1-\31]", function(c)
        return string.format("\\u%04x", string.byte(c))
    end)
    return '"' .. text .. '"'
end

local function isJSONArray(tbl)
    local count = 0
    for key in pairs(tbl) do
        if type(key) ~= "number" or key < 1 or key % 1 ~= 0 then
            return false
        end
        count = count + 1
    end
    return count > 0 and count == #tbl
end

-- `seen` holds the tables on the current encode path, so a table that
-- points to itself becomes null instead of looping forever.
local function encodeJSON(value, depth, seen)
    depth = depth or 0
    if depth > 32 then
        return "null"
    end
    local kind = type(value)
    if kind == "boolean" then
        return value and "true" or "false"
    elseif kind == "number" then
        if value ~= value or value == math.huge or value == -math.huge then
            return "null"
        end
        return tostring(value)
    elseif kind == "string" then
        return jsonEscape(value)
    elseif kind == "table" then
        if type(seen) ~= "table" then
            seen = {}
        end
        if seen[value] then
            return "null"
        end
        seen[value] = true
        local parts = {}
        if isJSONArray(value) then
            for _, item in ipairs(value) do
                table.insert(parts, encodeJSON(item, depth + 1, seen))
            end
            seen[value] = nil
            return "[" .. table.concat(parts, ",") .. "]"
        end
        for key, item in pairs(value) do
            if type(key) == "string" or type(key) == "number" then
                table.insert(
                    parts,
                    jsonEscape(tostring(key)) .. ":" .. encodeJSON(item, depth + 1, seen)
                )
            end
        end
        seen[value] = nil
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return "null"
end

local function decodeJSON(text)
    if type(text) ~= "string" then
        return nil
    end
    local length = #text
    local pos = 1
    local function skip()
        while pos <= length do
            local c = string.sub(text, pos, pos)
            if c == " " or c == "\n" or c == "\r" or c == "\t" then
                pos = pos + 1
            else
                break
            end
        end
    end
    local parseValue
    local function parseString()
        pos = pos + 1
        local out = {}
        while pos <= length do
            local c = string.sub(text, pos, pos)
            if c == '"' then
                pos = pos + 1
                return table.concat(out)
            end
            if c == "\\" then
                pos = pos + 1
                local esc = string.sub(text, pos, pos)
                if esc == "n" then
                    table.insert(out, "\n")
                elseif esc == "t" then
                    table.insert(out, "\t")
                elseif esc == "r" then
                    table.insert(out, "\r")
                elseif esc == "b" then
                    table.insert(out, "\b")
                elseif esc == "f" then
                    table.insert(out, "\f")
                elseif esc == "u" then
                    local hex = string.sub(text, pos + 1, pos + 4)
                    local code = #hex == 4 and tonumber(hex, 16) or nil
                    if not code then
                        return nil
                    end
                    pos = pos + 4
                    if code >= 0xD800 and code <= 0xDBFF then
                        -- A high surrogate must be followed by a low surrogate.
                        if string.sub(text, pos + 1, pos + 2) ~= "\\u" then
                            return nil
                        end
                        local lowHex = string.sub(text, pos + 3, pos + 6)
                        local low = #lowHex == 4 and tonumber(lowHex, 16) or nil
                        if not low or low < 0xDC00 or low > 0xDFFF then
                            return nil
                        end
                        code = 0x10000 + (code - 0xD800) * 0x400 + (low - 0xDC00)
                        pos = pos + 6
                    elseif code >= 0xDC00 and code <= 0xDFFF then
                        return nil
                    end
                    table.insert(out, utf8.char(code))
                else
                    table.insert(out, esc)
                end
                pos = pos + 1
            else
                table.insert(out, c)
                pos = pos + 1
            end
        end
        return nil
    end
    local function parseNumber()
        local startPos = pos
        while pos <= length do
            local c = string.sub(text, pos, pos)
            if c:match("[%d%.%-%+eE]") then
                pos = pos + 1
            else
                break
            end
        end
        if pos == startPos then
            return nil
        end
        return tonumber(string.sub(text, startPos, pos - 1))
    end
    parseValue = function(depth)
        if depth > 32 then
            return nil
        end
        skip()
        local c = string.sub(text, pos, pos)
        if c == "" then
            return nil
        end
        if c == '"' then
            return parseString()
        elseif c == "{" then
            pos = pos + 1
            local obj = {}
            skip()
            if string.sub(text, pos, pos) == "}" then
                pos = pos + 1
                return obj
            end
            while pos <= length do
                skip()
                if string.sub(text, pos, pos) ~= '"' then
                    return nil
                end
                local key = parseString()
                if key == nil then
                    return nil
                end
                skip()
                if string.sub(text, pos, pos) ~= ":" then
                    return nil
                end
                pos = pos + 1
                obj[key] = parseValue(depth + 1)
                skip()
                local sep = string.sub(text, pos, pos)
                if sep == "," then
                    pos = pos + 1
                elseif sep == "}" then
                    pos = pos + 1
                    return obj
                else
                    return nil
                end
            end
            return nil
        elseif c == "[" then
            pos = pos + 1
            local arr = {}
            skip()
            if string.sub(text, pos, pos) == "]" then
                pos = pos + 1
                return arr
            end
            while pos <= length do
                local item = parseValue(depth + 1)
                skip()
                local sep = string.sub(text, pos, pos)
                if sep == "," then
                    table.insert(arr, item)
                    pos = pos + 1
                elseif sep == "]" then
                    table.insert(arr, item)
                    pos = pos + 1
                    return arr
                else
                    return nil
                end
            end
            return nil
        elseif string.sub(text, pos, pos + 3) == "true" then
            pos = pos + 4
            return true
        elseif string.sub(text, pos, pos + 4) == "false" then
            pos = pos + 5
            return false
        elseif string.sub(text, pos, pos + 3) == "null" then
            pos = pos + 4
            return nil
        end
        return parseNumber()
    end
    local ok, value, valid = pcall(function()
        local parsed = parseValue(0)
        skip()
        -- Trailing text after the value means the file is not valid JSON.
        if pos <= length then
            return nil, false
        end
        return parsed, true
    end)
    if not ok or not valid then
        return nil
    end
    return value
end


-- module: core/helpers.lua
local function pointInRect(position, size, point)
    return point.X >= position.X and point.X <= position.X + size.X
        and point.Y >= position.Y and point.Y <= position.Y + size.Y
end

-- Hit test for GuiObjects. The object and its GuiObject ancestors must be
-- visible, and the point must be inside every clipping ancestor
-- (ClipsDescendants = true), such as a scrolled page. Rotation is not
-- accounted for.
local function isInside(object, point)
    if not object or not object.Parent then
        return false
    end

    local current = object
    while current do
        if current:IsA("GuiObject") and current.Visible == false then
            return false
        end
        current = current.Parent
    end

    if not pointInRect(object.AbsolutePosition, object.AbsoluteSize, point) then
        return false
    end

    local ancestor = object.Parent
    while ancestor do
        if ancestor:IsA("GuiObject") and ancestor.ClipsDescendants then
            if not pointInRect(ancestor.AbsolutePosition, ancestor.AbsoluteSize, point) then
                return false
            end
        end
        ancestor = ancestor.Parent
    end
    return true
end

-- Bounded cache for text measurements. The same text, font, size and
-- width returns the cached result without a new params instance.
-- Each window owns one cache, so two windows or a reload never share it.
-- When the cache is full, only the oldest entry is evicted (FIFO), so
-- active UI strings stay cached.
local TEXT_BOUNDS_CACHE_LIMIT = 256

local function createTextCache()
    return { values = {}, order = {}, nextIndex = 1 }
end

local function measureTextWith(cache, text, font, textSize, width)
    local plain = tostring(text)
    local key = plain .. "\0" .. tostring(font) .. "\0"
        .. tostring(textSize) .. "\0" .. tostring(width)
    local values = cache.values
    local cached = values[key]
    if cached then
        return cached
    end

    local result = nil
    local ok, bounds = pcall(function()
        local params = Instance.new("GetTextBoundsParams")
        params.Text = plain
        params.Font = font
        params.Size = textSize
        params.Width = width
        return TextService:GetTextBoundsAsync(params)
    end)
    if ok and typeof(bounds) == "Vector2" then
        result = bounds
    else
        result = TextService:GetTextSize(
            plain,
            textSize,
            font,
            Vector2.new(width, 1000)
        )
    end

    if values[key] == nil then
        if #cache.order >= TEXT_BOUNDS_CACHE_LIMIT then
            -- Ring buffer: overwrite the oldest key and drop its value.
            local oldest = cache.order[cache.nextIndex]
            values[oldest] = nil
            cache.order[cache.nextIndex] = key
            cache.nextIndex = (cache.nextIndex % TEXT_BOUNDS_CACHE_LIMIT) + 1
        else
            table.insert(cache.order, key)
        end
    end
    values[key] = result
    return result
end

-- Fallback cache for callers outside a window.
local defaultTextCache = createTextCache()

local function measureText(text, font, textSize, width)
    return measureTextWith(defaultTextCache, text, font, textSize, width)
end

-- Warns once per window for each unknown or invalid theme key.
local function mergeTheme(base, override, warnedThemeKeys)
    if type(warnedThemeKeys) ~= "table" then
        warnedThemeKeys = {}
    end
    local merged = {}
    for key, value in pairs(base) do
        merged[key] = value
    end
    if type(override) == "table" then
        for key, value in pairs(override) do
            if merged[key] ~= nil and typeof(value) == typeof(merged[key]) then
                merged[key] = value
            elseif not warnedThemeKeys[key] then
                warnedThemeKeys[key] = true
                if merged[key] == nil then
                    warn("[XELIB] unknown theme key: " .. tostring(key))
                else
                    warn(
                        "[XELIB] invalid theme value for '" .. tostring(key)
                            .. "': expected " .. typeof(merged[key])
                            .. ", got " .. typeof(value)
                    )
                end
            end
        end
    elseif override ~= nil then
        warn("[XELIB] theme was ignored: expected a table, got " .. type(override))
    end
    return merged
end

-- Runs a user callback in its own thread. One bad callback cannot freeze
-- the UI thread.
local function fireCallback(callback, ...)
    if type(callback) ~= "function" then
        return
    end
    local args = table.pack(...)
    task.spawn(function()
        local ok, err = pcall(callback, table.unpack(args, 1, args.n))
        if not ok then
            warn("[XELIB] callback error: " .. tostring(err))
        end
    end)
end

local function normalizeKeybindMode(mode)
    if type(mode) == "string" then
        local wanted = mode:lower()
        if wanted == "hold" then
            return "Hold"
        elseif wanted == "always" then
            return "Always"
        end
    end
    return "Toggle"
end

-- Keybind keys can be keyboard keys (Enum.KeyCode) or mouse buttons
-- (Enum.UserInputType.MouseButton1 / 2 / 3).
-- nil, "" or "None" means unbound (Enum.KeyCode.Unknown).
local function resolveKeybindKey(value)
    if value == nil then
        return Enum.KeyCode.Unknown
    end
    if typeof(value) == "EnumItem" then
        if value.EnumType == Enum.KeyCode
            or value.EnumType == Enum.UserInputType then
            return value
        end
        return Enum.KeyCode.Unknown
    end
    if type(value) == "string" then
        if value == "" or value:lower() == "none" then
            return Enum.KeyCode.Unknown
        end
        local ok, key = pcall(function()
            return Enum.KeyCode[value]
        end)
        if ok and typeof(key) == "EnumItem" then
            return key
        end
        local okMouse, mouse = pcall(function()
            return Enum.UserInputType[value]
        end)
        if okMouse and typeof(mouse) == "EnumItem" then
            return mouse
        end
    end
    return Enum.KeyCode.Unknown
end

local function keybindKeyName(key)
    if typeof(key) ~= "EnumItem" or key == Enum.KeyCode.Unknown then
        return "None"
    end
    return key.Name
end

local function inputMatchesKey(input, key)
    if typeof(key) ~= "EnumItem" or key == Enum.KeyCode.Unknown then
        return false
    end
    if key.EnumType == Enum.KeyCode then
        return input.UserInputType == Enum.UserInputType.Keyboard
            and input.KeyCode == key
    end
    return input.UserInputType == key
end

local function makeDraggable(frame, handle, gui, connections, controller, onStop)
    if not frame or not handle then
        return
    end

    local dragging = false
    local startMouse = nil
    local startPosition = nil
    local moveConnection = nil

    local function stopDragging()
        if not dragging then
            return
        end
        dragging = false
        if moveConnection then
            pcall(function()
                moveConnection:Disconnect()
            end)
            moveConnection = nil
        end
        if onStop then
            pcall(onStop)
        end
    end

    local function move(changed)
        if not dragging then
            return
        end
        local guiSize = gui.AbsoluteSize
        if guiSize.X <= 0 or guiSize.Y <= 0 then
            return
        end

        local delta = changed.Position - startMouse
        local limitX = math.max(0, guiSize.X - frame.AbsoluteSize.X)
        local limitY = math.max(0, guiSize.Y - frame.AbsoluteSize.Y)

        frame.Position = UDim2.fromOffset(
            math.clamp(startPosition.X.Offset + delta.X, 0, limitX),
            math.clamp(startPosition.Y.Offset + delta.Y, 0, limitY)
        )
    end

    local press = handle.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        stopDragging()

        local absolute = frame.AbsolutePosition
        -- Switch to a top-left anchor so the position and clamp math are
        -- simple and the saved position is always the top-left corner.
        frame.AnchorPoint = Vector2.new(0, 0)
        frame.Position = UDim2.fromOffset(absolute.X, absolute.Y)
        dragging = true
        startMouse = input.Position
        startPosition = frame.Position

        if controller then
            -- One shared InputChanged listener for the whole window.
            controller.begin(handle, move, stopDragging)
        else
            -- Standalone fallback when no window controller is given.
            moveConnection = UserInputService.InputChanged:Connect(function(changed)
                if changed.UserInputState == Enum.UserInputState.Cancel then
                    stopDragging()
                    return
                end
                if changed.UserInputType ~= Enum.UserInputType.MouseMovement
                    and changed.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                move(changed)
            end)
        end
    end)

    local release = nil
    if not controller then
        release = UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                stopDragging()
            end
        end)
    end

    table.insert(connections, press)
    if release then
        table.insert(connections, release)
    end
    table.insert(connections, frame.AncestryChanged:Connect(function(_, parent)
        if not parent then
            stopDragging()
        end
    end))

    -- The window calls this in Destroy() to release a drag in progress.
    return stopDragging
end


-- module: core/window.lua
function XELIB:MakeWindow(config: WindowConfig?)
    config = config or {}
    local env = resolveEnvironment(config.Environment)
    local genv = type(env.GetGenv) == "function" and env.GetGenv() or nil

    if genv then
        pcall(function()
            local previous = genv.XELIB_SINGLETON
            if type(previous) == "table" then
                if type(previous.Destroy) == "function" then
                    -- Destroy is idempotent and removes the gui and toggle.
                    previous.Destroy()
                else
                    -- Fallback for an older window object without Destroy.
                    if typeof(previous.Gui) == "Instance" and previous.Gui.Parent then
                        previous.Gui:Destroy()
                    end
                    if typeof(previous.Toggle) == "Instance" and previous.Toggle.Parent then
                        previous.Toggle:Destroy()
                    end
                end
            end
            genv.XELIB_SINGLETON = nil
        end)
    end

    local Window = {}
    setmetatable(Window, { __index = XELIB })
    Window._connections = {}
    Window._tweens = {}
    Window._destroyed = false
    -- Generation token. Destroy() bumps it, so deferred continuations from
    -- an old window can never touch a new window or a destroyed gui.
    Window._generation = 0
    local generation = 0
    Window._warnedThemeKeys = {}
    local warnedThemeKeys = Window._warnedThemeKeys
    local textCache = createTextCache()
    local function measureText(text, font, textSize, width)
        return measureTextWith(textCache, text, font, textSize, width)
    end
    local function isCurrent(token)
        return not Window._destroyed and token == generation
    end

    -- Maid-style connection tracking. Every connection added here is
    -- disconnected by Window:Destroy().
    local function addConn(connection, bucket)
        if connection ~= nil then
            table.insert(bucket or Window._connections, connection)
        end
        return connection
    end

    local theme = mergeTheme(DEFAULT_THEME, config.Theme, warnedThemeKeys)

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
    -- Callbacks fire only on user or programmatic changes by default.
    -- Set FireOnInit = true to also fire them once during creation.
    local fireOnInit = config.FireOnInit == true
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
    -- Resizing is enabled by default on desktop. Set Resizable = false to
    -- disable it, or Resizable = true to force it on mobile.
    local resizable = config.Resizable == true
        or (config.Resizable ~= false and not isMobile)

    local isOpen = true
    local isMinimized = false
    local minimizedSize = nil
    local activeTabId = 0
    local tabs = {}
    local tabCount = 0
    local notifications = {}
    local notificationQueue = {}
    local notificationOrder = 0
    local themeBindings = {}
    local popovers = {}
    local ownedInstances = {}
    local resizeListeners = {}
    local keyCaptureCount = 0
    local keyCaptureCancels = {}
    local dragStops = {}
    local flags = {}
    -- Weak registry of dependency boxes. Abandoned boxes are collected
    -- by the garbage collector instead of leaking closures.
    local dependencyBoxes = setmetatable({}, { __mode = "k" })
    local keybindEntries = {}
    local keybindList = {}
    local unloadHooks = {}
    local hudPositions = {}
    local refreshKeybindHud = function() end
    local currentScale = 1
    local hudFrames = {}
    Window.Flags = flags

    local function saveHudPosition(key, frame)
        if not frame then
            return
        end
        hudPositions[key] = {
            x = math.floor(frame.Position.X.Offset),
            y = math.floor(frame.Position.Y.Offset),
        }
    end

    local function placeHud(key, frame)
        if not frame then
            return
        end
        hudFrames[key] = frame
        local pos = hudPositions[key]
        if type(pos) == "table"
            and finiteNumber(pos.x) ~= nil
            and finiteNumber(pos.y) ~= nil then
            frame.AnchorPoint = Vector2.new(0, 0)
            frame.Position = UDim2.fromOffset(pos.x, pos.y)
        end
    end

    -- One drag controller for the whole window. Sliders, color pickers,
    -- resizing, dragging the window and dragging HUDs all use one
    -- InputChanged and one InputEnded connection instead of one each.
    local dragController = { active = nil }
    local function endActiveDrag()
        local active = dragController.active
        if not active then
            return
        end
        dragController.active = nil
        if active.stop then
            pcall(active.stop)
        end
    end
    local function beginDrag(owner, move, stop)
        if dragController.active then
            endActiveDrag()
        end
        dragController.active = { owner = owner, move = move, stop = stop }
    end
    local function dragHandle()
        return {
            begin = beginDrag,
            isActive = function(owner)
                return dragController.active ~= nil
                    and dragController.active.owner == owner
            end,
        }
    end

    local function stopAllDrags()
        endActiveDrag()
        for _, stop in ipairs(dragStops) do
            pcall(stop)
        end
    end

    -- Stops a drag when the button is released, the input is cancelled,
    -- or the pointer leaves the window (focus loss calls stopAllDrags).
    table.insert(Window._connections, UserInputService.InputChanged:Connect(function(input)
        local active = dragController.active
        if not active then
            return
        end
        if input.UserInputState == Enum.UserInputState.Cancel then
            endActiveDrag()
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            if active.move then
                pcall(active.move, input)
            end
        end
    end))
    table.insert(Window._connections, UserInputService.InputEnded:Connect(function(input)
        if not dragController.active then
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            endActiveDrag()
        end
    end))

    local function copyToClipboard(text)
        if type(env.SetClipboard) ~= "function" then
            return false
        end
        local ok, result = pcall(env.SetClipboard, tostring(text))
        return ok and result == true
    end

    -- Called by every control setter. Dependency boxes listen here.
    local function emitChange(handle)
        for box, _ in pairs(dependencyBoxes) do
            if not (type(box) == "table" and box._destroyed == true) then
                local depends = false
                if type(box._dependencies) == "table" then
                    for _, dependency in ipairs(box._dependencies) do
                        if dependency.handle == handle then
                            depends = true
                            break
                        end
                    end
                end
                if depends and type(box._evaluate) == "function" then
                    pcall(box._evaluate)
                end
            end
        end
    end

    -- Snapshot of a control's starting value. ResetToDefaults uses it.
    local function initialValueFor(kind, handle)
        local ok, value = pcall(function()
            if kind == "toggle" then
                return handle.Get() == true
            elseif kind == "slider" then
                return finiteNumber(handle.Get()) or 0
            elseif kind == "input" then
                return tostring(handle.Get() or "")
            elseif kind == "dropdown" then
                if handle.Multi then
                    local list = {}
                    if type(handle.GetSelected) == "function" then
                        for _, option in ipairs(handle.GetSelected()) do
                            table.insert(list, tostring(option))
                        end
                    end
                    return list
                end
                return tostring(handle.Get() or "")
            elseif kind == "keybind" then
                local key = handle.Get()
                local mode = "Toggle"
                if type(handle.GetMode) == "function" then
                    mode = handle.GetMode()
                end
                return {
                    key = typeof(key) == "EnumItem" and key.Name or "Unknown",
                    mode = mode,
                }
            elseif kind == "color" then
                local color = handle.Get()
                local alpha = 1
                if type(handle.GetTransparency) == "function" then
                    alpha = 1 - handle.GetTransparency()
                end
                return { r = color.R, g = color.G, b = color.B, a = alpha }
            end
            return nil
        end)
        if not ok then
            return nil
        end
        -- Preserve false and 0 defaults. `ok and value or nil` would drop them.
        return value
    end

    local function registerFlag(flag, kind, handle, scope)
        if type(flag) ~= "string" or flag == "" then
            return handle
        end
        local key = flag
        if flags[key] then
            -- Never overwrite another control's flag. Store the duplicate
            -- under a namespaced key and warn with the new key.
            local base = flag .. "@" .. tostring(scope or "tab")
            key = base
            local suffix = 2
            while flags[key] do
                key = base .. "#" .. suffix
                suffix = suffix + 1
            end
            warn(
                "[XELIB] duplicate flag '" .. flag .. "' in tab '"
                    .. tostring(scope or "?") .. "'; saved as '" .. key .. "'"
            )
        end
        local entry = { kind = kind, handle = handle }
        entry.initial = initialValueFor(kind, handle)
        flags[key] = entry
        handle.Flag = key
        return handle
    end

    -- Ends any keybind capture in progress (window hide or Destroy).
    local function cancelKeyCaptures()
        local pending = {}
        for index, finish in ipairs(keyCaptureCancels) do
            pending[index] = finish
        end
        table.clear(keyCaptureCancels)
        for _, finish in ipairs(pending) do
            pcall(finish)
        end
    end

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

    local function notifyResize()
        for _, callback in ipairs(resizeListeners) do
            pcall(callback)
        end
    end

    local function closePopovers(except)
        for _, popover in ipairs(popovers) do
            if popover ~= except then
                local close = type(popover) == "table" and popover.close or popover
                if type(close) == "function" then
                    pcall(close)
                end
            end
        end
    end

    local function registerPopover(close, isOpen, contains)
        local entry = {
            close = close,
            isOpen = isOpen,
            contains = contains,
        }
        table.insert(popovers, entry)
        return entry
    end

    -- One outside-click listener for the whole window. It closes every open
    -- dropdown or color picker whose bounds do not contain the click.
    local outsideClickQueued = false
    table.insert(Window._connections, UserInputService.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local anyOpen = false
        for _, popover in ipairs(popovers) do
            if type(popover) == "table" and type(popover.isOpen) == "function" and popover.isOpen() then
                anyOpen = true
                break
            end
        end
        if not anyOpen or outsideClickQueued then
            return
        end

        outsideClickQueued = true
        local clickToken = generation
        task.defer(function()
            if not isCurrent(clickToken) then
                return
            end
            outsideClickQueued = false
            local rawMouse = UserInputService:GetMouseLocation()
            local inset = GuiService:GetGuiInset()
            local mouse = Vector2.new(rawMouse.X - inset.X, rawMouse.Y - inset.Y)

            for _, popover in ipairs(popovers) do
                if type(popover) == "table" and type(popover.isOpen) == "function" and popover.isOpen() then
                    local inside = false
                    if type(popover.contains) == "function" then
                        local ok, result = pcall(popover.contains, mouse)
                        inside = ok and result == true
                    end
                    if not inside then
                        pcall(popover.close)
                    end
                end
            end
        end)
    end))

    -- One shared tooltip frame for the whole window. Every control reuses
    -- it, so tooltips do not add one ScreenGui child per control.
    local tooltip = nil
    local tooltipStroke = nil
    local tooltipLabel = nil
    local tooltipToken = 0

    local function ensureTooltip()
        if tooltip and tooltip.Parent then
            return true
        end
        tooltip = create("Frame", {
            Name = "Tooltip",
            BackgroundColor3 = theme.SurfaceAlt,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = LAYERS.Tooltip,
            BackgroundTransparency = 1,
        }, screenGui)
        table.insert(ownedInstances, tooltip)
        addCorner(tooltip, 6)
        tooltipStroke = addStroke(tooltip, theme.Stroke, 1, 1)
        tooltipLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(9, 7),
            Size = UDim2.new(1, -18, 1, -14),
            Font = FONT_REGULAR,
            Text = "",
            TextSize = 11,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextColor3 = theme.Text,
            TextTransparency = 1,
            ZIndex = LAYERS.Tooltip + 1,
        }, tooltip)
        bindTheme(function(active)
            tooltip.BackgroundColor3 = active.SurfaceAlt
            tooltipStroke.Color = active.Stroke
            tooltipLabel.TextColor3 = active.Text
        end)
        return true
    end

    local function attachTooltip(target, text)
        if type(text) ~= "string" or text == "" then
            return
        end

        local function show()
            if not target.Parent or screenGui.AbsoluteSize.X < 20 then
                return
            end
            if not ensureTooltip() then
                return
            end
            tooltipToken = tooltipToken + 1
            tooltipLabel.Text = text

            local bounds = measureText(text, FONT_REGULAR, 11, 202)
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

            tooltip.Size = UDim2.fromOffset(width, height)
            tooltip.Position = UDim2.fromOffset(x, y)
            tooltip.Visible = true
            safeTween(tooltip, ANIM.Fast, { BackgroundTransparency = 0.04 })
            safeTween(tooltipStroke, ANIM.Fast, { Transparency = 0 })
            safeTween(tooltipLabel, ANIM.Fast, { TextTransparency = 0 })
        end

        local function hide()
            if not tooltip or not tooltip.Parent then
                return
            end
            tooltipToken = tooltipToken + 1
            local token = tooltipToken
            safeTween(tooltip, ANIM.Fast, { BackgroundTransparency = 1 })
            safeTween(tooltipStroke, ANIM.Fast, { Transparency = 1 })
            safeTween(tooltipLabel, ANIM.Fast, { TextTransparency = 1 })
            local gen = generation
            task.delay(0.16, function()
                if gen ~= generation or Window._destroyed then
                    return
                end
                if token == tooltipToken and tooltip and tooltip.Parent then
                    tooltip.Visible = false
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
    -- Respect device safe-area insets (notches, rounded corners) when the
    -- engine supports ScreenInsets. Older versions ignore this safely.
    pcall(function()
        screenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    end)
    protectGui(screenGui, env)
    attachGui(screenGui, env)

    local displayOrder = 50
    local singleton = { Gui = screenGui }
    XELIB.ActiveWindow = Window
    XELIB.ActiveGui = screenGui
    if genv then
        pcall(function()
            genv.XELIB_SINGLETON = singleton
        end)
    end

    local function restoreGui()
        if Window._destroyed or screenGui.Parent then
            return
        end
        protectGui(screenGui, env)
        if attachGui(screenGui, env) then
            pcall(function()
                screenGui.DisplayOrder = displayOrder
            end)
        end
    end

    table.insert(Window._connections, screenGui.AncestryChanged:Connect(function(_, parent)
        if Window._destroyed or parent ~= nil then
            return
        end
        local token = generation
        task.defer(function()
            -- A destroyed window must never re-parent its gui.
            if isCurrent(token) then
                restoreGui()
            end
        end)
    end))

    local introGuiRef = nil
    local introCancelled = false
    local main = nil

    local function runIntro()
        local introGui = create("ScreenGui", {
            Name = randomString(10),
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 90,
        })
        protectGui(introGui, env)
        attachGui(introGui, env)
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

        -- Short sleeps that stop quickly when Destroy() cancels the intro.
        local function introWait(seconds)
            local elapsed = 0
            while elapsed < seconds do
                if introCancelled or Window._destroyed then
                    return false
                end
                local step = math.min(0.05, seconds - elapsed)
                task.wait(step)
                elapsed = elapsed + step
            end
            return not (introCancelled or Window._destroyed)
        end

        safeTween(backdrop, ANIM.Slow, { BackgroundTransparency = 0 })
        if not introWait(0.12) then
            return
        end
        if introImage then
            safeTween(introImage, ANIM.Slow, { ImageTransparency = 0 })
        end
        safeTween(title, ANIM.Slow, { TextTransparency = 0 })
        safeTween(caption, ANIM.Slow, { TextTransparency = 0 })
        safeTween(track, ANIM.Slow, { BackgroundTransparency = 0.45 })
        safeTween(fill, ANIM.Slow, { BackgroundTransparency = 0 })
        if not introWait(0.08) then
            return
        end
        safeTween(fill, TweenInfo.new(introSpeed, Enum.EasingStyle.Linear), {
            Size = UDim2.new(1, 0, 1, 0),
        })
        if not introWait(introSpeed + 0.12) then
            return
        end
        safeTween(backdrop, ANIM.Slow, { BackgroundTransparency = 1 })
        if introImage then
            safeTween(introImage, ANIM.Slow, { ImageTransparency = 1 })
        end
        safeTween(title, ANIM.Slow, { TextTransparency = 1 })
        safeTween(caption, ANIM.Slow, { TextTransparency = 1 })
        safeTween(track, ANIM.Slow, { BackgroundTransparency = 1 })
        safeTween(fill, ANIM.Slow, { BackgroundTransparency = 1 })
        if not introWait(0.32) then
            return
        end
        if introGui.Parent then
            introGui:Destroy()
        end
        if introGuiRef == introGui then
            introGuiRef = nil
        end
        -- Show the main window only after the intro has finished.
        if not Window._destroyed and not introCancelled and isOpen and main then
            main.Visible = true
        end
    end

    main = create("Frame", {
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

    if introEnabled then
        -- The main window waits until the intro has finished or was cancelled.
        main.Visible = false
        local introToken = generation
        task.spawn(function()
            local ok, err = pcall(runIntro)
            if not ok then
                warn("[XELIB] intro failed: " .. tostring(err))
            end
            if introGuiRef and introGuiRef.Parent then
                pcall(function()
                    introGuiRef:Destroy()
                end)
            end
            introGuiRef = nil
            -- Only show the main window once the intro is fully gone and
            -- the window is still alive and open. A destroyed or cancelled
            -- intro never touches visibility.
            if introToken == generation and not Window._destroyed
                and not introCancelled and isOpen and main then
                main.Visible = true
            end
        end)
    end

    if resizable then
        local resizeHandle = create("TextButton", {
            Name = "ResizeHandle",
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, 0, 1, 0),
            Size = UDim2.fromOffset(18, 18),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 8,
        }, main)
        local gripLong = create("Frame", {
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -4, 1, -4),
            Size = UDim2.fromOffset(10, 1),
            Rotation = -45,
            BackgroundColor3 = theme.Muted,
            BorderSizePixel = 0,
            ZIndex = 8,
        }, resizeHandle)
        local gripShort = create("Frame", {
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -4, 1, -9),
            Size = UDim2.fromOffset(5, 1),
            Rotation = -45,
            BackgroundColor3 = theme.Muted,
            BorderSizePixel = 0,
            ZIndex = 8,
        }, resizeHandle)

        local gripHovered = false
        bindTheme(function(active)
            local color = gripHovered and active.Text or active.Muted
            gripLong.BackgroundColor3 = color
            gripShort.BackgroundColor3 = color
        end)
        addConn(resizeHandle.MouseEnter:Connect(function()
            gripHovered = true
            safeTween(gripLong, ANIM.Fast, { BackgroundColor3 = theme.Text })
            safeTween(gripShort, ANIM.Fast, { BackgroundColor3 = theme.Text })
        end))
        addConn(resizeHandle.MouseLeave:Connect(function()
            gripHovered = false
            safeTween(gripLong, ANIM.Fast, { BackgroundColor3 = theme.Muted })
            safeTween(gripShort, ANIM.Fast, { BackgroundColor3 = theme.Muted })
        end))

        local MIN_WIDTH = 420
        local MIN_HEIGHT = 320
        local resizing = false
        local startMouse = nil
        local startSize = nil
        local startAbs = nil

        local function stopResize()
            if resizing then
                resizing = false
                notifyResize()
            end
        end
        table.insert(dragStops, stopResize)

        local function clampWindowSize(width, height)
            local screen = screenGui.AbsoluteSize
            local maxWidth = math.max(MIN_WIDTH, (screen.X > 0 and screen.X - 16) or 1600)
            local maxHeight = math.max(MIN_HEIGHT, (screen.Y > 0 and screen.Y - 16) or 900)
            return math.clamp(width, MIN_WIDTH, maxWidth), math.clamp(height, MIN_HEIGHT, maxHeight)
        end

        addConn(resizeHandle.InputBegan:Connect(function(input)
            if isMinimized then
                return
            end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1
                and input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            -- The shared drag controller stops the header drag and any
            -- other gesture while the window is being resized.
            beginDrag(resizeHandle, function(changed) 
                if not resizing then
                    return
                end
                local delta = changed.Position - startMouse
                local newWidth, newHeight = clampWindowSize(
                    startSize.X + delta.X,
                    startSize.Y + delta.Y
                )

                -- Pin the top-left corner. The bottom-right resize handle
                -- grows the window, and the anchored corner never moves.
                local screen = screenGui.AbsoluteSize
                if screen.X > 0 then
                    newWidth = math.min(
                        newWidth,
                        math.max(MIN_WIDTH, screen.X - startAbs.X - 8)
                    )
                end
                if screen.Y > 0 then
                    newHeight = math.min(
                        newHeight,
                        math.max(MIN_HEIGHT, screen.Y - startAbs.Y - 8)
                    )
                end

                local targetX = math.clamp(startAbs.X, 0, math.max(0, screen.X - newWidth))
                local targetY = math.clamp(startAbs.Y, 0, math.max(0, screen.Y - newHeight))
                main.Size = UDim2.fromOffset(newWidth, newHeight)
                main.Position = UDim2.fromOffset(targetX, targetY)
                windowSize = UDim2.fromOffset(newWidth, newHeight)
                innerWidth = math.max(160, math.floor(newWidth) - SIDEBAR_WIDTH - 58)
                local resizeToken = generation
                task.defer(function()
                    if isCurrent(resizeToken) then
                        notifyResize()
                    end
                end)
            end, stopResize)
            resizing = true
            startMouse = input.Position
            startSize = main.AbsoluteSize
            startAbs = main.AbsolutePosition
        end))
    end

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

        local hovered = false
        bindTheme(function(active)
            button.BackgroundColor3 = active.SurfaceAlt
            local color
            if hovered then
                color = iconKind == "close" and active.Danger or active.Text
            else
                color = active.Muted
            end
            bar.BackgroundColor3 = color
            second.BackgroundColor3 = color
        end)

        addConn(button.MouseEnter:Connect(function()
            hovered = true
            safeTween(button, ANIM.Fast, { BackgroundTransparency = 0 })
            safeTween(bar, ANIM.Fast, {
                BackgroundColor3 = iconKind == "close" and theme.Danger or theme.Text,
            })
            safeTween(second, ANIM.Fast, {
                BackgroundColor3 = iconKind == "close" and theme.Danger or theme.Text,
            })
        end))
        addConn(button.MouseLeave:Connect(function()
            hovered = false
            safeTween(button, ANIM.Fast, { BackgroundTransparency = 1 })
            safeTween(bar, ANIM.Fast, { BackgroundColor3 = theme.Muted })
            safeTween(second, ANIM.Fast, { BackgroundColor3 = theme.Muted })
        end))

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

    -- Tabs scroll when there are too many of them, so they never overlap
    -- the footer.
    local tabHolder = create("ScrollingFrame", {
        Position = UDim2.fromOffset(11, 14),
        Size = UDim2.new(0, SIDEBAR_WIDTH - 22, 1, -(14 + 40 + 8)),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = theme.Stroke,
        ScrollBarImageTransparency = 0.5,
        ClipsDescendants = true,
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
        tabHolder.ScrollBarImageColor3 = active.Stroke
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
        Size = UDim2.new(1, -242, 0, 18),
        Font = FONT_BOLD,
        Text = "",
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, content)

    local pageDescription = create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(18, 38),
        Size = UDim2.new(1, -242, 0, 14),
        Font = FONT_REGULAR,
        Text = "",
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Visible = false,
    }, content)

    local searchFrame = create("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -66, 0, 16),
        Size = UDim2.fromOffset(150, 26),
        BackgroundColor3 = theme.Surface,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, content)
    addCorner(searchFrame, 6)
    local searchStroke = addStroke(searchFrame, theme.Stroke, 1, 0.25)

    local searchFocused = false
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

    -- "All" toggles searching in every tab, not only the active tab.
    local searchAll = false
    local searchAllButton = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -58, 0, 16),
        Size = UDim2.fromOffset(42, 26),
        BackgroundColor3 = theme.Surface,
        BorderSizePixel = 0,
        Font = FONT_MEDIUM,
        Text = "All",
        TextSize = 10,
        TextColor3 = theme.Muted,
        AutoButtonColor = false,
        ZIndex = 2,
    }, content)
    addCorner(searchAllButton, 6)
    local searchAllStroke = addStroke(searchAllButton, theme.Stroke, 1, 0.25)
    local refreshSearch = function() end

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
        searchBox.TextColor3 = active.Text
        searchBox.PlaceholderColor3 = active.Muted
        searchAllButton.BackgroundColor3 = active.Surface
        searchAllButton.TextColor3 = searchAll and active.Accent or active.Muted
        searchAllStroke.Color = searchAll and active.Accent or active.Stroke
        searchAllStroke.Transparency = searchAll and 0 or 0.25
        pageDivider.BackgroundColor3 = active.Stroke
        -- Keep the focused stroke in theme sync instead of waiting for blur.
        if searchFocused then
            searchStroke.Color = active.Accent
            searchStroke.Transparency = 0
        else
            searchStroke.Color = active.Stroke
            searchStroke.Transparency = 0.25
        end
    end)

    addConn(searchBox.Focused:Connect(function()
        searchFocused = true
        safeTween(searchStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })
    end))
    addConn(searchBox.FocusLost:Connect(function(enterPressed)
        searchFocused = false
        safeTween(searchStroke, ANIM.Fast, { Color = theme.Stroke, Transparency = 0.25 })
        if enterPressed then
            -- Enter keeps the filter and releases focus.
            searchBox:ReleaseFocus()
        end
    end))

    local pageHolder = create("Frame", {
        Position = UDim2.fromOffset(0, PAGE_HEADER_HEIGHT),
        Size = UDim2.new(1, 0, 1, -PAGE_HEADER_HEIGHT),
        BackgroundTransparency = 1,
    }, content)

    local function applyFilter(tab, query)
        if not tab then
            return
        end
        local rawQuery = tostring(query or "")
        query = rawQuery:lower()
        local visibleCount = 0

        for _, entry in ipairs(tab.entries) do
            if entry.frame and entry.frame.Parent then
                local matches
                if entry.hidden then
                    matches = false
                elseif query == "" then
                    matches = true
                elseif entry.section then
                    matches = false
                else
                    matches = entry.searchText:find(query, 1, true) ~= nil
                end
                entry.frame.Visible = matches
                if matches and not entry.section then
                    visibleCount = visibleCount + 1
                end
            end
        end

        if tab.emptyLabel and tab.emptyLabel.Parent then
            local showEmpty = query ~= "" and visibleCount == 0
            tab.emptyLabel.Visible = showEmpty
            if showEmpty then
                tab.emptyLabel.Text = "No results for \"" .. rawQuery .. "\""
            end
        end
        return visibleCount
    end

    -- Applies the filter to the active tab. With "All" on, every tab is
    -- filtered and each tab button shows a result badge.
    refreshSearch = function()
        local query = searchBox.Text
        for id, tab in pairs(tabs) do
            local matches
            if searchAll or id == activeTabId then
                matches = applyFilter(tab, query)
            else
                matches = applyFilter(tab, "")
            end
            if type(tab.setBadge) == "function" then
                tab.setBadge(searchAll and query ~= "" and matches or nil)
            end
        end
    end

    addConn(searchAllButton.MouseButton1Click:Connect(function()
        searchAll = not searchAll
        refreshSearch()
        -- Re-apply theme colors for the new toggle state.
        refreshTheme()
    end))

    local function activateTab(id)
        local tab = tabs[id]
        if not tab then
            return
        end

        activeTabId = id
        closePopovers()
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

        refreshSearch()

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
            Size = UDim2.new(1, -4, 0, 34),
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

        -- Result count badge shown on this tab during a search across tabs.
        local badge = create("TextLabel", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = UDim2.fromOffset(18, 16),
            BackgroundColor3 = theme.Accent,
            BorderSizePixel = 0,
            Font = FONT_MEDIUM,
            Text = "",
            TextSize = 9,
            TextColor3 = Color3.new(1, 1, 1),
            Visible = false,
            ZIndex = 5,
        }, button)
        addCorner(badge, 8)
        local function setBadge(count)
            if count and count > 0 then
                badge.Text = tostring(count)
                badge.Visible = true
            else
                badge.Visible = false
            end
        end

        local isActive = false
        local tabHovered = false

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
            badge.BackgroundColor3 = active.Accent
            -- Keep an inactive but hovered tab readable after SetTheme.
            label.TextColor3 = (isActive or tabHovered) and active.Text or active.Muted
        end)

        addConn(button.MouseEnter:Connect(function()
            tabHovered = true
            if not isActive then
                safeTween(button, ANIM.Fast, { BackgroundTransparency = 0.7 })
                safeTween(label, ANIM.Fast, { TextColor3 = theme.Text })
            end
        end))
        addConn(button.MouseLeave:Connect(function()
            tabHovered = false
            if not isActive then
                safeTween(button, ANIM.Fast, { BackgroundTransparency = 1 })
                safeTween(label, ANIM.Fast, { TextColor3 = theme.Muted })
            end
        end))

        local page = create("ScrollingFrame", {
            Name = name .. "Page",
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = theme.Stroke,
            ScrollBarImageTransparency = 0.3,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ClipsDescendants = true,
            Visible = false,
        }, pageHolder)
        local pagePadding = create("UIPadding", {
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 16),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 16),
        }, page)
        local pageLayout = create("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
        }, page)

        local function updateCanvasSize()
            local paddingY = pagePadding.PaddingTop.Offset + pagePadding.PaddingBottom.Offset
            local contentHeight = math.ceil(pageLayout.AbsoluteContentSize.Y) + paddingY + 1
            page.CanvasSize = UDim2.new(0, 0, 0, math.max(contentHeight, 0))
        end
        table.insert(Window._connections, pageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvasSize))
        local pageToken = generation
        task.defer(function()
            if isCurrent(pageToken) then
                updateCanvasSize()
            end
        end)

        local emptyLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 44),
            Font = FONT_MEDIUM,
            Text = "No results",
            TextSize = 12,
            TextColor3 = theme.Muted,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            Visible = false,
            LayoutOrder = 1000000,
        }, page)

        bindTheme(function(active)
            page.ScrollBarImageColor3 = active.Stroke
            emptyLabel.TextColor3 = active.Muted
        end)

        local tab = {
            page = page,
            button = button,
            name = name,
            description = description,
            entries = {},
            emptyLabel = emptyLabel,
            setActive = setActive,
            setBadge = setBadge,
        }
        tabs[id] = tab

        addConn(button.MouseButton1Click:Connect(function()
            activateTab(id)
        end))

        if tabCount == 1 then
            activateTab(id)
        end

        local function addEntry(frame, searchText, section, extraText)
            local text = tostring(searchText or "")
            local entry = {
                frame = frame,
                text = text,
                searchText = (text .. " " .. tostring(extraText or "")):lower(),
                section = section == true,
                hidden = false,
            }
            table.insert(tab.entries, entry)
            if searchBox.Text ~= "" then
                refreshSearch()
            end
            return entry
        end

        local function refreshEntryVisibility(entry)
            if not entry.frame or not entry.frame.Parent then
                return
            end
            local usesQuery = searchAll or tabs[activeTabId] == tab
            -- Keep the tab badge in sync when a dependency box or search
            -- changes which rows are visible.
            local count = applyFilter(tab, usesQuery and searchBox.Text or "")
            if searchAll and type(tab.setBadge) == "function" then
                tab.setBadge(searchBox.Text ~= "" and count or nil)
            end
        end

        -- Adds SetVisible / Show / Hide to a handle table. Works with both
        -- handle:SetVisible(false) and handle.SetVisible(false).
        local function attachVisibility(handle, entry)
            local function setVisible(a, b)
                local visible
                if a == handle then
                    visible = b
                else
                    visible = a
                end
                entry.hidden = visible == false
                refreshEntryVisibility(entry)
                return handle
            end
            handle.SetVisible = setVisible
            handle.Show = function()
                return setVisible(handle, true)
            end
            handle.Hide = function()
                return setVisible(handle, false)
            end
            return handle
        end

        -- Wraps an Instance (button, section frame, label...) in a handle.
        -- handle.Instance is always the real GuiObject. Property reads and
        -- writes forward to it for backward compatibility. Instance methods
        -- are bound to the real instance, so handle:Destroy() calls
        -- instance:Destroy() and does not pass the wrapper as self.
        local function wrapInstance(instance, entry)
            local handle = attachVisibility({ Instance = instance }, entry)
            return setmetatable(handle, {
                __index = function(_, key)
                    local value = instance[key]
                    if type(value) == "function" then
                        return function(first, ...)
                            if first == handle then
                                return value(instance, ...)
                            end
                            return value(instance, first, ...)
                        end
                    end
                    return value
                end,
                __newindex = function(_, key, value)
                    instance[key] = value
                end,
            })
        end

        -- Every builder takes the target container as its first argument.
        -- Columns pass their own frame, so no shared upvalue is changed.
        local builders = {}
        local orderCounters = setmetatable({}, { __mode = "k" })

        local function nextOrder(container)
            local count = (orderCounters[container] or 0) + 1
            orderCounters[container] = count
            return count
        end

        local function containerWidth(container)
            local width = container.AbsoluteSize.X
            if width and width > 0 then
                return width
            end
            if container == page then
                return math.max(120, innerWidth - 24)
            end
            return math.max(100, innerWidth * 0.5 - 24)
        end

        local function makeRow(container, height, className)
            local row = create(className or "Frame", {
                Size = UDim2.new(1, 0, 0, height),
                BackgroundColor3 = theme.Surface,
                BorderSizePixel = 0,
                LayoutOrder = nextOrder(container),
            }, container)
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
            local hovered = false
            local function apply(active)
                -- Keep the hovered look in theme sync instead of waiting
                -- for the next MouseEnter/MouseLeave event.
                if hovered then
                    safeTween(row, ANIM.Fast, {
                        BackgroundColor3 = shiftColor(active.Surface, 7),
                    })
                    safeTween(rowStroke, ANIM.Fast, { Transparency = 0.05 })
                else
                    safeTween(row, ANIM.Fast, { BackgroundColor3 = active.Surface })
                    safeTween(rowStroke, ANIM.Fast, { Transparency = 0.25 })
                end
            end
            addConn(row.MouseEnter:Connect(function()
                hovered = true
                safeTween(row, ANIM.Fast, {
                    BackgroundColor3 = shiftColor(theme.Surface, 7),
                })
                safeTween(rowStroke, ANIM.Fast, { Transparency = 0.05 })
            end))
            addConn(row.MouseLeave:Connect(function()
                hovered = false
                safeTween(row, ANIM.Fast, { BackgroundColor3 = theme.Surface })
                safeTween(rowStroke, ANIM.Fast, { Transparency = 0.25 })
            end))
            bindTheme(apply)
        end

-- module: controls/inline.lua
        -- Inline attachments: small chips on an existing row, so a toggle or
        -- label can own a keybind or color picker without a new row.
        -- Use handle:AttachKeybind(defaultKey, callback, mode, flag) and
        -- handle:AttachColorPicker(defaultColor, callback, flag).
        local inlineUsed = setmetatable({}, { __mode = "k" })

        local function inlineRowFor(handle)
            local row = handle and (handle.Row or handle.Instance)
            if typeof(row) ~= "Instance" then
                return nil
            end
            return row
        end

        local function nextInlineSlot(row, width, baseRight)
            local used = inlineUsed[row] or 0
            local right = baseRight + used
            inlineUsed[row] = used + width + 6
            if row:IsA("TextLabel") then
                -- Shrink the label text area so text stays clear of the chip.
                local size = row.Size
                row.Size = UDim2.new(
                    size.X.Scale,
                    size.X.Offset - (width + 6),
                    size.Y.Scale,
                    size.Y.Offset
                )
            end
            return right
        end

        local function attachInlineKeybind(handle, defaultKey, callback, mode, flag)
            local row = inlineRowFor(handle)
            if not row then
                return nil
            end
            mode = normalizeKeybindMode(mode)
            local currentKey = resolveKeybindKey(defaultKey)
            local active = false
            local listening = false

            local isLabel = row:IsA("TextLabel")
            local width = isLabel and 62 or 42
            local height = isLabel and 20 or 24
            local baseRight = isLabel and 4 or 52
            local right = nextInlineSlot(row, width, baseRight)

            local chip = create("TextButton", {
                Position = UDim2.new(1, -(right + width), 0.5, -height * 0.5),
                Size = UDim2.fromOffset(width, height),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 4,
            }, row)
            addCorner(chip, 6)
            local chipStroke = addStroke(chip, theme.Stroke, 1, 0.2)
            local chipLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Font = FONT_MEDIUM,
                Text = keybindKeyName(currentKey),
                TextSize = isLabel and 9 or 10,
                TextColor3 = theme.Text,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 5,
            }, chip)

            local function shortMode(value)
                if value == "Hold" then
                    return "Hold"
                elseif value == "Always" then
                    return "All"
                end
                return "Tog"
            end

            local hovered = false
            local function applyStyle()
                if listening then
                    chipStroke.Color = theme.Accent
                    chipStroke.Transparency = 0
                    chipLabel.TextColor3 = theme.Accent
                elseif active then
                    chip.BackgroundColor3 = theme.Accent:Lerp(theme.SurfaceAlt, 0.55)
                    chipStroke.Color = theme.Accent
                    chipStroke.Transparency = 0.2
                    chipLabel.TextColor3 = theme.Accent
                elseif hovered then
                    chip.BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7)
                    chipStroke.Color = theme.Stroke
                    chipStroke.Transparency = 0.05
                    chipLabel.TextColor3 = theme.Text
                else
                    chip.BackgroundColor3 = theme.SurfaceAlt
                    chipStroke.Color = theme.Stroke
                    chipStroke.Transparency = 0.2
                    chipLabel.TextColor3 = theme.Text
                end
                chipLabel.Text = listening and "..." or keybindKeyName(currentKey)
            end
            bindTheme(applyStyle)

            local inlineHandle = {}
            local function setModeValue(newMode)
                mode = normalizeKeybindMode(newMode)
                active = false
                applyStyle()
                refreshKeybindHud()
                return mode
            end

            local function setKey(newKey, silent)
                if newKey == nil
                    or (type(newKey) == "string"
                        and (newKey == "" or newKey:lower() == "none")) then
                    newKey = Enum.KeyCode.Unknown
                elseif type(newKey) == "string" then
                    newKey = resolveKeybindKey(newKey)
                    if newKey == Enum.KeyCode.Unknown then
                        return false
                    end
                elseif typeof(newKey) ~= "EnumItem" then
                    return false
                end
                currentKey = newKey
                active = false
                applyStyle()
                emitChange(inlineHandle)
                refreshKeybindHud()
                if not silent then
                    fireCallback(callback, currentKey)
                end
                return true
            end

            addConn(chip.MouseEnter:Connect(function()
                hovered = true
                applyStyle()
            end))
            addConn(chip.MouseLeave:Connect(function()
                hovered = false
                applyStyle()
            end))

            -- Activation is handled by the shared input dispatcher.

            addConn(chip.MouseButton1Click:Connect(function()
                if listening then
                    return
                end
                listening = true
                keyCaptureCount = keyCaptureCount + 1
                applyStyle()

                local connection
                local finished = false
                local cancelEntry = nil

                local function finish(newKey)
                    if finished then
                        return
                    end
                    finished = true
                    listening = false
                    keyCaptureCount = math.max(0, keyCaptureCount - 1)
                    if cancelEntry then
                        for index, item in ipairs(keyCaptureCancels) do
                            if item == cancelEntry then
                                table.remove(keyCaptureCancels, index)
                                break
                            end
                        end
                        cancelEntry = nil
                    end
                    if connection then
                        pcall(function()
                            connection:Disconnect()
                        end)
                        for index, item in ipairs(Window._connections) do
                            if item == connection then
                                table.remove(Window._connections, index)
                                break
                            end
                        end
                        connection = nil
                    end
                    if newKey then
                        currentKey = newKey
                    end
                    applyStyle()
                    if newKey then
                        emitChange(inlineHandle)
                        refreshKeybindHud()
                        fireCallback(callback, newKey)
                    end
                end

                cancelEntry = function()
                    finish(nil)
                end
                table.insert(keyCaptureCancels, cancelEntry)

                connection = UserInputService.InputBegan:Connect(function(input, processed)
                    if processed then
                        return
                    end
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        if input.KeyCode == Enum.KeyCode.Escape
                            or input.KeyCode == Enum.KeyCode.ButtonB then
                            finish(nil)
                        elseif input.KeyCode == Enum.KeyCode.Backspace
                            or input.KeyCode == Enum.KeyCode.Delete then
                            finish(Enum.KeyCode.Unknown)
                        else
                            finish(input.KeyCode)
                        end
                    elseif input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.MouseButton2
                        or input.UserInputType == Enum.UserInputType.MouseButton3 then
                        finish(input.UserInputType)
                    elseif input.UserInputType == Enum.UserInputType.Touch then
                        -- Touch acts as an action trigger on touch screens.
                        finish(input.UserInputType)
                    elseif input.UserInputType == Enum.UserInputType.Gamepad1
                        and input.KeyCode ~= Enum.KeyCode.Unknown then
                        -- Gamepad buttons can be bound; B cancels.
                        if input.KeyCode == Enum.KeyCode.ButtonB then
                            finish(nil)
                        else
                            finish(input.KeyCode)
                        end
                    end
                end)
                table.insert(Window._connections, connection)
                local captureToken = generation
                task.delay(5, function()
                    if Window._destroyed or captureToken ~= generation then
                        return
                    end
                    finish(nil)
                end)
            end))

            local inlineKeybindListEntry = {
                label = (type(flag) == "string" and flag ~= "" and flag)
                    or (row:IsA("TextLabel") and row.Text ~= "" and row.Text)
                    or "Keybind",
                getKey = function()
                    return currentKey
                end,
                getMode = function()
                    return mode
                end,
                getActive = function()
                    return active
                end,
            }
            table.insert(keybindList, inlineKeybindListEntry)

            -- Default action for an inline keybind with no callback: toggle
            -- the control it is attached to.
            local defaultCallback = function(_, state)
                if state == false then
                    return
                end
                if type(handle.Get) == "function" and type(handle.Set) == "function" then
                    handle:Set(handle:Get() ~= true)
                end
            end

            local inlineEntry = {
                getKey = function()
                    return currentKey
                end,
                getMode = function()
                    return mode
                end,
                getActive = function()
                    return active
                end,
                setActive = function(value)
                    active = value == true
                end,
                isListening = function()
                    return listening
                end,
                setListening = function(value)
                    listening = value == true
                end,
                applyStyle = applyStyle,
                callback = callback,
                defaultCallback = defaultCallback,
                isInline = true,
                isVisible = function()
                    return chip.Parent ~= nil and chip.Visible ~= false
                end,
            }
            table.insert(keybindEntries, inlineEntry)

            inlineHandle.Set = function(a, b, c)
                local newKey, silent
                if a == inlineHandle then
                    newKey, silent = b, c
                else
                    newKey, silent = a, b
                end
                return setKey(newKey, silent == true)
            end
            inlineHandle.Get = function()
                return currentKey
            end
            inlineHandle.SetMode = function(a, b)
                return setModeValue(a == inlineHandle and b or a)
            end
            inlineHandle.GetMode = function()
                return mode
            end
            inlineHandle.GetActive = function()
                return active == true
            end
            inlineHandle.IsActive = function()
                return active == true
            end
            inlineHandle.Row = chip
            inlineHandle.Instance = chip
            inlineHandle.Destroy = function(self)
                for index = #keybindList, 1, -1 do
                    if keybindList[index] == inlineKeybindListEntry then
                        table.remove(keybindList, index)
                        break
                    end
                end
                for index = #keybindEntries, 1, -1 do
                    if keybindEntries[index] == inlineEntry then
                        table.remove(keybindEntries, index)
                        break
                    end
                end
                if chip and chip.Parent then
                    pcall(function()
                        chip:Destroy()
                    end)
                end
                inlineHandle._destroyed = true
                return true
            end

            registerFlag(flag, "keybind", inlineHandle, type(flag) == "string" and flag ~= "" and flag or "inline")
            applyStyle()
            refreshKeybindHud()
            return inlineHandle
        end

        local function attachInlineColor(handle, defaultColor, callback, flag)
            local row = inlineRowFor(handle)
            if not row then
                return nil
            end
            if typeof(defaultColor) ~= "Color3" then
                defaultColor = Color3.fromRGB(255, 255, 255)
            end
            local hue, saturation, value = defaultColor:ToHSV()
            local transparency = 0
            local color = defaultColor

            local isLabel = row:IsA("TextLabel")
            local width = isLabel and 26 or 30
            local height = isLabel and 20 or 24
            local baseRight = isLabel and 4 or 52
            local right = nextInlineSlot(row, width, baseRight)

            local chip = create("TextButton", {
                Position = UDim2.new(1, -(right + width), 0.5, -height * 0.5),
                Size = UDim2.fromOffset(width, height),
                BackgroundColor3 = color,
                BackgroundTransparency = transparency,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 4,
            }, row)
            addCorner(chip, 5)
            local chipStroke = addStroke(chip, theme.Stroke, 1, 0.1)
            bindTheme(function(active)
                chipStroke.Color = active.Stroke
            end)

            local POPUP_W = 220
            local POPUP_H = 260
            local popup = create("Frame", {
                Name = "InlineColorPopup",
                Size = UDim2.fromOffset(POPUP_W, 0),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Visible = false,
                ZIndex = LAYERS.Popover,
            }, screenGui)
            table.insert(ownedInstances, popup)
            addCorner(popup, 8)
            local popupStroke = addStroke(popup, theme.Stroke, 1, 0)

            local saturationBox = create("ImageLabel", {
                Position = UDim2.fromOffset(10, 10),
                Size = UDim2.fromOffset(140, 140),
                BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
                Image = "rbxassetid://4155801252",
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 1,
            }, popup)
            addCorner(saturationBox, 4)
            local saturationStroke = addStroke(saturationBox, theme.Stroke, 1, 0.6)
            local saturationCursor = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(saturation, 0, 1 - value, 0),
                Size = UDim2.fromOffset(10, 10),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 2,
            }, saturationBox)
            addCorner(saturationCursor, 5)
            addStroke(saturationCursor, Color3.new(0, 0, 0), 1, 0.25)

            local hueBar = create("Frame", {
                Position = UDim2.fromOffset(156, 10),
                Size = UDim2.fromOffset(12, 140),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 1,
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
                ZIndex = LAYERS.Popover + 2,
            }, hueBar)
            addCorner(hueCursor, 2)
            addStroke(hueCursor, Color3.new(0, 0, 0), 1, 0.3)

            local alphaBar = create("Frame", {
                Position = UDim2.fromOffset(174, 10),
                Size = UDim2.fromOffset(12, 140),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 1,
            }, popup)
            addCorner(alphaBar, 6)
            create("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1),
                }),
            }, alphaBar)
            local alphaCursor = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, transparency, 0),
                Size = UDim2.fromOffset(18, 4),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 2,
            }, alphaBar)
            addCorner(alphaCursor, 2)
            addStroke(alphaCursor, Color3.new(0, 0, 0), 1, 0.3)

            local hexBox = create("TextBox", {
                Position = UDim2.fromOffset(10, 156),
                Size = UDim2.fromOffset(104, 22),
                BackgroundColor3 = theme.Surface,
                BorderSizePixel = 0,
                Font = FONT_MONO,
                Text = colorToHex(defaultColor),
                PlaceholderText = "#RRGGBB",
                PlaceholderColor3 = theme.Muted,
                TextEditable = true,
                ClearTextOnFocus = false,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextColor3 = theme.Text,
                ZIndex = LAYERS.Popover + 1,
            }, popup)
            addCorner(hexBox, 5)
            local hexStroke = addStroke(hexBox, theme.Stroke, 1, 0.3)

            local function makeSmallButton(x, textValue)
                local button = create("TextButton", {
                    Position = UDim2.fromOffset(x, 156),
                    Size = UDim2.fromOffset(46, 22),
                    BackgroundColor3 = theme.Surface,
                    BorderSizePixel = 0,
                    Font = FONT_MEDIUM,
                    Text = textValue,
                    TextSize = 10,
                    TextColor3 = theme.Text,
                    AutoButtonColor = false,
                    ZIndex = LAYERS.Popover + 1,
                }, popup)
                addCorner(button, 5)
                local stroke = addStroke(button, theme.Stroke, 1, 0.3)
                return button, stroke
            end
            local copyButton, copyStroke = makeSmallButton(120, "Copy")
            local pasteButton, pasteStroke = makeSmallButton(170, "Paste")

            local PRESET_HEX = {
                "#FFFFFF", "#000000", "#FF3B3B", "#FF9F1C",
                "#FFD60A", "#32D74B", "#0A84FF", "#BF5AF2",
            }
            local recentColors = {}
            local recentSwatches = {}

            bindTheme(function(active)
                popup.BackgroundColor3 = active.SurfaceAlt
                popupStroke.Color = active.Stroke
                chipStroke.Color = active.Stroke
                saturationStroke.Color = active.Stroke
                hexBox.BackgroundColor3 = active.Surface
                hexBox.TextColor3 = active.Text
                hexBox.PlaceholderColor3 = active.Muted
                hexStroke.Color = active.Stroke
                copyButton.BackgroundColor3 = active.Surface
                copyButton.TextColor3 = active.Text
                copyStroke.Color = active.Stroke
                pasteButton.BackgroundColor3 = active.Surface
                pasteButton.TextColor3 = active.Text
                pasteStroke.Color = active.Stroke
            end)

            local hexFocused = false
            local inlineHandle = {}
            local applyColor = nil

            local function render(fire)
                color = Color3.fromHSV(hue, saturation, value)
                saturationBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
                saturationCursor.Position = UDim2.new(saturation, 0, 1 - value, 0)
                hueCursor.Position = UDim2.new(0.5, 0, hue, 0)
                alphaBar.BackgroundColor3 = color
                alphaCursor.Position = UDim2.new(0.5, 0, transparency, 0)
                chip.BackgroundColor3 = color
                chip.BackgroundTransparency = transparency
                if not hexFocused then
                    hexBox.Text = colorToHex(color)
                end
                emitChange(inlineHandle)
                if fire then
                    fireCallback(callback, color, transparency)
                end
            end

            local function rebuildRecents()
                for _, button in ipairs(recentSwatches) do
                    if button and button.Parent then
                        button:Destroy()
                    end
                end
                table.clear(recentSwatches)
                for index, hex in ipairs(recentColors) do
                    local c = hexToColor(hex)
                    if c then
                        local button = create("TextButton", {
                            Position = UDim2.fromOffset(10 + (index - 1) * 22, 212),
                            Size = UDim2.fromOffset(18, 18),
                            BackgroundColor3 = c,
                            BorderSizePixel = 0,
                            Text = "",
                            AutoButtonColor = false,
                            ZIndex = LAYERS.Popover + 1,
                        }, popup)
                        addCorner(button, 4)
                        addStroke(button, theme.Stroke, 1, 0.2)
                        addConn(button.MouseButton1Click:Connect(function()
                            applyColor(c, 0, true, true)
                        end))
                        table.insert(recentSwatches, button)
                    end
                end
            end

            local function rememberCurrent()
                local hex = colorToHex(Color3.fromHSV(hue, saturation, value))
                for index, existing in ipairs(recentColors) do
                    if existing == hex then
                        table.remove(recentColors, index)
                        break
                    end
                end
                table.insert(recentColors, 1, hex)
                while #recentColors > 8 do
                    table.remove(recentColors)
                end
                rebuildRecents()
            end

            local isOpen = false
            local closeToken = 0
            local activeDrag = nil
            local function stopDrag()
                activeDrag = nil
            end
            table.insert(dragStops, stopDrag)

            local function updateDrag()
                if not activeDrag or not isOpen or not popup.Parent then
                    stopDrag()
                    return
                end
                local rawMouse = UserInputService:GetMouseLocation()
                local inset = GuiService:GetGuiInset()
                local mouse = Vector2.new(rawMouse.X - inset.X, rawMouse.Y - inset.Y)
                if activeDrag == "hue" then
                    hue = math.clamp(
                        (mouse.Y - hueBar.AbsolutePosition.Y)
                            / math.max(hueBar.AbsoluteSize.Y, 1), 0, 1)
                elseif activeDrag == "alpha" then
                    transparency = math.clamp(
                        (mouse.Y - alphaBar.AbsolutePosition.Y)
                            / math.max(alphaBar.AbsoluteSize.Y, 1), 0, 1)
                else
                    saturation = math.clamp(
                        (mouse.X - saturationBox.AbsolutePosition.X)
                            / math.max(saturationBox.AbsoluteSize.X, 1), 0, 1)
                    value = 1 - math.clamp(
                        (mouse.Y - saturationBox.AbsolutePosition.Y)
                            / math.max(saturationBox.AbsoluteSize.Y, 1), 0, 1)
                end
                render(true)
            end

            local function startDrag(kind)
                beginDrag(alphaBar, updateDrag, stopDrag)
                activeDrag = kind
                updateDrag()
            end

            local function close()
                if not isOpen then
                    return
                end
                isOpen = false
                closeToken = closeToken + 1
                local token = closeToken
                stopDrag()
                safeTween(popup, ANIM.Fast, { Size = UDim2.fromOffset(POPUP_W, 0) })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 1 })
                local gen = generation
                task.delay(0.16, function()
                    if gen ~= generation or Window._destroyed then
                        return
                    end
                    if token == closeToken and not isOpen and popup.Parent then
                        popup.Visible = false
                    end
                end)
            end
            local popoverEntry = registerPopover(close, function()
                return isOpen
            end, function(mouse)
                return isInside(popup, mouse) or isInside(chip, mouse)
            end)

            local function open()
                closePopovers(close)
                isOpen = true
                closeToken = closeToken + 1
                local position = chip.AbsolutePosition
                local size = chip.AbsoluteSize
                local screen = screenGui.AbsoluteSize
                local x = math.clamp(
                    position.X + size.X - POPUP_W, 8,
                    math.max(8, screen.X - POPUP_W - 8))
                local y = position.Y + size.Y + 6
                if y + POPUP_H > screen.Y - 8 then
                    y = math.max(8, position.Y - POPUP_H - 6)
                end
                popup.Position = UDim2.fromOffset(x, y)
                popup.Size = UDim2.fromOffset(POPUP_W, 0)
                popup.Visible = true
                safeTween(popup, ANIM.Normal, { Size = UDim2.fromOffset(POPUP_W, POPUP_H) })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 0 })
            end

            addConn(chip.MouseButton1Click:Connect(function()
                if isOpen then
                    close()
                else
                    open()
                end
            end))

            local function addHitbox(x, y, width, height, kind)
                local hitbox = create("TextButton", {
                    Position = UDim2.fromOffset(x, y),
                    Size = UDim2.fromOffset(width, height),
                    BackgroundTransparency = 1,
                    Text = "",
                    Active = false,
                    AutoButtonColor = false,
                    ZIndex = LAYERS.Popover + 3,
                }, popup)
                addConn(hitbox.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch then
                        startDrag(kind)
                    end
                end))
            end
            addHitbox(10, 10, 140, 140, "saturation")
            addHitbox(156, 10, 12, 140, "hue")
            addHitbox(174, 10, 12, 140, "alpha")

            -- Preset swatches.
            for index, hex in ipairs(PRESET_HEX) do
                local preset = hexToColor(hex)
                if preset then
                    local button = create("TextButton", {
                        Position = UDim2.fromOffset(10 + (index - 1) * 24, 184),
                        Size = UDim2.fromOffset(20, 20),
                        BackgroundColor3 = preset,
                        BorderSizePixel = 0,
                        Text = "",
                        AutoButtonColor = false,
                        ZIndex = LAYERS.Popover + 1,
                    }, popup)
                    addCorner(button, 4)
                    addStroke(button, theme.Stroke, 1, 0.2)
                    addConn(button.MouseButton1Click:Connect(function()
                        applyColor(preset, 0, true, true)
                    end))
                end
            end

            addConn(hexBox.Focused:Connect(function()
                hexFocused = true
                hexBox.Text = colorToHex(Color3.fromHSV(hue, saturation, value))
            end))
            addConn(hexBox.FocusLost:Connect(function()
                hexFocused = false
                local parsedColor, parsedTransparency = parseHexColor(hexBox.Text)
                if parsedColor then
                    applyColor(parsedColor, parsedTransparency, true, true)
                else
                    hexBox.Text = colorToHex(Color3.fromHSV(hue, saturation, value))
                end
            end))

            addConn(copyButton.MouseButton1Click:Connect(function()
                local c = Color3.fromHSV(hue, saturation, value)
                local hex = colorToHex(c)
                if transparency > 0 then
                    hex = hex .. string.format("%02X", clampChannel((1 - transparency) * 255))
                end
                copyToClipboard(hex)
                copyButton.Text = "Copied"
                local gen = generation
                task.delay(1, function()
                    if Window._destroyed or gen ~= generation then
                        return
                    end
                    if copyButton.Parent then
                        copyButton.Text = "Copy"
                    end
                end)
            end))
            addConn(pasteButton.MouseButton1Click:Connect(function()
                if type(env.ReadClipboard) ~= "function" then
                    return
                end
                local ok, clip = pcall(env.ReadClipboard)
                if not ok or type(clip) ~= "string" then
                    return
                end
                local parsedColor, parsedTransparency = parseHexColor(clip)
                if parsedColor then
                    applyColor(parsedColor, parsedTransparency or 0, true, true)
                end
            end))

            applyColor = function(value, nextTransparency, fire, remember)
                if type(value) == "string" then
                    local parsedColor, parsedTransparency = parseHexColor(value)
                    if not parsedColor then
                        return false
                    end
                    value = parsedColor
                    if nextTransparency == nil then
                        nextTransparency = parsedTransparency
                    end
                end
                if typeof(value) ~= "Color3" then
                    return false
                end
                hue, saturation, value = value:ToHSV()
                if nextTransparency ~= nil then
                    transparency = math.clamp(finiteNumber(nextTransparency) or 0, 0, 1)
                end
                if remember then
                    rememberCurrent()
                end
                render(fire == true)
                return true
            end

            render(false)
            rebuildRecents()

            inlineHandle.Set = function(a, b, c)
                local value, silent
                if a == inlineHandle then
                    value, silent = b, c
                else
                    value, silent = a, b
                end
                return applyColor(value, nil, silent ~= true, true)
            end
            inlineHandle.Get = function()
                return Color3.fromHSV(hue, saturation, value)
            end
            inlineHandle.GetTransparency = function()
                return transparency
            end
            inlineHandle.SetTransparency = function(a, b, c)
                local val, silent
                if a == inlineHandle then
                    val, silent = b, c
                else
                    val, silent = a, b
                end
                local number = finiteNumber(val)
                if number == nil then
                    return false
                end
                transparency = math.clamp(number, 0, 1)
                chip.BackgroundTransparency = transparency
                render(false)
                if silent ~= true then
                    fireCallback(callback, Color3.fromHSV(hue, saturation, value), transparency)
                end
                return true
            end
            inlineHandle.Row = chip
            inlineHandle.Instance = chip

            inlineHandle.Destroy = function(self)
                if type(close) == "function" then
                    pcall(close)
                end
                for index = #popovers, 1, -1 do
                    if popovers[index] == popoverEntry then
                        table.remove(popovers, index)
                        break
                    end
                end
                if popup and popup.Parent then
                    pcall(function()
                        popup:Destroy()
                    end)
                end
                if chip and chip.Parent then
                    pcall(function()
                        chip:Destroy()
                    end)
                end
                inlineHandle._destroyed = true
                return true
            end

            registerFlag(flag, "color", inlineHandle, type(flag) == "string" and flag ~= "" and flag or "inline")
            return inlineHandle
        end

        -- Adds AttachKeybind and AttachColorPicker to a row handle.
        -- rawset is used because wrapped handles forward writes to Instance.
        local function addInlineMethods(handle, row)
            rawset(handle, "Row", row)
            rawset(handle, "AttachKeybind", function(a, b, c, d, e)
                if a == handle then
                    return attachInlineKeybind(handle, b, c, d, e)
                end
                return attachInlineKeybind(handle, a, b, c, d)
            end)
            rawset(handle, "AttachColorPicker", function(a, b, c, d)
                if a == handle then
                    return attachInlineColor(handle, b, c, d)
                end
                return attachInlineColor(handle, a, b, c)
            end)
            return handle
        end

-- module: controls/tab.lua
        local function addSection(container, text)
            local frame = create("Frame", {
                Size = UDim2.new(1, 0, 0, 26),
                BackgroundTransparency = 1,
                LayoutOrder = nextOrder(container),
            }, container)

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

            local entry = addEntry(frame, text, true)
            return wrapInstance(frame, entry)
        end

        local function addDivider(container)
            local frame = create("Frame", {
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = theme.Stroke,
                BackgroundTransparency = 0.55,
                BorderSizePixel = 0,
                LayoutOrder = nextOrder(container),
            }, container)
            bindTheme(function(active)
                frame.BackgroundColor3 = active.Stroke
            end)
            local entry = addEntry(frame, "", true)
            return wrapInstance(frame, entry)
        end

        -- Small copy button with a short "Copied" confirmation.
        local function makeCopyButton(parent, getText, position, anchorPoint)
            local button = create("TextButton", {
                AnchorPoint = anchorPoint or Vector2.new(1, 0),
                Position = position,
                Size = UDim2.fromOffset(44, 18),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                Font = FONT_MEDIUM,
                Text = "Copy",
                TextSize = 10,
                TextColor3 = theme.Text,
                AutoButtonColor = false,
                ZIndex = 2,
            }, parent)
            addCorner(button, 4)
            local stroke = addStroke(button, theme.Stroke, 1, 0.4)
            bindTheme(function(active)
                button.BackgroundColor3 = active.SurfaceAlt
                button.TextColor3 = active.Text
                stroke.Color = active.Stroke
            end)
            local token = 0
            addConn(button.MouseButton1Click:Connect(function()
                copyToClipboard(getText())
                token = token + 1
                local current = token
                button.Text = "Copied"
                local gen = generation
                task.delay(1, function()
                    if Window._destroyed or gen ~= generation then
                        return
                    end
                    if current == token and button.Parent then
                        button.Text = "Copy"
                    end
                end)
            end))
            return button
        end

        local function addLabel(container, text, richText, copyable)
            local hasCopy = copyable == true and type(env.SetClipboard) == "function"
            local displayText = tostring(text)
            local label = create("TextLabel", {
                Size = UDim2.new(1, hasCopy and -54 or 0, 0, 20),
                BackgroundTransparency = 1,
                Font = FONT_MEDIUM,
                RichText = richText == true,
                Text = displayText,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Text,
                LayoutOrder = nextOrder(container),
            }, container)
            bindTheme(function(active)
                label.TextColor3 = active.Text
            end)
            if hasCopy then
                makeCopyButton(label, function()
                    return displayText
                end, UDim2.new(1, -4, 0, 1), Vector2.new(1, 0))
            end
            local entry = addEntry(label, displayText)
            local handle = wrapInstance(label, entry)
            return addInlineMethods(handle, label)
        end

        local function addParagraph(container, text, content, richText)
            local body = tostring(content or "")
            local hasCopy = type(env.SetClipboard) == "function"
            local availableWidth = math.max(120, containerWidth(container) - (hasCopy and 118 or 82))
            local bounds = measureText(body, FONT_REGULAR, 11, availableWidth)
            local height = 34 + bounds.Y + 14

            local row = makeRow(container, height)

            local titleLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 10),
                Size = UDim2.new(1, hasCopy and -64 or -24, 0, 14),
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
                RichText = richText == true,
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

            if hasCopy then
                makeCopyButton(row, function()
                    return body
                end, UDim2.new(1, -12, 0, 9), Vector2.new(1, 0))
            end

            local function updateParagraphWidth()
                local width = math.max(120, containerWidth(container) - (hasCopy and 118 or 82))
                local newBounds = measureText(body, FONT_REGULAR, 11, width)
                row.Size = UDim2.new(1, 0, 0, 34 + newBounds.Y + 14)
                bodyLabel.Size = UDim2.new(1, -24, 0, newBounds.Y + 2)
            end
            table.insert(resizeListeners, updateParagraphWidth)

            local entry = addEntry(row, tostring(text) .. " " .. body)
            return wrapInstance(row, entry)
        end

        local function addButton(container, text, callback, description, style)
            local primary = style == "primary"
            local button = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 34),
                BackgroundColor3 = primary and theme.Accent or theme.SurfaceAlt,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                LayoutOrder = nextOrder(container),
            }, container)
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

            local hovered = false
            bindTheme(function(active)
                button.BackgroundColor3 = primary and active.Accent
                    or (hovered and shiftColor(active.SurfaceAlt, 8) or active.SurfaceAlt)
                buttonStroke.Color = primary and active.Accent or active.Stroke
                buttonStroke.Transparency = hovered and (primary and 0 or 0.05)
                    or (primary and 0 or 0.25)
                label.TextColor3 = primary and Color3.new(1, 1, 1) or active.Text
            end)

            addConn(button.MouseEnter:Connect(function()
                hovered = true
                safeTween(button, ANIM.Fast, {
                    BackgroundColor3 = primary
                        and shiftColor(theme.Accent, 12)
                        or shiftColor(theme.SurfaceAlt, 8),
                })
                safeTween(buttonStroke, ANIM.Fast, { Transparency = primary and 0 or 0.05 })
            end))
            addConn(button.MouseLeave:Connect(function()
                hovered = false
                safeTween(button, ANIM.Fast, {
                    BackgroundColor3 = primary and theme.Accent or theme.SurfaceAlt,
                })
                safeTween(buttonStroke, ANIM.Fast, { Transparency = primary and 0 or 0.25 })
            end))
            addConn(button.MouseButton1Click:Connect(function()
                fireCallback(callback)
            end))

            attachTooltip(button, description)
            local entry = addEntry(button, text, false, description)
            return wrapInstance(button, entry)
        end

-- module: controls/toggle.lua
        local function addToggle(container, text, default, callback, description, stateLabels, flag)
            local key = tostring(text)
            local enabled = default == true
            local handle = nil

            local row, rowStroke = makeRow(container, 46, "TextButton")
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
                    label.Text = stateLabels .. (enabled and " - On" or " - Off")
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
                if handle then
                    emitChange(handle)
                end
                if fire then
                    fireCallback(callback, enabled)
                end
            end

            bindTheme(function(active)
                switch.BackgroundColor3 = enabled and active.Accent or active.SurfaceAlt
            end)

            bindHover(row, rowStroke)
            addConn(row.MouseButton1Click:Connect(function()
                setState(not enabled, true)
            end))

            attachTooltip(row, description)
            syncLabels()
            local entry = addEntry(row, key, false, description)

            if fireOnInit then
                fireCallback(callback, enabled)
            end

            handle = {
                Set = function(a, b, c)
                    local state, silent
                    if a == handle then
                        state, silent = b, c
                    else
                        state, silent = a, b
                    end
                    setState(state == true, silent ~= true)
                end,
                Get = function()
                    return enabled
                end,
                Row = row,
                Destroy = function(self)
                    if row and row.Parent then
                        pcall(function()
                            row:Destroy()
                        end)
                    end
                    handle._destroyed = true
                    return true
                end,
            }
            attachVisibility(handle, entry)
            addInlineMethods(handle, row)
            registerFlag(flag, "toggle", handle, name)
            return handle
        end

-- module: controls/slider.lua
        local function addSlider(container, text, min, max, default, callback, description, step, format, flag)
            local key = tostring(text)
            min = finiteNumber(min) or 0
            max = finiteNumber(max) or 100
            if min > max then
                min, max = max, min
            end

            step = finiteNumber(step)
            if step and step <= 0 then
                step = nil
            end

            local startValue = finiteNumber(default) or min
            local value = math.clamp(roundTo(startValue, step) or startValue, min, max)
            local handle = nil

            local row = makeRow(container, 58)
            local label = makeRowTitle(row, key, 90)
            label.Size = UDim2.new(1, -110, 0, 16)
            label.Position = UDim2.fromOffset(12, 11)
            label.TextYAlignment = Enum.TextYAlignment.Top

            local setValue
            local editingValue = false
            local valueLabel = create("TextBox", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(1, -96, 0, 11),
                Size = UDim2.fromOffset(84, 16),
                Font = FONT_MEDIUM,
                Text = formatNumber(value, format),
                PlaceholderText = "",
                TextEditable = true,
                ClearTextOnFocus = false,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = theme.Accent,
                ZIndex = 3,
            }, row)
            bindTheme(function(active)
                valueLabel.TextColor3 = editingValue and active.Text or active.Accent
            end)
            -- Type an exact number into the value label and press Enter
            -- or click away. Invalid text restores the current value.
            addConn(valueLabel.Focused:Connect(function()
                editingValue = true
                valueLabel.TextColor3 = theme.Text
                valueLabel.Text = tostring(value)
            end))
            addConn(valueLabel.FocusLost:Connect(function()
                local parsed = finiteNumber(valueLabel.Text)
                editingValue = false
                valueLabel.TextColor3 = theme.Accent
                if parsed ~= nil and parsed ~= value then
                    setValue(parsed, true)
                else
                    valueLabel.Text = formatNumber(value, format)
                end
            end))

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
                -- On touch screens the slider gets a taller hit area.
                Position = UDim2.fromOffset(12, isMobile and 24 or 31),
                Size = UDim2.new(1, -24, 0, isMobile and 30 or 18),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                -- Active = false lets the parent ScrollingFrame keep touch
                -- scrolling. InputBegan still fires for the hit test.
                Active = false,
            }, row)

            setValue = function(newValue, fire)
                local candidate = finiteNumber(newValue)
                if candidate == nil then
                    candidate = value
                end
                value = math.clamp(roundTo(candidate, step) or candidate, min, max)
                local alpha = (max == min) and 0 or (value - min) / (max - min)
                if not editingValue then
                    valueLabel.Text = formatNumber(value, format)
                end
                fill.Size = UDim2.new(alpha, 0, 1, 0)
                knob.Position = UDim2.new(alpha, 0, 0.5, 0)
                if handle then
                    emitChange(handle)
                end
                if fire then
                    fireCallback(callback, value)
                end
            end

            local dragging = false
            local function stopSliderDrag()
                if dragging then
                    dragging = false
                    safeTween(knob, ANIM.Fast, { Size = UDim2.fromOffset(2, 12) })
                end
            end
            table.insert(dragStops, stopSliderDrag)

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

            -- Drags go through the one window-level drag controller.
            -- Releases outside the window are caught by the same controller.
            addConn(hitbox.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                beginDrag(hitbox, function(changed)
                    if dragging then
                        updateFromInput(changed)
                    end
                end, stopSliderDrag)
                dragging = true
                updateFromInput(input)
                safeTween(knob, ANIM.Fast, { Size = UDim2.fromOffset(4, 14) })
            end))

            setValue(value, false)
            attachTooltip(row, description)
            local entry = addEntry(row, key, false, description)

            if fireOnInit then
                fireCallback(callback, value)
            end

            handle = {
                Set = function(a, b, c)
                    local newValue, silent
                    if a == handle then
                        newValue, silent = b, c
                    else
                        newValue, silent = a, b
                    end
                    setValue(newValue, silent ~= true)
                end,
                Get = function()
                    return value
                end,
                Row = row,
                Destroy = function(self)
                    for index = #dragStops, 1, -1 do
                        if dragStops[index] == stopSliderDrag then
                            table.remove(dragStops, index)
                            break
                        end
                    end
                    if row and row.Parent then
                        pcall(function()
                            row:Destroy()
                        end)
                    end
                    handle._destroyed = true
                    return true
                end,
            }
            attachVisibility(handle, entry)
            registerFlag(flag, "slider", handle, name)
            return handle
        end

-- module: controls/dropdown.lua
        -- Pass true (or { Multi = true }) as the fifth argument to enable
        -- multi-select. The callback then receives a map of active values,
        -- for example { ["Option A"] = true, ["Option B"] = true }.
        local function addDropdown(container, text, options, callback, description, multiSelect, flag)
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

            local function optionExists(value)
                for _, item in ipairs(items) do
                    if item == value then
                        return true
                    end
                end
                return false
            end

            local multi = multiSelect == true
                or (type(multiSelect) == "table" and multiSelect.Multi == true)
            local selected = multi and nil or items[1]
            local selectedMap = {}

            local function copySelection()
                local copy = {}
                for option, active in pairs(selectedMap) do
                    if active then
                        copy[option] = true
                    end
                end
                return copy
            end

            local function getSelectionList()
                local list = {}
                for _, item in ipairs(items) do
                    if selectedMap[item] then
                        table.insert(list, item)
                    end
                end
                return list
            end

            local function normalizeSelection(value)
                local nextMap = {}
                if type(value) == "table" then
                    for first, second in pairs(value) do
                        if type(first) == "number" and type(second) == "string" then
                            if optionExists(second) then
                                nextMap[second] = true
                            end
                        elseif type(first) == "string" and second == true then
                            if optionExists(first) then
                                nextMap[first] = true
                            end
                        end
                    end
                elseif type(value) == "string" and optionExists(value) then
                    nextMap[value] = true
                end
                return nextMap
            end

            local dropdownHeight = isMobile and 32 or 26
            local row = makeRow(container, isMobile and 54 or 46)
            makeRowTitle(row, key, 158)

            local button = create("TextButton", {
                Position = UDim2.new(1, -146, 0.5, -dropdownHeight * 0.5),
                Size = UDim2.fromOffset(134, dropdownHeight),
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
                Text = multi and "None" or selected,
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

            local dropdownHovered = false
            bindTheme(function(active)
                button.BackgroundColor3 = dropdownHovered
                    and shiftColor(active.SurfaceAlt, 7)
                    or active.SurfaceAlt
                buttonStroke.Color = active.Stroke
                buttonLabel.TextColor3 = active.Text
                chevronLeft.BackgroundColor3 = active.Muted
                chevronRight.BackgroundColor3 = active.Muted
            end)

            addConn(button.MouseEnter:Connect(function()
                dropdownHovered = true
                safeTween(button, ANIM.Fast, {
                    BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7),
                })
            end))
            addConn(button.MouseLeave:Connect(function()
                dropdownHovered = false
                safeTween(button, ANIM.Fast, { BackgroundColor3 = theme.SurfaceAlt })
            end))

            local POPUP_W = 150
            local headerHeight = isMobile and 32 or 28
            local popup = create("Frame", {
                Name = "DropdownPopup",
                Size = UDim2.fromOffset(POPUP_W, 0),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Visible = false,
                ZIndex = LAYERS.Popover,
            }, screenGui)
            table.insert(ownedInstances, popup)
            addCorner(popup, 8)
            local popupStroke = addStroke(popup, theme.Stroke, 1, 0)

            -- Live search box at the top of the popup.
            local searchBox = create("TextBox", {
                Position = UDim2.fromOffset(6, 6),
                Size = UDim2.new(1, multi and -68 or -12, 0, headerHeight - 8),
                BackgroundColor3 = theme.Surface,
                BorderSizePixel = 0,
                Font = FONT_REGULAR,
                Text = "",
                PlaceholderText = "Search",
                PlaceholderColor3 = theme.Muted,
                TextEditable = true,
                ClearTextOnFocus = false,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Text,
                ZIndex = LAYERS.Popover + 1,
            }, popup)
            addCorner(searchBox, 5)
            create("UIPadding", {
                PaddingLeft = UDim.new(0, 5),
                PaddingRight = UDim.new(0, 5),
            }, searchBox)
            local searchStroke = addStroke(searchBox, theme.Stroke, 1, 0.4)

            local selectAllButton = nil
            local clearAllButton = nil
            if multi then
                local function makeActionButton(x, width, labelText)
                    local button = create("TextButton", {
                        Position = UDim2.new(1, x, 0, 6),
                        Size = UDim2.fromOffset(width, headerHeight - 8),
                        BackgroundColor3 = theme.Surface,
                        BorderSizePixel = 0,
                        Font = FONT_MEDIUM,
                        Text = labelText,
                        TextSize = 9,
                        TextColor3 = theme.Muted,
                        AutoButtonColor = false,
                        ZIndex = LAYERS.Popover + 1,
                    }, popup)
                    addCorner(button, 5)
                    addStroke(button, theme.Stroke, 1, 0.4)
                    return button
                end
                selectAllButton = makeActionButton(-60, 28, "All")
                clearAllButton = makeActionButton(-29, 24, "Clr")
            end

            local list = create("ScrollingFrame", {
                Position = UDim2.fromOffset(4, headerHeight),
                Size = UDim2.new(1, -8, 1, -(headerHeight + 4)),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 2,
                ScrollBarImageColor3 = theme.Stroke,
                ScrollBarImageTransparency = 0.3,
                ZIndex = LAYERS.Popover + 1,
            }, popup)
            create("UIListLayout", {
                Padding = UDim.new(0, 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, list)

            bindTheme(function(active)
                popup.BackgroundColor3 = active.SurfaceAlt
                popupStroke.Color = active.Stroke
                list.ScrollBarImageColor3 = active.Stroke
                searchBox.BackgroundColor3 = active.Surface
                searchBox.TextColor3 = active.Text
                searchBox.PlaceholderColor3 = active.Muted
                searchStroke.Color = active.Stroke
                if selectAllButton then
                    selectAllButton.BackgroundColor3 = active.Surface
                    selectAllButton.TextColor3 = active.Muted
                end
                if clearAllButton then
                    clearAllButton.BackgroundColor3 = active.Surface
                    clearAllButton.TextColor3 = active.Muted
                end
            end)

            local optionButtons = {}
            local query = ""

            local playersHooked = false
            local function pruneSelection()
                if multi then
                    local nextMap = {}
                    for _, item in ipairs(items) do
                        if selectedMap[item] then
                            nextMap[item] = true
                        end
                    end
                    selectedMap = nextMap
                else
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
                end
            end

            local function hookPlayers()
                if playersHooked then
                    return
                end
                playersHooked = true
                addConn(Players.PlayerAdded:Connect(function()
                    if handle then
                        handle:RefreshPlayers(true)
                    end
                end))
                addConn(Players.PlayerRemoving:Connect(function()
                    if handle then
                        handle:RefreshPlayers(true)
                    end
                end))
            end
            local handle = nil

            local function filteredItems()
                if query == "" then
                    return items
                end
                local out = {}
                for _, item in ipairs(items) do
                    if item:lower():find(query, 1, true) then
                        table.insert(out, item)
                    end
                end
                return out
            end

            local function isOptionSelected(value)
                if multi then
                    return selectedMap[value] == true
                end
                return value == selected
            end

            local function updateLabel()
                if multi then
                    local list = getSelectionList()
                    if #list == 0 then
                        buttonLabel.Text = "None"
                    elseif #list <= 2 then
                        buttonLabel.Text = table.concat(list, ", ")
                    else
                        buttonLabel.Text = table.concat(list, ", ", 1, 2)
                            .. " +" .. tostring(#list - 2)
                    end
                else
                    buttonLabel.Text = tostring(selected)
                end
            end

            local function refreshOptions()
                for _, entry in ipairs(optionButtons) do
                    local isSelected = isOptionSelected(entry.value)
                    if isSelected then
                        entry.label.TextColor3 = theme.Accent
                        entry.button.BackgroundColor3 = shiftColor(theme.SurfaceAlt, 10)
                        entry.button.BackgroundTransparency = 0
                    elseif entry.hovered then
                        entry.label.TextColor3 = theme.Text
                        entry.button.BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7)
                        entry.button.BackgroundTransparency = 0
                    else
                        entry.label.TextColor3 = theme.Muted
                        entry.button.BackgroundColor3 = theme.SurfaceAlt
                        entry.button.BackgroundTransparency = 1
                    end
                end
            end

            local isOpen = false
            local closeToken = 0
            local rebuildOptions
            local function close()
                if not isOpen then
                    return
                end
                isOpen = false
                closeToken = closeToken + 1
                local token = closeToken
                safeTween(popup, ANIM.Fast, { Size = UDim2.fromOffset(150, 0) })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 1 })
                safeTween(chevron, ANIM.Fast, { Rotation = 0 })
                safeTween(buttonStroke, ANIM.Fast, { Color = theme.Stroke, Transparency = 0.2 })
                if query ~= "" or searchBox.Text ~= "" then
                    query = ""
                    searchBox.Text = ""
                    rebuildOptions()
                end
                local gen = generation
                task.delay(0.16, function()
                    if gen ~= generation or Window._destroyed then
                        return
                    end
                    if token == closeToken and not isOpen and popup.Parent then
                        popup.Visible = false
                    end
                end)
            end
            local popoverEntry = registerPopover(close, function()
                return isOpen
            end, function(mouse)
                return isInside(popup, mouse) or isInside(button, mouse)
            end)

            local function open()
                closePopovers(close)
                isOpen = true
                closeToken = closeToken + 1

                local position = button.AbsolutePosition
                local size = button.AbsoluteSize
                -- Touch screens get taller option rows (minimum hit target ~40px).
                local optionHeight = isMobile and 40 or 26
                local shownCount = #filteredItems()
                local wanted = math.min(
                    shownCount * (optionHeight + 2) + headerHeight + 6,
                    isMobile and 260 or 200
                )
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
                popup.Size = UDim2.fromOffset(POPUP_W, 0)
                popup.Visible = true
                safeTween(popup, ANIM.Fast, { Size = UDim2.fromOffset(POPUP_W, wanted) })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 0 })
                safeTween(chevron, ANIM.Normal, { Rotation = 180 })
                safeTween(buttonStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })
            end

            local function resizePopup()
                if not isOpen then
                    return
                end
                local optionHeight = isMobile and 40 or 26
                local shownCount = #filteredItems()
                local height = math.min(
                    shownCount * (optionHeight + 2) + headerHeight + 6,
                    isMobile and 260 or 200
                )
                safeTween(popup, ANIM.Fast, { Size = UDim2.fromOffset(POPUP_W, height) })
            end

            addConn(button.MouseButton1Click:Connect(function()
                if isOpen then
                    close()
                else
                    open()
                end
            end))

            local function buildOption(option, index)
                local optionButton = create("TextButton", {
                    Name = "Option_" .. tostring(index),
                    Size = UDim2.new(1, 0, 0, isMobile and 40 or 26),
                    BackgroundColor3 = theme.SurfaceAlt,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = "",
                    AutoButtonColor = false,
                    LayoutOrder = index,
                    ZIndex = LAYERS.Popover + 2,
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
                    ZIndex = LAYERS.Popover + 3,
                }, optionButton)

                local optionEntry = {
                    button = optionButton,
                    label = optionLabel,
                    value = option,
                    hovered = false,
                }
                addConn(optionButton.MouseEnter:Connect(function()
                    optionEntry.hovered = true
                    if not isOptionSelected(option) then
                        safeTween(optionButton, ANIM.Fast, {
                            BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7),
                            BackgroundTransparency = 0,
                        })
                        safeTween(optionLabel, ANIM.Fast, { TextColor3 = theme.Text })
                    end
                end))
                addConn(optionButton.MouseLeave:Connect(function()
                    optionEntry.hovered = false
                    if not isOptionSelected(option) then
                        safeTween(optionButton, ANIM.Fast, { BackgroundTransparency = 1 })
                        safeTween(optionLabel, ANIM.Fast, { TextColor3 = theme.Muted })
                    end
                end))

                addConn(optionButton.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        if multi then
                            selectedMap[option] = not selectedMap[option] or nil
                            updateLabel()
                            refreshOptions()
                            if handle then
                                emitChange(handle)
                            end
                            fireCallback(callback, copySelection())
                        else
                            selected = option
                            updateLabel()
                            refreshOptions()
                            close()
                            if handle then
                                emitChange(handle)
                            end
                            fireCallback(callback, selected)
                        end
                    end
                end))

                table.insert(optionButtons, optionEntry)
            end

            -- rebuildOptions is called from close(), which is defined first.
            rebuildOptions = function()
                for _, entry in ipairs(optionButtons) do
                    if entry.button and entry.button.Parent then
                        entry.button:Destroy()
                    end
                end
                table.clear(optionButtons)
                local visibleItems = filteredItems()
                for index, option in ipairs(visibleItems) do
                    buildOption(option, index)
                end
                if #visibleItems == 0 then
                    local emptyLabel = create("TextLabel", {
                        Name = "EmptyLabel",
                        Size = UDim2.new(1, 0, 0, 26),
                        BackgroundTransparency = 1,
                        Font = FONT_REGULAR,
                        Text = "No results",
                        TextSize = 10,
                        TextColor3 = theme.Muted,
                        ZIndex = LAYERS.Popover + 2,
                    }, list)
                    table.insert(optionButtons, {
                        button = emptyLabel,
                        label = emptyLabel,
                        value = nil,
                        hovered = false,
                        placeholder = true,
                    })
                end
                refreshOptions()
                updateLabel()
            end

            rebuildOptions()

            addConn(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                query = searchBox.Text:lower()
                rebuildOptions()
                resizePopup()
            end))
            addConn(searchBox.Focused:Connect(function()
                safeTween(searchStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })
            end))
            addConn(searchBox.FocusLost:Connect(function()
                safeTween(searchStroke, ANIM.Fast, { Color = theme.Stroke, Transparency = 0.4 })
            end))

            local function chooseSelection(nextMap, silent)
                selectedMap = nextMap
                updateLabel()
                refreshOptions()
                if handle then
                    emitChange(handle)
                end
                if not silent then
                    fireCallback(callback, copySelection())
                end
            end

            if selectAllButton then
                addConn(selectAllButton.MouseButton1Click:Connect(function()
                    local nextMap = {}
                    for _, item in ipairs(items) do
                        nextMap[item] = true
                    end
                    chooseSelection(nextMap, false)
                end))
            end
            if clearAllButton then
                addConn(clearAllButton.MouseButton1Click:Connect(function()
                    chooseSelection({}, false)
                end))
            end
            bindTheme(function(active)
                -- Re-apply selected and hovered option looks after SetTheme.
                button.BackgroundColor3 = dropdownHovered
                    and shiftColor(active.SurfaceAlt, 7)
                    or active.SurfaceAlt
                refreshOptions()
            end)

            handle = {
                Set = function(a, b, c)
                    local value, silent
                    if a == handle then
                        value, silent = b, c
                    else
                        value, silent = a, b
                    end

                    if multi then
                        selectedMap = normalizeSelection(value)
                        updateLabel()
                        refreshOptions()
                        emitChange(handle)
                        if not silent then
                            fireCallback(callback, copySelection())
                        end
                        return true
                    end

                    local wanted = tostring(value)
                    if not optionExists(wanted) then
                        return false
                    end
                    selected = wanted
                    updateLabel()
                    refreshOptions()
                    emitChange(handle)
                    if not silent then
                        fireCallback(callback, selected)
                    end
                    return true
                end,
                Get = function()
                    if multi then
                        return copySelection()
                    end
                    return selected
                end,
                IsSelected = function(a, b)
                    local option = a == handle and b or a
                    return isOptionSelected(tostring(option))
                end,
                GetSelected = function()
                    if multi then
                        return getSelectionList()
                    end
                    return selected and { selected } or {}
                end,
                SetOptions = function(a, b, c)
                    local list, silent
                    if a == handle then
                        list, silent = b, c
                    else
                        list, silent = a, b
                    end

                    if type(list) ~= "table" then
                        warn(
                            "[XELIB] SetOptions ignored: expected a table of options, got "
                                .. type(list)
                        )
                        return false
                    end
                    local nextItems = {}
                    for _, option in ipairs(list) do
                        table.insert(nextItems, tostring(option))
                    end
                    if #nextItems == 0 then
                        warn("[XELIB] SetOptions got an empty list; using 'None'")
                        nextItems = { "None" }
                    end
                    items = nextItems

                    pruneSelection()

                    rebuildOptions()
                    if isOpen then
                        close()
                    end
                    emitChange(handle)
                    if not silent then
                        fireCallback(callback, multi and copySelection() or selected)
                    end
                end,
                SetValues = function(a, b, c)
                    local values, silent
                    if a == handle then
                        values, silent = b, c
                    else
                        values, silent = a, b
                    end
                    if not multi then
                        return handle.Set(handle, values, silent)
                    end
                    selectedMap = normalizeSelection(values)
                    updateLabel()
                    refreshOptions()
                    emitChange(handle)
                    if not silent then
                        fireCallback(callback, copySelection())
                    end
                    return true
                end,
                Clear = function(a, b)
                    local silent
                    if a == handle then
                        silent = b
                    else
                        silent = a
                    end
                    if multi then
                        selectedMap = {}
                    else
                        selected = items[1]
                    end
                    updateLabel()
                    refreshOptions()
                    emitChange(handle)
                    if not silent then
                        fireCallback(callback, multi and copySelection() or selected)
                    end
                    return true
                end,
                SelectAll = function(a, b)
                    local silent
                    if a == handle then
                        silent = b
                    else
                        silent = a
                    end
                    if multi then
                        local nextMap = {}
                        for _, item in ipairs(items) do
                            nextMap[item] = true
                        end
                        chooseSelection(nextMap, silent == true)
                    end
                    return multi
                end,
                -- Fills the dropdown with the current Players list.
                RefreshPlayers = function(a, b)
                    local silent
                    if a == handle then
                        silent = b
                    else
                        silent = a
                    end
                    local names = {}
                    for _, player in ipairs(Players:GetPlayers()) do
                        table.insert(names, player.Name)
                    end
                    if #names == 0 then
                        names = { "None" }
                    end
                    table.sort(names)
                    items = names
                    pruneSelection()
                    hookPlayers()
                    rebuildOptions()
                    if isOpen then
                        close()
                    end
                    updateLabel()
                    emitChange(handle)
                    if silent ~= true then
                        fireCallback(callback, multi and copySelection() or selected)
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
                Multi = multi,
                Row = row,
                Destroy = function(self)
                    if type(close) == "function" then
                        pcall(close)
                    end
                    for index = #popovers, 1, -1 do
                        if popovers[index] == popoverEntry then
                            table.remove(popovers, index)
                            break
                        end
                    end
                    if popup and popup.Parent then
                        pcall(function()
                            popup:Destroy()
                        end)
                    end
                    if row and row.Parent then
                        pcall(function()
                            row:Destroy()
                        end)
                    end
                    handle._destroyed = true
                    return true
                end,
            }

            attachTooltip(row, description)
            local entry = addEntry(row, key, false, description)
            attachVisibility(handle, entry)
            registerFlag(flag, "dropdown", handle, name)

            if fireOnInit then
                fireCallback(callback, multi and copySelection() or selected)
            end

            return handle
        end

-- module: controls/input.lua
        local function addInput(container, text, default, callback, description, flag)
            local key = tostring(text)
            local current = tostring(default or "")
            local committed = current
            local handle = nil

            -- Touch screens get a taller box and row for easier tapping.
            local boxHeight = isMobile and 34 or 26
            local row = makeRow(container, isMobile and 54 or 46)
            makeRowTitle(row, key, 166)

            local boxFocused = false
            local box = create("TextBox", {
                Position = UDim2.new(1, -150, 0.5, -boxHeight * 0.5),
                Size = UDim2.fromOffset(138, boxHeight),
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
                Selectable = true,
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
                if boxFocused then
                    boxStroke.Color = active.Accent
                    boxStroke.Transparency = 0
                else
                    boxStroke.Color = active.Stroke
                    boxStroke.Transparency = 0.2
                end
            end)

            addConn(box.Focused:Connect(function()
                boxFocused = true
                safeTween(boxStroke, ANIM.Fast, { Color = theme.Accent, Transparency = 0 })
            end))
            addConn(box.FocusLost:Connect(function(enterPressed)
                current = box.Text
                boxFocused = false
                boxStroke.Color = theme.Stroke
                boxStroke.Transparency = 0.2
                -- Always release focus cleanly, including on touch devices.
                pcall(function()
                    box:ReleaseFocus()
                end)
                if handle then
                    emitChange(handle)
                end
                -- Fire on Enter, or when the text changed and focus left.
                if enterPressed or current ~= committed then
                    committed = current
                    fireCallback(callback, current, enterPressed)
                end
            end))

            local function setText(newText, silent)
                current = tostring(newText or "")
                committed = current
                box.Text = current
                if handle then
                    emitChange(handle)
                end
                if not silent then
                    fireCallback(callback, current, false)
                end
            end

            attachTooltip(row, description)
            local entry = addEntry(row, key, false, description)

            if fireOnInit then
                fireCallback(callback, current)
            end

            handle = {
                Set = function(a, b, c)
                    local newText, silent
                    if a == handle then
                        newText, silent = b, c
                    else
                        newText, silent = a, b
                    end
                    setText(newText, silent == true)
                end,
                Get = function()
                    return current
                end,
                Row = row,
                Destroy = function(self)
                    if row and row.Parent then
                        pcall(function()
                            row:Destroy()
                        end)
                    end
                    handle._destroyed = true
                    return true
                end,
            }
            attachVisibility(handle, entry)
            registerFlag(flag, "input", handle, name)
            return handle
        end

-- module: controls/keybind.lua
        local function addKeybind(container, text, defaultKey, callback, description, mode, flag)
            local key = tostring(text)
            local currentKey = defaultKey
            mode = normalizeKeybindMode(mode)
            local active = false
            local handle = nil
            currentKey = resolveKeybindKey(currentKey)

            local row = makeRow(container, 46)
            makeRowTitle(row, key, 176)

            local button = create("TextButton", {
                Position = UDim2.new(1, -128, 0.5, -13),
                Size = UDim2.fromOffset(78, 26),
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
                Text = keybindKeyName(currentKey),
                TextSize = 11,
                TextColor3 = theme.Text,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 3,
            }, button)

            -- Small mode chip on the row: Toggle -> Hold -> Always.
            local modeButton = create("TextButton", {
                Position = UDim2.new(1, -44, 0.5, -13),
                Size = UDim2.fromOffset(38, 26),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
            }, row)
            addCorner(modeButton, 6)
            local modeStroke = addStroke(modeButton, theme.Stroke, 1, 0.2)
            local modeLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Font = FONT_MEDIUM,
                Text = "Tog",
                TextSize = 9,
                TextColor3 = theme.Muted,
                ZIndex = 3,
            }, modeButton)

            local function shortMode(value)
                if value == "Hold" then
                    return "Hold"
                elseif value == "Always" then
                    return "All"
                end
                return "Tog"
            end

            local listening = false
            local buttonHovered = false

            -- Shows listening, active (Hold/Toggle) and hover states on the
            -- row button itself. bindTheme calls this again on theme changes.
            local function applyStyle()
                if listening then
                    button.BackgroundColor3 = shiftColor(theme.SurfaceAlt, 10)
                    button.BackgroundTransparency = 0
                    buttonStroke.Color = theme.Accent
                    buttonStroke.Transparency = 0
                    label.TextColor3 = theme.Accent
                elseif active then
                    button.BackgroundColor3 = theme.Accent:Lerp(theme.SurfaceAlt, 0.55)
                    button.BackgroundTransparency = 0
                    buttonStroke.Color = theme.Accent
                    buttonStroke.Transparency = 0.2
                    label.TextColor3 = theme.Accent
                elseif buttonHovered then
                    button.BackgroundColor3 = shiftColor(theme.SurfaceAlt, 7)
                    button.BackgroundTransparency = 0
                    buttonStroke.Color = theme.Stroke
                    buttonStroke.Transparency = 0.05
                    label.TextColor3 = theme.Text
                else
                    button.BackgroundColor3 = theme.SurfaceAlt
                    button.BackgroundTransparency = 0
                    buttonStroke.Color = theme.Stroke
                    buttonStroke.Transparency = 0.2
                    label.TextColor3 = theme.Text
                end
                modeLabel.Text = shortMode(mode)
                modeButton.BackgroundColor3 = theme.SurfaceAlt
                modeStroke.Color = theme.Stroke
                modeStroke.Transparency = 0.2
                modeLabel.TextColor3 = theme.Muted
            end

            bindTheme(applyStyle)

            local function setModeValue(newMode)
                mode = normalizeKeybindMode(newMode)
                active = false
                applyStyle()
                refreshKeybindHud()
                return mode
            end

            addConn(modeButton.MouseButton1Click:Connect(function()
                if listening then
                    return
                end
                local nextMode = "Toggle"
                if mode == "Toggle" then
                    nextMode = "Hold"
                elseif mode == "Hold" then
                    nextMode = "Always"
                end
                setModeValue(nextMode)
            end))
            addConn(modeButton.MouseEnter:Connect(function()
                modeLabel.TextColor3 = theme.Text
            end))
            addConn(modeButton.MouseLeave:Connect(function()
                modeLabel.TextColor3 = theme.Muted
            end))

            -- Activation is handled by the shared input dispatcher (see end
            -- of this module). Only the capture flow keeps its own connection.

            addConn(button.MouseEnter:Connect(function()
                buttonHovered = true
                applyStyle()
            end))
            addConn(button.MouseLeave:Connect(function()
                buttonHovered = false
                applyStyle()
            end))

            addConn(button.MouseButton1Click:Connect(function()
                if listening then
                    return
                end
                listening = true
                keyCaptureCount = keyCaptureCount + 1
                label.Text = "Press a key"
                applyStyle()

                local connection
                local finished = false
                local cancelEntry = nil

                local function finish(newKey)
                    if finished then
                        return
                    end
                    finished = true
                    listening = false
                    keyCaptureCount = math.max(0, keyCaptureCount - 1)
                    if cancelEntry then
                        for index, item in ipairs(keyCaptureCancels) do
                            if item == cancelEntry then
                                table.remove(keyCaptureCancels, index)
                                break
                            end
                        end
                        cancelEntry = nil
                    end
                    if connection then
                        pcall(function()
                            connection:Disconnect()
                        end)
                        for index, item in ipairs(Window._connections) do
                            if item == connection then
                                table.remove(Window._connections, index)
                                break
                            end
                        end
                        connection = nil
                    end

                    if newKey then
                        currentKey = newKey
                    end

                    label.Text = keybindKeyName(currentKey)
                    applyStyle()

                    if newKey then
                        emitChange(handle)
                        refreshKeybindHud()
                        fireCallback(callback, newKey)
                    end
                end

                cancelEntry = function()
                    finish(nil)
                end
                table.insert(keyCaptureCancels, cancelEntry)

                connection = UserInputService.InputBegan:Connect(function(input, processed)
                    if processed then
                        return
                    end
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        -- Escape cancels capture instead of binding Escape.
                        if input.KeyCode == Enum.KeyCode.Escape
                            or input.KeyCode == Enum.KeyCode.ButtonB then
                            finish(nil)
                        elseif input.KeyCode == Enum.KeyCode.Backspace
                            or input.KeyCode == Enum.KeyCode.Delete then
                            -- Backspace or Delete clears the bind (None).
                            finish(Enum.KeyCode.Unknown)
                        else
                            finish(input.KeyCode)
                        end
                    elseif input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.MouseButton2
                        or input.UserInputType == Enum.UserInputType.MouseButton3 then
                        -- Mouse buttons are valid binds.
                        finish(input.UserInputType)
                    elseif input.UserInputType == Enum.UserInputType.Touch then
                        -- A touch tap binds to the Touch trigger.
                        finish(input.UserInputType)
                    elseif input.UserInputType == Enum.UserInputType.Gamepad1
                        and input.KeyCode ~= Enum.KeyCode.Unknown then
                        -- Gamepad buttons are valid binds. B still cancels.
                        if input.KeyCode == Enum.KeyCode.ButtonB then
                            finish(nil)
                        else
                            finish(input.KeyCode)
                        end
                    elseif input.KeyCode == Enum.KeyCode.ButtonB then
                        finish(nil)
                    end
                end)
                table.insert(Window._connections, connection)
                local captureToken = generation
                task.delay(5, function()
                    if Window._destroyed or captureToken ~= generation then
                        return
                    end
                    finish(nil)
                end)
            end))

            local function setKey(newKey, silent)
                if newKey == nil
                    or (type(newKey) == "string"
                        and (newKey == "" or newKey:lower() == "none")) then
                    newKey = Enum.KeyCode.Unknown
                elseif type(newKey) == "string" then
                    newKey = resolveKeybindKey(newKey)
                    if newKey == Enum.KeyCode.Unknown then
                        return false
                    end
                elseif typeof(newKey) ~= "EnumItem" then
                    return false
                end

                currentKey = newKey
                active = false
                label.Text = keybindKeyName(currentKey)
                applyStyle()
                emitChange(handle)
                refreshKeybindHud()
                if not silent then
                    fireCallback(callback, currentKey)
                end
                return true
            end

            local keybindListEntry = {
                label = key,
                getKey = function()
                    return currentKey
                end,
                getMode = function()
                    return mode
                end,
                getActive = function()
                    return active
                end,
            }
            table.insert(keybindList, keybindListEntry)

            -- Register in the shared input dispatcher.
            local keyEntry = {
                getKey = function()
                    return currentKey
                end,
                getMode = function()
                    return mode
                end,
                getActive = function()
                    return active
                end,
                setActive = function(value)
                    active = value == true
                end,
                isListening = function()
                    return listening
                end,
                setListening = function(value)
                    listening = value == true
                end,
                applyStyle = applyStyle,
                callback = callback,
                defaultCallback = nil,
                isInline = false,
                isVisible = function()
                    return row.Parent ~= nil and row.Visible ~= false
                end,
            }
            table.insert(keybindEntries, keyEntry)

            attachTooltip(row, description)
            local entry = addEntry(row, key, false, description)

            if fireOnInit then
                fireCallback(callback, currentKey)
            end

            handle = {
                Set = function(a, b, c)
                    local newKey, silent
                    if a == handle then
                        newKey, silent = b, c
                    else
                        newKey, silent = a, b
                    end
                    return setKey(newKey, silent == true)
                end,
                Get = function()
                    return currentKey
                end,
                SetMode = function(a, b)
                    local newMode = a == handle and b or a
                    return setModeValue(newMode)
                end,
                GetMode = function()
                    return mode
                end,
                GetActive = function()
                    return active == true
                end,
                IsActive = function()
                    return active == true
                end,
                Row = row,
                Destroy = function(self)
                    for index = #keybindList, 1, -1 do
                        if keybindList[index] == keybindListEntry then
                            table.remove(keybindList, index)
                            break
                        end
                    end
                    for index = #keybindEntries, 1, -1 do
                        if keybindEntries[index] == keyEntry then
                            table.remove(keybindEntries, index)
                            break
                        end
                    end
                    if row and row.Parent then
                        pcall(function()
                            row:Destroy()
                        end)
                    end
                    handle._destroyed = true
                    return true
                end,
            }
            attachVisibility(handle, entry)
            registerFlag(flag, "keybind", handle, name)
            refreshKeybindHud()
            return handle
        end

        -- Shared input dispatcher: one InputBegan and one InputEnded connection
        -- for every keybind, instead of one pair per bind.
        do
            table.insert(Window._connections, UserInputService.InputBegan:Connect(function(input, processed)
                if processed then
                    return
                end
                if keyCaptureCount > 0 then
                    return
                end
                for _, entry in ipairs(keybindEntries) do
                    if type(entry.isVisible) == "function" and not entry.isVisible() then
                        continue
                    end
                    if entry.isListening() then
                    else
                        local currentKey = entry.getKey()
                        if inputMatchesKey(input, currentKey) then
                            local mode = entry.getMode()
                            local target = entry.callback
                            if target == nil and entry.defaultCallback ~= nil then
                                target = entry.defaultCallback
                            end
                            if mode == "Hold" then
                                if not entry.getActive() then
                                    entry.setActive(true)
                                    refreshKeybindHud()
                                    if type(entry.applyStyle) == "function" then
                                        pcall(entry.applyStyle)
                                    end
                                    fireCallback(target, currentKey, true)
                                end
                            elseif mode == "Always" then
                                fireCallback(target, currentKey, true)
                            else
                                local nextActive = not entry.getActive()
                                entry.setActive(nextActive)
                                refreshKeybindHud()
                                if type(entry.applyStyle) == "function" then
                                    pcall(entry.applyStyle)
                                end
                                fireCallback(target, currentKey, nextActive)
                            end
                        end
                    end
                end
            end))

            table.insert(Window._connections, UserInputService.InputEnded:Connect(function(input)
                if keyCaptureCount > 0 then
                    return
                end
                for _, entry in ipairs(keybindEntries) do
                    if type(entry.isVisible) == "function" and not entry.isVisible() then
                        continue
                    end
                    if entry.isListening() then
                    else
                        local currentKey = entry.getKey()
                        if inputMatchesKey(input, currentKey) then
                            if entry.getMode() == "Hold" and entry.getActive() then
                                entry.setActive(false)
                                refreshKeybindHud()
                                if type(entry.applyStyle) == "function" then
                                    pcall(entry.applyStyle)
                                end
                                local target = entry.callback
                                if target == nil and entry.defaultCallback ~= nil then
                                    target = entry.defaultCallback
                                end
                                fireCallback(target, currentKey, false)
                            end
                        end
                    end
                end
            end))
        end

-- module: controls/colorpicker.lua
        local function addColorPicker(container, text, defaultColor, callback, description, flag)
            local key = tostring(text)
            if typeof(defaultColor) ~= "Color3" then
                defaultColor = Color3.fromRGB(255, 255, 255)
            end

            local hue, saturation, value = defaultColor:ToHSV()
            -- Transparency: 0 is opaque, 1 is fully clear. Roblox Color3 has
            -- no alpha, so the picker keeps it next to the color.
            local transparency = 0
            local handle = nil

            local row = makeRow(container, isMobile and 54 or 46)
            makeRowTitle(row, key, isMobile and 80 or 68)

            local swatchWidth = isMobile and 44 or 38
            local swatchHeight = isMobile and 32 or 26
            local swatch = create("TextButton", {
                Position = UDim2.new(1, -(swatchWidth + 12), 0.5, -swatchHeight * 0.5),
                Size = UDim2.fromOffset(swatchWidth, swatchHeight),
                BackgroundColor3 = defaultColor,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
            }, row)
            addCorner(swatch, 6)
            local swatchStroke = addStroke(swatch, theme.Stroke, 1, 0.1)

            local POPUP_W = 236
            local POPUP_H = 288
            local popup = create("Frame", {
                Size = UDim2.fromOffset(POPUP_W, 0),
                BackgroundColor3 = theme.SurfaceAlt,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Visible = false,
                ZIndex = LAYERS.Popover + 10,
            }, screenGui)
            table.insert(ownedInstances, popup)
            addCorner(popup, 8)
            local popupStroke = addStroke(popup, theme.Stroke, 1, 0)

            local saturationBox = create("ImageLabel", {
                Position = UDim2.fromOffset(12, 12),
                Size = UDim2.fromOffset(150, 150),
                BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
                Image = "rbxassetid://4155801252",
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 11,
            }, popup)
            addCorner(saturationBox, 4)
            local saturationStroke = addStroke(saturationBox, theme.Stroke, 1, 0.6)

            local saturationCursor = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(saturation, 0, 1 - value, 0),
                Size = UDim2.fromOffset(10, 10),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 12,
            }, saturationBox)
            addCorner(saturationCursor, 5)
            addStroke(saturationCursor, Color3.new(0, 0, 0), 1, 0.25)

            local hueBar = create("Frame", {
                Position = UDim2.fromOffset(170, 12),
                Size = UDim2.fromOffset(12, 150),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 11,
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
                ZIndex = LAYERS.Popover + 12,
            }, hueBar)
            addCorner(hueCursor, 2)
            addStroke(hueCursor, Color3.new(0, 0, 0), 1, 0.3)

            -- Alpha bar: color at the top (opaque), clear at the bottom.
            local alphaBar = create("Frame", {
                Position = UDim2.fromOffset(190, 12),
                Size = UDim2.fromOffset(12, 150),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 11,
            }, popup)
            addCorner(alphaBar, 6)
            local alphaGradient = create("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1),
                }),
            }, alphaBar)
            local alphaCursor = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, transparency, 0),
                Size = UDim2.fromOffset(18, 4),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                ZIndex = LAYERS.Popover + 12,
            }, alphaBar)
            addCorner(alphaCursor, 2)
            addStroke(alphaCursor, Color3.new(0, 0, 0), 1, 0.3)

            local hexBox = create("TextBox", {
                Position = UDim2.fromOffset(12, 172),
                Size = UDim2.fromOffset(108, 24),
                BackgroundColor3 = theme.Surface,
                BorderSizePixel = 0,
                Font = FONT_MONO,
                Text = colorToHex(defaultColor),
                PlaceholderText = "#RRGGBB",
                PlaceholderColor3 = theme.Muted,
                TextEditable = true,
                ClearTextOnFocus = false,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextColor3 = theme.Text,
                ZIndex = LAYERS.Popover + 11,
            }, popup)
            addCorner(hexBox, 5)
            local hexStroke = addStroke(hexBox, theme.Stroke, 1, 0.3)

            local function makeSmallButton(x, textValue)
                local button = create("TextButton", {
                    Position = UDim2.fromOffset(x, 172),
                    Size = UDim2.fromOffset(48, 24),
                    BackgroundColor3 = theme.Surface,
                    BorderSizePixel = 0,
                    Font = FONT_MEDIUM,
                    Text = textValue,
                    TextSize = 10,
                    TextColor3 = theme.Text,
                    AutoButtonColor = false,
                    ZIndex = LAYERS.Popover + 11,
                }, popup)
                addCorner(button, 5)
                local stroke = addStroke(button, theme.Stroke, 1, 0.3)
                return button, stroke
            end
            local copyButton, copyStroke = makeSmallButton(126, "Copy")
            local pasteButton, pasteStroke = makeSmallButton(176, "Paste")

            local presetsLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 202),
                Size = UDim2.new(1, -24, 0, 12),
                Font = FONT_MEDIUM,
                Text = "PRESETS",
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Muted,
                ZIndex = LAYERS.Popover + 11,
            }, popup)
            local recentsLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 246),
                Size = UDim2.new(1, -24, 0, 12),
                Font = FONT_MEDIUM,
                Text = "RECENT",
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = theme.Muted,
                ZIndex = LAYERS.Popover + 11,
            }, popup)

            local PRESET_HEX = {
                "#FFFFFF", "#000000", "#FF3B3B", "#FF9F1C",
                "#FFD60A", "#32D74B", "#0A84FF", "#BF5AF2",
            }
            local recentColors = {}
            local recentSwatches = {}

            bindTheme(function(active)
                popup.BackgroundColor3 = active.SurfaceAlt
                popupStroke.Color = active.Stroke
                swatchStroke.Color = active.Stroke
                saturationStroke.Color = active.Stroke
                hexBox.BackgroundColor3 = active.Surface
                hexBox.TextColor3 = active.Text
                hexBox.PlaceholderColor3 = active.Muted
                hexStroke.Color = active.Stroke
                copyButton.BackgroundColor3 = active.Surface
                copyButton.TextColor3 = active.Text
                copyStroke.Color = active.Stroke
                pasteButton.BackgroundColor3 = active.Surface
                pasteButton.TextColor3 = active.Text
                pasteStroke.Color = active.Stroke
                presetsLabel.TextColor3 = active.Muted
                recentsLabel.TextColor3 = active.Muted
            end)

            local hexFocused = false
            local applyColor = nil

            local function render(fire)
                local color = Color3.fromHSV(hue, saturation, value)

                saturationBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
                saturationCursor.Position = UDim2.new(saturation, 0, 1 - value, 0)
                hueCursor.Position = UDim2.new(0.5, 0, hue, 0)
                alphaBar.BackgroundColor3 = color
                alphaCursor.Position = UDim2.new(0.5, 0, transparency, 0)
                swatch.BackgroundColor3 = color
                swatch.BackgroundTransparency = transparency
                if not hexFocused then
                    hexBox.Text = colorToHex(color)
                end
                if handle then
                    emitChange(handle)
                end

                if fire then
                    fireCallback(callback, color, transparency)
                end
            end

            -- Recent swatches. Each click applies that color.
            local function rebuildRecents()
                for _, button in ipairs(recentSwatches) do
                    if button and button.Parent then
                        button:Destroy()
                    end
                end
                table.clear(recentSwatches)
                for index, hex in ipairs(recentColors) do
                    local color = hexToColor(hex)
                    if color then
                        local button = create("TextButton", {
                            Position = UDim2.fromOffset(12 + (index - 1) * 24, 260),
                            Size = UDim2.fromOffset(20, 20),
                            BackgroundColor3 = color,
                            BorderSizePixel = 0,
                            Text = "",
                            AutoButtonColor = false,
                            ZIndex = LAYERS.Popover + 11,
                        }, popup)
                        addCorner(button, 4)
                        addStroke(button, theme.Stroke, 1, 0.2)
                        addConn(button.MouseButton1Click:Connect(function()
                            applyColor(color, 0, true, true)
                        end))
                        table.insert(recentSwatches, button)
                    end
                end
            end

            local function rememberCurrent()
                local hex = colorToHex(Color3.fromHSV(hue, saturation, value))
                if hex == nil then
                    return
                end
                for index, existing in ipairs(recentColors) do
                    if existing == hex then
                        table.remove(recentColors, index)
                        break
                    end
                end
                table.insert(recentColors, 1, hex)
                while #recentColors > 8 do
                    table.remove(recentColors)
                end
                rebuildRecents()
            end

            local isOpen = false
            local activeDrag = nil

            local function stopDrag()
                activeDrag = nil
            end
            table.insert(dragStops, stopDrag)

            local function updateDrag()
                if not activeDrag or not isOpen or not popup.Parent then
                    stopDrag()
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
                elseif activeDrag == "alpha" then
                    transparency = math.clamp(
                        (mouse.Y - alphaBar.AbsolutePosition.Y)
                            / math.max(alphaBar.AbsoluteSize.Y, 1),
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
            end

            local function startDrag(kind)
                -- beginDrag may stop a previous drag first. Set the new kind
                -- after that, so the old stop does not clear it.
                beginDrag(alphaBar, updateDrag, stopDrag)
                activeDrag = kind
                updateDrag()
            end

            local closeToken = 0
            local function close()
                if not isOpen then
                    return
                end
                isOpen = false
                closeToken = closeToken + 1
                local token = closeToken
                stopDrag()
                safeTween(popup, ANIM.Fast, {
                    Size = UDim2.fromOffset(POPUP_W, 0),
                })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 1 })
                local gen = generation
                task.delay(0.16, function()
                    if gen ~= generation or Window._destroyed then
                        return
                    end
                    if token == closeToken and not isOpen and popup.Parent then
                        popup.Visible = false
                    end
                end)
            end
            local popoverEntry = registerPopover(close, function()
                return isOpen
            end, function(mouse)
                return isInside(popup, mouse) or isInside(swatch, mouse)
            end)

            local function open()
                closePopovers(close)
                isOpen = true
                closeToken = closeToken + 1

                local position = swatch.AbsolutePosition
                local size = swatch.AbsoluteSize
                local screen = screenGui.AbsoluteSize

                local x = math.clamp(
                    position.X + size.X - POPUP_W,
                    8,
                    math.max(8, screen.X - POPUP_W - 8)
                )
                local y = position.Y + size.Y + 6
                if y + POPUP_H > screen.Y - 8 then
                    y = math.max(8, position.Y - POPUP_H - 6)
                end

                popup.Position = UDim2.fromOffset(x, y)
                popup.Size = UDim2.fromOffset(POPUP_W, 0)
                popup.Visible = true
                safeTween(popup, ANIM.Normal, {
                    Size = UDim2.fromOffset(POPUP_W, POPUP_H),
                })
                safeTween(popupStroke, ANIM.Fast, { Transparency = 0 })
            end

            addConn(swatch.MouseButton1Click:Connect(function()
                if isOpen then
                    close()
                else
                    open()
                end
            end))

            local function addHitbox(x, y, width, height, kind)
                local hitbox = create("TextButton", {
                    Position = UDim2.fromOffset(x, y),
                    Size = UDim2.fromOffset(width, height),
                    BackgroundTransparency = 1,
                    Text = "",
                    Active = false,
                    AutoButtonColor = false,
                    ZIndex = LAYERS.Popover + 13,
                }, popup)
                addConn(hitbox.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1
                        or input.UserInputType == Enum.UserInputType.Touch then
                        startDrag(kind)
                    end
                end))
            end
            addHitbox(12, 12, 150, 150, "saturation")
            addHitbox(170, 12, 12, 150, "hue")
            addHitbox(190, 12, 12, 150, "alpha")

            -- Hex input: type a value and press Enter or click away.
            addConn(hexBox.Focused:Connect(function()
                hexFocused = true
                hexBox.Text = colorToHex(Color3.fromHSV(hue, saturation, value))
            end))
            addConn(hexBox.FocusLost:Connect(function()
                hexFocused = false
                local parsedColor, parsedTransparency = parseHexColor(hexBox.Text)
                if parsedColor then
                    applyColor(parsedColor, parsedTransparency or transparency, true, true)
                else
                    hexBox.Text = colorToHex(Color3.fromHSV(hue, saturation, value))
                end
            end))

            addConn(copyButton.MouseButton1Click:Connect(function()
                local color = Color3.fromHSV(hue, saturation, value)
                local hex = colorToHex(color)
                if transparency > 0 then
                    local alphaByte = clampChannel((1 - transparency) * 255)
                    hex = hex .. string.format("%02X", alphaByte)
                end
                copyToClipboard(hex)
                copyButton.Text = "Copied"
                local gen = generation
                task.delay(1, function()
                    if Window._destroyed or gen ~= generation then
                        return
                    end
                    if copyButton.Parent then
                        copyButton.Text = "Copy"
                    end
                end)
            end))
            addConn(pasteButton.MouseButton1Click:Connect(function()
                if type(env.ReadClipboard) ~= "function" then
                    return
                end
                local ok, clip = pcall(env.ReadClipboard)
                if not ok or type(clip) ~= "string" then
                    return
                end
                local parsedColor, parsedTransparency = parseHexColor(clip)
                if parsedColor then
                    applyColor(parsedColor, parsedTransparency or 0, true, true)
                end
            end))

            -- Preset swatches.
            for index, hex in ipairs(PRESET_HEX) do
                local color = hexToColor(hex)
                if color then
                    local button = create("TextButton", {
                        Position = UDim2.fromOffset(12 + (index - 1) * 26, 216),
                        Size = UDim2.fromOffset(22, 22),
                        BackgroundColor3 = color,
                        BorderSizePixel = 0,
                        Text = "",
                        AutoButtonColor = false,
                        ZIndex = LAYERS.Popover + 11,
                    }, popup)
                    addCorner(button, 4)
                    addStroke(button, theme.Stroke, 1, 0.2)
                    addConn(button.MouseButton1Click:Connect(function()
                        applyColor(color, 0, true, true)
                    end))
                end
            end

            applyColor = function(color, nextTransparency, fire, remember)
                if type(color) == "string" then
                    local parsedColor, parsedTransparency = parseHexColor(color)
                    if not parsedColor then
                        return false
                    end
                    color = parsedColor
                    if nextTransparency == nil then
                        nextTransparency = parsedTransparency
                    end
                end
                if typeof(color) ~= "Color3" then
                    return false
                end
                hue, saturation, value = color:ToHSV()
                if nextTransparency ~= nil then
                    transparency = math.clamp(finiteNumber(nextTransparency) or 0, 0, 1)
                end
                if remember then
                    rememberCurrent()
                end
                render(fire == true)
                return true
            end

            render(false)
            rebuildRecents()
            attachTooltip(row, description)
            local entry = addEntry(row, key, false, description)

            if fireOnInit then
                fireCallback(callback, defaultColor, transparency)
            end

            handle = {
                Set = function(a, b, c)
                    local color, silent
                    if a == handle then
                        color, silent = b, c
                    else
                        color, silent = a, b
                    end
                    return applyColor(color, nil, silent ~= true, true)
                end,
                Get = function()
                    return Color3.fromHSV(hue, saturation, value)
                end,
                GetTransparency = function()
                    return transparency
                end,
                SetTransparency = function(a, b, c)
                    local newValue, silent
                    if a == handle then
                        newValue, silent = b, c
                    else
                        newValue, silent = a, b
                    end
                    local number = finiteNumber(newValue)
                    if number == nil then
                        warn("[XELIB] SetTransparency ignored: value is not a finite number")
                        return false
                    end
                    if number < 0 or number > 1 then
                        warn("[XELIB] SetTransparency: value out of range 0..1; clamped")
                    end
                    transparency = math.clamp(number, 0, 1)
                    render(false)
                    if silent ~= true then
                        fireCallback(
                            callback,
                            Color3.fromHSV(hue, saturation, value),
                            transparency
                        )
                    end
                    return true
                end,
                Row = row,
                Destroy = function(self)
                    if type(close) == "function" then
                        pcall(close)
                    end
                    for index = #popovers, 1, -1 do
                        if popovers[index] == popoverEntry then
                            table.remove(popovers, index)
                            break
                        end
                    end
                    if popup and popup.Parent then
                        pcall(function()
                            popup:Destroy()
                        end)
                    end
                    if swatch and swatch.Parent then
                        pcall(function()
                            swatch:Destroy()
                        end)
                    end
                    handle._destroyed = true
                    return true
                end,
            }
            attachVisibility(handle, entry)
            registerFlag(flag, "color", handle, name)
            return handle
        end

-- module: controls/columns.lua
        -- Groups handles so they show or hide together, based on the state
        -- of one or more controls.
        local function addDependencyBox(container)
            local members = {}
            local dependencies = {}
            local listening = false
            local shown = true
            local destroyed = false

            local function matches(handle, value, expected)
                if type(expected) == "function" then
                    local ok, result = pcall(expected, value)
                    return ok and result == true
                end
                if type(expected) == "table" and type(value) == "table" then
                    for key, wanted in pairs(expected) do
                        if value[key] ~= wanted then
                            return false
                        end
                    end
                    return true
                end
                if expected ~= nil then
                    return value == expected
                end
                return value ~= nil and value ~= false and value ~= ""
                    and value ~= Enum.KeyCode.Unknown
            end

            local box = {}
            box._dependencies = dependencies

            local evaluating = false
            local function evaluate()
                -- Guard against nested Refresh() calls from dependency changes.
                if evaluating then
                    return
                end
                evaluating = true
                local ok, err = pcall(function()
                    local satisfied = true
                    for _, dependency in ipairs(dependencies) do
                        local value = nil
                        if type(dependency.handle.Get) == "function" then
                            local okGet, result = pcall(dependency.handle.Get)
                            value = okGet and result or nil
                        end
                        if not matches(dependency.handle, value, dependency.expected) then
                            satisfied = false
                            break
                        end
                    end
                    if satisfied == shown then
                        return
                    end
                    shown = satisfied
                    for _, member in ipairs(members) do
                        if type(member.SetVisible) == "function" then
                            pcall(function()
                                member:SetVisible(satisfied)
                            end)
                        end
                    end
                end)
                evaluating = false
                if not ok then
                    warn("[XELIB] dependency box error: " .. tostring(err))
                end
            end
            box._evaluate = evaluate

            function box:Add(...)
                for index = 1, select("#", ...) do
                    local member = select(index, ...)
                    if type(member) == "table" then
                        table.insert(members, member)
                        if not shown and type(member.SetVisible) == "function" then
                            pcall(function()
                                member:SetVisible(false)
                            end)
                        end
                    end
                end
                return self
            end

            function box:DependsOn(handle, expected)
                if type(handle) ~= "table" or type(handle.Get) ~= "function" then
                    return self
                end
                table.insert(dependencies, { handle = handle, expected = expected })
                if not listening then
                    listening = true
                end
                -- Register in the weak global registry so emitChange can
                -- reach this box without a per-box closure.
                dependencyBoxes[box] = true
                evaluate()
                return self
            end

            function box:Refresh()
                -- Force a re-check even when the state did not change.
                shown = not shown
                evaluate()
                return self
            end

            function box:Destroy()
                destroyed = true
                box._destroyed = true
                dependencyBoxes[box] = nil
                return self
            end

            return box
        end

        local controlMethodNames = {
            "AddSection", "AddDivider", "AddLabel", "AddParagraph",
            "AddButton", "AddToggle", "AddSlider", "AddDropdown",
            "AddInput", "AddKeybind", "AddColorPicker", "AddDependencyBox",
            "AddColumns", "AddGroupbox", "AddTabbox",
        }

        -- Any frame can act as a control container with the same Add* methods
        -- as a tab. Columns, groupboxes and tabbox pages all use this.
        local function makeControlContainer(frame)
            local container = { Frame = frame }
            for _, methodName in ipairs(controlMethodNames) do
                container[methodName] = function(self, ...)
                    return builders[methodName](frame, ...)
                end
            end
            return container
        end

        -- Collapsible titled group. Returns a container with the same Add*
        -- methods as a tab, plus SetCollapsed / IsCollapsed / Toggle.
        local function addGroupbox(container, title, collapsed)
            local open = collapsed ~= true
            local wrapper = create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                ClipsDescendants = false,
                LayoutOrder = nextOrder(container),
            }, container)
            create("UIListLayout", {
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, wrapper)

            local header = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = theme.Surface,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                LayoutOrder = 1,
            }, wrapper)
            addCorner(header, 8)
            local headerStroke = addStroke(header, theme.Stroke, 1, 0.25)
            local titleLabel = create("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(12, 0),
                Size = UDim2.new(1, -44, 1, 0),
                Font = FONT_BOLD,
                Text = string.upper(tostring(title or "Group")),
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextColor3 = theme.Muted,
            }, header)
            local chevron = create("TextLabel", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                Size = UDim2.fromOffset(18, 18),
                Font = FONT_BOLD,
                Text = open and "-" or "+",
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextColor3 = theme.Muted,
            }, header)
            bindTheme(function(active)
                header.BackgroundColor3 = active.Surface
                headerStroke.Color = active.Stroke
                titleLabel.TextColor3 = active.Muted
                chevron.TextColor3 = active.Muted
            end)

            local body = create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Visible = open,
            }, wrapper)
            create("UIListLayout", {
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
            }, body)

            local group = makeControlContainer(body)
            group.Header = header
            group.Body = body
            function group:IsCollapsed()
                return not open
            end
            function group:SetCollapsed(state)
                open = state ~= true
                body.Visible = open
                chevron.Text = open and "-" or "+"
                return self
            end
            function group:Toggle()
                return group:SetCollapsed(open)
            end
            addConn(header.MouseButton1Click:Connect(function()
                group:SetCollapsed(open)
            end))
            return group
        end

        -- Multi-page tabbox inside a tab. Call tabbox:AddTab(name) to create
        -- a page container with the same Add* methods as a tab.
        local function addTabbox(container)
            local outer = create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                ClipsDescendants = false,
                LayoutOrder = nextOrder(container),
            }, container)
            create("UIListLayout", {
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, outer)

            local header = create("Frame", {
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundTransparency = 1,
                LayoutOrder = 1,
            }, outer)
            create("UIListLayout", {
                Padding = UDim.new(0, 4),
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }, header)

            local body = create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
            }, outer)

            local pages = {}
            local buttons = {}
            local strokes = {}
            local selectedId = 0
            local tabbox = { Frame = body, Header = header, Pages = pages }

            local function select(id)
                if not pages[id] then
                    return false
                end
                selectedId = id
                for pageId, page in pairs(pages) do
                    page.Frame.Visible = pageId == id
                end
                for pageId, button in pairs(buttons) do
                    local isActive = pageId == id
                    button.BackgroundColor3 = isActive and theme.Accent or theme.Surface
                    button.TextColor3 = isActive and Color3.new(1, 1, 1) or theme.Muted
                    if strokes[pageId] then
                        strokes[pageId].Color = theme.Stroke
                    end
                end
                return true
            end

            function tabbox:AddTab(name)
                local id = #pages + 1
                name = tostring(name or ("Tab " .. id))
                local button = create("TextButton", {
                    Size = UDim2.new(0, 0, 1, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = theme.Surface,
                    BorderSizePixel = 0,
                    Font = FONT_MEDIUM,
                    Text = name,
                    TextSize = 11,
                    TextColor3 = theme.Muted,
                    AutoButtonColor = false,
                    LayoutOrder = id,
                }, header)
                create("UIPadding", {
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                }, button)
                addCorner(button, 6)
                strokes[id] = addStroke(button, theme.Stroke, 1, 0.25)
                buttons[id] = button

                local pageFrame = create("Frame", {
                    Name = name .. "TabPage",
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Visible = false,
                }, body)
                create("UIListLayout", {
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }, pageFrame)

                local page = makeControlContainer(pageFrame)
                page.Name = name
                pages[id] = page

                local function paint(active)
                    local isActive = id == selectedId
                    button.BackgroundColor3 = isActive and active.Accent or active.Surface
                    button.TextColor3 = isActive and Color3.new(1, 1, 1) or active.Muted
                    strokes[id].Color = active.Stroke
                end
                bindTheme(paint)

                addConn(button.MouseButton1Click:Connect(function()
                    tabbox:SelectPage(id)
                end))
                if selectedId == 0 then
                    select(id)
                end
                return page
            end

            function tabbox:SelectPage(target)
                if target == nil then
                    return false
                end
                if type(target) == "number" then
                    return select(target)
                end
                local wanted = tostring(target):lower()
                for id, page in pairs(pages) do
                    if tostring(id) == wanted or page.Name:lower() == wanted then
                        return select(id)
                    end
                end
                return false
            end

            function tabbox:GetSelected()
                local page = pages[selectedId]
                return page and page.Name or nil
            end

            return tabbox
        end

        -- Splits the tab into two side-by-side columns. Each column has the
        -- same Add* methods as the tab.
        local function addColumns(container)
            local wrapper = create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                ClipsDescendants = false,
                LayoutOrder = nextOrder(container),
            }, container)
            local frames = {
                create("Frame", {
                    Position = UDim2.fromOffset(0, 0),
                    Size = UDim2.new(0.5, -4, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    ClipsDescendants = false,
                }, wrapper),
                create("Frame", {
                    Position = UDim2.new(0.5, 4, 0, 0),
                    Size = UDim2.new(0.5, -4, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    ClipsDescendants = false,
                }, wrapper),
            }
            for _, frame in ipairs(frames) do
                create("UIListLayout", {
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }, frame)
            end

            local columns = {}
            for _, frame in ipairs(frames) do
                -- The container is passed as a normal argument. No shared
                -- state is changed, so a yield or error cannot leak a
                -- column container into later calls.
                table.insert(columns, makeControlContainer(frame))
            end
            return columns[1], columns[2]
        end

        builders = {
            AddSection = addSection,
            AddDivider = addDivider,
            AddLabel = addLabel,
            AddParagraph = addParagraph,
            AddButton = addButton,
            AddToggle = addToggle,
            AddSlider = addSlider,
            AddDropdown = addDropdown,
            AddInput = addInput,
            AddKeybind = addKeybind,
            AddColorPicker = addColorPicker,
            AddDependencyBox = addDependencyBox,
            AddColumns = addColumns,
            AddGroupbox = addGroupbox,
            AddTabbox = addTabbox,
        }
        for methodName, builder in pairs(builders) do
            tab[methodName] = function(self, ...)
                return builder(page, ...)
            end
        end

        return tab
    end

-- module: core/tabs.lua
    Window._tabs = tabs
    Window._theme = theme

    function Window:AddTab(name, description)
        return createTab(name, nil, description)
    end

    function Window:MakeTab(cfg)
        cfg = cfg or {}
        return createTab(cfg.Name or "Tab", cfg.Icon, cfg.Description)
    end

-- module: hud/notifications.lua
    local notificationContainer = create("Frame", {
        Name = "Notifications",
        Position = UDim2.new(1, -296, 0, 12),
        Size = UDim2.new(0, 280, 1, -24),
        BackgroundTransparency = 1,
        ZIndex = LAYERS.Notification,
    }, screenGui)
    create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
    }, notificationContainer)

    -- Notification type variants use these theme keys.
    local NOTIFICATION_TYPES = {
        info = "Accent",
        success = "Success",
        warn = "Warn",
        error = "Danger",
    }
    local function normalizeNotifyType(label)
        if type(label) ~= "string" then
            return "info"
        end
        local lowered = label:lower()
        if lowered == "warning" then
            return "warn"
        end
        if NOTIFICATION_TYPES[lowered] then
            return lowered
        end
        return "info"
    end

    function Window:Notify(titleText, message, duration)
        if Window._destroyed then
            return nil
        end

        local notifyType = "info"
        local actions = nil
        local explicitKey = nil
        if type(titleText) == "table" then
            local options = titleText
            titleText = options.Title or options.title or ""
            message = options.Text or options.text or options.Message or message
            duration = options.Duration or options.duration or duration
            notifyType = normalizeNotifyType(options.Type or options.type)
            if type(options.Actions) == "table" then
                actions = {}
                for _, action in ipairs(options.Actions) do
                    if type(action) == "table"
                        and type(action.Callback) == "function" then
                        table.insert(actions, {
                            text = tostring(action.Text or action.text or "OK"),
                            callback = action.Callback,
                        })
                        if #actions >= 3 then
                            break
                        end
                    end
                end
                if #actions == 0 then
                    actions = nil
                end
            end
            if options.Key ~= nil then
                explicitKey = tostring(options.Key)
            end
        elseif type(duration) == "string" then
            -- Notify(title, message, type, duration) also works.
            notifyType = normalizeNotifyType(duration)
            duration = nil
        end
        duration = math.clamp(tonumber(duration) or 3, 1, 10)
        titleText = tostring(titleText or "")
        message = message ~= nil and tostring(message) or nil

        -- Same title, text and type refresh the visible card instead of
        -- adding a new one. Rapid toggles never spam the stack.
        local key = explicitKey
            or (notifyType .. "|" .. titleText .. "|" .. tostring(message or ""))
        for _, item in ipairs(notifications) do
            if item.key == key and type(item.refresh) == "function" then
                item.refresh(duration)
                return item
            end
        end

        if #notifications >= 4 then
            for _, queued in ipairs(notificationQueue) do
                if not queued.cancelled and queued.key == key then
                    queued.duration = duration
                    return queued.entry
                end
            end
            local queued = {
                title = titleText,
                message = message,
                duration = duration,
                cancelled = false,
                key = key,
                type = notifyType,
                actions = actions,
            }
            local entry = { key = key }
            queued.entry = entry
            entry.dismiss = function()
                queued.cancelled = true
                for index, item in ipairs(notificationQueue) do
                    if item == queued then
                        table.remove(notificationQueue, index)
                        break
                    end
                end
            end
            table.insert(notificationQueue, queued)
            return entry
        end

        notificationOrder = notificationOrder + 1
        local typeKey = NOTIFICATION_TYPES[notifyType]
        local cardHeight = actions and 84 or 58

        local card = create("TextButton", {
            Size = UDim2.new(1, 0, 0, cardHeight),
            BackgroundColor3 = theme.Surface,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            ClipsDescendants = true,
            LayoutOrder = notificationOrder,
            ZIndex = LAYERS.Notification + 1,
        }, notificationContainer)
        addCorner(card, 8)
        local cardStroke = addStroke(card, theme.Stroke, 1, 1)
        local cardScale = create("UIScale", { Scale = 0.96 }, card)

        local accent = create("Frame", {
            Position = UDim2.fromOffset(10, 14),
            Size = UDim2.fromOffset(3, 30),
            BackgroundColor3 = theme[typeKey],
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = LAYERS.Notification + 2,
        }, card)
        addCorner(accent, 1.5)

        local titleLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(22, 10),
            Size = UDim2.new(1, -34, 0, 16),
            Font = FONT_BOLD,
            Text = titleText,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = theme.Text,
            TextTransparency = 1,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = LAYERS.Notification + 2,
        }, card)

        local messageLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(22, 28),
            Size = UDim2.new(1, -34, 0, 15),
            Font = FONT_REGULAR,
            Text = message or "",
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = theme.Muted,
            TextTransparency = 1,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = LAYERS.Notification + 2,
        }, card)

        local entry
        local closed = false
        local dismiss = nil
        -- Tweens are tracked per key. A new tween on the same key cancels the
        -- old one, so an opening tween cannot overwrite a closing one.
        local cardTweens = {}

        local function anim(key, object, info, properties)
            local old = cardTweens[key]
            if old then
                pcall(function()
                    old:Cancel()
                end)
                cardTweens[key] = nil
            end
            local tween = safeTween(object, info, properties)
            if tween then
                cardTweens[key] = tween
            end
            return tween
        end

        local actionClicked = false
        if actions then
            local actionRow = create("Frame", {
                Position = UDim2.fromOffset(22, 52),
                Size = UDim2.new(1, -34, 0, 22),
                BackgroundTransparency = 1,
                ZIndex = LAYERS.Notification + 2,
            }, card)
            local count = #actions
            local gap = 6
            local buttonWidth = math.floor((246 - gap * (count - 1)) / count)
            for index, action in ipairs(actions) do
                local actionButton = create("TextButton", {
                    Position = UDim2.fromOffset((index - 1) * (buttonWidth + gap), 0),
                    Size = UDim2.fromOffset(buttonWidth, 22),
                    BackgroundColor3 = theme.SurfaceAlt,
                    BorderSizePixel = 0,
                    Font = FONT_MEDIUM,
                    Text = action.text,
                    TextSize = 10,
                    TextColor3 = theme.Text,
                    AutoButtonColor = false,
                    ZIndex = LAYERS.Notification + 3,
                }, actionRow)
                addCorner(actionButton, 5)
                addConn(actionButton.MouseButton1Click:Connect(function()
                    actionClicked = true
                    fireCallback(action.callback)
                    dismiss()
                end))
            end
        end

        local progress = create("Frame", {
            Position = UDim2.new(0, 0, 1, -2),
            Size = UDim2.new(1, 0, 0, 2),
            BackgroundColor3 = theme[typeKey],
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = LAYERS.Notification + 2,
        }, card)

        bindTheme(function(active)
            card.BackgroundColor3 = active.Surface
            cardStroke.Color = active.Stroke
            accent.BackgroundColor3 = active[typeKey]
            titleLabel.TextColor3 = active.Text
            messageLabel.TextColor3 = active.Muted
            progress.BackgroundColor3 = active[typeKey]
        end)

        dismiss = function()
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

            anim("card", card, ANIM.Fast, { BackgroundTransparency = 1 })
            anim("scale", cardScale, ANIM.Fast, { Scale = 0.96 })
            anim("stroke", cardStroke, ANIM.Fast, { Transparency = 1 })
            anim("accent", accent, ANIM.Fast, { BackgroundTransparency = 1 })
            anim("title", titleLabel, ANIM.Fast, { TextTransparency = 1 })
            anim("message", messageLabel, ANIM.Fast, { TextTransparency = 1 })
            anim("progressFade", progress, ANIM.Fast, { BackgroundTransparency = 1 })
            anim("progressSize", progress, ANIM.Fast, { Size = UDim2.new(1, 0, 0, 2) })
            local gen = generation
            task.delay(0.25, function()
                if card.Parent then
                    card:Destroy()
                end
                if Window._destroyed or gen ~= generation then
                    return
                end
                local nextItem = table.remove(notificationQueue, 1)
                while nextItem and nextItem.cancelled do
                    nextItem = table.remove(notificationQueue, 1)
                end
                if nextItem then
                    Window:Notify({
                        Title = nextItem.title,
                        Text = nextItem.message,
                        Duration = nextItem.duration,
                        Type = nextItem.type,
                        Actions = nextItem.actions,
                        Key = nextItem.key,
                    })
                end
            end)
        end

        entry = { dismiss = dismiss, key = key }
        table.insert(notifications, entry)

        addConn(card.MouseButton1Click:Connect(function()
            if actionClicked then
                actionClicked = false
                return
            end
            dismiss()
        end))

        -- The timer pauses while the pointer is on the card.
        local hovered = false
        local remaining = duration
        local startedAt = os.clock()
        local timerToken = 0
        local function schedule(seconds)
            timerToken = timerToken + 1
            local token = timerToken
            local gen = generation
            task.delay(seconds, function()
                if Window._destroyed or gen ~= generation then
                    return
                end
                if token == timerToken and not closed and not hovered then
                    dismiss()
                end
            end)
        end

        entry.refresh = function(newDuration)
            if closed then
                return
            end
            duration = math.clamp(tonumber(newDuration) or duration, 1, 10)
            remaining = duration
            startedAt = os.clock()
            progress.Size = UDim2.new(1, 0, 0, 2)
            anim("progressSize", progress, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
                Size = UDim2.new(0, 0, 0, 2),
            })
            if not hovered then
                schedule(duration)
            end
        end

        addConn(card.MouseEnter:Connect(function()
            if closed or hovered then
                return
            end
            hovered = true
            remaining = math.max(0, remaining - (os.clock() - startedAt))
            timerToken = timerToken + 1
            local tween = cardTweens.progressSize
            if tween then
                pcall(function()
                    tween:Pause()
                end)
            end
        end))
        addConn(card.MouseLeave:Connect(function()
            if closed or not hovered then
                return
            end
            hovered = false
            startedAt = os.clock()
            local tween = cardTweens.progressSize
            if tween then
                pcall(function()
                    tween:Resume()
                end)
            end
            schedule(remaining)
        end))

        anim("card", card, ANIM.Normal, { BackgroundTransparency = 0.04 })
        anim("scale", cardScale, ANIM.Normal, { Scale = 1 })
        anim("stroke", cardStroke, ANIM.Normal, { Transparency = 0.15 })
        anim("accent", accent, ANIM.Normal, { BackgroundTransparency = 0 })
        anim("title", titleLabel, ANIM.Normal, { TextTransparency = 0 })
        anim("message", messageLabel, ANIM.Normal, { TextTransparency = 0 })
        anim("progressFade", progress, ANIM.Normal, { BackgroundTransparency = 0 })
        anim("progressSize", progress, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
            Size = UDim2.new(0, 0, 0, 2),
        })

        schedule(duration)
        return entry
    end

-- module: core/window_state.lua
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
            -- During the intro, show the window only when the intro ends.
            if not (introEnabled and introGuiRef) then
                main.Visible = true
            end
            if toggleButton and isMobile then
                toggleButton.Visible = false
            end
            uiScale.Scale = currentScale * 0.97
            safeTween(uiScale, ANIM.Normal, { Scale = currentScale })
        else
            closePopovers()
            cancelKeyCaptures()
            stopAllDrags()
            local focused = UserInputService:GetFocusedTextBox()
            if focused then
                pcall(function()
                    focused:ReleaseFocus()
                end)
            end
            if toggleButton then
                toggleButton.Visible = true
            end
            uiScale.Scale = currentScale
            safeTween(uiScale, ANIM.Fast, { Scale = currentScale * 0.97 })
            local token = generation
            task.delay(0.12, function()
                if Window._destroyed or token ~= generation then
                    return
                end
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
            warn("[XELIB] SetDisplayOrder: expected a number, got " .. type(order))
            return
        end
        displayOrder = math.clamp(math.floor(order), 0, 1000)
        screenGui.DisplayOrder = displayOrder
    end

-- module: config/config.lua
    function Window:SetScale(value)
        local number = finiteNumber(value)
        if number == nil then
            warn("[XELIB] SetScale: expected a number, got " .. type(value))
            return false
        end
        currentScale = math.clamp(number, 0.5, 1.5)
        uiScale.Scale = currentScale
        return true
    end

    function Window:GetScale()
        return currentScale
    end

    local CONFIG_VERSION = 2
    local CONFIG_FOLDER = "XELIB"
    local AUTOLOAD_FILE = CONFIG_FOLDER .. "/autoload.json"

    -- File APIs may be missing or sandboxed. Warn once per window per API,
    -- so a failed save is visible instead of a silent no-op.
    local warnedApis = {}
    local function warnMissingApi(name)
        if not warnedApis[name] then
            warnedApis[name] = true
            warn(
                "[XELIB] " .. name
                    .. " is not available in this environment; request skipped"
            )
        end
    end

    local function encodeFlagValue(entry)
        local kind = entry.kind
        local value = entry.handle.Get()
        if kind == "toggle" then
            if type(value) == "boolean" then
                return value
            end
            return nil
        elseif kind == "slider" then
            return finiteNumber(value)
        elseif kind == "input" then
            if type(value) == "string" then
                return value
            end
            return nil
        elseif kind == "dropdown" then
            if entry.handle.Multi then
                local selected = entry.handle.GetSelected()
                if type(selected) ~= "table" then
                    return nil
                end
                local out = {}
                for _, option in ipairs(selected) do
                    table.insert(out, tostring(option))
                end
                return out
            end
            if type(value) == "string" then
                return value
            end
            return nil
        elseif kind == "keybind" then
            if typeof(value) ~= "EnumItem" then
                return nil
            end
            local mode = "Toggle"
            if type(entry.handle.GetMode) == "function" then
                local ok, result = pcall(entry.handle.GetMode)
                if ok and type(result) == "string" then
                    mode = result
                end
            end
            return { key = value.Name, mode = mode }
        elseif kind == "color" then
            if typeof(value) ~= "Color3" then
                return nil
            end
            local alpha = 1
            if type(entry.handle.GetTransparency) == "function" then
                local ok, transparency = pcall(entry.handle.GetTransparency)
                if ok and finiteNumber(transparency) ~= nil then
                    alpha = 1 - math.clamp(transparency, 0, 1)
                end
            end
            return { r = value.R, g = value.G, b = value.B, a = alpha }
        end
        return nil
    end

    local function applyFlagValue(entry, value)
        if value == nil then
            return false
        end
        local kind = entry.kind
        local ok, result = pcall(function()
            if kind == "toggle" then
                if type(value) == "boolean" then
                    entry.handle.Set(value, true)
                    return true
                end
            elseif kind == "slider" then
                local number = finiteNumber(value)
                if number ~= nil then
                    entry.handle.Set(number, true)
                    return true
                end
            elseif kind == "input" then
                if type(value) == "string" then
                    entry.handle.Set(value, true)
                    return true
                end
            elseif kind == "dropdown" then
                if entry.handle.Multi then
                    if type(value) == "table" then
                        entry.handle.Set(value, true)
                        return true
                    end
                elseif type(value) == "string" then
                    return entry.handle.Set(value, true) ~= false
                end
            elseif kind == "keybind" then
                local keyName = value
                local mode = nil
                if type(value) == "table" then
                    keyName = value.key or value.Key
                    mode = value.mode or value.Mode
                end
                if type(mode) == "string" and type(entry.handle.SetMode) == "function" then
                    entry.handle.SetMode(mode)
                end
                if type(keyName) == "string" then
                    return entry.handle.Set(keyName, true) == true
                end
            elseif kind == "color" then
                local color = nil
                local transparency = nil
                if type(value) == "string" then
                    local parsedColor, parsedTransparency = parseHexColor(value)
                    color = parsedColor
                    transparency = parsedTransparency
                elseif type(value) == "table" then
                    local r = finiteNumber(value.r or value.R)
                    local g = finiteNumber(value.g or value.G)
                    local b = finiteNumber(value.b or value.B)
                    if r ~= nil and g ~= nil and b ~= nil then
                        color = Color3.new(
                            math.clamp(r, 0, 1),
                            math.clamp(g, 0, 1),
                            math.clamp(b, 0, 1)
                        )
                    end
                    local alpha = finiteNumber(value.a or value.A or value.alpha)
                    if alpha ~= nil then
                        transparency = 1 - math.clamp(alpha, 0, 1)
                    end
                end
                if color then
                    if transparency ~= nil
                        and type(entry.handle.SetTransparency) == "function" then
                        entry.handle.SetTransparency(transparency, true)
                    end
                    return entry.handle.Set(color, true) == true
                end
            end
            return false
        end)
        return ok and result == true
    end

    -- Returns true when `value` fits the schema for this flag kind.
    local function validateFlagValue(entry, value)
        local kind = entry.kind
        if kind == "toggle" then
            return type(value) == "boolean"
        elseif kind == "slider" then
            return finiteNumber(value) ~= nil
        elseif kind == "input" then
            return type(value) == "string"
        elseif kind == "dropdown" then
            if entry.handle.Multi then
                if type(value) ~= "table" then
                    return false
                end
                for key, item in pairs(value) do
                    if type(key) == "number" and type(item) == "string" then
                        -- string list
                    elseif type(key) == "string" and type(item) == "boolean" then
                        -- map of option to active state
                    else
                        return false
                    end
                end
                return true
            end
            return type(value) == "string"
        elseif kind == "keybind" then
            if type(value) == "string" then
                return true
            end
            if type(value) ~= "table" then
                return false
            end
            local keyName = value.key or value.Key
            local mode = value.mode or value.Mode
            if type(keyName) ~= "string" then
                return false
            end
            if mode ~= nil then
                if type(mode) ~= "string" then
                    return false
                end
                local lowered = mode:lower()
                if lowered ~= "toggle" and lowered ~= "hold" and lowered ~= "always" then
                    return false
                end
            end
            return true
        elseif kind == "color" then
            if type(value) == "string" then
                return parseHexColor(value) ~= nil
            end
            if type(value) == "table" then
                local alpha = value.a or value.A or value.alpha
                if alpha ~= nil then
                    local number = finiteNumber(alpha)
                    if number == nil or number < 0 or number > 1 then
                        return false
                    end
                end
                return finiteNumber(value.r or value.R) ~= nil
                    and finiteNumber(value.g or value.G) ~= nil
                    and finiteNumber(value.b or value.B) ~= nil
            end
            return false
        end
        return false
    end

    -- Upgrades older config data to the current schema. Unknown flags and
    -- values that fail the per-kind schema check are skipped one by one, so a
    -- renamed or removed control does not break the rest of the config.
    local function migrateConfig(data)
        if type(data) ~= "table" or type(data.flags) ~= "table" then
            return nil
        end
        local version = finiteNumber(data.version) or 1
        if version > CONFIG_VERSION then
            warn(
                "[XELIB] config version " .. tostring(version)
                    .. " is newer than supported version " .. tostring(CONFIG_VERSION)
            )
        end
        if version < 1 then
            version = 1
        end
        local cleanFlags = {}
        for flag, value in pairs(data.flags) do
            local entry = type(flag) == "string" and flags[flag] or nil
            if entry and validateFlagValue(entry, value) then
                cleanFlags[flag] = value
            elseif entry then
                warn(
                    "[XELIB] config: invalid value for flag '" .. tostring(flag)
                        .. "' was ignored"
                )
            end
        end
        local cleanHud = {}
        if type(data.hud) == "table" then
            for key, pos in pairs(data.hud) do
                if type(key) == "string"
                    and type(pos) == "table"
                    and finiteNumber(pos.x) ~= nil
                    and finiteNumber(pos.y) ~= nil then
                    cleanHud[key] = {
                        x = finiteNumber(pos.x),
                        y = finiteNumber(pos.y),
                    }
                end
            end
        end
        local scale = finiteNumber(data.scale)
        if scale ~= nil then
            scale = math.clamp(scale, 0.5, 1.5)
        end
        return {
            version = math.min(version, CONFIG_VERSION),
            flags = cleanFlags,
            hud = cleanHud,
            scale = scale,
        }
    end

    local function configPath(name)
        local safe = tostring(name or "default"):gsub("[^%w_%-]", "_")
        if safe == "" then
            safe = "default"
        end
        safe = safe:sub(1, 64)
        return CONFIG_FOLDER .. "/" .. safe .. ".json"
    end

    local function collectFlagValues()
        local out = {}
        for flag, entry in pairs(flags) do
            local ok, value = pcall(encodeFlagValue, entry)
            if ok and value ~= nil then
                out[flag] = value
            end
        end
        return out
    end

    local function applyConfigFlags(flagValues)
        local applied = 0
        for flag, value in pairs(flagValues) do
            local entry = flags[flag]
            if entry and validateFlagValue(entry, value) then
                if applyFlagValue(entry, value) then
                    applied = applied + 1
                end
            end
        end
        return applied
    end

    local function collectHudValues()
        local out = {}
        for key, pos in pairs(hudPositions) do
            if type(pos) == "table"
                and finiteNumber(pos.x) ~= nil
                and finiteNumber(pos.y) ~= nil then
                out[key] = { x = pos.x, y = pos.y }
            end
        end
        return out
    end

    local function applyHudValues(hud)
        if type(hud) ~= "table" then
            return
        end
        for key, pos in pairs(hud) do
            if type(key) == "string"
                and type(pos) == "table"
                and finiteNumber(pos.x) ~= nil
                and finiteNumber(pos.y) ~= nil then
                hudPositions[key] = {
                    x = math.floor(finiteNumber(pos.x)),
                    y = math.floor(finiteNumber(pos.y)),
                }
            end
        end
        for key, frame in pairs(hudFrames) do
            if frame and frame.Parent then
                placeHud(key, frame)
            end
        end
    end

    local function collectConfigData()
        return {
            version = CONFIG_VERSION,
            flags = collectFlagValues(),
            hud = collectHudValues(),
            scale = currentScale,
        }
    end

    local function applyConfigData(migrated)
        applyConfigFlags(migrated.flags or {})
        if migrated.scale ~= nil then
            currentScale = math.clamp(migrated.scale, 0.5, 1.5)
            uiScale.Scale = currentScale
        end
        applyHudValues(migrated.hud)
    end

    -- Saves every registered flag to XELIB/<name>.json via the executor
    -- file API. Returns false when no file API is available (Studio).
    function Window:SaveConfig(name)
        if Window._destroyed then
            return false
        end
        if type(env.WriteFile) ~= "function" then
            warnMissingApi("WriteFile")
            return false
        end
        pcall(function()
            if type(env.MakeFolder) == "function" then
                env.MakeFolder(CONFIG_FOLDER)
            end
        end)
        local data = collectConfigData()
        local ok, saved = pcall(env.WriteFile, configPath(name), encodeJSON(data))
        return ok and saved == true
    end

    -- Loads saved flags and applies them without firing callbacks.
    function Window:LoadConfig(name)
        if Window._destroyed then
            return false
        end
        if type(env.ReadFile) ~= "function" then
            warnMissingApi("ReadFile")
            return false
        end
        local path = configPath(name)
        if type(env.IsFile) == "function" then
            local okFile, exists = pcall(env.IsFile, path)
            if not okFile or exists ~= true then
                return false
            end
        end
        local okRead, content = pcall(env.ReadFile, path)
        if not okRead or type(content) ~= "string" then
            return false
        end
        local migrated = migrateConfig(decodeJSON(content))
        if not migrated then
            return false
        end
        applyConfigData(migrated)
        return true
    end

    function Window:DeleteConfig(name)
        if Window._destroyed then
            return false
        end
        if type(env.DeleteFile) ~= "function" then
            warnMissingApi("DeleteFile")
            return false
        end
        local ok, deleted = pcall(env.DeleteFile, configPath(name))
        return ok and deleted == true
    end

    -- Returns the current flag values as a JSON string.
    function Window:ExportConfig()
        if Window._destroyed then
            return nil
        end
        return encodeJSON(collectConfigData())
    end

    -- Applies flags from a JSON string made by ExportConfig or SaveConfig.
    function Window:ImportConfig(text)
        if Window._destroyed then
            return false
        end
        local migrated = migrateConfig(decodeJSON(text))
        if not migrated then
            return false
        end
        applyConfigData(migrated)
        return true
    end

    -- Puts every flag back to the value it had when it was registered.
    function Window:ResetToDefaults()
        if Window._destroyed then
            return 0
        end
        local restored = 0
        for _, entry in pairs(flags) do
            if entry.initial ~= nil and applyFlagValue(entry, entry.initial) then
                restored = restored + 1
            end
        end
        return restored
    end

    local function readAutoloadMap()
        if type(env.ReadFile) ~= "function" then
            return {}
        end
        if type(env.IsFile) == "function" then
            local okFile, exists = pcall(env.IsFile, AUTOLOAD_FILE)
            if not okFile or exists ~= true then
                return {}
            end
        end
        local ok, content = pcall(env.ReadFile, AUTOLOAD_FILE)
        if not ok or type(content) ~= "string" then
            return {}
        end
        local decoded = decodeJSON(content)
        if type(decoded) ~= "table" then
            return {}
        end
        return decoded
    end

    local function writeAutoloadMap(map)
        if type(env.WriteFile) ~= "function" then
            warnMissingApi("WriteFile")
            return false
        end
        pcall(function()
            if type(env.MakeFolder) == "function" then
                env.MakeFolder(CONFIG_FOLDER)
            end
        end)
        local ok, saved = pcall(env.WriteFile, AUTOLOAD_FILE, encodeJSON(map))
        return ok and saved == true
    end

    local function currentPlaceKey()
        local ok, placeId = pcall(function()
            return tostring(game.PlaceId)
        end)
        return ok and placeId or "0"
    end

    -- Turns auto-load on or off for this place. The saved name is loaded
    -- by the next MakeWindow call in the same place.
    function Window:SetAutoload(enabled, name)
        if Window._destroyed then
            return false
        end
        local place = currentPlaceKey()
        local map = readAutoloadMap()
        if enabled == false or enabled == nil then
            map[place] = nil
        elseif type(enabled) == "string" then
            map[place] = enabled
        else
            map[place] = tostring(name or "default")
        end
        return writeAutoloadMap(map)
    end

    function Window:GetAutoload()
        local map = readAutoloadMap()
        local value = map[currentPlaceKey()]
        if type(value) == "string" and value ~= "" then
            return value
        end
        return nil
    end

    -- Lists saved config names in XELIB/ when the executor has listfiles.
    function Window:GetConfigs()
        if Window._destroyed then
            return {}
        end
        if type(env.ListFiles) ~= "function" then
            warnMissingApi("ListFiles")
            return {}
        end
        local ok, files = pcall(env.ListFiles, CONFIG_FOLDER)
        if not ok or type(files) ~= "table" then
            return {}
        end
        local seen = {}
        local names = {}
        for _, path in ipairs(files) do
            if type(path) == "string" then
                local fileName = path:match("([^/\\]+)%.json$")
                if fileName and fileName ~= "autoload" then
                    -- Sanitize display names the same way configPath does, so
                    -- files with odd characters cannot surface unsafe names.
                    local safe = fileName:gsub("[^%w_%-]", "_")
                    if safe == "" then
                        safe = "default"
                    end
                    if not seen[safe] then
                        seen[safe] = true
                        table.insert(names, safe)
                    end
                end
            end
        end
        table.sort(names)
        return names
    end

    -- Adds a ready-made config section to any tab or column. It provides a
    -- name input, saved list, Save/Load/Delete, Reset and an Autoload toggle.
    function Window:BuildConfigManager(parent)
        if Window._destroyed or type(parent) ~= "table" then
            return nil
        end
        local nameInput = parent:AddInput(
            "Config name",
            "default",
            nil,
            "Name used for save, load and delete"
        )
        local function configList()
            local list = Window:GetConfigs()
            if #list == 0 then
                list = { "default" }
            end
            return list
        end
        local savedDropdown = parent:AddDropdown(
            "Saved configs",
            configList(),
            function(value)
                if type(value) == "string"
                    and value ~= ""
                    and type(nameInput.Set) == "function" then
                    nameInput:Set(value, true)
                end
            end,
            "Pick a saved name to put it in the name box"
        )
        local function refreshList()
            if type(savedDropdown.SetOptions) == "function" then
                savedDropdown:SetOptions(configList(), true)
            end
        end
        local function currentName()
            local name = tostring(nameInput:Get() or "")
            if name == "" then
                return "default"
            end
            return name
        end
        parent:AddButton("Save config", function()
            local name = currentName()
            if Window:SaveConfig(name) then
                refreshList()
                Window:Notify({
                    Title = "Config saved",
                    Text = name,
                    Type = "success",
                    Duration = 2,
                })
            else
                Window:Notify({
                    Title = "Save failed",
                    Text = "No file API is available",
                    Type = "error",
                    Duration = 2,
                })
            end
        end, "Write the current values to XELIB/", "primary")
        parent:AddButton("Load config", function()
            local name = currentName()
            if Window:LoadConfig(name) then
                Window:Notify({
                    Title = "Config loaded",
                    Text = name,
                    Type = "success",
                    Duration = 2,
                })
            else
                Window:Notify({
                    Title = "Load failed",
                    Text = "File not found or bad data",
                    Type = "error",
                    Duration = 2,
                })
            end
        end, "Apply a saved config without firing callbacks")
        parent:AddButton("Delete config", function()
            Window:DeleteConfig(currentName())
            refreshList()
        end, "Remove XELIB/<name>.json")
        parent:AddButton("Reset to defaults", function()
            Window:ResetToDefaults()
        end, "Put every control back to its default value")
        local autoloadInput = parent:AddInput(
            "Autoload config name",
            Window:GetAutoload() or "default",
            nil,
            "Which saved config Autoload loads on start"
        )
        parent:AddButton("Sync autoload name", function()
            local current = Window:GetAutoload()
            if type(autoloadInput.Set) == "function" then
                autoloadInput:Set(current or "default", true)
            end
        end, "Read the current autoload target back into the box", "secondary")
        parent:AddToggle(
            "Autoload this config",
            Window:GetAutoload() ~= nil,
            function(enabled)
                Window:SetAutoload(enabled == true, autoloadInput:Get())
            end,
            "Load this config on start in this place"
        )
        return { Name = nameInput, Configs = savedDropdown }
    end

    function Window:SetTheme(newTheme)
        if type(newTheme) == "string" then
            local wanted = newTheme:lower()
            local preset = nil
            for presetName, presetTheme in pairs(THEME_PRESETS) do
                if presetName:lower() == wanted then
                    preset = presetTheme
                    break
                end
            end
            if not preset then
                warn("[XELIB] SetTheme: unknown theme preset '" .. tostring(newTheme) .. "'")
                return
            end
            theme = mergeTheme(DEFAULT_THEME, preset, warnedThemeKeys)
            Window._theme = theme
            refreshTheme()
            return
        end
        if type(newTheme) ~= "table" then
            warn("[XELIB] SetTheme: expected a preset name or theme table, got " .. type(newTheme))
            return
        end
        theme = mergeTheme(theme, newTheme, warnedThemeKeys)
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

    -- Theme export uses hex strings, so the JSON is easy to share and edit.
    function Window:ExportTheme()
        local out = {}
        for key, value in pairs(theme) do
            if typeof(value) == "Color3" then
                out[key] = colorToHex(value)
            end
        end
        return encodeJSON(out)
    end

    function Window:ImportTheme(text)
        local decoded = decodeJSON(text)
        if type(decoded) ~= "table" then
            return false
        end
        local incoming = {}
        local count = 0
        for key, value in pairs(decoded) do
            if DEFAULT_THEME[key] ~= nil then
                local color = nil
                if typeof(value) == "Color3" then
                    color = value
                elseif type(value) == "string" then
                    color = hexToColor(value)
                end
                if color then
                    incoming[key] = color
                    count = count + 1
                end
            end
        end
        if count == 0 then
            return false
        end
        Window:SetTheme(incoming)
        return true
    end

    -- Registers a function that runs inside Destroy(), before the gui is
    -- removed. Use it to stop your own loops and restore camera or FOV.
    function Window:OnUnload(fn)
        if type(fn) ~= "function" then
            return
        end
        if Window._destroyed then
            pcall(fn)
            return
        end
        table.insert(unloadHooks, fn)
    end

    function Window:SetToggleKey(key)
        if typeof(key) == "EnumItem" then
            toggleKey = key
            if not isMobile then
                footerLabel.Text = "Toggle  " .. tostring(key.Name)
            end
        end
    end

-- module: core/lifecycle.lua
    function Window:Destroy()
        if Window._destroyed then
            return
        end
        Window._destroyed = true
        -- Bump the generation first, so every deferred continuation that was
        -- queued before Destroy() exits on its next wake-up.
        generation = generation + 1
        Window._generation = generation
        introCancelled = true

        -- Run user unload hooks first so they can stop loops and restore
        -- camera settings while the window is still valid.
        local hooks = {}
        for index, fn in ipairs(unloadHooks) do
            hooks[index] = fn
        end
        table.clear(unloadHooks)
        for _, fn in ipairs(hooks) do
            local ok, err = pcall(fn)
            if not ok then
                warn("[XELIB] unload hook error: " .. tostring(err))
            end
        end

        closePopovers()
        cancelKeyCaptures()
        stopAllDrags()
        table.clear(notificationQueue)
        table.clear(notifications)
        for _, stop in ipairs(dragStops) do
            pcall(stop)
        end
        table.clear(dragStops)

        for _, tween in ipairs(Window._tweens) do
            pcall(function()
                tween:Cancel()
            end)
        end
        table.clear(Window._tweens)

        for _, connection in ipairs(Window._connections) do
            pcall(function()
                connection:Disconnect()
            end)
        end
        table.clear(Window._connections)

        for _, object in ipairs(ownedInstances) do
            if object and object.Parent then
                pcall(function()
                    object:Destroy()
                end)
            end
        end
        table.clear(ownedInstances)
        table.clear(resizeListeners)

        if introGuiRef and introGuiRef.Parent then
            pcall(function()
                introGuiRef:Destroy()
            end)
        end
        introGuiRef = nil

        if type(closeCallback) == "function" then
            fireCallback(closeCallback)
        end
        singleton.Gui = nil
        if singleton.Toggle == toggleButton then
            singleton.Toggle = nil
        end
        singleton.Destroy = nil
        if genv then
            pcall(function()
                if genv.XELIB_SINGLETON == singleton then
                    genv.XELIB_SINGLETON = nil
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
    Window.Unload = Window.Destroy

    addConn(closeButton.MouseButton1Click:Connect(function()
        Window:Destroy()
    end))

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

    addConn(minimizeButton.MouseButton1Click:Connect(function()
        setMinimized(not isMinimized)
    end))

    if hideButton then
        addConn(hideButton.MouseButton1Click:Connect(function()
            Window:Toggle(false)
        end))
    end

    local stopDrag = makeDraggable(
        main,
        header,
        screenGui,
        Window._connections,
        dragHandle()
    )
    if stopDrag then
        table.insert(dragStops, stopDrag)
    end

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
            ZIndex = LAYERS.HUD - 100,
        }, screenGui)
        addCorner(toggleButton, isMobile and 999 or 10)
        local toggleStroke = addStroke(toggleButton, theme.Stroke, 1, 0.1)

        local toggleBars = {}
        local iconImage = config.ToggleIcon
        if type(iconImage) == "string" and iconImage ~= "" then
            local iconSize = isMobile and 16 or 18
            local iconOffset = (toggleSize - iconSize) * 0.5
            create("ImageLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(iconOffset, iconOffset),
                Size = UDim2.fromOffset(iconSize, iconSize),
                Image = iconImage,
                ZIndex = LAYERS.HUD - 98,
            }, toggleButton)
        elseif isMobile then
            for index = 1, 3 do
                table.insert(toggleBars, create("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, (index - 2) * 7),
                    Size = UDim2.fromOffset(16, 2),
                    BackgroundColor3 = theme.Text,
                    BorderSizePixel = 0,
                    ZIndex = LAYERS.HUD - 98,
                }, toggleButton))
            end
        else
            for index = 1, 3 do
                table.insert(toggleBars, create("Frame", {
                    Position = UDim2.fromOffset(13, 12 + (index - 1) * 7),
                    Size = UDim2.fromOffset(14, 1),
                    BackgroundColor3 = theme.Text,
                    BorderSizePixel = 0,
                    ZIndex = LAYERS.HUD - 98,
                }, toggleButton))
            end
        end

        if isMobile then
            toggleButton.Visible = not isOpen
        end

        bindTheme(function(active)
            toggleButton.BackgroundColor3 = active.Surface
            toggleStroke.Color = active.Stroke
            for _, bar in ipairs(toggleBars) do
                bar.BackgroundColor3 = active.Text
            end
        end)

        addConn(toggleButton.MouseEnter:Connect(function()
            safeTween(toggleButton, ANIM.Fast, { BackgroundColor3 = theme.SurfaceAlt })
        end))
        addConn(toggleButton.MouseLeave:Connect(function()
            safeTween(toggleButton, ANIM.Fast, { BackgroundColor3 = theme.Surface })
        end))
        addConn(toggleButton.MouseButton1Click:Connect(function()
            Window:Toggle()
        end))

        -- The toggle button can be dragged. Its position is saved in configs
        -- together with the other HUD positions.
        placeHud("toggle", toggleButton)
        local stopToggleDrag = makeDraggable(
            toggleButton,
            toggleButton,
            screenGui,
            Window._connections,
            dragHandle(),
            function()
                saveHudPosition("toggle", toggleButton)
            end
        )
        if stopToggleDrag then
            table.insert(dragStops, stopToggleDrag)
        end

        singleton.Toggle = toggleButton
    end

    addConn(UserInputService.WindowFocusReleased:Connect(function()
        -- Do not keep a drag alive after the window loses focus.
        stopAllDrags()
        cancelKeyCaptures()
    end))

    table.insert(Window._connections, UserInputService.InputBegan:Connect(function(input, processed)
        if processed then
            return
        end
        if Window._destroyed then
            return
        end
        -- Escape or gamepad B closes popovers and cancels key capture.
        if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonB then
            if keyCaptureCount > 0 then
                cancelKeyCaptures()
            else
                closePopovers()
                local focused = UserInputService:GetFocusedTextBox()
                if focused then
                    pcall(function()
                        focused:ReleaseFocus()
                    end)
                end
            end
            return
        end
        if keyCaptureCount > 0 then
            return
        end
        if input.KeyCode == toggleKey then
            Window:Toggle()
        end
    end))

    addConn(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        refreshSearch()
    end))

-- module: hud/keybind_hud.lua
    -- Floating keybind list (HUD).
    local keybindHud = nil
    local keybindHudRows = nil

    local function buildKeybindHud()
        if keybindHud then
            return
        end
        keybindHud = create("Frame", {
            Name = "KeybindList",
            Position = UDim2.fromOffset(16, 16),
            Size = UDim2.fromOffset(190, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = theme.Surface,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = LAYERS.HUD + 1,
        }, screenGui)
        table.insert(ownedInstances, keybindHud)
        addCorner(keybindHud, 8)
        local stroke = addStroke(keybindHud, theme.Stroke, 1, 0.2)
        create("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
        }, keybindHud)
        create("UIListLayout", {
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, keybindHud)
        keybindHudRows = create("Frame", {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
        }, keybindHud)
        create("UIListLayout", {
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, keybindHudRows)
        bindTheme(function(active)
            keybindHud.BackgroundColor3 = active.Surface
            stroke.Color = active.Stroke
            refreshKeybindHud()
        end)

        -- Draggable HUD. The position is restored from configs.
        placeHud("keybindList", keybindHud)
        local stopHudDrag = makeDraggable(
            keybindHud,
            keybindHud,
            screenGui,
            Window._connections,
            dragHandle(),
            function()
                saveHudPosition("keybindList", keybindHud)
            end
        )
        if stopHudDrag then
            table.insert(dragStops, stopHudDrag)
        end
    end

    -- Rows are pooled and reused, so theme changes and key toggles never
    -- destroy or recreate TextLabels.
    local keybindHudLabels = {}
    refreshKeybindHud = function()
        if not keybindHud or not keybindHud.Visible or not keybindHudRows then
            return
        end
        local function rowAt(index)
            local label = keybindHudLabels[index]
            if label and label.Parent then
                return label
            end
            label = create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 15),
                BackgroundTransparency = 1,
                Font = FONT_REGULAR,
                Text = "",
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextColor3 = theme.Text,
                Visible = false,
            }, keybindHudRows)
            keybindHudLabels[index] = label
            return label
        end

        local used = 0
        for index, item in ipairs(keybindList) do
            used = index
            local label = rowAt(index)
            local keyName = keybindKeyName(item.getKey())
            local isActive = type(item.getActive) == "function"
                and item.getActive() == true
            label.Text = item.label .. "  -  " .. keyName .. "  (" .. item.getMode() .. ")"
                .. (isActive and "  [active]" or "")
            label.TextColor3 = isActive and theme.Accent or theme.Text
            label.LayoutOrder = index
            label.Visible = true
        end
        if #keybindList == 0 then
            used = 1
            local label = rowAt(1)
            label.Text = "No keybinds"
            label.TextColor3 = theme.Muted
            label.LayoutOrder = 1
            label.Visible = true
        end
        for index = used + 1, #keybindHudLabels do
            keybindHudLabels[index].Visible = false
        end
    end

    function Window:SetKeybindList(enabled)
        if Window._destroyed then
            return
        end
        enabled = enabled == true
        if enabled then
            buildKeybindHud()
        end
        if keybindHud then
            keybindHud.Visible = enabled
        end
        if enabled then
            refreshKeybindHud()
        end
    end

-- module: hud/watermark.lua
    -- Corner watermark with FPS and ping.
    local watermarkFrame = nil
    local watermarkLabel = nil

    local function buildWatermark()
        if watermarkFrame then
            return
        end
        local prefix = type(config.Watermark) == "string" and config.Watermark or windowName
        watermarkFrame = create("Frame", {
            Name = "Watermark",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -16, 0, 16),
            Size = UDim2.fromOffset(0, 26),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = theme.Surface,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = LAYERS.HUD,
        }, screenGui)
        table.insert(ownedInstances, watermarkFrame)
        addCorner(watermarkFrame, 13)
        local stroke = addStroke(watermarkFrame, theme.Stroke, 1, 0.2)
        create("UIPadding", {
            PaddingLeft = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 12),
        }, watermarkFrame)
        watermarkLabel = create("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            Font = FONT_MEDIUM,
            Text = prefix,
            TextSize = 11,
            TextColor3 = theme.Muted,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            ZIndex = LAYERS.HUD + 1,
        }, watermarkFrame)
        bindTheme(function(active)
            watermarkFrame.BackgroundColor3 = active.Surface
            stroke.Color = active.Stroke
            watermarkLabel.TextColor3 = active.Text
        end)

        placeHud("watermark", watermarkFrame)
        local stopWatermarkDrag = makeDraggable(
            watermarkFrame,
            watermarkFrame,
            screenGui,
            Window._connections,
            dragHandle(),
            function()
                saveHudPosition("watermark", watermarkFrame)
            end
        )
        if stopWatermarkDrag then
            table.insert(dragStops, stopWatermarkDrag)
        end
        local frames = 0
        local elapsed = 0
        local cachedPingItem = nil
        table.insert(Window._connections, RunService.Heartbeat:Connect(function(dt)
            if Window._destroyed or not watermarkFrame or not watermarkFrame.Visible then
                return
            end
            frames = frames + 1
            elapsed = elapsed + dt
            if elapsed < 0.5 then
                return
            end
            local fps = math.floor(frames / elapsed + 0.5)
            frames = 0
            elapsed = 0
            local pingText = "-"
            pcall(function()
                if not cachedPingItem then
                    local stats = game:GetService("Stats")
                    cachedPingItem = stats.Network.ServerStatsItem["Data Ping"]
                end
                if cachedPingItem then
                    pingText = tostring(math.floor(tonumber(cachedPingItem:GetValue()) or 0))
                end
            end)
            watermarkLabel.Text = prefix .. "  |  " .. tostring(fps) .. " FPS  |  "
                .. pingText .. " ms"
        end))
    end

    function Window:SetWatermark(enabled)
        if Window._destroyed then
            return
        end
        buildWatermark()
        watermarkFrame.Visible = enabled == true
    end

-- module: hud/arraylist.lua
    -- Simple floating list for target, spectator or player info rows.
    function Window:CreateArrayList(name)
        if Window._destroyed then
            return nil
        end
        local listName = tostring(name or "arrayList")
        local posKey = "arrayList_" .. listName
        local frame = create("Frame", {
            Name = "ArrayList_" .. listName,
            Position = UDim2.fromOffset(16, 240),
            Size = UDim2.fromOffset(170, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = theme.Surface,
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = LAYERS.HUD + 2,
        }, screenGui)
        table.insert(ownedInstances, frame)
        addCorner(frame, 8)
        local stroke = addStroke(frame, theme.Stroke, 1, 0.2)
        create("UIPadding", {
            PaddingTop = UDim.new(0, 6),
            PaddingBottom = UDim.new(0, 6),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
        }, frame)
        create("UIListLayout", {
            Padding = UDim.new(0, 3),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, frame)

        local entries = {}
        local nextId = 0
        local api = { Instance = frame, Visible = true }

        bindTheme(function(active)
            frame.BackgroundColor3 = active.Surface
            stroke.Color = active.Stroke
            for _, entry in pairs(entries) do
                if entry.label.Parent then
                    entry.label.TextColor3 = active.Text
                end
            end
        end)

        function api:Add(text)
            nextId = nextId + 1
            local id = nextId
            local label = create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 15),
                BackgroundTransparency = 1,
                Font = FONT_MEDIUM,
                Text = tostring(text or ""),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextColor3 = theme.Text,
                LayoutOrder = id,
                ZIndex = LAYERS.HUD + 3,
            }, frame)
            entries[id] = { label = label }
            frame.Visible = api.Visible == true
            return id
        end

        function api:Set(id, text)
            local entry = entries[id]
            if entry and entry.label.Parent then
                entry.label.Text = tostring(text or "")
            end
        end

        function api:Remove(id)
            local entry = entries[id]
            if entry then
                if entry.label.Parent then
                    entry.label:Destroy()
                end
                entries[id] = nil
            end
            if next(entries) == nil then
                frame.Visible = false
            end
        end

        function api:Clear()
            for _, entry in pairs(entries) do
                if entry.label.Parent then
                    entry.label:Destroy()
                end
            end
            table.clear(entries)
            frame.Visible = false
        end

        function api:SetVisible(visible)
            api.Visible = visible == true
            frame.Visible = api.Visible and next(entries) ~= nil
        end

        function api:Destroy()
            if frame.Parent then
                frame:Destroy()
            end
            hudFrames[posKey] = nil
            hudPositions[posKey] = nil
        end

        placeHud(posKey, frame)
        local stopListDrag = makeDraggable(
            frame,
            frame,
            screenGui,
            Window._connections,
            dragHandle(),
            function()
                saveHudPosition(posKey, frame)
            end
        )
        if stopListDrag then
            table.insert(dragStops, stopListDrag)
        end
        return api
    end

-- module: core/startup.lua
    if config.Watermark then
        Window:SetWatermark(true)
    end
    if config.KeybindList == true then
        Window:SetKeybindList(true)
    end
    if finiteNumber(config.Scale) ~= nil then
        Window:SetScale(config.Scale)
    end
    -- Startup config precedence: an explicit config.Config always wins.
    -- Autoload only runs when no explicit config is passed.
    if config.Autoload then
        Window:SetAutoload(
            true,
            type(config.Autoload) == "string" and config.Autoload or "default"
        )
    end
    local startupConfigName = nil
    if type(config.Config) == "string" and config.Config ~= "" then
        startupConfigName = config.Config
    else
        startupConfigName = Window:GetAutoload()
    end
    if startupConfigName then
        -- Controls register their flags after MakeWindow returns. Defer the
        -- load so the saved values can reach those controls.
        local startupToken = generation
        task.defer(function()
            if Window._destroyed or startupToken ~= generation then
                return
            end
            Window:LoadConfig(startupConfigName)
        end)
    end

    uiScale.Scale = 0.97
    safeTween(uiScale, ANIM.Normal, { Scale = currentScale })

    Window._destroyHook = function()
        Window:Destroy()
    end
    singleton.Destroy = Window._destroyHook

    return Window
end


-- module: core/init.lua
local function Create(config: WindowConfig?)
    return XELIB:MakeWindow(config)
end

XELIB.Create = Create

-- Shortcut for XELIB:Notify({ Title = ..., Text = ..., Duration = ... })
-- or XELIB:Notify(title, message, duration).
function XELIB:Notify(...)
    local window = XELIB.ActiveWindow
    if window and type(window.Notify) == "function" then
        return window:Notify(...)
    end
    return nil
end

-- Internal helpers exposed for the automated test suite.
-- Build with --test to keep this table in the bundle.
if INCLUDE_TEST_API then
    XELIB._test = {
        finiteNumber = finiteNumber,
        roundTo = roundTo,
        formatNumber = formatNumber,
        encodeJSON = encodeJSON,
        decodeJSON = decodeJSON,
        mergeTheme = mergeTheme,
        normalizeKeybindMode = normalizeKeybindMode,
        resolveKeybindKey = resolveKeybindKey,
        keybindKeyName = keybindKeyName,
        inputMatchesKey = inputMatchesKey,
        colorToHex = colorToHex,
        hexToColor = hexToColor,
        parseHexColor = parseHexColor,
        resolveEnvironment = resolveEnvironment,
        layers = LAYERS,
    }
end

return XELIB
