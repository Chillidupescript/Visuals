local plrs, ts = game:GetService("Players"), game:GetService("TweenService")
local c3, ud = Color3.fromRGB, UDim2.new
local lp = plrs.LocalPlayer
local target = pcall(gethui) and gethui() or game:GetService("CoreGui") or lp:WaitForChild("PlayerGui")

-- Clear old UI instances
for _,v in ipairs(target:GetChildren()) do if v.Name == "ChilliPro" then v:Destroy() end end

local items = {
    ["Los Hotspotsitos"] = true, ["Los Mobilis"] = true, ["Celularcini Viciosini"] = true, ["Los 67"] = true,
    ["Strawberry Elephant"] = true, ["Meowl"] = true, ["Headless Horseman"] = true, ["Skibidi Toilet"] = true,
    ["Griffin"] = true, ["Hydra Dragon Cannelloni"] = true, ["Dragon Gingerini"] = true, ["Dragon Cannelloni"] = true,
    ["La Supreme Combinasion"] = true, ["Celestial Pegasus"] = true, ["Cerberus"] = true, ["Love Love Bear"] = true,
    ["Popcuru and Fizzuru"] = true, ["Rosey and Teddy"] = true, ["Capitano Moby"] = true, ["Cooki and Milki"] = true,
    ["Burguro And Fryuro"] = true, ["Ketupat Bros"] = true, ["Reinito Sleighito"] = true, ["La Casa Boo"] = true,
    ["Spooky and Pumpky"] = true, ["Garama and Madundung"] = true, ["Festive 67"] = true, ["Ginger Gerat"] = true,
    ["Nacho Spyder"] = true, ["Antonio"] = true, ["La Food Combinasion"] = true, ["Fragrama and Chocrama"] = true,
    ["Signore Carapace"] = true, ["Elefanto Frigo"] = true, ["Los Amigos"] = true, ["Fortunu and Cashuru"] = true,
    ["La Secret Combinasion"] = true, ["Los Sekolahs"] = true, ["La Ginger Sekolah"] = true, ["Los Spaghettis"] = true,
    ["Sammyni Fattini"] = true, ["Ventoliero Pavonero"] = true, ["Cloverat Clapat"] = true, ["Spaghetti Tualetti"] = true,
    ["Rosetti Tualetti"] = true, ["Duggy Bros"] = true, ["Globa Steppa"] = true, ["Fishino Clownino"] = true,
    ["Gold Gold Gold"] = true, ["Jolly Jolly Sahur"] = true, ["Lavadorito Spinito"] = true, ["Tirilikalika Tirilikalako"] = true,
    ["Ketchuru and Musturu"] = true, ["Swaggy Bros"] = true, ["La Romantic Grande"] = true, ["Orcaledon"] = true,
    ["Tictac Sahur"] = true, ["La Taco Combinasion"] = true, ["Ketupat Kepat"] = true, ["Dug dug dug"] = true,
    ["Rico Dinero"] = true, ["Tang Tang Keletang"] = true, ["Lovin Rose"] = true, ["Los Tacoritas"] = true,
    ["Eviledon"] = true, ["W or L"] = true, ["Los Primos"] = true, ["Los Cupids"] = true, ["Esok Sekolah"] = true,
    ["La Jolly Grande"] = true, ["Los Puggies"] = true, ["Tralaledon"] = true, ["Gobblino Uniciclino"] = true,
    ["Tuff Toucan"] = true, ["Chipso and Queso"] = true, ["Chillin Chili"] = true, ["La Spooky Grande"] = true,
    ["Los Bros"] = true, ["La Extinct Grande"] = true, ["Los Spooky Combinasionas"] = true, ["Money Money Puggy"] = true,
    ["Las Sis"] = true, ["Tacorita Bicicleta"] = true, ["Secret Lucky Block"] = true, ["Guest 666"] = true
}

local bg, fg, accent, text, sub = c3(14, 12, 12), c3(24, 18, 18), c3(245, 55, 55), c3(255, 255, 255), c3(140, 120, 120)
local function add(c, p) local i = Instance.new(c) for k,v in pairs(p) do i[k]=v end return i end

local gui = add("ScreenGui", {Name="ChilliPro", ResetOnSpawn=false, Parent=target})

-- ==========================================
-- 1. INITIAL LOADING SCREEN
-- ==========================================
local loader = add("Frame", {Size=ud(0,320,0,180), Position=ud(0.5,-160,0.5,-90), BackgroundColor3=bg, Parent=gui, ClipsDescendants=true})
add("UICorner", {CornerRadius=UDim.new(0,10), Parent=loader})
add("UIStroke", {Color=fg, Thickness=2, Parent=loader})

local lHeader = add("TextLabel", {Size=ud(1,0,0,40), Position=ud(0,0,0,10), Text="🌶️ CHILLI HUB v4", TextColor3=accent, Font=Enum.Font.GothamBlack, TextSize=18, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=1, Parent=loader})
local lStatus = add("TextLabel", {Size=ud(1,0,0,20), Position=ud(0,0,0,55), Text="Connecting to network...", TextColor3=text, Font=Enum.Font.GothamMedium, TextSize=12, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=1, Parent=loader})
local lUser = add("TextLabel", {Size=ud(1,0,0,20), Position=ud(0,0,0,75), Text="Welcome, " .. lp.Name, TextColor3=sub, Font=Enum.Font.Gotham, TextSize=11, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=1, Parent=loader})

local lBarBg = add("Frame", {Size=ud(0.8,0,0,6), Position=ud(0.1,0,0,120), BackgroundColor3=fg, Parent=loader})
add("UICorner", {CornerRadius=UDim.new(0,3), Parent=lBarBg})
local lBarFil = add("Frame", {Size=ud(0,0,1,0), BackgroundColor3=accent, Parent=lBarBg})
add("UICorner", {CornerRadius=UDim.new(0,3), Parent=lBarFil})

-- ==========================================
-- 2. MAIN SCRIPT MENU
-- ==========================================
local main = add("Frame", {Size=ud(0,320,0,380), Position=ud(0.5,-160,0.5,-190), BackgroundColor3=bg, Visible=false, Parent=gui, ClipsDescendants=true})
add("UICorner", {CornerRadius=UDim.new(0,10), Parent=main})
add("UIStroke", {Color=fg, Thickness=2, Parent=main})

-- Dragging Functionality for Main Menu
local header = add("Frame", {Size=ud(1,0,0,45), BackgroundTransparency=1, Active=true, Parent=main})
add("TextLabel", {Size=ud(1,-10,1,0), Position=ud(0,10,0,0), Text="🌶️ CHILLI DUPE MENU", TextColor3=accent, Font=Enum.Font.GothamBlack, TextSize=15, TextXAlignment=Enum.TextXAlignment.Left, BackgroundTransparency=1, Parent=header})

local dragging, dragInput, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = main.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
header.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        main.Position = ud(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Search Bar
local sBg = add("Frame", {Size=ud(1,-20,0,32), Position=ud(0,10,0,45), BackgroundColor3=fg, Parent=main})
add("UICorner", {CornerRadius=UDim.new(0,6), Parent=sBg})
local sBox = add("TextBox", {Size=ud(1,-10,1,0), Position=ud(0,5,0,0), BackgroundTransparency=1, Text="Search items...", TextColor3=sub, Font=Enum.Font.Gotham, TextSize=13, TextXAlignment=Enum.TextXAlignment.Left, ClearTextOnFocus=true, Parent=sBg})

-- Scroll Window
local scr = add("ScrollingFrame", {Size=ud(1,-20,1,-95), Position=ud(0,10,0,85), BackgroundTransparency=1, ScrollBarThickness=2, ScrollBarImageColor3=accent, Parent=main})
add("UIListLayout", {Padding=UDim.new(0,5), Parent=scr})

sBox.Changed:Connect(function(p)
    if p == "Text" then
        local txt, count = sBox.Text:lower(), 0
        for _,v in ipairs(scr:GetChildren()) do
            if v:IsA("TextButton") then
                v.Visible = v.Name:lower():find(txt) ~= nil
                if v.Visible then count = count + 1 end
            end
        end
        scr.CanvasSize = ud(0,0,0,count*35)
    end
end)

-- ==========================================
-- 3. FINAL LOADING SCREEN (20-30 SECONDS)
-- ==========================================
local finalLoader = add("Frame", {Size=ud(0,320,0,180), Position=ud(0.5,-160,0.5,-90), BackgroundColor3=bg, Visible=false, Parent=gui, ClipsDescendants=true})
add("UICorner", {CornerRadius=UDim.new(0,10), Parent=finalLoader})
add("UIStroke", {Color=fg, Thickness=2, Parent=finalLoader})

local fHeader = add("TextLabel", {Size=ud(1,0,0,40), Position=ud(0,0,0,10), Text="PROCESSING ASSET", TextColor3=accent, Font=Enum.Font.GothamBlack, TextSize=16, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=1, Parent=finalLoader})
local fStatus = add("TextLabel", {Size=ud(1,0,0,20), Position=ud(0,0,0,55), Text="Preparing data packages...", TextColor3=text, Font=Enum.Font.GothamMedium, TextSize=12, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=1, Parent=finalLoader})
local fPercent = add("TextLabel", {Size=ud(1,0,0,20), Position=ud(0,0,0,75), Text="0%", TextColor3=sub, Font=Enum.Font.GothamBold, TextSize=13, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=1, Parent=finalLoader})

local fBarBg = add("Frame", {Size=ud(0.8,0,0,8), Position=ud(0.1,0,0,120), BackgroundColor3=fg, Parent=finalLoader})
add("UICorner", {CornerRadius=UDim.new(0,4), Parent=fBarBg})
local fBarFil = add("Frame", {Size=ud(0,0,1,0), BackgroundColor3=accent, Parent=fBarBg})
add("UICorner", {CornerRadius=UDim.new(0,4), Parent=fBarFil})


-- ==========================================
-- TIMELINE SEQUENCE RUNNERS
-- ==========================================

-- Initial Screen Logic
task.spawn(function()
    ts:Create(lBarFil, TweenInfo.new(1.2, Enum.EasingStyle.Linear), {Size=ud(0.3,0,1,0)}):Play()
    task.wait(1.2)
    lStatus.Text = "Verifying Key System..."
    ts:Create(lBarFil, TweenInfo.new(1.0, Enum.EasingStyle.Linear), {Size=ud(0.7,0,1,0)}):Play()
    task.wait(1.0)
    lStatus.Text = "Loading Assets..."
    ts:Create(lBarFil, TweenInfo.new(0.8, Enum.EasingStyle.Linear), {Size=ud(1,0,1,0)}):Play()
    task.wait(0.8)
    lStatus.TextColor3 = c3(100,255,140)
    lStatus.Text = "Premium Authorized!"
    task.wait(0.6)
    
    loader:Destroy()
    main.Visible = true
end)

-- Generate item list
local tItems = 0
for n,_ in pairs(items) do
    tItems = tItems + 1
    local b = add("TextButton", {Name=n, Size=ud(1,0,0,30), BackgroundColor3=fg, Text="  "..n, TextColor3=text, TextXAlignment=Enum.TextXAlignment.Left, Font=Enum.Font.GothamMedium, TextSize=12, AutoButtonColor=true, Parent=scr})
    add("UICorner", {CornerRadius=UDim.new(0,5), Parent=b})
    
    b.MouseButton1Click:Connect(function()
        main.Visible = false
        finalLoader.Visible = true
        fHeader.Text = n:upper()
        
        -- Smooth 25-Second Progress Sequence
        local totalDuration = 25
        ts:Create(fBarFil, TweenInfo.new(totalDuration, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {Size=ud(1,0,1,0)}):Play()
        
        task.spawn(function()
            for i = 1, 100 do
                fPercent.Text = i .. "%"
                
                -- Dynamic text updates throughout the loading process
                if i == 15 then
                    fStatus.Text = "Bypassing anti-cheat registers..."
                elseif i == 40 then
                    fStatus.Text = "Replicating target memory blocks..."
                elseif i == 70 then
                    fStatus.Text = "Injecting data descriptor arrays..."
                elseif i == 90 then
                    fStatus.Text = "Finalizing data validation..."
                end
                
                task.wait(totalDuration / 100)
            end
            
            fStatus.TextColor3 = c3(100, 255, 140)
            fStatus.Text = "SUCCESSFULLY COMPLETED"
            fPercent.TextColor3 = c3(100, 255, 140)
            task.wait(3)
            gui:Destroy()
        end)
    end)
end
scr.CanvasSize = ud(0,0,0, tItems*35)
