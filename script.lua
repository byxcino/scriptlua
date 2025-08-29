loadstring([[
-- Services
local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local pl = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- GUI
local g = Instance.new("ScreenGui")
g.ResetOnSpawn = false
g.Parent = pl:WaitForChild("PlayerGui")

local f = Instance.new("Frame")
f.Size = UDim2.new(0, 340, 0, 460)
f.Position = UDim2.new(0.5, -170, 0.5, -230)
f.BackgroundColor3 = Color3.fromRGB(40,40,40)
f.Active = true
f.Draggable = true
f.Visible = true
f.Parent = g

local t = Instance.new("TextLabel")
t.Size = UDim2.new(1,0,0,30)
t.Position = UDim2.new(0,0,0,0)
t.BackgroundTransparency = 1
t.Text = "TWX_shorts ALL-IN-ONE"
t.Font = Enum.Font.SourceSansBold
t.TextSize = 20
t.TextColor3 = Color3.fromRGB(255,255,255)
t.Parent = f
task.spawn(function()
    local h=0
    while true do
        h=h+0.01
        t.TextColor3=Color3.fromHSV(h%1,1,1)
        task.wait(0.03)
    end
end)

-- GUI Hide/Show
local eb = Instance.new("TextButton")
eb.Size = UDim2.new(0,40,0,40)
eb.Position = UDim2.new(0,10,0,10)
eb.Text = "👁"
eb.Visible = false
eb.Parent = g

local tb = Instance.new("TextButton")
tb.Size = UDim2.new(0,90,0,30)
tb.Position = UDim2.new(0,10,0,40)
tb.Text = "Hide GUI"
tb.Parent = f
tb.MouseButton1Click:Connect(function() f.Visible=false; eb.Visible=true end)
eb.MouseButton1Click:Connect(function() f.Visible=true; eb.Visible=false end)

-- Variables
local cs,cj,ncE,wwE,spamCount,fpsOn = false,false,false,false,0,false
local aimbotEnabled, teamCheckEnabled = false,true
local wallCheckEnabled = false
local maxDistance = 100
local ch,h,hrp
local aimTargetPart = "Head"

-- Character references
local function onCharacterAdded(char)
    ch = char
    h = ch:WaitForChild("Humanoid")
    hrp = ch:WaitForChild("HumanoidRootPart")
end
pl.CharacterAdded:Connect(onCharacterAdded)
if pl.Character then onCharacterAdded(pl.Character) end

-- GUI Helper
local function createButton(posX,posY,text)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0,90,0,30)
    btn.Position = UDim2.new(0,posX,0,posY)
    btn.Text = text
    btn.Parent = f
    btn.BackgroundColor3 = Color3.fromRGB(70,70,70)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 14
    return btn
end
local function createTextbox(posX,posY,placeholder)
    local tb = Instance.new("TextBox")
    tb.Size = UDim2.new(0,90,0,30)
    tb.Position = UDim2.new(0,posX,0,posY)
    tb.PlaceholderText = placeholder
    tb.ClearTextOnFocus = false
    tb.Parent = f
    return tb
end

-- Speed & Jump
local sb = createTextbox(10,80,"Speed")
local sbb = createButton(110,80,"Set Speed")
sbb.MouseButton1Click:Connect(function()
    local v = tonumber(sb.Text)
    if h and v and v>0 then
        cs=v
        h.WalkSpeed=cs
        sbb.Text="Speed: "..cs
    else
        sbb.Text="Invalid!"
        task.delay(1.5,function() sbb.Text="Set Speed" end)
    end
end)

local jb = createTextbox(210,80,"Jump")
local jbb = createButton(10,120,"Set Jump")
jbb.MouseButton1Click:Connect(function()
    local v = tonumber(jb.Text)
    if h and v and v>0 then
        cj=v
        h.UseJumpPower=true
        h.JumpPower=cj
        jbb.Text="Jump: "..cj
    else
        jbb.Text="Invalid!"
        task.delay(1.5,function() jbb.Text="Set Jump" end)
    end
end)

-- Fly, Noclip, WallWalk, Spam, Anti-AFK, Teleport, FPS Boost, FLN-X
local flyb = createButton(110,120,"FE Fly")
flyb.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-FLY-MOBILE-SCRIPT-23875"))()
    end)
end)

local nc = createButton(210,120,"Noclip")
nc.MouseButton1Click:Connect(function()
    ncE = not ncE
    nc.Text = ncE and "Noclip: ON" or "Noclip: OFF"
end)

local wallb = createButton(10,160,"Wall Walk")
wallb.MouseButton1Click:Connect(function()
    wwE = not wwE
    wallb.Text = wwE and "Wall Walk: ON" or "Wall Walk: OFF"
end)

local spamb = createButton(110,160,"Spam Msg")
spamb.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/herbetsmith34-netizen/chat-spammer/refs/heads/main/spam%20script",true))()
    end)
end)

local afkb = createButton(210,160,"Anti-AFK")
afkb.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Genesisuii/Genesisuii/refs/heads/main/Anti%20AFK%20script",true))()
    end)
end)

local telb = createButton(10,200,"Teleport")
telb.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/brosula123/TELEPORT-SCRIP-V2/main/SKIBIDI"))()
    end)
end)

local fpsb = createButton(110,200,"FPS Boost")
fpsb.MouseButton1Click:Connect(function()
    fpsOn = not fpsOn
    if fpsOn then
        sethiddenproperty(Lighting,"Technology",2)
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") or v:IsA("Union") or v:IsA("MeshPart") then v.Material="Plastic" v.Reflectance=0 end
            if v:IsA("Decal") or v:IsA("Texture") then v:Destroy() end
        end
        fpsb.Text="FPS: ON"
    else
        fpsb.Text="FPS: OFF"
    end
end)

local flnxBtn = createButton(210,200,"FLN-X")
flnxBtn.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/LiarRise/FLN-X/refs/heads/main/README.md"))()
    end)
end)

-- WallCheck
local wallCheckBtn = createButton(10,320,"WallCheck: OFF")
wallCheckBtn.MouseButton1Click:Connect(function()
    wallCheckEnabled = not wallCheckEnabled
    wallCheckBtn.Text = wallCheckEnabled and "WallCheck: ON" or "WallCheck: OFF"
end)

-- ESP
local espBtn = createButton(10,240,"ESP: OFF")
local espEnabled = false
local function applyESP(player)
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        if not player.Character:FindFirstChild("ESP_Highlight") then
            local highlight = Instance.new("Highlight")
            highlight.Name="ESP_Highlight"
            highlight.FillColor = Color3.fromRGB(255,0,0)
            highlight.OutlineColor = Color3.fromRGB(255,255,255)
            highlight.FillTransparency = 0.5
            highlight.OutlineTransparency = 0
            highlight.Parent = player.Character
        end
    end
end
local function updateESP()
    if espEnabled then
        for _,plr in pairs(Players:GetPlayers()) do
            if plr ~= pl and plr.Character then
                applyESP(plr)
                plr.CharacterAdded:Connect(function()
                    task.wait(1)
                    if espEnabled then applyESP(plr) end
                end)
            end
        end
        Players.PlayerAdded:Connect(function(plr)
            plr.CharacterAdded:Connect(function()
                task.wait(1)
                if espEnabled then applyESP(plr) end
            end)
        end)
    else
        for _,plr in pairs(Players:GetPlayers()) do
            if plr.Character and plr.Character:FindFirstChild("ESP_Highlight") then
                plr.Character.ESP_Highlight:Destroy()
            end
        end
    end
end
espBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espBtn.Text = espEnabled and "ESP: ON" or "ESP: OFF"
    updateESP()
end)

-- Aimbot
local aimbotBtn = createButton(210,240,"Aimbot: OFF")
local teamCheckBtn
local aimPartBtn = createButton(110,280,"Target: Head")
aimPartBtn.Visible = false
aimPartBtn.MouseButton1Click:Connect(function()
    if aimTargetPart == "Head" then
        aimTargetPart = "HumanoidRootPart"
        aimPartBtn.Text = "Target: HRP"
    elseif aimTargetPart == "HumanoidRootPart" then
        aimTargetPart = "Torso"
        aimPartBtn.Text = "Target: Torso"
    else
        aimTargetPart = "Head"
        aimPartBtn.Text = "Target: Head"
    end
end)

aimbotBtn.MouseButton1Click:Connect(function()
    aimbotEnabled = not aimbotEnabled
    aimbotBtn.Text = aimbotEnabled and "Aimbot: ON" or "Aimbot: OFF"
    if aimbotEnabled then
        aimPartBtn.Visible = true
        if not teamCheckBtn then
            teamCheckBtn = createButton(210,320,"TeamCheck: ON")
            teamCheckBtn.MouseButton1Click:Connect(function()
                teamCheckEnabled = not teamCheckEnabled
                teamCheckBtn.Text = teamCheckEnabled and "TeamCheck: ON" or "TeamCheck: OFF"
            end)
        else
            teamCheckBtn.Visible = true
        end
    else
        aimPartBtn.Visible = false
        if teamCheckBtn then teamCheckBtn.Visible=false end
    end
end)

-- Distance
local distBox = createTextbox(10,360,"Distance (Studs)")
distBox.FocusLost:Connect(function()
    local v = tonumber(distBox.Text)
    if v and v>0 then maxDistance=v else distBox.Text="" end
end)

-- Closest Player with WallCheck
local function getClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = math.huge
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= pl and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
            if teamCheckEnabled and plr.Team == pl.Team then continue end
            local targetPart = plr.Character:FindFirstChild(aimTargetPart) or plr.Character:FindFirstChild("HumanoidRootPart")
            if not targetPart then continue end
            local targetPos = targetPart.Position
            local distance = (targetPos - hrp.Position).Magnitude
            if wallCheckEnabled then
                local rayParams = RaycastParams.new()
                rayParams.FilterDescendantsInstances = {pl, pl.Character}
                rayParams.FilterType = Enum.RaycastFilterType.Blacklist
                local rayResult = workspace:Raycast(hrp.Position, (targetPos - hrp.Position), rayParams)
                if rayResult and rayResult.Instance and rayResult.Instance.Parent ~= plr.Character then
                    continue
                end
            end
            if distance <= maxDistance and distance < shortestDistance then
                shortestDistance = distance
                closestPlayer = plr
            end
        end
    end
    return closestPlayer
end

-- FOV Circle
local FOVcircle = Drawing.new("Circle")
FOVcircle.Visible = true
FOVcircle.Radius = 100
FOVcircle.Thickness = 2
FOVcircle.NumSides = 100
FOVcircle.Filled = false
local hue = 0

-- Main loop
RS.RenderStepped:Connect(function()
    if h then
        if cs and h.WalkSpeed ~= cs then h.WalkSpeed = cs end
        if cj and h.JumpPower ~= cj then h.UseJumpPower=true; h.JumpPower = cj end
    end
    if ncE and pl.Character then
        for _,p in pairs(pl.Character:GetChildren()) do
            if p:IsA("BasePart") then p.CanCollide=false end
        end
    end
    if wwE and hrp then
        local ray = Ray.new(hrp.Position, hrp.CFrame.LookVector*2)
        local part,pos = workspace:FindPartOnRay(ray,ch)
        if part and part.CanCollide then
            local move=(pos-hrp.Position)
            hrp.CFrame=hrp.CFrame+move.Unit*math.min(move.Magnitude,0.16)
            h.WalkSpeed=16
        else
            h.WalkSpeed=cs or 16
        end
    end

    if aimbotEnabled and hrp then
        local target = getClosestPlayer()
        if target and target.Character then
            local targetPart = target.Character:FindFirstChild(aimTargetPart)
            if targetPart then
                local targetPos = targetPart.Position
                local cameraPos = camera.CFrame.Position
                local direction = (targetPos - cameraPos).Unit
                camera.CFrame = CFrame.new(cameraPos, cameraPos + direction)
            end
        end
        local screenCenter = Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2)
        FOVcircle.Position = screenCenter
        hue = (hue + 1) % 360
        FOVcircle.Color = Color3.fromHSV(hue/360,1,1)
        FOVcircle.Visible = true
    else
        FOVcircle.Visible = false
    end
end)
]])()
