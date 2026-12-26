local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local CoreGui=game:GetService("CoreGui")
local Lighting=game:GetService("Lighting")
local SoundService=game:GetService("SoundService")
local ContentProvider=game:GetService("ContentProvider")
local StarterGui=game:GetService("StarterGui")
local A=StarterGui
local finishStartup,updateStartupProgress

do
    local startupGui,startupProgress,startupFinished,startupBlur
    local function createStartupAnimation()
        pcall(function()
            local TweenService=TweenService
            local old=CoreGui:FindFirstChild("なちょねこ_HUB_StartupAnimation")
            if old then old:Destroy() end
            local oldBlur=Lighting:FindFirstChild("NyaStartupBlur")
            if oldBlur then oldBlur:Destroy() end
            local IMAGE_ID="rbxassetid://94424705173576"
            local DISPLAY_NAME="なちょねこ"
            local vp=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)
            local sc=math.clamp(vp.Y/900,.65,1.15)
            startupBlur=Instance.new("BlurEffect")
            startupBlur.Name="NyaStartupBlur"
            startupBlur.Size=0
            startupBlur.Parent=Lighting
            startupGui=Instance.new("ScreenGui")
            startupGui.Name="なちょねこ_HUB_StartupAnimation"
            startupGui.IgnoreGuiInset=true
            startupGui.ResetOnSpawn=false
            startupGui.DisplayOrder=2147483647
            startupGui.ZIndexBehavior=Enum.ZIndexBehavior.Global
            startupGui.Parent=(gethui and gethui()) or CoreGui
            local function N(c,p,t) local i=Instance.new(c) for k,v in pairs(t or {}) do i[k]=v end i.Parent=p return i end
            local function T(o,d,p,e,dir) local t=TweenService:Create(o,TweenInfo.new(d,e or Enum.EasingStyle.Quad,dir or Enum.EasingDirection.Out),p) t:Play() return t end
            local function S(id,v,p,d) task.delay(d or 0,function() local s=N("Sound",SoundService,{SoundId="rbxassetid://"..id,Volume=v,PlaybackSpeed=p}) pcall(function() s:Play() end) task.delay(4,function() if s then s:Destroy() end end) end) end
            local root=N("CanvasGroup",startupGui,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,GroupTransparency=0})
            local bg=N("Frame",root,{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,246,251),BackgroundTransparency=.52,BorderSizePixel=0})
            N("UIGradient",bg,{Rotation=35,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,220,238)),ColorSequenceKeypoint.new(.5,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,230,244))}),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.55),NumberSequenceKeypoint.new(.5,.35),NumberSequenceKeypoint.new(1,.55)})})
            local function makeCircle(parent,sz,pos,c,tr,z) local f=N("Frame",parent,{Size=UDim2.fromOffset(sz,sz),Position=pos,AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=c,BackgroundTransparency=tr,BorderSizePixel=0,ZIndex=z or 1}) N("UICorner",f,{CornerRadius=UDim.new(1,0)}) return f end
            local b1=makeCircle(root,460*sc,UDim2.fromScale(.34,.42),Color3.fromRGB(255,205,230),1,1)
            local b2=makeCircle(root,400*sc,UDim2.fromScale(.66,.56),Color3.fromRGB(205,235,255),1,1)
            local catGroup=N("Frame",root,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.72),Size=UDim2.fromOffset(440,410),BackgroundTransparency=1,ZIndex=5})
            local catScale=N("UIScale",catGroup,{Scale=sc*.78})
            local catInner=N("Frame",catGroup,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
            local breathScale=N("UIScale",catInner,{Scale=1})
            local img=N("ImageLabel",catInner,{Size=UDim2.fromScale(.95,.95),Position=UDim2.fromScale(.5,.5),AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Image=IMAGE_ID,ScaleType=Enum.ScaleType.Fit,ImageTransparency=1,ZIndex=3})
            N("UICorner",img,{CornerRadius=UDim.new(.14,0)})
            N("UIGradient",img,{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.1,.35),NumberSequenceKeypoint.new(.18,0),NumberSequenceKeypoint.new(.82,0),NumberSequenceKeypoint.new(.9,.35),NumberSequenceKeypoint.new(1,1)})})
            local titleGroup=N("Frame",root,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.86),Size=UDim2.fromOffset(250,54),BackgroundTransparency=1,ZIndex=6})
            N("UIScale",titleGroup,{Scale=sc})
            local titleShadow=N("TextLabel",titleGroup,{Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,3),BackgroundTransparency=1,Text=DISPLAY_NAME,Font=Enum.Font.GothamBold,TextScaled=true,TextColor3=Color3.fromRGB(170,110,145),TextTransparency=1,ZIndex=1})
            local titleText=N("TextLabel",titleGroup,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=DISPLAY_NAME,Font=Enum.Font.GothamBold,TextScaled=true,TextColor3=Color3.new(1,1,1),TextTransparency=1,ZIndex=2})
            N("UIGradient",titleText,{Rotation=15,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,130,185)),ColorSequenceKeypoint.new(.5,Color3.fromRGB(255,175,215)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,235,246))})})
            N("UIStroke",titleText,{Color=Color3.new(1,1,1),Thickness=2.2,Transparency=.1})
            local progGroup=N("Frame",root,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.925),Size=UDim2.fromOffset(190,5),BackgroundTransparency=1,ZIndex=7})
            N("UIScale",progGroup,{Scale=sc})
            local barTrack=N("Frame",progGroup,{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(255,230,242),BackgroundTransparency=.35,BorderSizePixel=0})
            N("UICorner",barTrack,{CornerRadius=UDim.new(1,0)})
            local barFill=N("Frame",barTrack,{Size=UDim2.fromScale(0,1),BackgroundColor3=Color3.fromRGB(255,150,200),BorderSizePixel=0})
            N("UICorner",barFill,{CornerRadius=UDim.new(1,0)})
            N("UIGradient",barFill,{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,130,185)),ColorSequenceKeypoint.new(.55,Color3.fromRGB(255,190,220)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))})})
            local floaters={}
            for i=1,10 do local sz=math.random(5,11) local f=makeCircle(root,sz,UDim2.fromScale(.18+math.random()*.64,.24+math.random()*.45),(i%2==0) and Color3.fromRGB(255,180,215) or Color3.fromRGB(190,230,255),1,8) floaters[i]={f=f,x=f.Position.X.Scale,y=f.Position.Y.Scale,p=math.random()*6.28,sp=.6+math.random()} end
            local skipBtn=N("TextButton",root,{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-20,0,20),Size=UDim2.fromOffset(92,34),BackgroundColor3=Color3.fromRGB(255,225,240),BackgroundTransparency=.2,BorderSizePixel=0,Text="跳过",TextColor3=Color3.fromRGB(130,70,105),TextSize=15,Font=Enum.Font.GothamBold,ZIndex=12})
            N("UICorner",skipBtn,{CornerRadius=UDim.new(0,8)})
            N("UIStroke",skipBtn,{Color=Color3.new(1,1,1),Thickness=1.2,Transparency=.55})
            skipBtn.MouseButton1Click:Connect(function() if finishStartup then pcall(finishStartup) end end)
            task.spawn(function() pcall(function() ContentProvider:PreloadAsync({img}) end) end)
            T(startupBlur,.8,{Size=20})
            T(b1,.9,{BackgroundTransparency=.58})
            T(b2,1,{BackgroundTransparency=.64})
            S(6042053626,.45,1.06,.12)
            S(6895079853,.22,.95,.08)
            task.wait(.12)
            T(img,.4,{ImageTransparency=0},Enum.EasingStyle.Sine)
            T(catGroup,.85,{Position=UDim2.fromScale(.5,.54),Rotation=0},Enum.EasingStyle.Back)
            T(catScale,.85,{Scale=sc},Enum.EasingStyle.Back)
            task.wait(.45)
            S(5237051045,.4,1.05,0)
            T(titleGroup,.55,{Position=UDim2.fromScale(.5,.84)},Enum.EasingStyle.Back)
            T(titleText,.45,{TextTransparency=0})
            T(titleShadow,.45,{TextTransparency=.72})
            for _,v in ipairs(floaters) do task.delay(math.random()*.4,function() T(v.f,.45,{BackgroundTransparency=.28}) end) end
            local conn,t0
            t0=tick()
            conn=RunService.RenderStepped:Connect(function()
                if not startupGui or not startupGui.Parent or startupFinished then if conn then conn:Disconnect() end return end
                local t=tick()-t0
                breathScale.Scale=1+math.sin(t*2.6)*.016
                catInner.Rotation=math.sin(t*1.8)*.5
                catInner.Position=UDim2.fromOffset(0,math.sin(t*2.1)*2.5)
                titleGroup.Rotation=math.sin(t*1.4+.8)*.35
                b1.Position=UDim2.fromScale(.34+math.sin(t*.7)*.015,.42)
                b2.Position=UDim2.fromScale(.66+math.cos(t*.6)*.015,.56)
                for _,v in ipairs(floaters) do v.f.Position=UDim2.fromScale(v.x+math.sin(t*v.sp+v.p)*.012,v.y+math.cos(t*v.sp*.8+v.p)*.015) end
            end)
            updateStartupProgress=function(value)
                if startupFinished or not startupGui or not startupGui.Parent then return end
                startupProgress=math.clamp(tonumber(value) or 0,0,100)
                TweenService:Create(barFill,TweenInfo.new(.35,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.fromScale(startupProgress/100,1)}):Play()
                if startupProgress>=100 then task.delay(.45,function() if finishStartup then pcall(finishStartup) end end) end
            end
            finishStartup=function()
                if startupFinished then return end
                startupFinished=true
                if conn then pcall(function() conn:Disconnect() end) end
                if not startupGui or not startupGui.Parent then if startupBlur then startupBlur:Destroy() end return end
                TweenService:Create(barFill,TweenInfo.new(.3,Enum.EasingStyle.Quint),{Size=UDim2.fromScale(1,1)}):Play()
                S(9114659988,.32,.98,0)
                T(catGroup,.55,{Position=UDim2.fromScale(.5,.58)},Enum.EasingStyle.Quad,Enum.EasingDirection.In)
            T(catScale,.55,{Scale=sc*.92},Enum.EasingStyle.Quad,Enum.EasingDirection.In)
            T(titleText,.4,{TextTransparency=1})
            T(titleShadow,.4,{TextTransparency=1})
            T(barTrack,.35,{BackgroundTransparency=1})
            T(barFill,.35,{BackgroundTransparency=1})
            T(startupBlur,.65,{Size=0})
            T(root,.65,{GroupTransparency=1},Enum.EasingStyle.Quint)
            task.delay(.72,function() if startupBlur then startupBlur:Destroy() end if startupGui then startupGui:Destroy() end end)
        end
        task.delay(8,function() if not startupFinished and finishStartup then pcall(finishStartup) end end)
        updateStartupProgress(15)
    end)
end
createStartupAnimation()
end

local ok,err=xpcall(function()
local function gradient(text,startColor,endColor)
    local result=""
    local chars={}
    for uchar in text:gmatch("[%z\1-\127\194-\244][\128-\191]*") do table.insert(chars,uchar) end
    local length=#chars
    for i=1,length do
        local t=(i-1)/math.max(length-1,1)
        local r=startColor.R+(endColor.R-startColor.R)*t
        local g=startColor.G+(endColor.G-startColor.G)*t
        local b=startColor.B+(endColor.B-startColor.B)*t
        result=result..string.format('<font color="rgb(%d,%d,%d)">%s</font>',math.floor(r*255),math.floor(g*255),math.floor(b*255),chars[i])
    end
    return result
end

local FLOW_SPEED=5.5
local BORDER_THICKNESS=2
local FIXED_FONT=Enum.Font.SourceSansBold
local PinkWhiteFlow=ColorSequence.new({
    ColorSequenceKeypoint.new(0,Color3.fromHex("FFE6F2")),
    ColorSequenceKeypoint.new(.25,Color3.fromHex("FFB8DC")),
    ColorSequenceKeypoint.new(.45,Color3.fromHex("FF85C0")),
    ColorSequenceKeypoint.new(.55,Color3.fromHex("FFFFFF")),
    ColorSequenceKeypoint.new(.75,Color3.fromHex("FFA6D2")),
    ColorSequenceKeypoint.new(1,Color3.fromHex("FFE0F0")),
})
local borderAnimation,borderInitialized

local function StartFontEnforcer()
    if not Window or not Window.UIElements then task.wait(1) if not Window or not Window.UIElements then return end end
    local MainFrame=Window.UIElements.Main
    local function setFont(instance)
        if instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
            pcall(function() instance.Font=FIXED_FONT instance.RichText=true end)
        end
    end
    for _,child in ipairs(MainFrame:GetDescendants()) do setFont(child) end
    MainFrame.DescendantAdded:Connect(setFont)
end

local function createBorder(window)
    if not window or not window.UIElements then task.wait(1) if not window or not window.UIElements then return nil end end
    local mainFrame=window.UIElements.Main
    if not mainFrame then return nil end
    if mainFrame:FindFirstChild("FlowBorder") then return mainFrame.FlowBorder end
    if not mainFrame:FindFirstChildOfClass("UICorner") then local corner=Instance.new("UICorner") corner.CornerRadius=UDim.new(0,16) corner.Parent=mainFrame end
    local stroke=Instance.new("UIStroke")
    stroke.Name="FlowBorder"
    stroke.Thickness=BORDER_THICKNESS
    stroke.Color=Color3.new(1,1,1)
    stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
    stroke.LineJoinMode=Enum.LineJoinMode.Round
    stroke.Enabled=true
    stroke.Parent=mainFrame
    local g=Instance.new("UIGradient")
    g.Name="StreamEffect"
    g.Color=PinkWhiteFlow
    g.Rotation=0
    g.Parent=stroke
    return stroke
end

local function startBorderAnimation(window)
    if not window or not window.UIElements then return nil end
    local mainFrame=window.UIElements.Main
    if not mainFrame then return nil end
    local stroke=mainFrame:FindFirstChild("FlowBorder")
    if not stroke then return nil end
    local g=stroke:FindFirstChild("StreamEffect")
    if not g then return nil end
    if borderAnimation then borderAnimation:Disconnect() borderAnimation=nil end
    borderAnimation=RunService.Heartbeat:Connect(function()
        if not stroke or stroke.Parent==nil then if borderAnimation then borderAnimation:Disconnect() end return end
        g.Rotation=(tick()*FLOW_SPEED*20)%360
    end)
    return borderAnimation
end

pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/lolssqa/obfuscation/refs/heads/main/you%20loadstring"))()
end)
if not Drawing then
    Drawing={new=function()
        return {Remove=function() end,Visible=false,Color=Color3.new(1,1,1),Size=16,Thickness=2,Filled=false,Center=true,Outline=true,Font=2,Position=Vector2.new(0,0),Text="",From=Vector2.new(0,0),To=Vector2.new(0,0),Radius=100}
    end}
end
local WindUI
pcall(function()
    WindUI=loadstring(game:HttpGet("https://github.com/lolssqa/rspy-but-back/releases/download/now/main.lua",true))()
end)
if not WindUI then
    WindUI=loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/1.6.66/main.lua",true))()
end
if updateStartupProgress then updateStartupProgress(65) end

Window=WindUI:CreateWindow({
    Title=gradient("なちょねこ",Color3.fromHex("#FF85C0"),Color3.fromHex("#FFFFFF")),
    Author=gradient("なちょねこ",Color3.fromHex("#FFB8DC"),Color3.fromHex("#FFE6F2")),
    IconThemed=true,
    Folder="Nachoneko",
    Transparent=true,
    Theme="Dark",
    SideBarWidth=130,
    HideSearchBar=false,
    ScrollBarEnabled=true,
    Background="rbxassetid://86663541974923",
    BackgroundImageTransparency=.2,
    User={Enabled=true,Anonymous=false,Callback=function() end},
})

task.spawn(function()
    local offset=0
    while task.wait(.05) do
        offset=(offset+.04)%1
        local c1=Color3.fromRGB(255,130,195)
        local c2=Color3.new(1,1,1)
        local c3=Color3.fromRGB(255,200,228)
        local seq=ColorSequence.new({
            ColorSequenceKeypoint.new(0,c1:Lerp(c2,(math.sin(offset*math.pi*2)+1)/2)),
            ColorSequenceKeypoint.new(.5,c2),
            ColorSequenceKeypoint.new(1,c1:Lerp(c3,(math.sin(offset*math.pi*2+math.pi)+1)/2)),
        })
        pcall(function()
            Window:EditOpenButton({Title="なちょねこ",Icon="cat",CornerRadius=UDim.new(1,0),StrokeThickness=3,Enabled=true,Draggable=true,OnlyMobile=false,Scale=1,Color=seq})
        end)
    end
end)

local timeTag=Window:Tag({Title="なちょねこ",Icon="heart",Radius=20,Color=Color3.fromRGB(255,150,200),TextColor=Color3.new(1,1,1)})
local FPSTag=Window:Tag({Title="FPS: 0",Color=Color3.fromRGB(255,170,210)})
local lastUpdate,frameCount=tick(),0
RunService.RenderStepped:Connect(function()
    frameCount+=1
    local now=tick()
    if now-lastUpdate>=1 then
        local fps=math.floor(frameCount/(now-lastUpdate))
        FPSTag:SetTitle("FPS: "..fps)
        FPSTag:SetColor(fps>=50 and Color3.fromRGB(0,255,0) or fps>=30 and Color3.fromRGB(255,200,0) or Color3.fromRGB(255,0,0))
        frameCount,lastUpdate=0,now
    end
end)
local PingTag=Window:Tag({Title="Ping: 0ms",Color=Color3.fromRGB(255,190,225)})
task.spawn(function()
    while true do
        local s,ping=pcall(function() return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()) end)
        if s and ping then
            PingTag:SetTitle("Ping: "..ping.."ms")
            PingTag:SetColor(ping<=50 and Color3.fromRGB(0,255,0) or ping<=100 and Color3.fromRGB(255,200,0) or ping<=200 and Color3.fromRGB(255,150,0) or Color3.fromRGB(255,0,0))
        end
        task.wait(2)
    end
end)
Window:SetToggleKey(Enum.KeyCode.F,true)
task.spawn(function()
    task.wait(.5)
    if createBorder(Window) then startBorderAnimation(Window) borderInitialized=true end
    StartFontEnforcer()
end)
local origOpen=Window.Open
Window.Open=function(...)
    local r=origOpen(...)
    if borderInitialized and not borderAnimation then task.wait(.1) startBorderAnimation(Window) end
    return r
end
Window:OnClose(function() if borderAnimation then borderAnimation:Disconnect() borderAnimation=nil end end)

if updateStartupProgress then updateStartupProgress(82) end
local C=Window
local D=C

local Z=D:Tab({Title="公告",Icon="bell"})
Z:Paragraph({
    Title="欢迎使用 なちょねこ",
    Desc="作者：Rebzyyx和司空\nRebzyyx快手号:zczczczc766\n司空快手号:smalldesikon111和smalldesikon\n开源并公开的4000+\n公益脚本禁止倒卖\n认准 なちょねこ",
    Image="rbxassetid://94424705173576",
    ImageSize=100,
})
local player=Players.LocalPlayer
Z:Paragraph({
    Title="系统信息",
    Desc=string.format("用户名: %s\n显示名: %s\n用户ID: %d\n账号年龄: %d天",player.Name,player.DisplayName,player.UserId,player.AccountAge),
    Image="rbxassetid://94424705173576",
    ImageSize=100,
})
Z:Button({Title="复制作者QQ",Callback=function() setclipboard("2047955671") A:SetCore("SendNotification",{Title="已复制",Text="作者QQ：2047955671",Duration=2}) end})
Z:Button({Title="复制作者QQ群",Callback=function() setclipboard("1101093219") A:SetCore("SendNotification",{Title="已复制",Text="作者QQ群：1101093219",Duration=2}) end})
Z:Button({Title="复制作者副群",Callback=function() setclipboard("1063828524") A:SetCore("SendNotification",{Title="已复制",Text="作者副群：1063828524",Duration=2}) end})

local E=D:Tab({Title="通用",Icon="settings"})
local LocalPlayer=Players.LocalPlayer
local speedEnabled,jumpEnabled,gravityEnabled=false,false,false
local speedValue,jumpValue,gravityValue=16,50,196.2

E:Toggle({Title="启用修改速度",Value=false,Callback=function(s)
    speedEnabled=s
    local char=LocalPlayer.Character
    if char then local hum=char:FindFirstChildOfClass("Humanoid") if hum then hum.WalkSpeed=s and speedValue or 16 end end
end})
E:Slider({Title="修改速度",Value={Min=16,Max=100,Default=16},Callback=function(v)
    speedValue=v
    if speedEnabled then local char=LocalPlayer.Character if char then local hum=char:FindFirstChildOfClass("Humanoid") if hum then hum.WalkSpeed=v end end end
end})
E:Toggle({Title="启用修改跳跃高度",Value=false,Callback=function(s)
    jumpEnabled=s
    local char=LocalPlayer.Character
    if char then local hum=char:FindFirstChildOfClass("Humanoid") if hum then hum.JumpPower=s and jumpValue or 50 end end
end})
E:Slider({Title="修改跳跃高度",Value={Min=20,Max=200,Default=50},Callback=function(v)
    jumpValue=v
    if jumpEnabled then local char=LocalPlayer.Character if char then local hum=char:FindFirstChildOfClass("Humanoid") if hum then hum.JumpPower=v end end end
end})
E:Toggle({Title="启用设置重力",Value=false,Callback=function(s)
    gravityEnabled=s
    workspace.Gravity=s and gravityValue or 196.2
end})
E:Slider({Title="设置重力",Value={Min=0,Max=500,Default=196.2},Step=1,Callback=function(v)
    gravityValue=v
    if gravityEnabled then workspace.Gravity=v end
end})
E:Slider({Title="视野",Value={Min=60,Max=120,Default=70},Step=1,Callback=function(v) workspace.CurrentCamera.FieldOfView=v end})

local xrayenabled=false
local xraytransparency=.6
local originaltransparencies={}
E:Toggle({Title="X光",Value=false,Callback=function(v)
    xrayenabled=v
    if v then
        for _,obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character or workspace) then
                originaltransparencies[obj]=obj.Transparency
                obj.Transparency=xraytransparency
            end
        end
    else
        for obj,t in pairs(originaltransparencies) do if obj and obj.Parent then obj.Transparency=t end end
        originaltransparencies={}
    end
end})
E:Slider({Title="X光透明度",Value={Min=0,Max=100,Default=60},Step=1,Callback=function(v)
    xraytransparency=v/100
    if xrayenabled then
        for obj,_ in pairs(originaltransparencies) do if obj and obj.Parent then obj.Transparency=v/100 end end
    end
end})

E:Button({Title="飞行",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/inkkkkkkkk/Theinkremains/refs/heads/main/%E9%A3%9E%E8%A1%8C%E8%84%9A%E6%9C%AC.lua"))() end})
E:Button({Title="飞车",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/inkkkkkkkk/Theinkremains/refs/heads/main/%E9%A3%9E%E8%BD%A6.lua"))() end})

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(.1)
    local hum=char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed=speedEnabled and speedValue or 16 hum.JumpPower=jumpEnabled and jumpValue or 50 end
end)

local noclipEnabled=false
local function applyNoClip(s)
    local char=LocalPlayer.Character
    if not char then return end
    for _,part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide=not s end end
end
LocalPlayer.CharacterAdded:Connect(function() if noclipEnabled then task.wait(.1) applyNoClip(true) end end)
E:Toggle({Title="穿墙",Value=false,Callback=function(s) noclipEnabled=s applyNoClip(s) end})

local infJumpEnabled,infJumpConnection=false,nil
E:Toggle({Title="无限跳",Value=false,Callback=function(v)
    infJumpEnabled=v
    if v then
        infJumpConnection=game:GetService("UserInputService").JumpRequest:Connect(function()
            local char=LocalPlayer.Character
            if char then local hum=char:FindFirstChildOfClass("Humanoid") if hum then hum:ChangeState("Jumping") end end
        end)
    elseif infJumpConnection then infJumpConnection:Disconnect() infJumpConnection=nil end
end})

local origBright=Lighting.Brightness
E:Toggle({Title="高亮",Value=false,Callback=function(s)
    if s then Lighting.Brightness=5 Lighting.Ambient=Color3.new(1,1,1) Lighting.OutdoorAmbient=Color3.new(1,1,1)
    else Lighting.Brightness=origBright Lighting.Ambient=Color3.new(.5,.5,.5) Lighting.OutdoorAmbient=Color3.new(.5,.5,.5) end
end})
local originallighting={FogEnd=Lighting.FogEnd,FogStart=Lighting.FogStart}
E:Toggle({Title="无雾",Value=false,Callback=function(v)
    if v then Lighting.FogEnd=100000 Lighting.FogStart=0
    else Lighting.FogEnd=originallighting.FogEnd Lighting.FogStart=originallighting.FogStart end
end})
E:Button({Title="防甩飞",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Linux6699/DaHubRevival/main/AntiFling.lua"))() end})
E:Button({Title="防止摔落伤害",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/zczczczc766/ink/refs/heads/main/%E9%98%B2%E6%AD%A2%E6%91%94%E8%90%BD%E4%BC%A4%E5%AE%B3.lua"))() end})

local function forceChatVisible()
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat,true)
    local chatFrame=LocalPlayer.PlayerGui:FindFirstChild("Chat") or CoreGui:FindFirstChild("Chat")
    if chatFrame and chatFrame:IsA("Frame") then chatFrame.Visible=true end
    local textChat=game:GetService("TextChatService")
    if textChat then pcall(function() textChat.ChatWindowConfiguration.Enabled=true textChat.ChatInputBarConfiguration.Enabled=true end) end
end
E:Button({Title="强制显示聊天框",Callback=forceChatVisible})
E:Button({Title="电脑端物品栏",Callback=function()
    local src=game:HttpGet("http://raw.githubusercontent.com/ltseverydayyou/uuuuuuu/refs/heads/main/mobileBACKPACK.lua")
    src=src:gsub("HOTBAR_SLOTS_MINI: number = 6","HOTBAR_SLOTS_MINI: number = 10")
    loadstring(src)()
end})
E:Button({Title="祖国人",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/giobolqv1/homelander-by-GioBolqv1-/main/homelander.lua"))() end})
E:Button({Title="无敌少侠飞行",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/396abc/Script/refs/heads/main/MobileFly.lua"))() end})
E:Button({Title="无敌少侠大全",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/giobolqv1/invincible-characters-animations-by-GioBolqv1-/refs/heads/main/universal.lua"))() end})
E:Button({Title="走路撞人",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/0Ben1/fe/main/obf_5wpM7bBcOPspmX7lQ3m75SrYNWqxZ858ai3tJdEAId6jSI05IOUB224FQ0VSAswH.lua.txt",true))() end})
E:Button({Title="铁拳打人",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt",true))() end})
E:Button({Title="甩飞攻击",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-THE-REAL-dropkick-177199"))() end})

local P=D:Tab({Title="透视",Icon="eye"})
local espEnabled,outlineEnabled,tracersEnabled=false,false,false
local espconfig={espcolor=Color3.fromRGB(255,255,255),outlinecolor=Color3.fromRGB(255,255,255),outlinefillcolor=Color3.fromRGB(255,255,255),tracercolor=Color3.fromRGB(255,255,255),espsize=16,tracersize=2,outlinetransparency=0,outlinefilltransparency=1,rainbowesp=false,rainbowoutline=false,rainbowtracers=false,rainbowspeed=5,tracerposition="Bottom",teamcheck=false,teamcolor=Color3.fromRGB(255,0,0)}
local rainbowhue,lastupdate=0,0
local espobjects,playerconnections,tracerlines,activehighlights={},{},{},{}
local Camera=workspace.CurrentCamera

local function getrainbowcolor()
    local ct=tick()
    if ct-lastupdate>=.1 then rainbowhue=(rainbowhue+.001*(11-espconfig.rainbowspeed))%1 lastupdate=ct end
    return Color3.fromHSV(rainbowhue,1,1)
end
local function getESPColor(p,normalColor,rainbowEnabled)
    if espconfig.teamcheck and p and p:IsA("Player") and p~=LocalPlayer and p.Team~=LocalPlayer.Team then return espconfig.teamcolor end
    return rainbowEnabled and getrainbowcolor() or normalColor
end
local function getPlayerWeapon(p)
    local tool=p.Character and p.Character:FindFirstChildWhichIsA("Tool")
    return tool and tool.Name or "无"
end
local function createesp(p)
    if p==LocalPlayer or espobjects[p] then return end
    local t=Drawing.new("Text")
    t.Size=espconfig.espsize t.Center=true t.Outline=true t.Color=espconfig.espcolor t.Font=2 t.Visible=false
    espobjects[p]={Name=t}
end
local function removeesp(p) if espobjects[p] then espobjects[p].Name:Remove() espobjects[p]=nil end end
local function applyhighlighttocharacter(p,char)
    if not char then return end
    local uid=p.UserId
    if activehighlights[uid] then activehighlights[uid]:Destroy() activehighlights[uid]=nil end
    local h=Instance.new("Highlight")
    h.FillTransparency=espconfig.outlinefilltransparency
    h.OutlineTransparency=espconfig.outlinetransparency
    h.OutlineColor=getESPColor(p,espconfig.outlinecolor,espconfig.rainbowoutline)
    h.FillColor=getESPColor(p,espconfig.outlinefillcolor,espconfig.rainbowoutline)
    h.Adornee=char h.Parent=char
    activehighlights[uid]=h
end
local function removehighlight(p)
    local uid=p.UserId
    if activehighlights[uid] then activehighlights[uid]:Destroy() activehighlights[uid]=nil end
    if playerconnections[uid] then for _,c in pairs(playerconnections[uid]) do if c then c:Disconnect() end end playerconnections[uid]=nil end
end
local function setupplayerhighlight(p)
    local uid=p.UserId
    playerconnections[uid]=playerconnections[uid] or {}
    local function onchar(char)
        if not char then return end
        task.spawn(function()
            local hum=char:WaitForChild("Humanoid",5)
            if not hum then return end
            if outlineEnabled then applyhighlighttocharacter(p,char) end
            table.insert(playerconnections[uid],p:GetPropertyChangedSignal("TeamColor"):Connect(function()
                local h=activehighlights[uid]
                if h then h.OutlineColor=getESPColor(p,espconfig.outlinecolor,espconfig.rainbowoutline) h.FillColor=getESPColor(p,espconfig.outlinefillcolor,espconfig.rainbowoutline) end
            end))
            table.insert(playerconnections[uid],hum.Died:Connect(function() removehighlight(p) end))
        end)
    end
    table.insert(playerconnections[uid],p.CharacterAdded:Connect(onchar))
    if p.Character then onchar(p.Character) end
end
local function updateesp()
    for p,esp in pairs(espobjects) do
        if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hrp=p.Character.HumanoidRootPart
            local pos,onscreen=Camera:WorldToViewportPoint(hrp.Position)
            esp.Name.Color=getESPColor(p,espconfig.espcolor,espconfig.rainbowesp)
            esp.Name.Size=espconfig.espsize
            if onscreen then
                local dist=(Camera.CFrame.Position-hrp.Position).Magnitude
                esp.Name.Position=Vector2.new(pos.X,pos.Y-20)
                esp.Name.Text=p.Name.." | "..math.floor(dist).." 米 | "..getPlayerWeapon(p)
                esp.Name.Visible=true
            else esp.Name.Visible=false end
        else esp.Name.Visible=false end
    end
    if outlineEnabled then
        for uid,h in pairs(activehighlights) do
            if h then
                local tp=Players:GetPlayerByUserId(uid)
                if tp then
                    h.OutlineColor=getESPColor(tp,espconfig.outlinecolor,espconfig.rainbowoutline)
                    h.FillColor=getESPColor(tp,espconfig.outlinefillcolor,espconfig.rainbowoutline)
                end
            end
        end
    end
end
local function createtracers()
    tracerlines={}
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LocalPlayer then
            local line=Drawing.new("Line")
            line.Thickness=espconfig.tracersize line.Transparency=1 line.Visible=false
            tracerlines[p]=line
        end
    end
end
local function updatetracers()
    local sh=Camera.ViewportSize.Y
    local fromY=espconfig.tracerposition=="Bottom" and sh or espconfig.tracerposition=="Middle" and sh/2 or 0
    for p,line in pairs(tracerlines) do
        if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local root=p.Character.HumanoidRootPart
            local sp,onscreen=Camera:WorldToViewportPoint(root.Position)
            if onscreen then
                line.From=Vector2.new(Camera.ViewportSize.X/2,fromY)
                line.To=Vector2.new(sp.X,sp.Y)
                line.Color=getESPColor(p,espconfig.tracercolor,espconfig.rainbowtracers)
                line.Visible=true
            else line.Visible=false end
        else line.Visible=false end
    end
end

Players.PlayerAdded:Connect(function(p)
    if p~=LocalPlayer then
        if espEnabled then createesp(p) end
        if outlineEnabled then playerconnections[p.UserId]={} setupplayerhighlight(p) end
        if tracersEnabled then local line=Drawing.new("Line") line.Thickness=espconfig.tracersize line.Transparency=1 line.Visible=false tracerlines[p]=line end
        p.CharacterAdded:Connect(function(c)
            if espEnabled then task.wait(.1) if not espobjects[p] then createesp(p) end end
            if outlineEnabled then task.wait(.1) applyhighlighttocharacter(p,c) end
        end)
    end
end)
Players.PlayerRemoving:Connect(function(p)
    removeesp(p)
    removehighlight(p)
    if tracerlines[p] then tracerlines[p]:Remove() tracerlines[p]=nil end
end)
for _,p in pairs(Players:GetPlayers()) do
    if p~=LocalPlayer then
        p.CharacterAdded:Connect(function(c)
            if espEnabled then task.wait(.1) if not espobjects[p] then createesp(p) end end
            if outlineEnabled then task.wait(.1) applyhighlighttocharacter(p,c) end
        end)
    end
end

local espGroup=P:Section({Title="基础透视",Opened=true})
espGroup:Toggle({Title="透视",Value=false,Callback=function(v)
    espEnabled=v
    if v then
        for _,p in pairs(Players:GetPlayers()) do if p~=LocalPlayer then createesp(p) end end
        RunService:BindToRenderStep("ESPUpdate",Enum.RenderPriority.Camera.Value+1,updateesp)
    else
        for p in pairs(espobjects) do removeesp(p) end
        RunService:UnbindFromRenderStep("ESPUpdate")
    end
end})

local npcEspEnabled=false
local npcHighlights={}
local npcAddedConn,npcRemovingConn=nil,nil
local function isNPCModel(obj)
    if not obj or not obj:IsA("Model") then return false end
    if Players:GetPlayerFromCharacter(obj) then return false end
    return obj:FindFirstChildOfClass("Humanoid")~=nil and (obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Head"))~=nil
end
local function addNPCESP(obj)
    if not npcEspEnabled or not isNPCModel(obj) or npcHighlights[obj] then return end
    local h=Instance.new("Highlight")
    h.Name="ink_HUB_NPC_ESP" h.Adornee=obj h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop h.FillTransparency=.75 h.OutlineTransparency=0 h.FillColor=Color3.fromRGB(255,170,0) h.OutlineColor=Color3.fromRGB(255,255,255) h.Parent=obj
    npcHighlights[obj]=h
end
local function clearNPCESP() for obj,h in pairs(npcHighlights) do if h then pcall(function() h:Destroy() end) end npcHighlights[obj]=nil end end
local function setNPCESP(state)
    npcEspEnabled=state
    if npcAddedConn then npcAddedConn:Disconnect() npcAddedConn=nil end
    if npcRemovingConn then npcRemovingConn:Disconnect() npcRemovingConn=nil end
    clearNPCESP()
    if not state then return end
    for _,obj in ipairs(workspace:GetDescendants()) do if isNPCModel(obj) then addNPCESP(obj) end end
    npcAddedConn=workspace.DescendantAdded:Connect(function(obj)
        if not npcEspEnabled then return end
        task.defer(function()
            if obj and obj.Parent then
                if isNPCModel(obj) then addNPCESP(obj)
                elseif obj:IsA("Humanoid") and obj.Parent and obj.Parent:IsA("Model") then addNPCESP(obj.Parent) end
            end
        end)
    end)
    npcRemovingConn=workspace.DescendantRemoving:Connect(function(obj) if npcHighlights[obj] then npcHighlights[obj]=nil end end)
end

espGroup:Toggle({Title="透视NPC",Value=false,Callback=function(v) setNPCESP(v) end})
espGroup:Toggle({Title="队伍检测",Value=false,Callback=function(v) espconfig.teamcheck=v end})
espGroup:Colorpicker({Title="敌对队伍颜色",Default=Color3.fromRGB(255,0,0),Callback=function(v) espconfig.teamcolor=v end})
espGroup:Colorpicker({Title="透视颜色",Default=Color3.fromRGB(255,255,255),Callback=function(v) espconfig.espcolor=v end})
espGroup:Toggle({Title="轮廓",Value=false,Callback=function(v)
    outlineEnabled=v
    if v then
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer then
                playerconnections[p.UserId]=playerconnections[p.UserId] or {}
                if p.Character then applyhighlighttocharacter(p,p.Character) end
                setupplayerhighlight(p)
            end
        end
    else
        for _,p in pairs(Players:GetPlayers()) do removehighlight(p) end
    end
end})
espGroup:Colorpicker({Title="轮廓颜色",Default=Color3.fromRGB(255,255,255),Callback=function(v)
    espconfig.outlinecolor=v
    if outlineEnabled and not espconfig.rainbowoutline then
        for _,h in pairs(activehighlights) do if h then h.OutlineColor=v end end
    end
end})
espGroup:Colorpicker({Title="填充颜色",Default=Color3.fromRGB(255,255,255),Callback=function(v) espconfig.outlinefillcolor=v end})
espGroup:Toggle({Title="追踪线",Value=false,Callback=function(v)
    tracersEnabled=v
    if v then
        createtracers()
        RunService:BindToRenderStep("Tracers",Enum.RenderPriority.Camera.Value+1,updatetracers)
    else
        RunService:UnbindFromRenderStep("Tracers")
        for _,line in pairs(tracerlines) do line:Remove() end
        tracerlines={}
    end
end})
espGroup:Colorpicker({Title="追踪线颜色",Default=Color3.fromRGB(255,255,255),Callback=function(v) espconfig.tracercolor=v end})

local configGroup=P:Section({Title="高级配置",Opened=false})
configGroup:Toggle({Title="彩虹透视",Value=false,Callback=function(v) espconfig.rainbowesp=v end})
configGroup:Toggle({Title="彩虹轮廓",Value=false,Callback=function(v) espconfig.rainbowoutline=v end})
configGroup:Toggle({Title="彩虹追踪线",Value=false,Callback=function(v) espconfig.rainbowtracers=v end})
configGroup:Slider({Title="透视大小",Value={Min=16,Max=48,Default=16},Step=1,Callback=function(v) espconfig.espsize=v end})
configGroup:Dropdown({Title="追踪线位置",Values={"底部","中间","顶部"},Value="底部",Callback=function(v) espconfig.tracerposition=v=="底部" and "Bottom" or v=="中间" and "Middle" or "Up" end})
configGroup:Slider({Title="轮廓透明度",Value={Min=0,Max=100,Default=0},Step=1,Callback=function(v) espconfig.outlinetransparency=v/100 end})
configGroup:Slider({Title="轮廓填充透明度",Value={Min=0,Max=100,Default=50},Step=1,Callback=function(v) espconfig.outlinefilltransparency=v/100 end})
configGroup:Slider({Title="彩虹速度",Value={Min=1,Max=10,Default=5},Step=1,Callback=function(v) espconfig.rainbowspeed=v end})

local AimTab=D:Tab({Title="自瞄",Icon="crosshair"})
local AimbotSettings={Enabled=false,TargetPart="Head",TeamCheck=false,WallCheck=false,CircleEnabled=false,CircleRadius=100,CircleThickness=2,CircleColor="彩色"}
local Colors={["红"]=Color3.fromRGB(255,0,0),["橙"]=Color3.fromRGB(255,150,0),["黄"]=Color3.fromRGB(255,255,15),["绿"]=Color3.fromRGB(0,255,0),["青"]=Color3.fromRGB(0,255,219),["蓝"]=Color3.fromRGB(0,0,255),["紫"]=Color3.fromRGB(183,0,255),["彩色"]=nil}
local Circle=Drawing.new("Circle")
Circle.Filled=false Circle.Visible=false
local function getCircleColor()
    if AimbotSettings.CircleColor~="彩色" and Colors[AimbotSettings.CircleColor] then return Colors[AimbotSettings.CircleColor] end
    return Color3.fromHSV((tick()%5)/5,1,1)
end
RunService.RenderStepped:Connect(function()
    if AimbotSettings.CircleEnabled then
        Circle.Visible=true
        Circle.Position=workspace.CurrentCamera.ViewportSize/2
        Circle.Radius=AimbotSettings.CircleRadius
        Circle.Thickness=AimbotSettings.CircleThickness
        Circle.Color=getCircleColor()
    else Circle.Visible=false end
end)
local function isValidTarget(p)
    if not p or p==LocalPlayer or not p.Character then return false end
    local hum=p.Character:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health<=0 then return false end
    if AimbotSettings.TeamCheck and p.Team==LocalPlayer.Team then return false end
    local part=p.Character:FindFirstChild(AimbotSettings.TargetPart)
    if not part then return false end
    if AimbotSettings.WallCheck then
        local origin=Camera.CFrame.Position
        local dir=part.Position-origin
        local dist=dir.Magnitude
        if dist<.001 then return true end
        dir=dir.Unit*dist
        local params=RaycastParams.new()
        local ignore={LocalPlayer.Character,p.Character}
        for _,plr in pairs(Players:GetPlayers()) do if plr~=LocalPlayer and plr.Character then ignore[#ignore+1]=plr.Character end end
        params.FilterDescendantsInstances=ignore params.FilterType=Enum.RaycastFilterType.Blacklist params.IgnoreWater=true
        local res=workspace:Raycast(origin,dir,params)
        if res then local hit=res.Instance if hit and hit~=part and not hit:IsDescendantOf(p.Character) then return false end end
    end
    return true
end
local function getClosestInCircle()
    local closest=nil local minDist=math.huge local center=Camera.ViewportSize/2
    for _,p in pairs(Players:GetPlayers()) do
        if isValidTarget(p) then
            local head=p.Character:FindFirstChild(AimbotSettings.TargetPart)
            if head then
                local pos,onScreen=Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local sd=(Vector2.new(pos.X,pos.Y)-center).Magnitude
                    if sd<=AimbotSettings.CircleRadius and sd<minDist then minDist=sd closest=p end
                end
            end
        end
    end
    return closest
end
RunService.Heartbeat:Connect(function()
    if AimbotSettings.Enabled then
        local target=getClosestInCircle()
        if target then
            local part=target.Character:FindFirstChild(AimbotSettings.TargetPart)
            if part then Camera.CFrame=CFrame.new(Camera.CFrame.Position,part.Position) end
        end
    end
end)
AimTab:Toggle({Title="开启自瞄",Value=false,Callback=function(s) AimbotSettings.Enabled=s end})
AimTab:Toggle({Title="自瞄圆圈",Value=false,Callback=function(s) AimbotSettings.CircleEnabled=s end})
AimTab:Dropdown({Title="瞄准部位",Values={"Head","HumanoidRootPart"},Value="Head",Callback=function(v) AimbotSettings.TargetPart=v end})
AimTab:Toggle({Title="队伍验证",Value=false,Callback=function(s) AimbotSettings.TeamCheck=s end})
AimTab:Toggle({Title="墙体检测",Value=false,Callback=function(s) AimbotSettings.WallCheck=s end})
AimTab:Slider({Title="圆圈大小",Value={Min=30,Max=500,Default=100},Callback=function(v) AimbotSettings.CircleRadius=v end})
AimTab:Slider({Title="圆圈厚度",Value={Min=1,Max=10,Default=2},Callback=function(v) AimbotSettings.CircleThickness=v end})
AimTab:Dropdown({Title="圆圈颜色",Values={"红","橙","黄","绿","青","蓝","紫","彩色"},Value="彩色",Callback=function(v) AimbotSettings.CircleColor=v end})

local bulletTrackEnabled=false
local bulletTrackConnection=nil
local originalProps={}
local bulletTrackSize=13
local function applyBulletTrack(state)
    if state then
        if bulletTrackConnection then bulletTrackConnection:Disconnect() end
        bulletTrackConnection=RunService.Heartbeat:Connect(function()
            if not bulletTrackEnabled then return end
            for _,plr in pairs(Players:GetPlayers()) do
                if plr~=LocalPlayer and plr.Character then
                    local char=plr.Character
                    if not originalProps[plr] then
                        originalProps[plr]={}
                        for _,name in pairs({"RightUpperLeg","LeftUpperLeg","HeadHB","HumanoidRootPart"}) do
                            local part=char:FindFirstChild(name)
                            if part then originalProps[plr][name]={CanCollide=part.CanCollide,Transparency=part.Transparency,Size=part.Size,ShowCollision=part.ShowCollision} end
                        end
                    end
                    for _,name in pairs({"RightUpperLeg","LeftUpperLeg","HeadHB","HumanoidRootPart"}) do
                        local part=char:FindFirstChild(name)
                        if part then part.CanCollide=false part.Transparency=.9 part.Size=Vector3.new(bulletTrackSize,bulletTrackSize,bulletTrackSize) part.ShowCollision=false end
                    end
                end
            end
        end)
    else
        if bulletTrackConnection then bulletTrackConnection:Disconnect() bulletTrackConnection=nil end
        for plr,props in pairs(originalProps) do
            if plr.Character then
                for name,prop in pairs(props) do
                    local part=plr.Character:FindFirstChild(name)
                    if part then part.CanCollide=prop.CanCollide part.Transparency=prop.Transparency part.Size=prop.Size part.ShowCollision=prop.ShowCollision end
                end
            end
            originalProps[plr]=nil
        end
    end
end
AimTab:Toggle({Title="碰撞箱扩展",Value=false,Callback=function(s) bulletTrackEnabled=s applyBulletTrack(s) end})
AimTab:Slider({Title="碰撞箱大小",Value={Min=5,Max=100,Default=13},Step=1,Callback=function(v) bulletTrackSize=v if bulletTrackEnabled then applyBulletTrack(false) task.wait(.05) applyBulletTrack(true) end end})

local TransTab=D:Tab({Title="传送",Icon="send"})
local selectedPlayer=nil
local function getPlayerNames()
    local names={}
    for _,p in ipairs(Players:GetPlayers()) do if p~=LocalPlayer then table.insert(names,p.Name) end end
    if #names==0 then table.insert(names,"无其他玩家") end
    return names
end
local playerDropdown=TransTab:Dropdown({Title="选择玩家",Values=getPlayerNames(),Value="无其他玩家",Callback=function(v) selectedPlayer=v end})
TransTab:Button({Title="刷新列表",Callback=function()
    playerDropdown:Refresh(getPlayerNames())
    selectedPlayer=nil
    A:SetCore("SendNotification",{Title="已刷新",Text="玩家列表已更新，请重新选择玩家",Duration=2})
end})
TransTab:Button({Title="传送",Callback=function()
    if not selectedPlayer or selectedPlayer=="无其他玩家" then A:SetCore("SendNotification",{Title="错误",Text="请先选择一名玩家",Duration=2}) return end
    local target=Players:FindFirstChild(selectedPlayer)
    if not target or not target.Character then A:SetCore("SendNotification",{Title="错误",Text="目标玩家不存在或没有角色",Duration=2}) return end
    local targetRoot=target.Character:FindFirstChild("HumanoidRootPart")
    if not targetRoot then A:SetCore("SendNotification",{Title="错误",Text="目标玩家没有HumanoidRootPart",Duration=2}) return end
    local localChar=LocalPlayer.Character
    if not localChar then A:SetCore("SendNotification",{Title="错误",Text="你没有角色",Duration=2}) return end
    local localRoot=localChar:FindFirstChild("HumanoidRootPart")
    if not localRoot then A:SetCore("SendNotification",{Title="错误",Text="你没有HumanoidRootPart",Duration=2}) return end
    localRoot.CFrame=targetRoot.CFrame*CFrame.new(0,0,3)
    A:SetCore("SendNotification",{Title="传送成功",Text="已传送到 "..selectedPlayer.." 旁边",Duration=2})
end})

local MusicTab=D:Tab({Title="音乐播放器",Icon="music"})
local currentSound=nil
local currentVolume=.5
local currentSpeed=1
local musicId=""
MusicTab:Input({Title="音乐ID",Placeholder="请输入音乐ID",Callback=function(text) musicId=text end})
MusicTab:Input({Title="音量",Placeholder="请输入数字",Callback=function(text)
    local val=tonumber(text)
    if val then val=math.clamp(val,0,10000000000) currentVolume=val if currentSound then currentSound.Volume=currentVolume end end
end})
MusicTab:Input({Title="速度",Placeholder="请输入数字",Callback=function(text)
    local val=tonumber(text)
    if val then val=math.clamp(val,.01,2) currentSpeed=val if currentSound then currentSound.PlaybackSpeed=currentSpeed end end
end})
MusicTab:Button({Title="播放音乐",Callback=function()
    if musicId=="" then A:SetCore("SendNotification",{Title="提示",Text="请先输入音乐ID",Duration=2}) return end
    if currentSound then currentSound:Destroy() currentSound=nil end
    local sound=Instance.new("Sound")
    sound.SoundId="rbxassetid://"..musicId
    sound.Volume=currentVolume
    sound.PlaybackSpeed=currentSpeed
    sound.Looped=true
    sound.Parent=LocalPlayer.Character or workspace
    sound:Play()
    currentSound=sound
    A:SetCore("SendNotification",{Title="播放中",Text="音乐ID: "..musicId.."（循环播放）",Duration=2})
end})
MusicTab:Button({Title="停止音乐",Callback=function()
    if currentSound then currentSound:Stop() currentSound:Destroy() currentSound=nil A:SetCore("SendNotification",{Title="已停止",Text="音乐已停止",Duration=2})
    else A:SetCore("SendNotification",{Title="提示",Text="当前没有正在播放的音乐",Duration=2}) end
end})

local BeautifyTab=D:Tab({Title="美化",Icon="sparkles"})
BeautifyTab:Button({Title="加载美化菜单",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/inkkkkkkkk/Theinkremains/refs/heads/main/%E7%BE%8E%E5%8C%96.lua"))() end})

local IYTab=D:Tab({Title="IY指令",Icon="terminal"})
IYTab:Button({Title="执行Dex",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/inkkkkkkkk/Theinkremains/refs/heads/main/Dex%2B%2B%E4%BF%AE%E5%A4%8D%E5%8F%8D%E7%BC%96%E8%AF%91(1)%20(1).lua"))() end})
IYTab:Button({Title="执行rspy",Callback=function() loadstring(game:HttpGet("https://pastefy.app/EVVdCgPf/raw"))() end})
IYTab:Button({Title="执行mdex",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))() end})
IYTab:Button({Title="执行Cspy",Callback=function() loadstring(game:HttpGet("https://gitlab.com/upio/cobalt/-/releases/permalink/latest/downloads/Cobalt.luau"))() end})

local L=D:Tab({Title="FE",Icon="zap"})
L:Button({Title="coolgui",Callback=function() loadstring(game:GetObjects("rbxassetid://8127297852")[1].Source)() end})
L:Button({Title="被遗弃人物",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/CyberNinja103/brodwa/refs/heads/main/ForsakationHub"))() end})
L:Button({Title="R15下蹲",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Azizanzz0/Scripts/refs/heads/main/Crouching.txt"))() end})
L:Button({Title="爬行",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/0Ben1/fe/main/obf_vZDX8j5ggfAf58QhdJ59BVEmF6nmZgq4Mcjt2l8wn16CiStIW2P6EkNc605qv9K4.lua.txt"))() end})
L:Button({Title="免费动作",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Gazer-Ha/Free-emote/refs/heads/main/Delta%20mad%20stuffs"))() end})
L:Button({Title="R6动作",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-R6-Animations-Menu-By-Me-19427"))() end})
L:Button({Title="假延迟",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/RENZXW/RENZXW-SCRIPTS/main/fakeLAGRENZXW.txt"))() end})
L:Button({Title="假VR(仅自然灾害)",Callback=function() loadstring(game:HttpGet("https://pastefy.app/MvKHpycG/raw"))() end})
L:Button({Title="冲刺",Callback=function() loadstring(game:HttpGet("https://pastefy.app/ZhKVgCK3/raw"))() end})
L:Button({Title="NPC控制",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty13.lua"))() end})
L:Button({Title="击杀NPC",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/GUI-Offical/FileTest/refs/heads/main/Grab%20R6.txt",true))() end})
L:Button({Title="更改动画包+动作",Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"))() end})
L:Button({Title="更改动画包",Callback=function() loadstring(game:HttpGet("https://api.rubis.app/v2/scrap/PwFrcMysMOIJuWAQ/raw"))() end})
L:Button({Title="SCP_096",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-SCP-096-36948"))() end})
L:Button({Title="天空盒",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fe-Emote-Player-51936"))() end})

local M=D:Tab({Title="漏洞",Icon="bug"})
M:Button({Title="AC6音乐播放器",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-Ac6-Music-Vulnerability-25536"))() end})
M:Button({Title="后门执行器1",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-LALOL-hub-without-hint-19587"))() end})
M:Button({Title="后门执行器2",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Starlight-Scanner-213808"))() end})
M:Button({Title="UnethicalNetworks f3x gui v9",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-UnethicalNetworks-f3x-gui-v9-124640"))() end})
M:Button({Title="UnethicalNetworks f3x gui v6 v7 v8",Callback=function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-UnethicalNetworks-f3x-gui-v6v7v8-121690"))() end})

task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/inkkkkkkkk/Theinkremains/refs/heads/main/%E4%BD%9C%E8%80%85%E6%A3%80%E6%B5%8B.lua"))()
    end)
end)
if finishStartup then task.spawn(finishStartup) end
end,function(e)
    warn("[なちょねこ] 错误:",e)
    local errorText=tostring(e):sub(1,100)
    if updateStartupProgress then pcall(updateStartupProgress,100) end
    pcall(function() A:SetCore("SendNotification",{Title="なちょねこ错误",Text=errorText,Duration=5}) end)
    task.wait(.8)
    if finishStartup then pcall(finishStartup) end
end)