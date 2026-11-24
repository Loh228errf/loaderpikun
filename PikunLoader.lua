local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local SCRIPT_ID = "f734cbc6d30b72abe044a3fb60543345"
local KEY_URL = "https://ads.luarmor.net/get_key?for=Checkpoints_Linkvertise-HSVJWPYAuoAP"
local KEY_FILE = "KEY/key.txt"
local SHOP_URL = "https://phantomarket.org/pricing"

local api
for _ = 1, 3 do
    local ok, lib = pcall(function()
        return loadstring(game:HttpGet("https://sdkapi-public.luarmor.net/library.lua"))()
    end)
    if ok and type(lib) == "table" then
        api = lib
        break
    end
    task.wait(1)
end
if api then
    api.script_id = SCRIPT_ID
end

local BLACK       = Color3.fromRGB(10, 10, 12)
local SURFACE     = Color3.fromRGB(20, 18, 26)
local SURFACE_HOV = Color3.fromRGB(30, 26, 40)
local LINE        = Color3.fromRGB(38, 32, 52)
local PURPLE      = Color3.fromRGB(138, 87, 255)
local PURPLE_HOV  = Color3.fromRGB(156, 112, 255)
local PURPLE_SOFT = Color3.fromRGB(175, 145, 255)
local TEXT        = Color3.fromRGB(235, 233, 242)
local MUTED       = Color3.fromRGB(125, 118, 145)
local DIM         = Color3.fromRGB(80, 74, 98)
local GREEN       = Color3.fromRGB(90, 210, 130)
local RED         = Color3.fromRGB(235, 85, 95)

local guiParent = (type(gethui) == "function" and gethui()) or PlayerGui
for _, name in ipairs({ "PikunKey", "PikunNotify" }) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

local function make(class, props)
    local inst = Instance.new(class)
    local parent = props.Parent
    props.Parent = nil
    for k, v in pairs(props) do inst[k] = v end
    inst.Parent = parent
    return inst
end

local function round(obj, px)
    make("UICorner", { CornerRadius = UDim.new(0, px), Parent = obj })
end

local function outline(obj, color)
    return make("UIStroke", {
        Color = color or LINE,
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = obj,
    })
end

local function tween(obj, t, goal, dir)
    local tw = TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), goal)
    tw:Play()
    return tw
end

local NotifyGui = make("ScreenGui", {
    Name = "PikunNotify",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 100,
    Parent = guiParent,
})

local notifyList = make("Frame", {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 16, 1, -16),
    Size = UDim2.new(0, 270, 1, -32),
    BackgroundTransparency = 1,
    Parent = NotifyGui,
})
make("UIListLayout", {
    VerticalAlignment = Enum.VerticalAlignment.Bottom,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 8),
    Parent = notifyList,
})

local notifyCount = 0
local function notify(title, message, color, duration)
    notifyCount = notifyCount + 1

    local tall = #tostring(message) > 38
    local slot = make("Frame", {
        Size = UDim2.new(1, 0, 0, tall and 70 or 54),
        BackgroundTransparency = 1,
        LayoutOrder = notifyCount,
        Parent = notifyList,
    })

    local card = make("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(-1, -24, 0, 0),
        BackgroundColor3 = BLACK,
        BorderSizePixel = 0,
        Parent = slot,
    })
    round(card, 8)
    outline(card)

    local stripe = make("Frame", {
        Size = UDim2.new(0, 3, 1, -18),
        Position = UDim2.new(0, 10, 0, 9),
        BackgroundColor3 = color or PURPLE,
        BorderSizePixel = 0,
        Parent = card,
    })
    round(stripe, 2)

    make("TextLabel", {
        Size = UDim2.new(1, -32, 0, 16),
        Position = UDim2.new(0, 22, 0, 9),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = TEXT,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = card,
    })
    make("TextLabel", {
        Size = UDim2.new(1, -32, 0, tall and 30 or 14),
        Position = UDim2.new(0, 22, 0, 29),
        BackgroundTransparency = 1,
        Text = message,
        TextColor3 = MUTED,
        TextSize = 12,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Parent = card,
    })

    tween(card, 0.35, { Position = UDim2.new(0, 0, 0, 0) })

    task.delay(duration or 3, function()
        tween(card, 0.3, { Position = UDim2.new(-1, -24, 0, 0) }, Enum.EasingDirection.In).Completed:Wait()
        tween(slot, 0.15, { Size = UDim2.new(1, 0, 0, 0) }).Completed:Wait()
        slot:Destroy()
    end)
end

local Gui = make("ScreenGui", {
    Name = "PikunKey",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent = guiParent,
})

local panel = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 320, 0, 184),
    BackgroundColor3 = BLACK,
    BorderSizePixel = 0,
    Parent = Gui,
})
round(panel, 10)
outline(panel)

local topBar = make("Frame", {
    Size = UDim2.new(1, 0, 0, 44),
    BackgroundTransparency = 1,
    Parent = panel,
})

make("TextLabel", {
    Size = UDim2.new(1, -60, 1, 0),
    Position = UDim2.new(0, 16, 0, 0),
    BackgroundTransparency = 1,
    RichText = true,
    Text = 'Pikun <font color="#8A57FF">Hub</font>',
    TextColor3 = TEXT,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = topBar,
})

local closeBtn = make("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -10, 0.5, 0),
    Size = UDim2.new(0, 26, 0, 26),
    BackgroundTransparency = 1,
    Text = "×",
    TextColor3 = MUTED,
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    Parent = topBar,
})
closeBtn.MouseEnter:Connect(function() tween(closeBtn, 0.15, { TextColor3 = TEXT }) end)
closeBtn.MouseLeave:Connect(function() tween(closeBtn, 0.15, { TextColor3 = MUTED }) end)

local inputBox = make("TextBox", {
    Position = UDim2.new(0, 16, 0, 44),
    Size = UDim2.new(1, -32, 0, 36),
    BackgroundColor3 = SURFACE,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
    ClipsDescendants = true,
    PlaceholderText = "Paste your key here",
    PlaceholderColor3 = DIM,
    Text = "",
    TextColor3 = TEXT,
    TextSize = 12,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = panel,
})
round(inputBox, 6)
local inputStroke = outline(inputBox)
make("UIPadding", {
    PaddingLeft = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 12),
    Parent = inputBox,
})
inputBox.Focused:Connect(function() tween(inputStroke, 0.15, { Color = PURPLE }) end)
inputBox.FocusLost:Connect(function() tween(inputStroke, 0.15, { Color = LINE }) end)

local buttonRow = make("Frame", {
    Position = UDim2.new(0, 16, 0, 90),
    Size = UDim2.new(1, -32, 0, 36),
    BackgroundTransparency = 1,
    Parent = panel,
})
make("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 8),
    Parent = buttonRow,
})

local function button(text, order, base, hover, textColor)
    local btn = make("TextButton", {
        Size = UDim2.new(0.5, -4, 1, 0),
        BackgroundColor3 = base,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = text,
        TextColor3 = textColor,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        LayoutOrder = order,
        Parent = buttonRow,
    })
    round(btn, 6)
    btn.MouseEnter:Connect(function() tween(btn, 0.15, { BackgroundColor3 = hover }) end)
    btn.MouseLeave:Connect(function() tween(btn, 0.15, { BackgroundColor3 = base }) end)
    return btn
end

local getKeyBtn = button("Get Key", 1, SURFACE, SURFACE_HOV, PURPLE_SOFT)
outline(getKeyBtn)
local checkBtn = button("Check Key", 2, PURPLE, PURPLE_HOV, Color3.new(1, 1, 1))

local buyBtn = make("TextButton", {
    Position = UDim2.new(0, 16, 0, 134),
    Size = UDim2.new(1, -32, 0, 34),
    BackgroundColor3 = SURFACE,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    RichText = true,
    Text = 'Buy <font color="#8A57FF">Premium</font>',
    TextColor3 = TEXT,
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    Parent = panel,
})
round(buyBtn, 6)
local buyStroke = outline(buyBtn, PURPLE)
buyStroke.Transparency = 0.45
buyBtn.MouseEnter:Connect(function()
    tween(buyBtn, 0.15, { BackgroundColor3 = SURFACE_HOV })
    tween(buyStroke, 0.15, { Transparency = 0 })
end)
buyBtn.MouseLeave:Connect(function()
    tween(buyBtn, 0.15, { BackgroundColor3 = SURFACE })
    tween(buyStroke, 0.15, { Transparency = 0.45 })
end)

local dragging, dragStart, startPos
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging, dragStart, startPos = true, input.Position, panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
local dragConn = UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local function closePanel()
    dragConn:Disconnect()
    Gui:Destroy()
end
closeBtn.MouseButton1Click:Connect(closePanel)

local function readKey()
    local ok, saved = pcall(function()
        if type(isfile) == "function" and not isfile(KEY_FILE) then return nil end
        return readfile(KEY_FILE)
    end)
    if ok and type(saved) == "string" then
        saved = saved:gsub("%s+", "")
        if #saved > 8 then return saved end
    end
end

local function saveKey(key)
    pcall(function()
        if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("KEY") then makefolder("KEY") end
        if type(writefile) == "function" then writefile(KEY_FILE, key) end
    end)
end

local function deleteKey()
    pcall(function()
        if type(delfile) == "function" and isfile(KEY_FILE) then delfile(KEY_FILE) end
    end)
end

local setClipboard = setclipboard or toclipboard
getKeyBtn.MouseButton1Click:Connect(function()
    if setClipboard and pcall(setClipboard, KEY_URL) then
        notify("Link copied", "Paste it in your browser.")
    else
        notify("Couldn't copy", "Executor has no clipboard access.", RED)
    end
end)

buyBtn.MouseButton1Click:Connect(function()
    if setClipboard and pcall(setClipboard, SHOP_URL) then
        notify("Shop link copied", "Paste it in your browser.", PURPLE)
    else
        notify("Premium shop", "phantomarket.org/pricing", PURPLE, 6)
    end
end)

local Messages = {
    KEY_HWID_LOCKED = "Key is tied to another device. Reset it in Discord.",
    KEY_INCORRECT = "Key not found or deleted.",
    KEY_INVALID = "That key is not valid.",
    KEY_EXPIRED = "Your key expired. Get a new one.",
    KEY_BANNED = "This key is banned.",
    SCRIPT_ID_INCORRECT = "Wrong script ID in the loader.",
    SCRIPT_ID_INVALID = "Wrong script ID in the loader.",
    INVALID_EXECUTOR = "Your executor is not supported.",
    SECURITY_ERROR = "Security check failed. Try again.",
    TIME_ERROR = "Your PC clock is wrong. Sync it and retry.",
}

local busy = false
local function resetCheck()
    checkBtn.Text = "Check Key"
    busy = false
end

local function checkKey(key, auto)
    if busy then return end
    if not api then
        notify("Key server offline", "Couldn't load Luarmor, try again later.", RED)
        return
    end
    key = (key or ""):gsub("%s+", "")
    if #key < 8 then
        notify("Invalid key", "That key looks too short.", RED)
        return
    end

    busy = true
    checkBtn.Text = "Checking..."

    task.spawn(function()
        local ok, result = pcall(api.check_key, key)
        if not ok or type(result) ~= "table" then
            notify("Request failed", "Check your connection and retry.", RED)
            return resetCheck()
        end

        if result.code == "KEY_VALID" then
            notify("Key valid", "Loading Pikun Hub...", GREEN)
            saveKey(key)
            script_key = key
            pcall(function() getgenv().script_key = key end)
            task.wait(0.6)
            closePanel()
            local loaded, err = pcall(function()
                loadstring(game:HttpGet("https://api.luarmor.net/files/v3/loaders/" .. SCRIPT_ID .. ".lua"))()
            end)
            if not loaded then
                loaded, err = pcall(api.load_script)
            end
            if not loaded then
                notify("Load failed", tostring(err), RED, 6)
            end
            return
        end

        if auto or result.code == "KEY_EXPIRED" or result.code == "KEY_INCORRECT" then
            deleteKey()
        end
        notify(auto and "Saved key failed" or "Key rejected", Messages[result.code] or tostring(result.message or result.code), RED, 5)
        resetCheck()
    end)
end

checkBtn.MouseButton1Click:Connect(function()
    checkKey(inputBox.Text, false)
end)

local saved = readKey()
if saved then
    inputBox.Text = saved
    notify("Saved key found", "Checking it now...")
    task.delay(0.5, function() checkKey(saved, true) end)
end
