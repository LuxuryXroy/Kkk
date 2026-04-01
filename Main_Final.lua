local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("SwitchHubUI") then
    CoreGui:FindFirstChild("SwitchHubUI"):Destroy()
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService") -- Thêm TweenService cho Notification

-- Thông số màu sắc & UI
local Colors = {
    MainBG = Color3.fromRGB(30, 32, 38),
    SidebarBG = Color3.fromRGB(22, 24, 28),
    CardBG = Color3.fromRGB(40, 42, 48),
    ButtonBlue = Color3.fromRGB(44, 117, 216),
    TextWhite = Color3.fromRGB(255, 255, 255),
    TextGray = Color3.fromRGB(180, 180, 180)
}
local TransparencyBG = 0.15 

-- 1. Tạo ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SwitchHubUI"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- 2. Nút Bật/Tắt UI (Hình tròn có Avatar)
local ToggleBtn = Instance.new("ImageButton")
ToggleBtn.Name = "ToggleButton"
ToggleBtn.Parent = ScreenGui
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Image = "rbxassetid://16060333448" -- Avatar ID của bạn
local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

-- 3. Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 650, 0, 400)
MainFrame.Position = UDim2.new(0.5, -325, 0.5, -200)
MainFrame.BackgroundColor3 = Colors.MainBG
MainFrame.BackgroundTransparency = TransparencyBG
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Visible = false -- Ẩn lúc đầu
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- Kéo thả Main Frame
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- 4. Topbar & Nút Xóa UI
local Topbar = Instance.new("Frame")
Topbar.Size = UDim2.new(1, 0, 0, 40)
Topbar.BackgroundTransparency = 1
Topbar.Parent = MainFrame

local IconApp = Instance.new("ImageLabel")
IconApp.Size = UDim2.new(0, 20, 0, 20)
IconApp.Position = UDim2.new(0, 10, 0, 10)
IconApp.BackgroundTransparency = 1
IconApp.Image = "rbxassetid://16060333448"
IconApp.Parent = Topbar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Position = UDim2.new(0, 40, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Switch Hub | Blox Fruit"
Title.TextColor3 = Colors.TextWhite
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Topbar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Colors.TextGray
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Topbar

-- Bảng Xác nhận Xóa UI
local ConfirmFrame = Instance.new("Frame")
ConfirmFrame.Size = UDim2.new(0, 250, 0, 120)
ConfirmFrame.Position = UDim2.new(0.5, -125, 0.5, -60)
ConfirmFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
ConfirmFrame.Visible = false
ConfirmFrame.ZIndex = 10
ConfirmFrame.Parent = MainFrame
Instance.new("UICorner", ConfirmFrame).CornerRadius = UDim.new(0, 8)

local ConfirmText = Instance.new("TextLabel")
ConfirmText.Size = UDim2.new(1, 0, 0, 50)
ConfirmText.BackgroundTransparency = 1
ConfirmText.Text = "Đóng hoàn toàn UI?"
ConfirmText.TextColor3 = Colors.TextWhite
ConfirmText.Font = Enum.Font.GothamSemibold
ConfirmText.TextWrapped = true
ConfirmText.ZIndex = 11
ConfirmText.Parent = ConfirmFrame

local YesBtn = Instance.new("TextButton")
YesBtn.Size = UDim2.new(0, 90, 0, 35)
YesBtn.Position = UDim2.new(0, 20, 1, -45)
YesBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
YesBtn.Text = "Đóng"
YesBtn.TextColor3 = Colors.TextWhite
YesBtn.Font = Enum.Font.GothamBold
YesBtn.ZIndex = 11
YesBtn.Parent = ConfirmFrame
Instance.new("UICorner", YesBtn).CornerRadius = UDim.new(0, 6)

local NoBtn = Instance.new("TextButton")
NoBtn.Size = UDim2.new(0, 90, 0, 35)
NoBtn.Position = UDim2.new(1, -110, 1, -45)
NoBtn.BackgroundColor3 = Colors.CardBG
NoBtn.Text = "Hủy"
NoBtn.TextColor3 = Colors.TextWhite
NoBtn.Font = Enum.Font.GothamBold
NoBtn.ZIndex = 11
NoBtn.Parent = ConfirmFrame
Instance.new("UICorner", NoBtn).CornerRadius = UDim.new(0, 6)

CloseBtn.MouseButton1Click:Connect(function() ConfirmFrame.Visible = true end)
NoBtn.MouseButton1Click:Connect(function() ConfirmFrame.Visible = false end)
YesBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- 5. Hệ thống Quản lý Trang & Tabs
local PagesFolder = Instance.new("Folder", MainFrame)
local Pages = {}
local SidebarButtons = {}
local InnerTabFrames = {}

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -150, 1, -80)
ContentArea.Position = UDim2.new(0, 150, 0, 40)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

-- Hàm chuyển đổi Trang ở Menu Trái
local function SwitchSidebarTab(targetPageName)
    -- Ẩn tất cả trang và tab con đang mở
    for name, page in pairs(Pages) do
        page.Visible = (name == targetPageName)
        if page:FindFirstChild("CardsGrid") then
            page.CardsGrid.Visible = true -- Reset lại Grid khi vào trang
        end
    end
    for _, tab in pairs(InnerTabFrames) do
        tab.Visible = false
    end
    
    -- Cập nhật màu nút bên trái
    for name, btnData in pairs(SidebarButtons) do
        local isSelected = (name == targetPageName)
        btnData.Btn.BackgroundTransparency = isSelected and 0.93 or 1
        btnData.Icon.ImageColor3 = isSelected and Colors.ButtonBlue or Colors.TextGray
        btnData.Label.TextColor3 = isSelected and Colors.TextWhite or Colors.TextGray
    end
end

-- 6. Sidebar (Menu trái)
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 150, 1, -80)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundColor3 = Colors.SidebarBG
Sidebar.BackgroundTransparency = 0.5
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.Parent = Sidebar
SidebarLayout.Padding = UDim.new(0, 5)

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.Parent = Sidebar
SidebarPadding.PaddingTop = UDim.new(0, 10)
SidebarPadding.PaddingLeft = UDim.new(0, 10)
SidebarPadding.PaddingRight = UDim.new(0, 10)

-- Hàm tạo Nút Sidebar
local function CreateSidebarButton(text, iconId, pageName)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 32)
    Btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Text = ""
    Btn.Parent = Sidebar
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    
    local Icon = Instance.new("ImageLabel")
    Icon.Size = UDim2.new(0, 16, 0, 16)
    Icon.Position = UDim2.new(0, 10, 0.5, -8)
    Icon.BackgroundTransparency = 1
    Icon.Image = iconId
    Icon.Parent = Btn
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -35, 1, 0)
    Label.Position = UDim2.new(0, 35, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Btn
    
    SidebarButtons[pageName] = {Btn = Btn, Icon = Icon, Label = Label}
    
    Btn.MouseButton1Click:Connect(function()
        SwitchSidebarTab(pageName)
    end)
end

-- 7. Hàm Tạo Trang và Chức năng (Cards & Click Tab)
local function CreatePage(pageName)
    local Page = Instance.new("Frame")
    Page.Name = pageName
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.Visible = false
    Page.Parent = ContentArea
    Pages[pageName] = Page
    
    local CardsGrid = Instance.new("Frame")
    CardsGrid.Name = "CardsGrid"
    CardsGrid.Size = UDim2.new(1, -20, 1, -20)
    CardsGrid.Position = UDim2.new(0, 10, 0, 10)
    CardsGrid.BackgroundTransparency = 1
    CardsGrid.Parent = Page

    local UIGridLayout = Instance.new("UIGridLayout")
    UIGridLayout.CellSize = UDim2.new(0.48, 0, 0, 110)
    UIGridLayout.CellPadding = UDim2.new(0.04, 0, 0, 15)
    UIGridLayout.Parent = CardsGrid

    return Page, CardsGrid
end

local function CreateCard(title, desc, parentGrid, pageName)
    local Card = Instance.new("Frame")
    Card.BackgroundColor3 = Colors.CardBG
    Card.BackgroundTransparency = 0.2
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
    
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(80, 80, 85)
    Stroke.Parent = Card

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(1, -20, 0, 25)
    TitleLabel.Position = UDim2.new(0, 15, 0, 15)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = title
    TitleLabel.TextColor3 = Colors.TextWhite
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 18
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = Card

    local DescLabel = Instance.new("TextLabel")
    DescLabel.Size = UDim2.new(1, -20, 0, 15)
    DescLabel.Position = UDim2.new(0, 15, 0, 40)
    DescLabel.BackgroundTransparency = 1
    DescLabel.Text = desc
    DescLabel.TextColor3 = Colors.TextGray
    DescLabel.Font = Enum.Font.Gotham
    DescLabel.TextSize = 12
    DescLabel.TextXAlignment = Enum.TextXAlignment.Left
    DescLabel.Parent = Card

    local ClickBtn = Instance.new("TextButton")
    ClickBtn.Size = UDim2.new(1, -20, 0, 25)
    ClickBtn.Position = UDim2.new(0, 10, 1, -35)
    ClickBtn.BackgroundColor3 = Colors.ButtonBlue
    ClickBtn.Text = "Click Tab"
    ClickBtn.TextColor3 = Colors.TextWhite
    ClickBtn.Font = Enum.Font.GothamBold
    ClickBtn.TextSize = 14
    ClickBtn.Parent = Card
    Instance.new("UICorner", ClickBtn).CornerRadius = UDim.new(0, 4)

    Card.Parent = parentGrid
    return ClickBtn
end

local function CreateInnerTab(tabName, parentPageName)
    local TabFrame = Instance.new("ScrollingFrame")
    TabFrame.Size = UDim2.new(1, -20, 1, -20)
    TabFrame.Position = UDim2.new(0, 10, 0, 10)
    TabFrame.BackgroundTransparency = 1
    TabFrame.ScrollBarThickness = 2
    TabFrame.Visible = false
    TabFrame.Parent = ContentArea
    InnerTabFrames[tabName] = TabFrame

    local BackBtn = Instance.new("TextButton")
    BackBtn.Size = UDim2.new(0, 80, 0, 25)
    BackBtn.BackgroundColor3 = Colors.CardBG
    BackBtn.Text = "<"
    BackBtn.TextColor3 = Colors.TextWhite
    BackBtn.Font = Enum.Font.GothamSemibold
    BackBtn.Parent = TabFrame
    Instance.new("UICorner", BackBtn).CornerRadius = UDim.new(0, 4)

    -- Nút quay lại: Ẩn tab hiện tại, hiện lại bảng CardsGrid của trang tương ứng
    BackBtn.MouseButton1Click:Connect(function()
        TabFrame.Visible = false
        if Pages[parentPageName] and Pages[parentPageName]:FindFirstChild("CardsGrid") then
            Pages[parentPageName].CardsGrid.Visible = true
        end
    end)
    return TabFrame
end

local function BindClickTab(clickBtn, tabFrame, parentGrid)
    clickBtn.MouseButton1Click:Connect(function()
        parentGrid.Visible = false
        for _, v in pairs(InnerTabFrames) do v.Visible = false end
        tabFrame.Visible = true
    end)
end

-- ================= CÀI ĐẶT CÁC TRANG & NÚT =================

-- Nút bên Sidebar với Icon
CreateSidebarButton("Farming", "rbxassetid://7733674079", "FarmingPage") 
CreateSidebarButton("</> Tools Beta", "rbxassetid://7733765045", "ToolsPage")
CreateSidebarButton("Setting", "rbxassetid://7733679610", "SettingPage")
CreateSidebarButton("Information", "rbxassetid://7733677306", "InfoPage")

-- TRANG 1: FARMING
local PageFarming, GridFarming = CreatePage("FarmingPage")
local c1 = CreateCard("Auto Fruits", "Nhặt Trái/Quay/lưu trữ", GridFarming, "FarmingPage")
local c2 = CreateCard("Teleport/Time", "Dịch Chuyển/thời gian", GridFarming, "FarmingPage")
local c3 = CreateCard("Farming", "Xương/Vua bột...", GridFarming, "FarmingPage")
local c4 = CreateCard("Esp Local", "Định vị...", GridFarming, "FarmingPage")

BindClickTab(c1, CreateInnerTab("AutoFruits_Tab", "FarmingPage"), GridFarming)
BindClickTab(c2, CreateInnerTab("Teleport_Tab", "FarmingPage"), GridFarming)
BindClickTab(c3, CreateInnerTab("Farm_Tab", "FarmingPage"), GridFarming)
BindClickTab(c4, CreateInnerTab("ESP_Tab", "FarmingPage"), GridFarming)

-- TRANG 2: TOOLS BETA
local PageTools, GridTools = CreatePage("ToolsPage")
local c5 = CreateCard("Server Hop", "Đổi máy chủ tự động", GridTools, "ToolsPage")
BindClickTab(c5, CreateInnerTab("ServerHop_Tab", "ToolsPage"), GridTools)

-- TRANG 3: SETTING
local PageSetting, GridSetting = CreatePage("SettingPage")
local c6 = CreateCard("Theme Color", "Đổi màu giao diện", GridSetting, "SettingPage")
local c7 = CreateCard("Binds", "Cài đặt phím tắt", GridSetting, "SettingPage")
BindClickTab(c6, CreateInnerTab("Theme_Tab", "SettingPage"), GridSetting)
BindClickTab(c7, CreateInnerTab("Binds_Tab", "SettingPage"), GridSetting)

-- TRANG 4: INFORMATION
local PageInfo, GridInfo = CreatePage("InfoPage")
local c8 = CreateCard("About Script", "Thông tin phiên bản", GridInfo, "InfoPage")
BindClickTab(c8, CreateInnerTab("About_Tab", "InfoPage"), GridInfo)

-- Mặc định mở tab Farming đầu tiên
SwitchSidebarTab("FarmingPage")


-- 8. Footer (Thanh dưới cùng)
local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, 0, 0, 40)
Footer.Position = UDim2.new(0, 0, 1, -40)
Footer.BackgroundTransparency = 1
Footer.Parent = MainFrame

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(0, 150, 0, 24)
SearchBox.Position = UDim2.new(0, 160, 0.5, -12)
SearchBox.BackgroundColor3 = Colors.CardBG
SearchBox.Text = "  🔍 Search..."
SearchBox.TextColor3 = Colors.TextGray
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.Parent = Footer
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 12)

local Watermark = Instance.new("TextLabel")
Watermark.Size = UDim2.new(0, 300, 1, 0)
Watermark.Position = UDim2.new(1, -310, 0, 0)
Watermark.BackgroundTransparency = 1
Watermark.Text = "Vision 2.1 | Blox Fruit | By - ObiiSenPai"
Watermark.TextColor3 = Colors.TextWhite
Watermark.Font = Enum.Font.GothamBold
Watermark.TextSize = 12
Watermark.TextXAlignment = Enum.TextXAlignment.Right
Watermark.Parent = Footer

-- ================= HỆ THỐNG THÔNG BÁO (NOTIFICATION) =================
local function SendNotification(title, text, duration)
    -- Tạo Frame thông báo
    local NotifFrame = Instance.new("Frame")
    NotifFrame.Size = UDim2.new(0, 260, 0, 70)
    NotifFrame.Position = UDim2.new(1, 50, 1, -100) -- Bắt đầu ở ngoài màn hình (góc dưới phải)
    NotifFrame.BackgroundColor3 = Colors.CardBG
    NotifFrame.BorderSizePixel = 0
    NotifFrame.ZIndex = 100
    NotifFrame.Parent = ScreenGui
    
    -- Bo góc cho thông báo
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = NotifFrame
    
    -- Viền mỏng trang trí
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Colors.ButtonBlue
    Stroke.Thickness = 1.5
    Stroke.Parent = NotifFrame

    -- Tiêu đề
    local TitleLbl = Instance.new("TextLabel")
    TitleLbl.Size = UDim2.new(1, -20, 0, 30)
    TitleLbl.Position = UDim2.new(0, 10, 0, 5)
    TitleLbl.BackgroundTransparency = 1
    TitleLbl.Text = title
    TitleLbl.TextColor3 = Colors.TextWhite
    TitleLbl.Font = Enum.Font.GothamBold
    TitleLbl.TextSize = 14
    TitleLbl.ZIndex = 101
    TitleLbl.Parent = NotifFrame

    -- Nội dung
    local MsgLbl = Instance.new("TextLabel")
    MsgLbl.Size = UDim2.new(1, -20, 0, 30)
    MsgLbl.Position = UDim2.new(0, 10, 0, 30)
    MsgLbl.BackgroundTransparency = 1
    MsgLbl.Text = text
    MsgLbl.TextColor3 = Color3.fromRGB(85, 255, 127) -- Màu xanh lá báo thành công
    MsgLbl.Font = Enum.Font.GothamSemibold
    MsgLbl.TextSize = 14
    MsgLbl.ZIndex = 101
    MsgLbl.Parent = NotifFrame

    -- Hiệu ứng trượt vào
    local tweenIn = TweenService:Create(NotifFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(1, -280, 1, -100)})
    tweenIn:Play()

    -- Đợi hết thời gian và trượt ra
    task.delay(duration, function()
        local tweenOut = TweenService:Create(NotifFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(1, 50, 1, -100)})
        tweenOut:Play()
        tweenOut.Completed:Wait()
        NotifFrame:Destroy() -- Xóa UI Notification để giải phóng bộ nhớ
        
    end)
end

-- Kích hoạt thông báo khi vừa chạy script xong
SendNotification(" Switch Hub | Blox Fruits ", " Notification Thành Công ", 3.5)


-- =====================================================================
-- REDZ HUB INTEGRATION - Thêm vào các Tab có sẵn
-- =====================================================================

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- World Detection
local World1, World2, World3 = false, false, false
if game.PlaceId == 2753915549 or game.PlaceId == 85211729168715 then
    World1 = true
elseif game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then
    World2 = true
elseif game.PlaceId == 7449423635 or game.PlaceId == 100117331123089 then
    World3 = true
end

local Plr = game:GetService("Players").LocalPlayer
local v391_tele = false

-- =====================================================================
-- UTILITY FUNCTIONS (từ redz)
-- =====================================================================
function AutoHaki()
    local char = Plr.Character
    if char and not char:FindFirstChild("HasBuso") then
        pcall(function()
            ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
        end)
    end
end

function UnEquipWeapon(weapName)
    if Plr.Character:FindFirstChild(weapName) then
        _G.NotAutoEquip = true
        wait(0.5)
        Plr.Character:FindFirstChild(weapName).Parent = Plr.Backpack
        wait(0.1)
        _G.NotAutoEquip = false
    end
end

function EquipWeapon(weapName)
    if not _G.NotAutoEquip and Plr.Backpack:FindFirstChild(weapName) then
        local Tool = Plr.Backpack:FindFirstChild(weapName)
        wait(0.1)
        Plr.Character.Humanoid:EquipTool(Tool)
    end
end

function StopTween(state)
    local char = Plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if not state then
        _G.StopTween = true
        pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero end)
        for _, obj in pairs(hrp:GetChildren()) do
            if obj:IsA("BodyVelocity") or obj:IsA("BodyGyro") or obj:IsA("BodyPosition") then
                obj:Destroy()
            end
        end
        if hrp:FindFirstChild("BodyClip") then hrp.BodyClip:Destroy() end
    end
end

local function CheckNearestTeleporter(v405)
    local pos = v405.Position
    local closestDist = math.huge
    local closest = nil
    local portals = {}
    if World1 then
        portals = { Sky3=Vector3.new(-7894,5547,-380), UnderWater=Vector3.new(61163,11,1819) }
    elseif World2 then
        portals = { ["Swan Mansion"]=Vector3.new(-390,332,673), ["Cursed Ship"]=Vector3.new(923,126,32852) }
    elseif World3 then
        portals = { ["Floating Turtle"]=Vector3.new(-12462,375,-7552), Castle=Vector3.new(-5036,315,-3179) }
    end
    for _, v in pairs(portals) do
        local d = (v - pos).Magnitude
        if d < closestDist then closestDist=d; closest=v end
    end
    if closest and closestDist <= (pos - Plr.Character.HumanoidRootPart.Position).Magnitude then
        return closest
    end
end

function topos(cf)
    pcall(function()
        local char = Plr.Character
        if char and char.Humanoid.Health > 0 and char:FindFirstChild("HumanoidRootPart") then
            local hrp = char.HumanoidRootPart
            local dist = (cf.Position - hrp.Position).Magnitude
            local portal = CheckNearestTeleporter(cf)
            if portal then
                pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", portal) end)
                task.wait(0.5)
            end
            if not char:FindFirstChild("PartTele") then
                local part = Instance.new("Part", char)
                part.Size = Vector3.new(10,1,10)
                part.Name = "PartTele"
                part.Anchored = true
                part.Transparency = 1
                part.CanCollide = true
                part.CFrame = hrp.CFrame
                part:GetPropertyChangedSignal("CFrame"):Connect(function()
                    if v391_tele and char:FindFirstChild("HumanoidRootPart") then
                        hrp.CFrame = part.CFrame
                    end
                end)
            end
            v391_tele = true
            local tw = TweenService:Create(char.PartTele, TweenInfo.new(dist/360, Enum.EasingStyle.Linear), {CFrame=cf})
            tw:Play()
            tw.Completed:Connect(function(state)
                if state == Enum.PlaybackState.Completed then
                    if char:FindFirstChild("PartTele") then char.PartTele:Destroy() end
                    v391_tele = false
                end
            end)
        end
    end)
end

function TP1(cf) topos(cf) end

-- Noclip tự động khi farm
spawn(function()
    while task.wait(0.2) do
        pcall(function()
            local char = Plr.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            local needNoclip = _G.AutoFarm or _G.TeleportIsland or _G.Grabfruit
                or _G.TweenFruit or _G.Dungeon or _G.AutoLawRaid or _G.AutoFarmMaterial
            if needNoclip then
                if not hrp:FindFirstChild("BodyClip") then
                    local bv = Instance.new("BodyVelocity")
                    bv.Name = "BodyClip"; bv.Parent = hrp
                    bv.MaxForce = Vector3.new(100000,100000,100000)
                    bv.Velocity = Vector3.new(0,0,0)
                end
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            else
                if hrp:FindFirstChild("BodyClip") then hrp.BodyClip:Destroy() end
            end
        end)
    end
end)

-- =====================================================================
-- UI HELPER FUNCTIONS (thêm phần tử vào ScrollingFrame của InnerTab)
-- =====================================================================
local function RedzAddLayout(tabFrame)
    if tabFrame:FindFirstChildOfClass("UIListLayout") then return end
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.Parent = tabFrame
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 4)
    pad.PaddingLeft = UDim.new(0, 4)
    pad.PaddingRight = UDim.new(0, 4)
    pad.Parent = tabFrame
    tabFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    tabFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    tabFrame.ScrollBarThickness = 3
end

local BtnRed   = Color3.fromRGB(180, 40, 40)
local BtnGreen = Color3.fromRGB(40, 167, 69)
local BtnBlue2 = Color3.fromRGB(44, 117, 216)
local CardBG2  = Color3.fromRGB(40, 42, 48)
local TextW2   = Color3.fromRGB(255, 255, 255)
local TextG2   = Color3.fromRGB(180, 180, 180)

local function RedzSection(tabFrame, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 22)
    lbl.BackgroundColor3 = Color3.fromRGB(50, 52, 62)
    lbl.BackgroundTransparency = 0.3
    lbl.Text = "  " .. text
    lbl.TextColor3 = BtnBlue2
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabFrame
    Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 4)
end

local function RedzToggle(tabFrame, labelText, onCallback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 34)
    row.BackgroundColor3 = CardBG2
    row.BackgroundTransparency = 0.4
    row.Parent = tabFrame
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = TextW2
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local togBtn = Instance.new("TextButton")
    togBtn.Size = UDim2.new(0, 50, 0, 22)
    togBtn.Position = UDim2.new(1, -56, 0.5, -11)
    togBtn.BackgroundColor3 = BtnRed
    togBtn.Text = "OFF"
    togBtn.TextColor3 = TextW2
    togBtn.Font = Enum.Font.GothamBold
    togBtn.TextSize = 11
    togBtn.Parent = row
    Instance.new("UICorner", togBtn).CornerRadius = UDim.new(0, 4)

    local state = false
    togBtn.MouseButton1Click:Connect(function()
        state = not state
        togBtn.Text = state and "ON" or "OFF"
        togBtn.BackgroundColor3 = state and BtnGreen or BtnRed
        onCallback(state)
    end)
    return togBtn
end

local function RedzButton(tabFrame, labelText, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = BtnBlue2
    btn.Text = labelText
    btn.TextColor3 = TextW2
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = tabFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function RedzDropdown(tabFrame, labelText, options, default, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 54)
    row.BackgroundColor3 = CardBG2
    row.BackgroundTransparency = 0.4
    row.Parent = tabFrame
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, 22)
    lbl.Position = UDim2.new(0, 10, 0, 2)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = TextG2
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -10, 0, 26)
    scroll.Position = UDim2.new(0, 5, 0, 24)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 2
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.X
    scroll.ScrollingDirection = Enum.ScrollingDirection.X
    scroll.Parent = row

    local hLayout = Instance.new("UIListLayout")
    hLayout.FillDirection = Enum.FillDirection.Horizontal
    hLayout.Padding = UDim.new(0, 4)
    hLayout.Parent = scroll

    local selected = default or options[1]
    callback(selected)

    for _, opt in ipairs(options) do
        local optBtn = Instance.new("TextButton")
        optBtn.Size = UDim2.new(0, #opt * 8 + 16, 0, 22)
        optBtn.BackgroundColor3 = (opt == selected) and BtnBlue2 or Color3.fromRGB(55, 57, 65)
        optBtn.Text = opt
        optBtn.TextColor3 = TextW2
        optBtn.Font = Enum.Font.GothamSemibold
        optBtn.TextSize = 11
        optBtn.Parent = scroll
        Instance.new("UICorner", optBtn).CornerRadius = UDim.new(0, 4)
        optBtn.MouseButton1Click:Connect(function()
            selected = opt
            callback(opt)
            for _, child in pairs(scroll:GetChildren()) do
                if child:IsA("TextButton") then
                    child.BackgroundColor3 = (child.Text == opt) and BtnBlue2 or Color3.fromRGB(55,57,65)
                end
            end
        end)
    end
end

-- Thêm layout vào 4 tab
RedzAddLayout(InnerTabFrames["Farm_Tab"])
RedzAddLayout(InnerTabFrames["AutoFruits_Tab"])
RedzAddLayout(InnerTabFrames["Teleport_Tab"])
RedzAddLayout(InnerTabFrames["ESP_Tab"])

-- =====================================================================
-- NỘI DUNG TAB FARM (thêm vào Farm_Tab)
-- =====================================================================
_G.SelectWeapon = "Melee"
_G.AutoFarm      = false
_G.FarmBone      = false
_G.AutoBoss      = false
_G.AutoFarmMaterial = false
_G.SelectMaterial   = "Angel Wings"

local TabFarm = InnerTabFrames["Farm_Tab"]

RedzSection(TabFarm, "⚔️  Vũ Khí")
RedzDropdown(TabFarm, "Chọn Vũ Khí", {"Melee","Sword","Gun","Blox Fruit"}, "Melee", function(v)
    _G.SelectWeapon = v
end)

RedzSection(TabFarm, "🌾  Auto Farm Level")

local SUBMERGED_Y = -1400
local SUB_NPC_CF  = CFrame.new(-16246.041, 38.48, 1376.539)
local TravelingSubmerged = false
local FarmCTween = nil

local function FarmHRP()
    return Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
end
local function IsInSubmerged()
    local hrp = FarmHRP()
    return hrp and hrp.Position.Y < SUBMERGED_Y
end
local function FarmTweenTo(cf)
    if not _G.AutoFarm then return end
    local hrp = FarmHRP()
    if not hrp then return end
    if FarmCTween then pcall(function() FarmCTween:Cancel() end) end
    local dist = (hrp.Position - cf.Position).Magnitude
    FarmCTween = TweenService:Create(hrp, TweenInfo.new(dist/300, Enum.EasingStyle.Linear), {CFrame=cf})
    FarmCTween:Play()
    while _G.AutoFarm and FarmCTween and FarmCTween.PlaybackState == Enum.PlaybackState.Playing do task.wait() end
    if FarmCTween then pcall(function() FarmCTween:Cancel() end) end
    FarmCTween = nil
end
local function GoSubmerged()
    if not _G.AutoFarm or TravelingSubmerged or IsInSubmerged() then return end
    local ok, lvl = pcall(function() return Plr.Data.Level.Value end)
    if not ok or lvl < 2600 then return end
    TravelingSubmerged = true
    FarmTweenTo(SUB_NPC_CF + Vector3.new(0, 60, 0))
    if not _G.AutoFarm then TravelingSubmerged = false; return end
    FarmTweenTo(SUB_NPC_CF)
    if not _G.AutoFarm then TravelingSubmerged = false; return end
    pcall(function()
        ReplicatedStorage.Modules.Net["RF/SubmarineWorkerSpeak"]:InvokeServer("TravelToSubmarineIsland")
    end)
    while _G.AutoFarm and not IsInSubmerged() do task.wait(0.5) end
    TravelingSubmerged = false
end

local MonNew,LevelQuestNew,NameQuestNew,NameMonNew,CFrameQuestNew,CFrameMonNew
local function CheckQuestNew()
    local ok, lvl = pcall(function() return Plr.Data.Level.Value end)
    if not ok then return end
    if lvl >= 2725 then
        MonNew="Grand Devotee"; LevelQuestNew=2; NameQuestNew="SubmergedQuest3"; NameMonNew="Grand Devotee"
        CFrameQuestNew=CFrame.new(9636.524,-1992.195,9609.528); CFrameMonNew=CFrame.new(9557.585,-1928.040,9859.183)
    elseif lvl >= 2700 then
        MonNew="High Disciple"; LevelQuestNew=1; NameQuestNew="SubmergedQuest3"; NameMonNew="High Disciple"
        CFrameQuestNew=CFrame.new(9636.524,-1992.195,9609.528); CFrameMonNew=CFrame.new(9828.088,-1940.909,9693.064)
    elseif lvl >= 2675 then
        MonNew="Ocean Prophet"; LevelQuestNew=2; NameQuestNew="SubmergedQuest2"; NameMonNew="Ocean Prophet"
        CFrameQuestNew=CFrame.new(10882.264,-2086.322,10034.226); CFrameMonNew=CFrame.new(11056.1445,-2001.6717,10117.4493)
    elseif lvl >= 2650 then
        MonNew="Sea Chanter"; LevelQuestNew=1; NameQuestNew="SubmergedQuest2"; NameMonNew="Sea Chanter"
        CFrameQuestNew=CFrame.new(10882.264,-2086.322,10034.226); CFrameMonNew=CFrame.new(10621.0342,-2087.844,10102.0332)
    elseif lvl >= 2600 then
        MonNew="Reef Bandit"; LevelQuestNew=1; NameQuestNew="SubmergedQuest1"; NameMonNew="Reef Bandit"
        CFrameQuestNew=CFrame.new(10882.264,-2086.322,10034.226); CFrameMonNew=CFrame.new(10736.6191,-2087.8439,9338.4882)
    else
        MonNew="Coral Pirate"; LevelQuestNew=2; NameQuestNew="SubmergedQuest1"; NameMonNew="Coral Pirate"
        CFrameQuestNew=CFrame.new(10882.264,-2086.322,10034.226); CFrameMonNew=CFrame.new(10965.1025,-2158.8842,9177.2597)
    end
end

RedzToggle(TabFarm, "Auto Farm Level", function(state)
    _G.AutoFarm = state
    if not state and FarmCTween then pcall(function() FarmCTween:Cancel() end); FarmCTween = nil end
end)

spawn(function()
    while task.wait() do
        if _G.AutoFarm then
            pcall(function()
                local lvl = Plr.Data.Level.Value
                if lvl >= 2600 and World3 and not IsInSubmerged() then GoSubmerged() end
                if lvl >= 2600 and World3 and IsInSubmerged() then
                    CheckQuestNew()
                    local questGui = Plr.PlayerGui.Main.Quest
                    if not questGui.Visible then
                        if (FarmHRP().Position - CFrameQuestNew.Position).Magnitude > 20 then
                            FarmTweenTo(CFrameQuestNew)
                        else
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", NameQuestNew, LevelQuestNew)
                        end
                    else
                        local questText = questGui.Container.QuestTitle.Title.Text
                        if not string.find(questText, NameMonNew) then
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
                        else
                            for _, mob in pairs(workspace.Enemies:GetChildren()) do
                                if mob.Name == MonNew and mob:FindFirstChild("HumanoidRootPart")
                                and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
                                    repeat
                                        task.wait()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        FarmTweenTo(mob.HumanoidRootPart.CFrame * CFrame.new(0,15,0))
                                    until not _G.AutoFarm or not mob.Parent or mob.Humanoid.Health <= 0
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end)

RedzSection(TabFarm, "💀  Boss / Xương")

RedzToggle(TabFarm, "Auto Farm Bones", function(state)
    _G.FarmBone = state
end)
spawn(function()
    while task.wait(0.3) do
        if _G.FarmBone then
            pcall(function()
                local boneNames = {"Ship Deckhand","Ship Engineer","Ship Lieutenant","Ship Captain"}
                for _, mob in pairs(workspace.Enemies:GetChildren()) do
                    for _, n in ipairs(boneNames) do
                        if mob.Name == n and mob:FindFirstChild("HumanoidRootPart")
                        and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                topos(mob.HumanoidRootPart.CFrame * CFrame.new(0,15,0))
                            until not _G.FarmBone or not mob.Parent or mob.Humanoid.Health <= 0
                        end
                    end
                end
            end)
        end
    end
end)

RedzToggle(TabFarm, "Auto Boss (Gần nhất)", function(state)
    _G.AutoBoss = state
end)
spawn(function()
    while task.wait(0.3) do
        if _G.AutoBoss then
            pcall(function()
                local nearest, dist = nil, math.huge
                local hrp0 = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
                if not hrp0 then return end
                for _, boss in pairs(workspace.Enemies:GetChildren()) do
                    if boss:FindFirstChild("HumanoidRootPart") and boss:FindFirstChild("Humanoid")
                    and boss.Humanoid.Health > 0 then
                        local d = (boss.HumanoidRootPart.Position - hrp0.Position).Magnitude
                        if d < dist then dist=d; nearest=boss end
                    end
                end
                if nearest then
                    AutoHaki(); EquipWeapon(_G.SelectWeapon)
                    topos(nearest.HumanoidRootPart.CFrame * CFrame.new(0,15,0))
                end
            end)
        end
    end
end)

RedzSection(TabFarm, "🔨  Material Farm")
RedzDropdown(TabFarm, "Chọn Material", {
    "Angel Wings","Mystic Droplet","Vampire Fang","Gunpowder",
    "Conjured Cocoa","Mini Tusk","Fish Tail","Leather + Scrap Metal",
    "Magma Ore","Radiactive Material"
}, "Angel Wings", function(v)
    _G.SelectMaterial = v
end)
RedzToggle(TabFarm, "Auto Farm Material", function(state)
    _G.AutoFarmMaterial = state
    StopTween(_G.AutoFarmMaterial)
end)

-- =====================================================================
-- NỘI DUNG TAB FRUITS (thêm vào AutoFruits_Tab)
-- =====================================================================
_G.RandomAuto    = false
_G.AutoStoreFruit= false
_G.TweenFruit    = false
_G.Grabfruit     = false
_G.SelectChip    = "Flame"
_G.AutoBuyChip   = false
_G.StartRaid     = false
_G.Dungeon       = false
_G.AutoLawRaid   = false

local TabFruits = InnerTabFrames["AutoFruits_Tab"]

RedzSection(TabFruits, "🍎  Fruits")

RedzToggle(TabFruits, "Auto Random Fruits", function(v)
    _G.RandomAuto = v
end)
spawn(function()
    pcall(function()
        while wait() do
            if _G.RandomAuto then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin","Buy")
            end
        end
    end)
end)

RedzToggle(TabFruits, "Auto Store Fruits", function(v)
    getgenv().AutoStoreFruit = v
end)
spawn(function()
    while task.wait(0.2) do
        if getgenv().AutoStoreFruit then
            pcall(function()
                local char = Plr.Character or Plr.CharacterAdded:Wait()
                local bp = Plr:WaitForChild("Backpack")
                local fruitList = {
                    {"Rocket Fruit","Rocket-Rocket"},{"Spin Fruit","Spin-Spin"},{"Blade Fruit","Blade-Blade"},
                    {"Spring Fruit","Spring-Spring"},{"Bomb Fruit","Bomb-Bomb"},{"Smoke Fruit","Smoke-Smoke"},
                    {"Spike Fruit","Spike-Spike"},{"Flame Fruit","Flame-Flame"},{"Eagle Fruit","Eagle-Eagle"},
                    {"Ice Fruit","Ice-Ice"},{"Sand Fruit","Sand-Sand"},{"Dark Fruit","Dark-Dark"},
                    {"Diamond Fruit","Diamond-Diamond"},{"Light Fruit","Light-Light"},{"Rubber Fruit","Rubber-Rubber"},
                    {"Creation Fruit","Creation-Creation"},{"Ghost Fruit","Ghost-Ghost"},{"Magma Fruit","Magma-Magma"},
                    {"Quake Fruit","Quake-Quake"},{"Buddha Fruit","Buddha-Buddha"},{"Love Fruit","Love-Love"},
                    {"Spider Fruit","Spider-Spider"},{"Sound Fruit","Sound-Sound"},{"Phoenix Fruit","Phoenix-Phoenix"},
                    {"Portal Fruit","Portal-Portal"},{"Lightning Fruit","Lightning-Lightning"},{"Pain Fruit","Pain-Pain"},
                    {"Blizzard Fruit","Blizzard-Blizzard"},{"Gravity Fruit","Gravity-Gravity"},{"Mammoth Fruit","Mammoth-Mammoth"},
                    {"T-Rex Fruit","T-Rex-T-Rex"},{"Dough Fruit","Dough-Dough"},{"Shadow Fruit","Shadow-Shadow"},
                    {"Venom Fruit","Venom-Venom"},{"Gas Fruit","Gas-Gas"},{"Control Fruit","Control-Control"},
                    {"Spirit Fruit","Spirit-Spirit"},{"Leopard Fruit","Leopard-Leopard"},{"Yeti Fruit","Yeti-Yeti"},
                    {"Kitsune Fruit","Kitsune-Kitsune"},{"Dragon Fruit","Dragon-Dragon"}
                }
                for _, pair in ipairs(fruitList) do
                    local tool = bp:FindFirstChild(pair[1]) or char:FindFirstChild(pair[1])
                    if tool then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", pair[2], tool)
                        break
                    end
                end
            end)
        end
    end
end)

RedzToggle(TabFruits, "Teleport To Fruit Spawn", function(v)
    _G.TweenFruit = v
end)
spawn(function()
    while wait(0.1) do
        if _G.TweenFruit then
            for _, obj in pairs(workspace:GetChildren()) do
                if string.find(obj.Name,"Fruit") and obj:FindFirstChild("Handle") then
                    TP1(obj.Handle.CFrame)
                end
            end
        end
    end
end)

RedzToggle(TabFruits, "Auto Grab Fruits (TP)", function(v)
    _G.Grabfruit = v
end)
spawn(function()
    while wait(0.1) do
        if _G.Grabfruit then
            for _, obj in pairs(workspace:GetChildren()) do
                if string.find(obj.Name,"Fruit") and obj:FindFirstChild("Handle") then
                    local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then hrp.CFrame = obj.Handle.CFrame end
                end
            end
        end
    end
end)

RedzSection(TabFruits, "⚔️  Raid Fruits")

if not World1 then
    RedzDropdown(TabFruits, "Chọn Chip Raid", {
        "Flame","Ice","Sand","Dark","Light","Magma",
        "Quake","Buddha","Spider","Phoenix","Lightning","Dough"
    }, "Flame", function(v) _G.SelectChip = v end)

    RedzToggle(TabFruits, "Auto Buy Chip", function(v) _G.AutoBuyChip = v end)
    task.spawn(function()
        while task.wait(1) do
            if _G.AutoBuyChip and _G.SelectChip then
                pcall(function()
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc","Select",_G.SelectChip)
                end)
            end
        end
    end)

    RedzToggle(TabFruits, "Auto Start Raid", function(v) _G.StartRaid = v end)
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                if not _G.StartRaid then return end
                local gui = Plr.PlayerGui:FindFirstChild("Main")
                if not gui or gui.Timer.Visible then return end
                if workspace._WorldOrigin.Locations:FindFirstChild("Island 1") then return end
                if not (Plr.Backpack:FindFirstChild("Special Microchip") or Plr.Character:FindFirstChild("Special Microchip")) then return end
                if World2 then
                    topos(CFrame.new(-6438.73,250.64,-4501.5))
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
                    fireclickdetector(workspace.Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
                elseif World3 then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-5075.5,314.51,-3150.02))
                    topos(CFrame.new(-5017.4,314.84,-2823.01))
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
                    fireclickdetector(workspace.Map["Boat Castle"].RaidSummon2.Button.Main.ClickDetector)
                end
            end)
        end
    end)

    RedzToggle(TabFruits, "Auto Farm Raid (Next Island)", function(v) _G.Dungeon = v end)
    task.spawn(function()
        while task.wait() do
            if _G.Dungeon then
                pcall(function()
                    for _, mob in pairs(workspace.Enemies:GetChildren()) do
                        if mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChild("Humanoid")
                        and mob.Humanoid.Health > 0
                        and (mob.HumanoidRootPart.Position - Plr.Character.HumanoidRootPart.Position).Magnitude <= 1000 then
                            repeat
                                task.wait(0.1)
                                if mob.Humanoid.Health > 0 then
                                    EquipWeapon(_G.SelectWeapon)
                                    topos(mob.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                end
                            until mob.Humanoid.Health <= 0 or not _G.Dungeon
                        end
                    end
                    -- Next Island
                    for _, i in ipairs({5,4,3,2,1}) do
                        for _, v in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                            if v.Name == "Island "..i
                            and (v.Position - Plr.Character.HumanoidRootPart.Position).Magnitude <= 4500 then
                                topos(v.CFrame * CFrame.new(0,60,0))
                            end
                        end
                    end
                end)
            end
        end
    end)
end

if World2 then
    RedzSection(TabFruits, "⚖️  Raid Law (Sea 2)")
    RedzButton(TabFruits, "Auto Buy Chip Law", function()
        pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward","Microchip","2") end)
    end)
    RedzButton(TabFruits, "Auto Start Raid Law", function()
        pcall(function() fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector) end)
    end)
    RedzToggle(TabFruits, "Auto Farm Law Raid", function(v) _G.AutoLawRaid = v end)
    spawn(function()
        while wait() do
            if _G.AutoLawRaid then
                pcall(function()
                    for _, mob in pairs(workspace.Enemies:GetChildren()) do
                        if mob.Name == "Order" and mob:FindFirstChild("Humanoid")
                        and mob:FindFirstChild("HumanoidRootPart") and mob.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                mob.HumanoidRootPart.CanCollide = false
                                mob.Humanoid.WalkSpeed = 0
                                topos(mob.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                            until not _G.AutoLawRaid or not mob.Parent or mob.Humanoid.Health <= 0
                        end
                    end
                end)
            end
        end
    end)
end

-- =====================================================================
-- NỘI DUNG TAB TELEPORT (thêm vào Teleport_Tab)
-- =====================================================================
_G.SelectIsland  = nil
_G.TeleportIsland= false

local Islands = {
    ["WindMill"]=CFrame.new(979.799,16.516,1429.047),
    ["Marine"]=CFrame.new(-2566.43,6.856,2045.256),
    ["Middle Town"]=CFrame.new(-690.331,15.094,1582.238),
    ["Jungle"]=CFrame.new(-1612.796,36.852,149.128),
    ["Pirate Village"]=CFrame.new(-1181.309,4.751,3803.546),
    ["Desert"]=CFrame.new(944.158,20.92,4373.3),
    ["Snow Island"]=CFrame.new(1347.807,104.668,-1319.737),
    ["MarineFord"]=CFrame.new(-4914.821,50.964,4281.028),
    ["Magma Village"]=CFrame.new(-5247.716,12.884,8504.969),
    ["Fountain City"]=CFrame.new(5127.128,59.501,4105.446),
    ["Sky Island 1"]=CFrame.new(-483.734,332.038,595.327),
    ["Sky Island 2"]=CFrame.new(2284.414,15.152,875.725),
    ["Sky Island 3"]=CFrame.new(-2448.53,73.016,-3210.631),
    ["Prison"]=CFrame.new(4875.33,5.652,734.85),
    ["Colosseum"]=CFrame.new(-11.311,29.277,2771.522),
    ["Under Water Island"]=CFrame.new(-2850.201,7.392,5354.993),
    ["Shank Room"]=CFrame.new(-1442.166,29.879,-28.355),
    ["Mob Island"]=CFrame.new(-2850.201,7.392,5354.993),
    ["The Cafe"]=CFrame.new(-380.479,77.22,255.826),
    ["Dark Area"]=CFrame.new(3780.03,22.652,-3498.586),
    ["Factory"]=CFrame.new(424.127,211.162,-427.54),
    ["Colossuim"]=CFrame.new(-1503.622,219.796,1369.31),
    ["Zombie Island"]=CFrame.new(-6509,83,-133),
    ["Two Snow Mountain"]=CFrame.new(753.143,408.236,-5274.615),
    ["Punk Hazard"]=CFrame.new(-6127.654,15.952,-5040.286),
    ["Cursed Ship"]=CFrame.new(923,126,32852),
    ["Forgotten Island"]=CFrame.new(-3331,239,-10553),
    ["Ussop Island"]=CFrame.new(4816.862,8.46,2863.82),
    ["Mini Sky Island"]=CFrame.new(-288.741,49326.316,-35248.594),
    ["Flamingo Mansion"]=CFrame.new(-390,332,673),
    ["Flamingo Room"]=CFrame.new(2285,15,905),
    ["Green Zone"]=CFrame.new(3780,22,-3498),
    ["Mansion"]=CFrame.new(-12471.17,374.94,-7551.678),
    ["Port Town"]=CFrame.new(-226.751,20.603,5538.34),
    ["Great Tree"]=CFrame.new(2681.274,1682.809,-7190.985),
    ["Castle On The Sea"]=CFrame.new(-5017.4,314.84,-2823.01),
    ["Hydra Island"]=CFrame.new(5291.249,1005.443,393.762),
    ["Floating Turtle"]=CFrame.new(-13274.528,531.821,-7579.223),
    ["Haunted Castle"]=CFrame.new(-9515.372,164.006,5786.061),
    ["Ice Cream Island"]=CFrame.new(-902.568,79.932,-10988.848),
    ["Peanut Island"]=CFrame.new(-2062.748,50.474,-10232.568),
    ["Cake Island"]=CFrame.new(-1884.775,19.328,-11666.897),
    ["Cocoa Island"]=CFrame.new(87.943,73.555,-12319.465),
    ["Candy Island"]=CFrame.new(-1014.424,149.111,-14555.963),
    ["Tiki Outpost"]=CFrame.new(-16218.683,9.086,445.618),
    ["Dragon Dojo"]=CFrame.new(5743.319,1206.91,936.011),
}

local islandOptions
if World1 then
    islandOptions = {"WindMill","Marine","Middle Town","Jungle","Pirate Village","Desert","Snow Island","MarineFord","Colosseum","Sky Island 1","Sky Island 2","Sky Island 3","Prison","Magma Village","Under Water Island","Fountain City","Shank Room","Mob Island"}
elseif World2 then
    islandOptions = {"The Cafe","Dark Area","Factory","Colossuim","Zombie Island","Two Snow Mountain","Punk Hazard","Cursed Ship","Forgotten Island","Ussop Island","Mini Sky Island","Flamingo Mansion","Flamingo Room","Green Zone"}
elseif World3 then
    islandOptions = {"Mansion","Port Town","Great Tree","Castle On The Sea","Hydra Island","Floating Turtle","Haunted Castle","Ice Cream Island","Peanut Island","Cake Island","Cocoa Island","Candy Island","Tiki Outpost","Dragon Dojo"}
else
    islandOptions = {"WindMill","Marine","Middle Town","Jungle","Pirate Village","Desert","Snow Island","MarineFord","Magma Village","Fountain City","The Cafe","Dark Area","Factory","Mansion","Port Town","Great Tree","Castle On The Sea","Hydra Island","Floating Turtle","Haunted Castle","Ice Cream Island","Peanut Island","Cake Island","Cocoa Island","Candy Island","Tiki Outpost","Dragon Dojo"}
end
_G.SelectIsland = islandOptions[1]

local TabTeleport = InnerTabFrames["Teleport_Tab"]

RedzSection(TabTeleport, "🗺️  Teleport Đảo")
RedzDropdown(TabTeleport, "Chọn Đảo", islandOptions, islandOptions[1], function(v)
    _G.SelectIsland = v
end)

RedzToggle(TabTeleport, "Auto Tween To Island", function(v)
    _G.TeleportIsland = v
    StopTween(_G.TeleportIsland)
end)

local function DoTeleportIsland()
    if not _G.SelectIsland or not _G.TeleportIsland then return end
    local cf = Islands[_G.SelectIsland]
    if not cf then return end
    if _G.SelectIsland == "Mansion" then
        pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", cf.Position) end)
        topos(cf)
    elseif _G.SelectIsland == "Castle On The Sea" then
        pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5083.26,314.606,-3175.673)) end)
        topos(cf)
    else
        topos(cf)
    end
end

task.spawn(function()
    while task.wait(0.5) do
        if _G.TeleportIsland then DoTeleportIsland() end
    end
end)

RedzButton(TabTeleport, "⚡ Teleport Ngay!", function()
    local cf = Islands[_G.SelectIsland]
    if cf then
        if _G.SelectIsland == "Mansion" then
            pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", cf.Position) end)
        elseif _G.SelectIsland == "Castle On The Sea" then
            pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5083.26,314.606,-3175.673)) end)
        end
        local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.CFrame = cf end
    end
end)

RedzSection(TabTeleport, "🌊  Đổi Biển")
RedzButton(TabTeleport, "Biển 1 (Sea 1)", function()
    pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain") end)
end)
RedzButton(TabTeleport, "Biển 2 (Sea 2)", function()
    pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa") end)
end)
RedzButton(TabTeleport, "Biển 3 (Sea 3)", function()
    pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou") end)
end)

-- =====================================================================
-- NỘI DUNG TAB ESP (thêm vào ESP_Tab)
-- =====================================================================
local ESPPlayers    = false
local DevilFruitESP = false
local BerryESP      = false
local ESPConns      = {}
local LocalPlr      = Plr

local function RemovePlayerESP(player)
    if player.Character then
        local hrp = player.Character:FindFirstChild("HumanoidRootPart")
        if hrp and hrp:FindFirstChild("PlayerESP") then hrp.PlayerESP:Destroy() end
    end
    if ESPConns[player] then
        ESPConns[player]:Disconnect()
        ESPConns[player] = nil
    end
end

local function CreatePlayerESP(player)
    if player == LocalPlr then return end
    if not ESPPlayers or not player.Character then return end
    local char = player.Character
    local hrp = char:WaitForChild("HumanoidRootPart", 3)
    local hum = char:WaitForChild("Humanoid", 3)
    if not hrp or not hum then return end
    RemovePlayerESP(player)
    local gui = Instance.new("BillboardGui")
    gui.Name = "PlayerESP"; gui.Adornee = hrp
    gui.Size = UDim2.new(0,220,0,40)
    gui.StudsOffset = Vector3.new(0,3,0)
    gui.AlwaysOnTop = true; gui.MaxDistance = 999999
    gui.LightInfluence = 0; gui.Parent = hrp
    local nameL = Instance.new("TextLabel")
    nameL.BackgroundTransparency = 1
    nameL.Size = UDim2.new(1,0,0.5,0)
    nameL.RichText = true
    nameL.TextColor3 = Color3.fromRGB(210,210,210)
    nameL.TextStrokeTransparency = 0
    nameL.TextSize = 24; nameL.Font = Enum.Font.SourceSans
    nameL.TextXAlignment = Enum.TextXAlignment.Center
    nameL.Parent = gui
    local hpL = Instance.new("TextLabel")
    hpL.BackgroundTransparency = 1
    hpL.Size = UDim2.new(1,0,0.5,0)
    hpL.Position = UDim2.new(0,0,0.5,0)
    hpL.TextColor3 = Color3.fromRGB(0,255,0)
    hpL.TextStrokeTransparency = 0
    hpL.TextSize = 24; hpL.Font = Enum.Font.SourceSans
    hpL.TextXAlignment = Enum.TextXAlignment.Center
    hpL.Parent = gui
    ESPConns[player] = RunService.RenderStepped:Connect(function()
        if not ESPPlayers then RemovePlayerESP(player); return end
        if not player.Character or hum.Health <= 0 then RemovePlayerESP(player); return end
        local myC = LocalPlr.Character
        if not myC then return end
        local myHRP = myC:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        local dist = math.floor((myHRP.Position - hrp.Position).Magnitude)
        nameL.Text = "<font color='rgb(235,235,235)'>"..player.Name.."</font> [ "..dist.."m ]"
        hpL.Text = "["..math.floor(hum.Health).."/"..math.floor(hum.MaxHealth).."]"
    end)
end

local function SetupESPPlayer(player)
    if player == LocalPlr then return end
    player.CharacterAdded:Connect(function()
        if ESPPlayers then task.wait(0.2); CreatePlayerESP(player) end
    end)
    if player.Character then task.wait(0.2); CreatePlayerESP(player) end
end

for _, p in ipairs(Players:GetPlayers()) do SetupESPPlayer(p) end
Players.PlayerAdded:Connect(SetupESPPlayer)
Players.PlayerRemoving:Connect(RemovePlayerESP)

local TabESP = InnerTabFrames["ESP_Tab"]

RedzSection(TabESP, "👥  ESP Players")
RedzToggle(TabESP, "ESP Players", function(v)
    ESPPlayers = v
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlr then
            if v then CreatePlayerESP(player) else RemovePlayerESP(player) end
        end
    end
end)

RedzSection(TabESP, "🍓  ESP Fruits / Items")

RedzToggle(TabESP, "ESP Fruits", function(state)
    DevilFruitESP = state
    if DevilFruitESP then
        task.spawn(function()
            while DevilFruitESP do
                pcall(function()
                    local char = Plr.Character
                    if not char or not char:FindFirstChild("HumanoidRootPart") then task.wait(1); return end
                    local rootPos = char.HumanoidRootPart.Position
                    for _, obj in pairs(workspace:GetChildren()) do
                        if obj:IsA("Tool") and string.find(obj.Name,"Fruit") and obj.Parent ~= char then
                            local bp = obj:FindFirstChild("Handle") or obj.PrimaryPart
                            if not bp then continue end
                            if not bp:FindFirstChild("FruitESP") then
                                local gui = Instance.new("BillboardGui")
                                gui.Name = "FruitESP"; gui.Size = UDim2.new(0,200,0,50)
                                gui.StudsOffset = Vector3.new(0,2,0)
                                gui.AlwaysOnTop = true; gui.Adornee = bp; gui.Parent = bp
                                local txt = Instance.new("TextLabel")
                                txt.Size = UDim2.new(1,0,1,0)
                                txt.BackgroundTransparency = 1; txt.TextScaled = true
                                txt.Font = Enum.Font.SourceSans
                                txt.TextColor3 = Color3.fromRGB(120,0,0)
                                txt.TextStrokeTransparency = 0
                                txt.TextStrokeColor3 = Color3.fromRGB(0,0,0)
                                txt.Parent = gui
                            end
                            local dist = math.floor((rootPos - bp.Position).Magnitude)
                            bp.FruitESP.TextLabel.Text = obj.Name.." | < "..dist.." >"
                        end
                    end
                end)
                task.wait(0.3)
            end
        end)
    else
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj.Name == "FruitESP" then obj:Destroy() end
        end
    end
end)

RedzToggle(TabESP, "ESP Chest", function(v)
    _G.ChestESP = v
    if not v then
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj.Name == "ChestESP_GUI" then obj:Destroy() end
        end
    else
        task.spawn(function()
            while _G.ChestESP do
                pcall(function()
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if (obj.Name == "Chest" or obj.Name == "Box") and not obj:FindFirstChild("ChestESP_GUI") then
                            local gui = Instance.new("BillboardGui", obj)
                            gui.Name = "ChestESP_GUI"
                            gui.Size = UDim2.new(0,100,0,30)
                            gui.AlwaysOnTop = true
                            local lbl = Instance.new("TextLabel", gui)
                            lbl.Size = UDim2.new(1,0,1,0)
                            lbl.BackgroundTransparency = 1
                            lbl.TextColor3 = Color3.fromRGB(255,200,0)
                            lbl.TextStrokeTransparency = 0
                            lbl.TextSize = 14; lbl.Font = Enum.Font.GothamBold
                            lbl.Text = "CHEST"
                        end
                    end
                end)
                task.wait(1)
            end
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj.Name == "ChestESP_GUI" then obj:Destroy() end
            end
        end)
    end
end)

RedzToggle(TabESP, "ESP Berry Bush", function(v)
    BerryESP = v
    if not v then
        for _, bush in pairs(game:GetService("CollectionService"):GetTagged("BerryBush")) do
            if bush.Parent:FindFirstChild("BerryESP") then bush.Parent.BerryESP:Destroy() end
        end
    else
        task.spawn(function()
            while BerryESP do
                pcall(function()
                    local tagged = game:GetService("CollectionService"):GetTagged("BerryBush")
                    for _, bush in pairs(tagged) do
                        pcall(function()
                            for _, attr in pairs(bush:GetAttributes()) do
                                if attr then
                                    if not bush.Parent:FindFirstChild("BerryESP") then
                                        local gui = Instance.new("BillboardGui", bush.Parent)
                                        gui.Name = "BerryESP"
                                        gui.ExtentsOffset = Vector3.new(0,2,0)
                                        gui.Size = UDim2.new(1,200,1,30)
                                        gui.AlwaysOnTop = true
                                        local lbl = Instance.new("TextLabel", gui)
                                        lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 14
                                        lbl.TextWrapped = true; lbl.Size = UDim2.new(1,0,1,0)
                                        lbl.BackgroundTransparency = 1
                                        lbl.TextStrokeTransparency = 0.5
                                        lbl.TextColor3 = Color3.fromRGB(255,255,0)
                                        lbl.Text = tostring(attr)
                                    end
                                    if bush.Parent:FindFirstChild("BerryESP") and Plr.Character then
                                        local dist = math.floor((bush.Parent:GetPivot().Position - Plr.Character.Head.Position).Magnitude)
                                        bush.Parent.BerryESP.TextLabel.Text = tostring(attr).."\n"..dist.."m"
                                    end
                                end
                            end
                        end)
                    end
                end)
                task.wait(2)
            end
        end)
    end
end)
