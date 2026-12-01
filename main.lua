
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- =========================
-- CONFIG
-- =========================

local ADMIN_KEY = "Key_jndiji2@"

local GET_KEY_LINK = "https://sitetop.net/JtqJiK"

local HUB_LINK = "https://cdn.luaprotect.dev/u/2c4b47/TrQhGLajbtsI1znY"

-- =========================
-- CREATE GUI
-- =========================

local old = PlayerGui:FindFirstChild("KeySystem")
if old then
    old:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "KeySystem"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 999
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(380, 250)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(255, 204, 0)
Main.BorderSizePixel = 0
Main.Parent = Gui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(120, 90, 0)
Stroke.Thickness = 2
Stroke.Parent = Main

-- =========================
-- TITLE
-- =========================

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 45)
Title.Position = UDim2.fromOffset(10, 10)
Title.BackgroundTransparency = 1
Title.Text = "RX HUB - KEY SYSTEM"
Title.TextColor3 = Color3.fromRGB(25, 25, 25)
Title.TextSize = 23
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- =========================
-- KEY INPUT
-- =========================

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -40, 0, 45)
KeyBox.Position = UDim2.fromOffset(20, 65)
KeyBox.BackgroundColor3 = Color3.fromRGB(255, 244, 170)
KeyBox.BorderSizePixel = 0
KeyBox.PlaceholderText = "Nhập key vào đây..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(110, 100, 60)
KeyBox.Text = ""
KeyBox.TextColor3 = Color3.fromRGB(20, 20, 20)
KeyBox.TextSize = 16
KeyBox.Font = Enum.Font.Gotham
KeyBox.ClearTextOnFocus = false
KeyBox.ZIndex = 2
KeyBox.Parent = Main

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 9)
BoxCorner.Parent = KeyBox

-- =========================
-- GET KEY BUTTON
-- =========================

local GetKey = Instance.new("TextButton")
GetKey.Size = UDim2.new(0.43, 0, 0, 42)
GetKey.Position = UDim2.new(0.05, 0, 0, 125)
GetKey.BackgroundColor3 = Color3.fromRGB(255, 235, 70)
GetKey.BorderSizePixel = 0
GetKey.Text = "GET KEY"
GetKey.TextColor3 = Color3.fromRGB(20, 20, 20)
GetKey.TextSize = 15
GetKey.Font = Enum.Font.GothamBold
GetKey.ZIndex = 2
GetKey.Parent = Main

local GetCorner = Instance.new("UICorner")
GetCorner.CornerRadius = UDim.new(0, 9)
GetCorner.Parent = GetKey

-- =========================
-- CONFIRM BUTTON
-- =========================

local Confirm = Instance.new("TextButton")
Confirm.Size = UDim2.new(0.43, 0, 0, 42)
Confirm.Position = UDim2.new(0.52, 0, 0, 125)
Confirm.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
Confirm.BorderSizePixel = 0
Confirm.Text = "CONFIRM KEY"
Confirm.TextColor3 = Color3.fromRGB(20, 20, 20)
Confirm.TextSize = 14
Confirm.Font = Enum.Font.GothamBold
Confirm.ZIndex = 2
Confirm.Parent = Main

local ConfirmCorner = Instance.new("UICorner")
ConfirmCorner.CornerRadius = UDim.new(0, 9)
ConfirmCorner.Parent = Confirm

-- =========================
-- STATUS
-- =========================

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -30, 0, 40)
Status.Position = UDim2.fromOffset(15, 180)
Status.BackgroundTransparency = 1
Status.Text = "Vui lòng nhập key"
Status.TextColor3 = Color3.fromRGB(70, 60, 20)
Status.TextSize = 14
Status.Font = Enum.Font.GothamBold
Status.TextWrapped = true
Status.Parent = Main

-- =========================
-- GET KEY ACTION
-- =========================

GetKey.Activated:Connect(function()
    local copied = false

    if type(setclipboard) == "function" then
        copied = pcall(setclipboard, GET_KEY_LINK)
    end

    if copied then
        Status.Text = "Đã copy link lấy key!"
    else
        Status.Text = "Không copy được link. Hãy dùng link bên dưới:\n"
            .. GET_KEY_LINK
    end

    Status.TextColor3 = Color3.fromRGB(40, 40, 40)
end)

-- =========================
-- CONFIRM KEY ACTION
-- =========================

local checking = false

Confirm.Activated:Connect(function()
    if checking then
        return
    end

    local key = KeyBox.Text:match("^%s*(.-)%s*$") or ""

    if key == "" then
        Status.Text = "Vui lòng nhập key!"
        Status.TextColor3 = Color3.fromRGB(180, 0, 0)
        return
    end

    if key ~= ADMIN_KEY then
        Status.Text = "Key sai! Hãy kiểm tra lại."
        Status.TextColor3 = Color3.fromRGB(180, 0, 0)
        return
    end

    checking = true
    Confirm.Text = "LOADING..."
    Status.Text = "Key đúng! Đang tải RX HUB..."
    Status.TextColor3 = Color3.fromRGB(0, 110, 0)

    task.spawn(function()
        local success, err = pcall(function()
            assert(
                type(loadstring) == "function",
                "Môi trường không hỗ trợ loadstring"
            )

            local source = game:HttpGet(HUB_LINK)

            assert(
                type(source) == "string" and #source > 0,
                "Mã nguồn Hub rỗng hoặc tải thất bại"
            )

            local chunk, compileError = loadstring(source)

            assert(
                type(chunk) == "function",
                compileError or "Không biên dịch được mã Hub"
            )

            chunk()
        end)

        if success then
            Gui:Destroy()
        else
            warn("[RX HUB] Load error: " .. tostring(err))

            Status.Text = "Không tải được Hub! Kiểm tra Output."
            Status.TextColor3 = Color3.fromRGB(180, 0, 0)

            Confirm.Text = "CONFIRM KEY"
            checking = false
        end
    end)
end)
