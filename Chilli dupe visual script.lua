-- Brainrot Duper Pro 🧠
-- Clean UI | 1-Min Fake Loading | Mobile Support | Professional Design
-- Compatible with Delta, Synapse X, KRNL, Fluxus, Codex, Hydrogen, Arceus X

-- ==================== SERVICES ====================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
if not player then return end

local function SafeParent()
    if CoreGui then return CoreGui end
    local pg = player:FindFirstChild("PlayerGui")
    if pg then return pg end
    return player
end

local safeParent = SafeParent()

-- ==================== BRAINROT LIST (81) ====================
local Brainrots = {
    "Griffin", "Hydra Dragon Cannelloni", "Dragon Gingerini", "Dragon Cannelloni",
    "La Supreme Combinasion", "Celestial Pegasus", "Cerberus", "Love Love Bear",
    "Popcuru and Fizzuru", "Rosey and Teddy", "Capitano Moby", "Cooki and Milki",
    "Burguro And Fryuro", "Ketupat Bros", "Reinito Sleighito", "La Secret Combinasion",
    "La Casa Boo", "Spooky and Pumpky", "Garama and Madundung", "Ginger Gerat",
    "Nacho Spyder", "Antonio", "La Food Combinasion", "Fragrama and Chocrama",
    "Signore Carapace", "Elefanto Frigo", "Strawberry Elephant", "Meowl",
    "Headless Horseman", "Skibidi Toilet", "Fortunu and Cashuru", "Los Amigos",
    "Los Sekolahs", "La Ginger Sekolah", "Sammyni Fattini", "Los Spaghettis",
    "Ventoliero Pavonero", "Festive 67", "Cloverat Clapat", "Duggy Bros",
    "Globa Steppa", "Fishino Clownino", "Jolly Jolly Sahur", "Gold Gold Gold",
    "Lavadorito Spinito", "Ketchuru and Musturu", "Tirilikalika Tirilikalako",
    "Swaggy Bros", "La Romantic Grande", "Orcaledon", "Tictac Sahur",
    "La Taco Combinasion", "Dug dug dug", "Los Primos", "Los Bros", "Las Sis",
    "Los Tacoritas", "Tacorita Bicicleta", "Tralaledon", "Eviledon",
    "Ketupat Kepat", "La Spooky Grande", "La Extinct Grande", "Chillin Chili",
    "Money Money Puggy", "Tuff Toucan", "W or L", "Chipso and Queso",
    "Nuclearo Dinossauro", "Los Puggies", "Tang Tang Keletang", "La Lucky Grande",
    "Celularcini Viciosini", "Arcadragon", "Cash or Card", "Pancake and Syrup",
    "Bunny and Eggy", "Boppin Bunny", "La Easter Grande", "Spaghetti Tualetti",
    "Rosetti Tualetti"
}

-- ==================== SAFE CREATE ====================
local function SC(className, parent)
    local s, i = pcall(function() return Instance.new(className) end)
    if s and i then
        if parent then pcall(function() i.Parent = parent end) end
        return i
    end
    return nil
end

local function SD(obj)
    if obj then pcall(function() obj:Destroy() end) end
end

-- ==================== TWEEN HELPERS ====================
local function CT(instance, props, dur, est, edr)
    if not instance or not props then return nil end
    est = est or Enum.EasingStyle.Quart
    edr = edr or Enum.EasingDirection.Out
    dur = dur or 0.5
    local s, t = pcall(function()
        return TweenService:Create(instance, TweenInfo.new(dur, est, edr), props)
    end)
    if s and t then return t end
    return nil
end

local function CC(parent, rad)
    if not parent then return nil end
    rad = rad or 12
    local c = SC("UICorner")
    if c then c.CornerRadius = UDim.new(0, rad); pcall(function() c.Parent = parent end) end
    return c
end

local function CS(parent, off, trans)
    if not parent then return nil end
    off = off or 4; trans = trans or 0.8
    local s = SC("ImageLabel")
    if s then
        s.Name = "Shadow"; s.BackgroundTransparency = 1
        s.Image = "rbxassetid://1316045217"; s.ImageColor3 = Color3.fromRGB(0, 0, 0)
        s.ImageTransparency = trans; s.ScaleType = Enum.ScaleType.Slice
        s.SliceCenter = Rect.new(10, 10, 118, 118)
        s.Size = UDim2.new(1, off * 2, 1, off * 2)
        s.Position = UDim2.new(0, -off, 0, -off)
        s.ZIndex = parent.ZIndex - 1
        pcall(function() s.Parent = parent end)
    end
    return s
end

-- ==================== CLEAN THEME ====================
local Theme = {
    BG = Color3.fromRGB(18, 18, 24),
    Card = Color3.fromRGB(28, 28, 36),
    CardHover = Color3.fromRGB(38, 38, 50),
    Accent = Color3.fromRGB(88, 101, 242),
    AccentLight = Color3.fromRGB(118, 131, 255),
    Text = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(150, 150, 170),
    Success = Color3.fromRGB(67, 181, 129),
    Error = Color3.fromRGB(237, 66, 69),
    Loading = Color3.fromRGB(88, 101, 242),
    LoadingTrack = Color3.fromRGB(40, 40, 55)
}

-- ==================== DESTROY OLD ====================
pcall(function()
    for _, g in ipairs(safeParent:GetChildren()) do
        if g.Name == "BrainrotDuperPro" then SD(g) end
    end
end)

-- ==================== SCREEN GUI ====================
local SG = SC("ScreenGui")
if not SG then return end
SG.Name = "BrainrotDuperPro"; SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() SG.Parent = safeParent end)

-- ==================== MAIN FRAME ====================
local MF = SC("Frame")
if not MF then return end
MF.Name = "MainFrame"; MF.Size = UDim2.new(0, 340, 0, 520)
MF.Position = UDim2.new(0.5, -170, 0.5, -260)
MF.BackgroundColor3 = Theme.BG; MF.BorderSizePixel = 0
MF.ClipsDescendants = true; MF.ZIndex = 10
pcall(function() MF.Parent = SG end)
CC(MF, 20); CS(MF, 12, 0.9)

-- ==================== DRAG ====================
local drag = false; local ds; local sp
local function MakeDrag(frame, handle)
    handle = handle or frame
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag = true; ds = input.Position; sp = frame.Position
            local mc, ec
            mc = UserInputService.InputChanged:Connect(function(i2)
                if drag and (i2.UserInputType == Enum.UserInputType.MouseMovement or i2.UserInputType == Enum.UserInputType.Touch) then
                    local d = i2.Position - ds
                    frame.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
                end
            end)
            ec = UserInputService.InputEnded:Connect(function(i2)
                if i2.UserInputType == Enum.UserInputType.MouseButton1 or i2.UserInputType == Enum.UserInputType.Touch then
                    drag = false; if mc then mc:Disconnect() end; if ec then ec:Disconnect() end
                end
            end)
        end
    end)
end

-- ==================== TOP BAR ====================
local TB = SC("Frame")
if TB then
    TB.Size = UDim2.new(1, 0, 0, 50); TB.BackgroundColor3 = Theme.Card
    TB.BorderSizePixel = 0; TB.ZIndex = 11
    pcall(function() TB.Parent = MF end)
    local tbc = SC("UICorner")
    if tbc then tbc.CornerRadius = UDim.new(0, 20); pcall(function() tbc.Parent = TB end) end
    local tbf = SC("Frame")
    if tbf then tbf.Size = UDim2.new(1, 0, 0, 20); tbf.Position = UDim2.new(0, 0, 1, -20)
        tbf.BackgroundColor3 = Theme.Card; tbf.BorderSizePixel = 0; tbf.ZIndex = 11
        pcall(function() tbf.Parent = TB end) end

    local Icon = SC("TextLabel")
    if Icon then
        Icon.Size = UDim2.new(0, 30, 0, 30); Icon.Position = UDim2.new(0, 14, 0.5, -15)
        Icon.BackgroundTransparency = 1; Icon.Text = "🧠"; Icon.TextSize = 20
        Icon.ZIndex = 12; pcall(function() Icon.Parent = TB end)
    end

    local Title = SC("TextLabel")
    if Title then
        Title.Size = UDim2.new(0, 200, 0, 30); Title.Position = UDim2.new(0, 48, 0.5, -15)
        Title.BackgroundTransparency = 1; Title.Text = "Brainrot Duper"
        Title.TextColor3 = Theme.Text; Title.TextSize = 17; Title.Font = Enum.Font.GothamBold
        Title.TextXAlignment = Enum.TextXAlignment.Left; Title.ZIndex = 12
        pcall(function() Title.Parent = TB end)
    end

    local Close = SC("TextButton")
    if Close then
        Close.Size = UDim2.new(0, 28, 0, 28); Close.Position = UDim2.new(1, -38, 0.5, -14)
        Close.BackgroundColor3 = Theme.Error; Close.Text = ""; Close.ZIndex = 12
        pcall(function() Close.Parent = TB end); CC(Close, 14)
        local CloseIcon = SC("TextLabel")
        if CloseIcon then CloseIcon.Size = UDim2.new(1, 0, 1, 0); CloseIcon.BackgroundTransparency = 1
            CloseIcon.Text = "×"; CloseIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
            CloseIcon.TextSize = 20; CloseIcon.Font = Enum.Font.GothamBold; CloseIcon.ZIndex = 13
            pcall(function() CloseIcon.Parent = Close end) end
        Close.MouseButton1Click:Connect(function()
            local t = CT(MF, {Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0)}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In)
            if t then t:Play() end; wait(0.4); SD(SG)
        end)
    end

    local Min = SC("TextButton")
    if Min then
        Min.Size = UDim2.new(0, 28, 0, 28); Min.Position = UDim2.new(1, -72, 0.5, -14)
        Min.BackgroundColor3 = Theme.CardHover; Min.Text = ""; Min.ZIndex = 12
        pcall(function() Min.Parent = TB end); CC(Min, 14)
        local MinIcon = SC("TextLabel")
        if MinIcon then MinIcon.Size = UDim2.new(1, 0, 1, 0); MinIcon.BackgroundTransparency = 1
            MinIcon.Text = "−"; MinIcon.TextColor3 = Theme.Text; MinIcon.TextSize = 18
            MinIcon.Font = Enum.Font.GothamBold; MinIcon.ZIndex = 13
            pcall(function() MinIcon.Parent = Min end) end
        local Minimized = false
        Min.MouseButton1Click:Connect(function()
            if not Minimized then
                local t = CT(MF, {Size = UDim2.new(0, 340, 0, 50)}, 0.4)
                if t then t:Play() end; MinIcon.Text = "+"; Minimized = true
            else
                local t = CT(MF, {Size = UDim2.new(0, 340, 0, 520)}, 0.4)
                if t then t:Play() end; MinIcon.Text = "−"; Minimized = false
            end
        end)
    end
end

MakeDrag(MF, TB)

-- ==================== CONTENT ====================
local CF = SC("Frame")
if CF then
    CF.Size = UDim2.new(1, -24, 1, -62); CF.Position = UDim2.new(0, 12, 0, 56)
    CF.BackgroundTransparency = 1; CF.ZIndex = 10
    pcall(function() CF.Parent = MF end)
end

-- ==================== SELECTED BRAINROT ====================
local SelectedBrainrot = nil

-- ==================== BRAINROT LIST ====================
local ListFrame = SC("Frame")
if ListFrame then
    ListFrame.Size = UDim2.new(1, 0, 0, 340); ListFrame.Position = UDim2.new(0, 0, 0, 0)
    ListFrame.BackgroundColor3 = Theme.Card; ListFrame.BorderSizePixel = 0; ListFrame.ZIndex = 11
    pcall(function() ListFrame.Parent = CF end); CC(ListFrame, 16)

    local ListTitle = SC("TextLabel")
    if ListTitle then
        ListTitle.Size = UDim2.new(1, 0, 0, 32); ListTitle.Position = UDim2.new(0, 0, 0, 8)
        ListTitle.BackgroundTransparency = 1; ListTitle.Text = "Choose a Brainrot"
        ListTitle.TextColor3 = Theme.Text; ListTitle.TextSize = 15; ListTitle.Font = Enum.Font.GothamBold
        ListTitle.ZIndex = 12; pcall(function() ListTitle.Parent = ListFrame end)
    end

    local Scroll = SC("ScrollingFrame")
    if Scroll then
        Scroll.Size = UDim2.new(1, -16, 1, -48); Scroll.Position = UDim2.new(0, 8, 0, 40)
        Scroll.BackgroundColor3 = Color3.fromRGB(20, 20, 28); Scroll.BorderSizePixel = 0
        Scroll.ScrollBarThickness = 4; Scroll.ScrollBarImageColor3 = Theme.Accent
        Scroll.CanvasSize = UDim2.new(0, 0, 0, #Brainrots * 44); Scroll.ZIndex = 12
        pcall(function() Scroll.Parent = ListFrame end); CC(Scroll, 12)

        local LL = SC("UIListLayout")
        if LL then LL.Padding = UDim.new(0, 6); LL.HorizontalAlignment = Enum.HorizontalAlignment.Center
            pcall(function() LL.Parent = Scroll end) end
        local Pad = SC("UIPadding")
        if Pad then Pad.PaddingTop = UDim.new(0, 8); Pad.PaddingBottom = UDim.new(0, 8)
            pcall(function() Pad.Parent = Scroll end) end

        for i, name in ipairs(Brainrots) do
            local btn = SC("TextButton")
            if btn then
                btn.Size = UDim2.new(0.95, 0, 0, 38); btn.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
                btn.Text = "  " .. name; btn.TextColor3 = Theme.Text; btn.TextSize = 13
                btn.Font = Enum.Font.GothamSemibold; btn.TextXAlignment = Enum.TextXAlignment.Left
                btn.LayoutOrder = i; btn.ZIndex = 13; btn.AutoButtonColor = false
                pcall(function() btn.Parent = Scroll end); CC(btn, 10)

                btn.MouseEnter:Connect(function()
                    if SelectedBrainrot ~= name then
                        local t = CT(btn, {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}, 0.2)
                        if t then t:Play() end
                    end
                end)
                btn.MouseLeave:Connect(function()
                    if SelectedBrainrot ~= name then
                        local t = CT(btn, {BackgroundColor3 = Color3.fromRGB(35, 35, 48)}, 0.2)
                        if t then t:Play() end
                    end
                end)
                btn.MouseButton1Click:Connect(function()
                    for _, c in ipairs(Scroll:GetChildren()) do
                        if c:IsA("TextButton") then
                            local t = CT(c, {BackgroundColor3 = Color3.fromRGB(35, 35, 48)}, 0.2)
                            if t then t:Play() end
                        end
                    end
                    SelectedBrainrot = name
                    local t = CT(btn, {BackgroundColor3 = Theme.Accent}, 0.3)
                    if t then t:Play() end
                    wait(0.3)
                    ShowLoading(name)
                end)
            end
        end
    end
end

-- ==================== LOADING SCREEN ====================
local LoadingFrame = SC("Frame")
if LoadingFrame then
    LoadingFrame.Size = UDim2.new(0, 300, 0, 280); LoadingFrame.Position = UDim2.new(0.5, -150, 0.5, -140)
    LoadingFrame.BackgroundColor3 = Theme.BG; LoadingFrame.BorderSizePixel = 0
    LoadingFrame.Visible = false; LoadingFrame.ZIndex = 100
    pcall(function() LoadingFrame.Parent = SG end); CC(LoadingFrame, 20); CS(LoadingFrame, 12, 0.9)

    -- Brain icon
    local BrainIcon = SC("TextLabel")
    if BrainIcon then
        BrainIcon.Size = UDim2.new(0, 60, 0, 60); BrainIcon.Position = UDim2.new(0.5, -30, 0, 25)
        BrainIcon.BackgroundTransparency = 1; BrainIcon.Text = "🧠"; BrainIcon.TextSize = 45
        BrainIcon.ZIndex = 101; pcall(function() BrainIcon.Parent = LoadingFrame end)
    end

    -- Title
    local LT = SC("TextLabel")
    if LT then
        LT.Size = UDim2.new(1, 0, 0, 28); LT.Position = UDim2.new(0, 0, 0, 95)
        LT.BackgroundTransparency = 1; LT.Text = "Duplicating..."
        LT.TextColor3 = Theme.Text; LT.TextSize = 18; LT.Font = Enum.Font.GothamBold
        LT.ZIndex = 101; pcall(function() LT.Parent = LoadingFrame end)
    end

    -- Brainrot name
    local LN = SC("TextLabel")
    if LN then
        LN.Name = "LoadName"; LN.Size = UDim2.new(1, -20, 0, 22); LN.Position = UDim2.new(0, 10, 0, 125)
        LN.BackgroundTransparency = 1; LN.Text = ""; LN.TextColor3 = Theme.AccentLight
        LN.TextSize = 14; LN.Font = Enum.Font.GothamBold; LN.ZIndex = 101
        pcall(function() LN.Parent = LoadingFrame end)
    end

    -- Progress track
    local Track = SC("Frame")
    if Track then
        Track.Size = UDim2.new(0, 260, 0, 8); Track.Position = UDim2.new(0.5, -130, 0, 165)
        Track.BackgroundColor3 = Theme.LoadingTrack; Track.BorderSizePixel = 0; Track.ZIndex = 101
        pcall(function() Track.Parent = LoadingFrame end); CC(Track, 4)
    end

    -- Progress fill
    local Fill = SC("Frame")
    if Fill then
        Fill.Name = "LoadFill"; Fill.Size = UDim2.new(0, 0, 1, 0); Fill.BackgroundColor3 = Theme.Accent
        Fill.BorderSizePixel = 0; Fill.ZIndex = 102
        pcall(function() Fill.Parent = Track end); CC(Fill, 4)
    end

    -- Percent
    local LP = SC("TextLabel")
    if LP then
        LP.Name = "LoadPercent"; LP.Size = UDim2.new(1, 0, 0, 24); LP.Position = UDim2.new(0, 0, 0, 185)
        LP.BackgroundTransparency = 1; LP.Text = "0%"; LP.TextColor3 = Theme.Text
        LP.TextSize = 22; LP.Font = Enum.Font.GothamBold; LP.ZIndex = 101
        pcall(function() LP.Parent = LoadingFrame end)
    end

    -- Status
    local LS = SC("TextLabel")
    if LS then
        LS.Name = "LoadStatus"; LS.Size = UDim2.new(1, -20, 0, 18); LS.Position = UDim2.new(0, 10, 0, 215)
        LS.BackgroundTransparency = 1; LS.Text = "Initializing..."; LS.TextColor3 = Theme.TextDim
        LS.TextSize = 12; LS.Font = Enum.Font.Gotham; LS.ZIndex = 101
        pcall(function() LS.Parent = LoadingFrame end)
    end

    -- Time remaining
    local LR = SC("TextLabel")
    if LR then
        LR.Name = "LoadTime"; LR.Size = UDim2.new(1, 0, 0, 18); LR.Position = UDim2.new(0, 0, 0, 240)
        LR.BackgroundTransparency = 1; LR.Text = "~60s remaining"; LR.TextColor3 = Theme.TextDim
        LR.TextSize = 11; LR.Font = Enum.Font.Gotham; LR.ZIndex = 101
        pcall(function() LR.Parent = LoadingFrame end)
    end

    -- Cancel button
    local Cancel = SC("TextButton")
    if Cancel then
        Cancel.Size = UDim2.new(0, 120, 0, 34); Cancel.Position = UDim2.new(0.5, -60, 0, 255)
        Cancel.BackgroundColor3 = Color3.fromRGB(50, 50, 65); Cancel.Text = "Cancel"
        Cancel.TextColor3 = Theme.Text; Cancel.TextSize = 13; Cancel.Font = Enum.Font.GothamSemibold
        Cancel.ZIndex = 101; Cancel.AutoButtonColor = false
        pcall(function() Cancel.Parent = LoadingFrame end); CC(Cancel, 10)
        Cancel.MouseEnter:Connect(function()
            local t = CT(Cancel, {BackgroundColor3 = Color3.fromRGB(70, 70, 90)}, 0.2)
            if t then t:Play() end
        end)
        Cancel.MouseLeave:Connect(function()
            local t = CT(Cancel, {BackgroundColor3 = Color3.fromRGB(50, 50, 65)}, 0.2)
            if t then t:Play() end
        end)
        Cancel.MouseButton1Click:Connect(function()
            CancelLoading = true
        end)
    end
end

-- ==================== SUCCESS SCREEN ====================
local SuccessFrame = SC("Frame")
if SuccessFrame then
    SuccessFrame.Size = UDim2.new(0, 300, 0, 240); SuccessFrame.Position = UDim2.new(0.5, -150, 0.5, -120)
    SuccessFrame.BackgroundColor3 = Theme.BG; SuccessFrame.BorderSizePixel = 0
    SuccessFrame.Visible = false; SuccessFrame.ZIndex = 100
    pcall(function() SuccessFrame.Parent = SG end); CC(SuccessFrame, 20); CS(SuccessFrame, 12, 0.9)

    local SIcon = SC("TextLabel")
    if SIcon then
        SIcon.Size = UDim2.new(0, 50, 0, 50); SIcon.Position = UDim2.new(0.5, -25, 0, 25)
        SIcon.BackgroundTransparency = 1; SIcon.Text = "✓"; SIcon.TextSize = 40
        SIcon.TextColor3 = Theme.Success; SIcon.Font = Enum.Font.GothamBold; SIcon.ZIndex = 101
        pcall(function() SIcon.Parent = SuccessFrame end)
    end

    local ST = SC("TextLabel")
    if ST then
        ST.Size = UDim2.new(1, 0, 0, 28); ST.Position = UDim2.new(0, 0, 0, 82)
        ST.BackgroundTransparency = 1; ST.Text = "Successfully Duped!"
        ST.TextColor3 = Theme.Success; ST.TextSize = 18; ST.Font = Enum.Font.GothamBold
        ST.ZIndex = 101; pcall(function() ST.Parent = SuccessFrame end)
    end

    local SN = SC("TextLabel")
    if SN then
        SN.Name = "SuccName"; SN.Size = UDim2.new(1, -20, 0, 22); SN.Position = UDim2.new(0, 10, 0, 115)
        SN.BackgroundTransparency = 1; SN.Text = ""; SN.TextColor3 = Theme.AccentLight
        SN.TextSize = 15; SN.Font = Enum.Font.GothamBold; SN.ZIndex = 101
        pcall(function() SN.Parent = SuccessFrame end)
    end

    local SBtn = SC("TextButton")
    if SBtn then
        SBtn.Size = UDim2.new(0, 220, 0, 42); SBtn.Position = UDim2.new(0.5, -110, 0, 155)
        SBtn.BackgroundColor3 = Theme.Success; SBtn.Text = "Claim Dupe"
        SBtn.TextColor3 = Color3.fromRGB(255, 255, 255); SBtn.TextSize = 15
        SBtn.Font = Enum.Font.GothamBold; SBtn.ZIndex = 101; SBtn.AutoButtonColor = false
        pcall(function() SBtn.Parent = SuccessFrame end); CC(SBtn, 12)
        SBtn.MouseEnter:Connect(function()
            local t = CT(SBtn, {BackgroundColor3 = Color3.fromRGB(87, 211, 149)}, 0.2)
            if t then t:Play() end
        end)
        SBtn.MouseLeave:Connect(function()
            local t = CT(SBtn, {BackgroundColor3 = Theme.Success}, 0.2)
            if t then t:Play() end
        end)
        SBtn.MouseButton1Click:Connect(function()
            local n = SC("Frame")
            if n then
                n.Size = UDim2.new(0, 260, 0, 50); n.Position = UDim2.new(0.5, -130, 1, -60)
                n.BackgroundColor3 = Theme.Success; n.ZIndex = 200
                pcall(function() n.Parent = SG end); CC(n, 12)
                local nt = SC("TextLabel")
                if nt then nt.Size = UDim2.new(1, 0, 1, 0); nt.BackgroundTransparency = 1
                    nt.Text = (SelectedBrainrot or "Brainrot") .. " claimed!"
                    nt.TextColor3 = Color3.fromRGB(255, 255, 255); nt.TextSize = 14
                    nt.Font = Enum.Font.GothamBold; nt.ZIndex = 201
                    pcall(function() nt.Parent = n end) end
                local t = CT(n, {Position = UDim2.new(0.5, -130, 1, -120)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                if t then t:Play() end; wait(3)
                local t2 = CT(n, {Position = UDim2.new(0.5, -130, 1, 20)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
                if t2 then t2:Play() end; wait(0.5); SD(n)
            end
        end)
    end

    local BackBtn = SC("TextButton")
    if BackBtn then
        BackBtn.Size = UDim2.new(0, 100, 0, 30); BackBtn.Position = UDim2.new(0.5, -50, 0, 210)
        BackBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 60); BackBtn.Text = "Back"
        BackBtn.TextColor3 = Theme.Text; BackBtn.TextSize = 12; BackBtn.Font = Enum.Font.GothamSemibold
        BackBtn.ZIndex = 101; BackBtn.AutoButtonColor = false
        pcall(function() BackBtn.Parent = SuccessFrame end); CC(BackBtn, 8)
        BackBtn.MouseEnter:Connect(function()
            local t = CT(BackBtn, {BackgroundColor3 = Color3.fromRGB(60, 60, 80)}, 0.2)
            if t then t:Play() end
        end)
        BackBtn.MouseLeave:Connect(function()
            local t = CT(BackBtn, {BackgroundColor3 = Color3.fromRGB(45, 45, 60)}, 0.2)
            if t then t:Play() end
        end)
        BackBtn.MouseButton1Click:Connect(function()
            local t = CT(SuccessFrame, {Position = UDim2.new(0.5, -150, 1.5, 0)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
            if t then t:Play() end; wait(0.5); SuccessFrame.Visible = false
            MF.Visible = true; MF.Position = UDim2.new(0.5, -170, -0.5, 0)
            local t2 = CT(MF, {Position = UDim2.new(0.5, -170, 0.5, -260)}, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            if t2 then t2:Play() end
            SelectedBrainrot = nil
            for _, c in ipairs(ListFrame:FindFirstChildOfClass("ScrollingFrame"):GetChildren()) do
                if c:IsA("TextButton") then
                    local t3 = CT(c, {BackgroundColor3 = Color3.fromRGB(35, 35, 48)}, 0.2)
                    if t3 then t3:Play() end
                end
            end
        end)
    end
end

-- ==================== LOADING FUNCTION ====================
CancelLoading = false

function ShowLoading(brainrot)
    CancelLoading = false
    SelectedBrainrot = brainrot

    local t = CT(MF, {Position = UDim2.new(0.5, -170, 1.5, 0)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    if t then t:Play() end; wait(0.5); MF.Visible = false

    LoadingFrame.Visible = true; LoadingFrame.Position = UDim2.new(0.5, -150, -0.5, 0)
    local ln = LoadingFrame:FindFirstChild("LoadName")
    if ln then ln.Text = brainrot end
    local t2 = CT(LoadingFrame, {Position = UDim2.new(0.5, -150, 0.5, -140)}, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    if t2 then t2:Play() end

    -- Brain pulse animation
    local bi = LoadingFrame:FindFirstChildOfClass("TextLabel")
    if bi and bi.Name ~= "LoadName" and bi.Name ~= "LoadPercent" and bi.Name ~= "LoadStatus" and bi.Name ~= "LoadTime" then
        spawn(function()
            while LoadingFrame and LoadingFrame.Visible and not CancelLoading do
                local s = pcall(function()
                    local t = CT(bi, {Size = UDim2.new(0, 65, 0, 65), Position = UDim2.new(0.5, -32, 0, 22)}, 0.8)
                    if t then t:Play() end
                end)
                if not s then break end
                wait(0.8)
                local s2 = pcall(function()
                    local t = CT(bi, {Size = UDim2.new(0, 60, 0, 60), Position = UDim2.new(0.5, -30, 0, 25)}, 0.8)
                    if t then t:Play() end
                end)
                if not s2 then break end
                wait(0.8)
            end
        end)
    end

    -- 60 second loading
    local loadTime = 60
    local startTime = tick()
    local statuses = {
        "Connecting to server...", "Verifying brainrot data...", "Bypassing security...",
        "Allocating memory...", "Cloning brainrot...", "Injecting traits...",
        "Applying mutation...", "Syncing with database...", "Finalizing...",
        "Almost done...", "Cleaning up...", "Preparing delivery..."
    }

    local fill = LoadingFrame:FindFirstChild("LoadFill")
    local pct = LoadingFrame:FindFirstChild("LoadPercent")
    local stat = LoadingFrame:FindFirstChild("LoadStatus")
    local timeLabel = LoadingFrame:FindFirstChild("LoadTime")

    while tick() - startTime < loadTime and not CancelLoading do
        local progress = (tick() - startTime) / loadTime
        local percent = math.floor(progress * 100)
        local remaining = math.ceil(loadTime - (tick() - startTime))

        if fill then
            pcall(function() fill.Size = UDim2.new(progress, 0, 1, 0) end)
        end
        if pct then pct.Text = percent .. "%" end
        if timeLabel then timeLabel.Text = "~" .. remaining .. "s remaining" end

        local si = math.clamp(math.floor(progress * #statuses) + 1, 1, #statuses)
        if stat then stat.Text = statuses[si] end

        wait(0.1)
    end

    if CancelLoading then
        CancelLoading = false
        local t3 = CT(LoadingFrame, {Position = UDim2.new(0.5, -150, -0.5, 0)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
        if t3 then t3:Play() end; wait(0.5); LoadingFrame.Visible = false
        MF.Visible = true; MF.Position = UDim2.new(0.5, -170, -0.5, 0)
        local t4 = CT(MF, {Position = UDim2.new(0.5, -170, 0.5, -260)}, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        if t4 then t4:Play() end
        return
    end

    if fill then pcall(function() fill.Size = UDim2.new(1, 0, 1, 0) end) end
    if pct then pct.Text = "100%" end
    if stat then stat.Text = "Complete!"; stat.TextColor3 = Theme.Success end
    if timeLabel then timeLabel.Text = "Done!" end
    wait(0.5)

    local t3 = CT(LoadingFrame, {Position = UDim2.new(0.5, -150, -0.5, 0)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    if t3 then t3:Play() end; wait(0.5); LoadingFrame.Visible = false

    SuccessFrame.Visible = true; SuccessFrame.Position = UDim2.new(0.5, -150, 1.5, 0)
    local sn = SuccessFrame:FindFirstChild("SuccName")
    if sn then sn.Text = brainrot end
    local t4 = CT(SuccessFrame, {Position = UDim2.new(0.5, -150, 0.5, -120)}, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    if t4 then t4:Play() end

    local si = SuccessFrame:FindFirstChildOfClass("TextLabel")
    if si and si.Text == "✓" then
        si.Size = UDim2.new(0, 35, 0, 35); si.Position = UDim2.new(0.5, -17, 0, 32)
        local t5 = CT(si, {Size = UDim2.new(0, 50, 0, 50), Position = UDim2.new(0.5, -25, 0, 25)}, 0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
        if t5 then t5:Play() end
    end

    local sb = SuccessFrame:FindFirstChild("Claim Dupe")
    if sb then
        spawn(function()
            while SuccessFrame and SuccessFrame.Visible do
                local s = pcall(function()
                    local t = CT(sb, {Size = UDim2.new(0, 230, 0, 45)}, 0.6)
                    if t then t:Play() end
                end)
                if not s then break end
                wait(0.6)
                local s2 = pcall(function()
                    local t = CT(sb, {Size = UDim2.new(0, 220, 0, 42)}, 0.6)
                    if t then t:Play() end
                end)
                if not s2 then break end
                wait(0.6)
            end
        end)
    end
end

-- ==================== INITIAL ANIMATION ====================
MF.Position = UDim2.new(0.5, -170, -0.5, 0)
local it = CT(MF, {Position = UDim2.new(0.5, -170, 0.5, -260)}, 0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
if it then it:Play() end

print("🧠 Brainrot Duper Pro Loaded!")
print("🧠 Clean UI | 60s Loading | Mobile Support")
print("🧠 Choose a brainrot to start!")
