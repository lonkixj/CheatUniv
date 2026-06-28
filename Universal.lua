-- GHOSTSHOT vFinal - Compact
local P=game:GetService("Players")local RS=game:GetService("RunService")local C=workspace.CurrentCamera local LP=P.LocalPlayer
local S={A=false,E=false,LQ=false,SP=false,NC=false,J=false,FR=false}local PAR={F=200,AS=.3,MD=500,SPV=16,JP=50}
local EB={}local HL={}local FL={}local TB=true local TH=false local TV=true
local BV,BP,freezeBP,noclipBV=nil,nil,nil,nil local Markers={}

-- GUI
local SG=Instance.new("ScreenGui")SG.Name="GhostshotUI"SG.ResetOnSpawn=false SG.Parent=LP:WaitForChild("PlayerGui")
local MF=Instance.new("Frame")MF.Size=UDim2.new(0,240,0,340)MF.Position=UDim2.new(.5,-120,.5,-170)MF.BackgroundColor3=Color3.fromRGB(15,15,25)MF.BackgroundTransparency=.15 MF.BorderSizePixel=0 MF.ClipsDescendants=true MF.Active=true MF.Parent=SG
local MC=Instance.new("UICorner")MC.CornerRadius=UDim.new(0,12)MC.Parent=MF
local TBAR=Instance.new("Frame")TBAR.Size=UDim2.new(1,0,0,30)TBAR.Position=UDim2.new(0,0,0,0)TBAR.BackgroundColor3=Color3.fromRGB(40,40,70)TBAR.BackgroundTransparency=.1 TBAR.BorderSizePixel=0 TBAR.Parent=MF
local TBC=Instance.new("UICorner")TBC.CornerRadius=UDim.new(0,12)TBC.Parent=TBAR
local TL=Instance.new("TextLabel")TL.Size=UDim2.new(1,-30,1,0)TL.Position=UDim2.new(0,0,0,0)TL.BackgroundTransparency=1 TL.Text="GHOSTSHOT"TL.TextColor3=Color3.fromRGB(0,255,200)TL.TextSize=18 TL.Font=Enum.Font.GothamBold TL.TextXAlignment=Enum.TextXAlignment.Center TL.Parent=TBAR
local CBtn=Instance.new("TextButton")CBtn.Size=UDim2.new(0,24,0,24)CBtn.Position=UDim2.new(1,-28,.5,-12)CBtn.BackgroundColor3=Color3.fromRGB(60,60,90)CBtn.TextColor3=Color3.fromRGB(255,255,255)CBtn.TextSize=16 CBtn.Font=Enum.Font.GothamBold CBtn.Text="−"CBtn.BorderSizePixel=0 CBtn.Parent=TBAR
local CBC=Instance.new("UICorner")CBC.CornerRadius=UDim.new(0,4)CBC.Parent=CBtn
local CC=Instance.new("Frame")CC.Size=UDim2.new(1,0,1,-30)CC.Position=UDim2.new(0,0,0,30)CC.BackgroundTransparency=1 CC.Parent=MF

-- Кнопки (ряды)
local function MK(t,x,y,w,h)local b=Instance.new("TextButton")b.Size=UDim2.new(0,w or 105,0,h or 30)b.Position=UDim2.new(0,x,0,y)b.BackgroundColor3=Color3.fromRGB(50,50,80)b.TextColor3=Color3.fromRGB(255,255,255)b.TextSize=13 b.Font=Enum.Font.GothamBold b.Text=t.." OFF"b.BorderSizePixel=0 b.AutoButtonColor=true b.Parent=CC local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,6)c.Parent=b return b end
local BT={}local N={"Aimbot","ESP","Speed","NoClip","Jump","Freeze","Low","Markers"}local X={6,128,6,128,6,128,6,128}local Y={4,4,40,40,76,76,112,112}
for i=1,8 do BT[i]=MK(N[i],X[i],Y[i])end
local FBtn=MK("Friends",10,148,220,28)

-- Поля ввода
local function ML(t,x,y)local l=Instance.new("TextLabel")l.Size=UDim2.new(0,40,0,14)l.Position=UDim2.new(0,x,0,y)l.BackgroundTransparency=1 l.Text=t l.TextColor3=Color3.fromRGB(180,180,230)l.TextSize=10 l.Font=Enum.Font.Gotham l.TextXAlignment=Enum.TextXAlignment.Left l.Parent=CC return l end
local function MI(i,x,y,w)local inp=Instance.new("TextBox")inp.Size=UDim2.new(0,w or 50,0,18)inp.Position=UDim2.new(0,x,0,y)inp.BackgroundColor3=Color3.fromRGB(40,40,65)inp.TextColor3=Color3.fromRGB(255,255,255)inp.TextSize=12 inp.Font=Enum.Font.Gotham inp.Text=tostring(i)inp.ClearTextOnFocus=false inp.Parent=CC local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,3)c.Parent=inp return inp end
ML("FOV",6,185)local FI=MI(200,50,183,50)
ML("Spd",6,209)local SPI=MI(16,50,207,50)
ML("Jump",6,233)local JI=MI(50,50,231,50)
ML("AimSpd",128,185)local SI=MI(.3,172,183,50)
ML("MaxD",128,209)local DI=MI(500,172,207,50)

-- Кнопки выбора цели
local function MS(t,x,y,w,h)local b=Instance.new("TextButton")b.Size=UDim2.new(0,w or 55,0,h or 18)b.Position=UDim2.new(0,x,0,y)b.BackgroundColor3=Color3.fromRGB(40,40,70)b.TextColor3=Color3.fromRGB(255,255,255)b.TextSize=10 b.Font=Enum.Font.GothamBold b.Text=t b.BorderSizePixel=0 b.AutoButtonColor=true b.Parent=CC local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,3)c.Parent=b return b end
local DB=MS("Dist",6,260,55,18)local HB=MS("HP",68,260,55,18)local VB=MS("Vis",130,260,55,18)
DB.BackgroundColor3=Color3.fromRGB(0,180,0)VB.BackgroundColor3=Color3.fromRGB(0,180,0)

-- Обработчики ввода
local function OnFocusLoss(inp,var,min,max,def,fn)inp.FocusLost:Connect(function()local v=tonumber(inp.Text)if v and v>=min and v<=max then var=v else inp.Text=tostring(def)end if fn then fn()end end)end
OnFocusLoss(FI,PAR.F,50,400,200)OnFocusLoss(SPI,PAR.SPV,1,1000,16,function()if S.SP then ApplySpeed()end end)
OnFocusLoss(JI,PAR.JP,1,1000,50,function()if S.J then ApplyJump()end end)
OnFocusLoss(SI,PAR.AS,.01,10,.3)OnFocusLoss(DI,PAR.MD,10,10000,500)

-- Обработчики кнопок
local function Toggle(btn,key,text,onFunc,offFunc)
    btn.Activated:Connect(function()
        S[key]=not S[key]
        btn.Text=(S[key] and text.." ON" or text.." OFF")
        btn.BackgroundColor3=S[key] and Color3.fromRGB(0,200,0)or Color3.fromRGB(50,50,80)
        if S[key] then if onFunc then onFunc()end else if offFunc then offFunc()end end
    end)
end
Toggle(BT[1],"A","Aimbot")Toggle(BT[2],"E","ESP",nil,function()ClearESP()end)
Toggle(BT[3],"SP","Speed",ApplySpeed,ResetSpeed)
Toggle(BT[4],"NC","NoClip",function()ApplyNoClip(true)end,function()ApplyNoClip(false)end)
Toggle(BT[5],"J","Jump",ApplyJump,ResetJump)
Toggle(BT[6],"FR","Freeze",ApplyFreeze,ResetFreeze)
BT[7].Activated:Connect(function()S.LQ=not S.LQ BT[7].Text=S.LQ and"Low ON"or"Low OFF"BT[7].BackgroundColor3=S.LQ and Color3.fromRGB(200,0,0)or Color3.fromRGB(50,50,80)if S.LQ then settings().GameSettings.TextureQuality=Enum.TextureQuality.Low else settings().GameSettings.TextureQuality=Enum.TextureQuality.Automatic end end)

DB.Activated:Connect(function()TB=not TB DB.BackgroundColor3=TB and Color3.fromRGB(0,180,0)or Color3.fromRGB(40,40,70)end)
HB.Activated:Connect(function()TH=not TH HB.BackgroundColor3=TH and Color3.fromRGB(0,180,0)or Color3.fromRGB(40,40,70)end)
VB.Activated:Connect(function()TV=not TV VB.BackgroundColor3=TV and Color3.fromRGB(0,180,0)or Color3.fromRGB(40,40,70)end)

-- Функции
function ApplySpeed()
    local char=LP.Character if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid") if not hum then return end
    hum.WalkSpeed=PAR.SPV
    local root=char:FindFirstChild("HumanoidRootPart") if not root then return end
    for _,p in ipairs(char:GetDescendants())do if p:IsA("BasePart")then p:SetNetworkOwner(LP)end end
    if not BV then BV=Instance.new("BodyVelocity")BV.MaxForce=Vector3.new(1e9,1e9,1e9)BV.P=1e9 BV.Parent=root end
    if not BP then BP=Instance.new("BodyPosition")BP.MaxForce=Vector3.new(1e9,1e9,1e9)BP.D=5000 BP.P=5000 BP.Parent=root end
end
function ResetSpeed()
    local char=LP.Character if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid") if hum then hum.WalkSpeed=16 end
    if BV then BV:Destroy() BV=nil end
    if BP then BP:Destroy() BP=nil end
end
function ApplyNoClip(state)
    local char=LP.Character if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    for _,p in ipairs(char:GetDescendants())do if p:IsA("BasePart")then p.CanCollide=not state end end
    if state then
        if hum then hum.PlatformStand=true end
        local root=char:FindFirstChild("HumanoidRootPart")
        if root and not noclipBV then noclipBV=Instance.new("BodyVelocity")noclipBV.MaxForce=Vector3.new(0,1e9,0)noclipBV.Velocity=Vector3.new(0,0,0)noclipBV.Parent=root end
    else
        if hum then hum.PlatformStand=false end
        if noclipBV then noclipBV:Destroy() noclipBV=nil end
    end
end
function ApplyJump()
    local char=LP.Character if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower=PAR.JP hum.JumpEnabled=true hum.UseJumpPadding=true end
end
function ResetJump()
    local char=LP.Character if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower=50 end
end
function ApplyFreeze()
    local char=LP.Character if not char then return end
    local root=char:FindFirstChild("HumanoidRootPart") if not root then return end
    if not freezeBP then freezeBP=Instance.new("BodyPosition")freezeBP.MaxForce=Vector3.new(1e9,1e9,1e9)freezeBP.D=10000 freezeBP.P=10000 freezeBP.Position=root.Position freezeBP.Parent=root end
end
function ResetFreeze()if freezeBP then freezeBP:Destroy() freezeBP=nil end

-- Visibility
local function IsVisible(pos,tChar)
    local o=C.CFrame.Position local d=(pos-o).Magnitude if d<=1 then return true end
    local params=RaycastParams.new()params.FilterType=Enum.RaycastFilterType.Blacklist
    local ignore={LP.Character}if tChar then table.insert(ignore,tChar)end params.FilterDescendantsInstances=ignore
    local res=workspace:Raycast(o,(pos-o).Unit*d,params)
    if not res then return true end return (res.Position-o).Magnitude>=d-0.5
end

-- Aimbot
local function GetTarget()
    local char=LP.Character if not char or not char:FindFirstChild("Head")then return nil end
    local hp=char.Head.Position local lk=C.CFrame.LookVector local cand={}
    for _,p in ipairs(P:GetPlayers())do
        if p~=LP and p.Character and p.Character:FindFirstChild("Head")and not table.find(FL,p.Name)then
            local tp=p.Character.Head.Position local dir=(tp-hp).Unit
            local dot=lk:Dot(dir)local ang=math.deg(math.acos(dot))
            if ang<=PAR.F/2 then local d=(tp-hp).Magnitude if d<=PAR.MD then
                local vis=not TV or IsVisible(tp,p.Character)
                if vis then local hum=p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health>0 then table.insert(cand,{player=p,dist=d,hp=hum.Health,maxHP=hum.MaxHealth})end
                end
            end end
        end
    end
    if #cand==0 then return nil end
    if TB and TH then table.sort(cand,function(a,b)return(1-a.dist/PAR.MD)*.5+(a.hp/a.maxHP)*.5>(1-b.dist/PAR.MD)*.5+(b.hp/b.maxHP)*.5 end)
    elseif TB then table.sort(cand,function(a,b)return a.dist<b.dist end)
    elseif TH then table.sort(cand,function(a,b)return a.hp/a.maxHP>b.hp/b.maxHP end)
    else return cand[1].player end
    return cand[1].player
end
local function AimLoop(dt)
    if not S.A then return end
    local t=GetTarget()
    if t and t.Character and t.Character:FindFirstChild("Head")then
        local h=t.Character.Head local tp=h.Position
        local cur=C.CFrame local nc=CFrame.new(cur.Position,tp)
        local f=1-math.exp(-dt*(PAR.AS*10)) if f>1 then f=1 end
        C.CFrame=cur:Lerp(nc,f)
    end
end

-- FOV indicator
local FOVG=Instance.new("ScreenGui")FOVG.Name="FOVIndicator"FOVG.ResetOnSpawn=false FOVG.IgnoreGuiInset=true FOVG.Parent=LP:WaitForChild("PlayerGui")
local FOVFr={}for i=1,4 do local f=Instance.new("Frame")f.Size=UDim2.new(0,10,0,10)f.BackgroundColor3=Color3.fromRGB(0,255,50)f.BackgroundTransparency=.4 f.BorderSizePixel=1 f.BorderColor3=Color3.fromRGB(0,255,50)f.Visible=false f.ZIndex=10 f.Parent=FOVG local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,2)c.Parent=f FOVFr[i]=f end
local function UpdateFOV()
    local vis=S.A and PAR.F>0
    for _,f in ipairs(FOVFr)do f.Visible=vis end
    if not vis then return end
    local sz=C.ViewportSize local cx,cy=sz.X/2,sz.Y/2 local rad=(PAR.F/100)*130
    local angs={45,135,225,315}
    for i,ang in ipairs(angs)do
        local r=math.rad(ang)
        local x=cx+rad*math.cos(r)-5 local y=cy+rad*math.sin(r)-5
        FOVFr[i].Position=UDim2.new(0,x,0,y)
    end
end

-- Friends & Markers UI (сокращённо)
local function MakeWindow(title,btnParent)
    local w=Instance.new("ScreenGui")w.ResetOnSpawn=false w.Parent=LP:WaitForChild("PlayerGui")w.Enabled=false
    local f=Instance.new("Frame")f.Size=UDim2.new(0,250,0,350)f.Position=UDim2.new(.5,-125,.5,-175)f.BackgroundColor3=Color3.fromRGB(20,20,30)f.BackgroundTransparency=.1 f.BorderSizePixel=2 f.BorderColor3=Color3.fromRGB(100,100,150)f.ClipsDescendants=true f.Parent=w
    local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,8)c.Parent=f
    local t=Instance.new("TextLabel")t.Size=UDim2.new(1,0,0,28)t.Position=UDim2.new(0,0,0,0)t.BackgroundColor3=Color3.fromRGB(30,30,50)t.BackgroundTransparency=.2 t.Text=title t.TextColor3=Color3.fromRGB(0,255,200)t.TextSize=18 t.Font=Enum.Font.GothamBold t.TextXAlignment=Enum.TextXAlignment.Center t.Parent=f
    local cl=Instance.new("TextButton")cl.Size=UDim2.new(0,22,0,22)cl.Position=UDim2.new(1,-26,.5,-11)cl.BackgroundColor3=Color3.fromRGB(50,50,70)cl.TextColor3=Color3.fromRGB(255,255,255)cl.TextSize=16 cl.Font=Enum.Font.GothamBold cl.Text="X"cl.BorderSizePixel=0 cl.Parent=f
    local cc=Instance.new("UICorner")cc.CornerRadius=UDim.new(0,3)cc.Parent=cl
    local sc=Instance.new("ScrollingFrame")sc.Size=UDim2.new(1,0,1,-28)sc.Position=UDim2.new(0,0,0,28)sc.BackgroundTransparency=1 sc.CanvasSize=UDim2.new(0,0,0,0)sc.ScrollBarThickness=4 sc.Parent=f
    cl.Activated:Connect(function()w.Enabled=false end)
    btnParent.Activated:Connect(function()w.Enabled=not w.Enabled end)
    return f,sc,cl,w
end

local FF,Scr,CloseF,FG=MakeWindow("Friends",FBtn)
local function UpdateFriends()
    for _,v in ipairs(Scr:GetChildren())do if v:IsA("Frame")then v:Destroy()end end
    local all=P:GetPlayers()local y=0
    local function AddLine(txt,col,isf)
        local line=Instance.new("Frame")line.Size=UDim2.new(1,0,0,26)line.Position=UDim2.new(0,0,0,y)line.BackgroundColor3=Color3.fromRGB(40,40,60)line.BackgroundTransparency=.3 line.Parent=Scr
        local lab=Instance.new("TextLabel")lab.Size=UDim2.new(0,140,1,0)lab.Position=UDim2.new(0,5,0,0)lab.BackgroundTransparency=1 lab.Text=txt lab.TextColor3=col lab.TextSize=14 lab.Font=Enum.Font.Gotham lab.TextXAlignment=Enum.TextXAlignment.Left lab.Parent=line
        local btn=Instance.new("TextButton")btn.Size=UDim2.new(0,60,0,20)btn.Position=UDim2.new(1,-65,.5,-10)btn.TextColor3=Color3.fromRGB(255,255,255)btn.TextSize=12 btn.Font=Enum.Font.GothamBold btn.BorderSizePixel=0 btn.Parent=line
        if isf then
            btn.BackgroundColor3=Color3.fromRGB(200,50,50)btn.Text="Remove"
            btn.Activated:Connect(function()table.remove(FL,table.find(FL,txt))UpdateFriends()end)
        else
            btn.BackgroundColor3=Color3.fromRGB(50,200,50)btn.Text="Add"
            btn.Activated:Connect(function()table.insert(FL,txt)UpdateFriends()end)
        end
        y=y+28
    end
    for _,n in ipairs(FL)do AddLine(n,Color3.fromRGB(0,255,0),true)end
    for _,p in ipairs(all)do if p~=LP and not table.find(FL,p.Name)then AddLine(p.Name,Color3.fromRGB(255,255,255),false)end end
    Scr.CanvasSize=UDim2.new(0,0,0,y)
end
CloseF.Activated:Connect(function()FG.Enabled=false end)
FBtn.Activated:Connect(function()FG.Enabled=not FG.Enabled UpdateFriends()end)

local MarkerGUI=Instance.new("ScreenGui")MarkerGUI.Name="MarkersUI"MarkerGUI.ResetOnSpawn=false MarkerGUI.Parent=LP:WaitForChild("PlayerGui")MarkerGUI.Enabled=false
local MFrm=Instance.new("Frame")MFrm.Size=UDim2.new(0,250,0,350)MFrm.Position=UDim2.new(.5,-125,.5,-175)MFrm.BackgroundColor3=Color3.fromRGB(20,20,30)MFrm.BackgroundTransparency=.1 MFrm.BorderSizePixel=2 MFrm.BorderColor3=Color3.fromRGB(100,100,150)MFrm.ClipsDescendants=true MFrm.Parent=MarkerGUI
local MFC=Instance.new("UICorner")MFC.CornerRadius=UDim.new(0,8)MFC.Parent=MFrm
local MFT=Instance.new("TextLabel")MFT.Size=UDim2.new(1,0,0,28)MFT.Position=UDim2.new(0,0,0,0)MFT.BackgroundColor3=Color3.fromRGB(30,30,50)MFT.BackgroundTransparency=.2 MFT.Text="Markers"MFT.TextColor3=Color3.fromRGB(0,255,200)MFT.TextSize=18 MFT.Font=Enum.Font.GothamBold MFT.TextXAlignment=Enum.TextXAlignment.Center MFT.Parent=MFrm
local CloseM=Instance.new("TextButton")CloseM.Size=UDim2.new(0,22,0,22)CloseM.Position=UDim2.new(1,-26,.5,-11)CloseM.BackgroundColor3=Color3.fromRGB(50,50,70)CloseM.TextColor3=Color3.fromRGB(255,255,255)CloseM.TextSize=16 CloseM.Font=Enum.Font.GothamBold CloseM.Text="X"CloseM.BorderSizePixel=0 CloseM.Parent=MFrm
local CMC=Instance.new("UICorner")CMC.CornerRadius=UDim.new(0,3)CMC.Parent=CloseM
local MList=Instance.new("ScrollingFrame")MList.Size=UDim2.new(1,0,1,-65)MList.Position=UDim2.new(0,0,0,28)MList.BackgroundTransparency=1 MList.CanvasSize=UDim2.new(0,0,0,0)MList.ScrollBarThickness=4 MList.Parent=MFrm
local MInput=Instance.new("TextBox")MInput.Size=UDim2.new(0,150,0,25)MInput.Position=UDim2.new(0,5,1,-30)MInput.BackgroundColor3=Color3.fromRGB(40,40,65)MInput.TextColor3=Color3.fromRGB(255,255,255)MInput.TextSize=13 MInput.Font=Enum.Font.Gotham MInput.PlaceholderText="Marker name"MInput.ClearTextOnFocus=false MInput.Parent=MFrm
local MAdd=Instance.new("TextButton")MAdd.Size=UDim2.new(0,60,0,25)MAdd.Position=UDim2.new(1,-65,1,-30)MAdd.BackgroundColor3=Color3.fromRGB(50,200,50)MAdd.TextColor3=Color3.fromRGB(255,255,255)MAdd.TextSize=13 MAdd.Font=Enum.Font.GothamBold MAdd.Text="Add"MAdd.BorderSizePixel=0 MAdd.Parent=MFrm
local MC=Instance.new("UICorner")MC.CornerRadius=UDim.new(0,3)MC.Parent=MAdd
local function UpdateMarkersUI()
    for _,v in ipairs(MList:GetChildren())do if v:IsA("Frame")then v:Destroy()end end
    local y=0 local cp=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") and LP.Character.HumanoidRootPart.Position or Vector3.new(0,0,0)
    for i,data in ipairs(Markers)do
        local line=Instance.new("Frame")line.Size=UDim2.new(1,0,0,26)line.Position=UDim2.new(0,0,0,y)line.BackgroundColor3=Color3.fromRGB(40,40,60)line.BackgroundTransparency=.3 line.Parent=MList
        local lab=Instance.new("TextLabel")lab.Size=UDim2.new(0,150,1,0)lab.Position=UDim2.new(0,5,0,0)lab.BackgroundTransparency=1 lab.Text=data.name.." ["..math.floor((data.pos-cp).Magnitude).."m]"lab.TextColor3=Color3.fromRGB(255,255,255)lab.TextSize=13 lab.Font=Enum.Font.Gotham lab.TextXAlignment=Enum.TextXAlignment.Left lab.Parent=line
        local rem=Instance.new("TextButton")rem.Size=UDim2.new(0,50,0,20)rem.Position=UDim2.new(1,-55,.5,-10)rem.BackgroundColor3=Color3.fromRGB(200,50,50)rem.TextColor3=Color3.fromRGB(255,255,255)rem.TextSize=12 rem.Font=Enum.Font.GothamBold rem.Text="X"rem.BorderSizePixel=0 rem.Parent=line
        rem.Activated:Connect(function()if data.part then data.part:Destroy()end if data.bg then data.bg:Destroy()end table.remove(Markers,i)UpdateMarkersUI()end)
        y=y+28
    end
    MList.CanvasSize=UDim2.new(0,0,0,y)
end
local function CreateMarker(name)
    local char=LP.Character if not char then return end
    local root=char:FindFirstChild("HumanoidRootPart") if not root then return end
    local pos=root.Position
    local part=Instance.new("Part")part.Size=Vector3.new(.2,.2,.2)part.Anchored=true part.CanCollide=false part.Transparency=1 part.Position=pos part.Parent=workspace
    local bg=Instance.new("BillboardGui")bg.Size=UDim2.new(0,60,0,18)bg.StudsOffset=Vector3.new(0,1.5,0)bg.AlwaysOnTop=true bg.Parent=part
    local fr=Instance.new("Frame")fr.Size=UDim2.new(1,0,1,0)fr.BackgroundColor3=Color3.fromRGB(0,0,0)fr.BackgroundTransparency=.6 fr.BorderSizePixel=1 fr.BorderColor3=Color3.fromRGB(0,255,200)fr.Parent=bg
    local lb=Instance.new("TextLabel")lb.Size=UDim2.new(1,0,1,0)lb.Position=UDim2.new(0,0,0,0)lb.BackgroundTransparency=1 lb.Text=name.." 0m"lb.TextColor3=Color3.fromRGB(255,255,255)lb.TextSize=9 lb.Font=Enum.Font.GothamBold lb.TextXAlignment=Enum.TextXAlignment.Center lb.Parent=fr
    table.insert(Markers,{name=name,pos=pos,part=part,bg=bg,label=lb})
    UpdateMarkersUI()
end
local function UpdateMarkers()
    local cp=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") and LP.Character.HumanoidRootPart.Position or Vector3.new(0,0,0)
    for _,data in ipairs(Markers)do if data.label then local d=math.floor((data.pos-cp).Magnitude)data.label.Text=data.name.." "..d.."m"end end
end
CloseM.Activated:Connect(function()MarkerGUI.Enabled=false end)
BT[8].Activated:Connect(function()MarkerGUI.Enabled=not MarkerGUI.Enabled UpdateMarkersUI()end)
MAdd.Activated:Connect(function()local name=MInput.Text if name~=""then CreateMarker(name)MInput.Text=""end end)

-- ESP
local function ClearESP()
    for _,v in ipairs(EB)do if v and v.Parent then v:Destroy()end end EB={}
    for _,v in ipairs(HL)do if v and v.Parent then v:Destroy()end end HL={}
end
local function RemoveESPForPlayer(player)
    for i=#EB,1,-1 do if EB[i].player==player then EB[i].bg:Destroy() table.remove(EB,i) end end
    for i=#HL,1,-1 do if HL[i].Adornee==player.Character then HL[i]:Destroy() table.remove(HL,i) end end
end
function CreateESP(pl)
    local char=pl.Character if not char then return end
    local head=char:FindFirstChild("Head") if not head then return end
    local isF=table.find(FL,pl.Name)~=nil
    local hl=Instance.new("Highlight")hl.Adornee=char hl.FillColor=isF and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)hl.FillTransparency=.3 hl.OutlineColor=isF and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)hl.OutlineTransparency=.1 hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop hl.Parent=char table.insert(HL,hl)
    local bg=Instance.new("BillboardGui")bg.Size=UDim2.new(0,64,0,16)bg.StudsOffset=Vector3.new(0,2.0,0)bg.AlwaysOnTop=true bg.Parent=head
    local fr=Instance.new("Frame")fr.Size=UDim2.new(1,0,1,0)fr.BackgroundColor3=Color3.fromRGB(0,0,0)fr.BackgroundTransparency=.7 fr.BorderSizePixel=1 fr.BorderColor3=isF and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,50,50)fr.Parent=bg
    local nm=Instance.new("TextLabel")nm.Size=UDim2.new(0,40,0,11)nm.Position=UDim2.new(0,2,0,0)nm.BackgroundTransparency=1 nm.Text=pl.Name nm.TextColor3=isF and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,255,255)nm.TextSize=8 nm.Font=Enum.Font.GothamBold nm.TextXAlignment=Enum.TextXAlignment.Left nm.Parent=fr
    local ds=Instance.new("TextLabel")ds.Size=UDim2.new(0,18,0,11)ds.Position=UDim2.new(0,44,0,0)ds.BackgroundTransparency=1 ds.Text=""ds.TextColor3=Color3.fromRGB(255,255,0)ds.TextSize=7 ds.Font=Enum.Font.Gotham ds.TextXAlignment=Enum.TextXAlignment.Right ds.Parent=fr
    local hpb=Instance.new("Frame")hpb.Size=UDim2.new(1,0,0,2)hpb.Position=UDim2.new(0,0,1,-2)hpb.BackgroundColor3=Color3.fromRGB(0,0,0)hpb.BackgroundTransparency=.5 hpb.Parent=fr
    local hp=Instance.new("Frame")hp.Size=UDim2.new(1,0,1,0)hp.BackgroundColor3=Color3.fromRGB(0,255,0)hp.BorderSizePixel=0 hp.Parent=hpb
    table.insert(EB,{bg=bg,hp=hp,dist=ds,player=pl})
end
local function UpdateESP()
    if not S.E then ClearESP()return end
    local all=P:GetPlayers() local valid={}
    for _,p in ipairs(all)do if p~=LP and p.Character and p.Character:FindFirstChild("Head")then local h=p.Character:FindFirstChildOfClass("Humanoid")if h and h.Health>0 then table.insert(valid,p)end end end
    for i=#EB,1,-1 do local found=false for _,vp in ipairs(valid)do if vp==EB[i].player then found=true break end end if not found then EB[i].bg:Destroy() table.remove(EB,i) end end
    for i=#HL,1,-1 do local found=false for _,vp in ipairs(valid)do if HL[i].Adornee==vp.Character then found=true break end end if not found then HL[i]:Destroy() table.remove(HL,i) end end
    for _,p in ipairs(valid)do local exists=false for _,data in ipairs(EB)do if data.player==p then exists=true break end end if not exists then CreateESP(p)end end
    local cp=C.CFrame.Position
    for _,data in ipairs(EB)do local p=data.player if p and p.Character then local head=p.Character:FindFirstChild("Head")local hum=p.Character:FindFirstChildOfClass("Humanoid")if head and hum then local pos=head.Position local d=(cp-pos).Magnitude if d<=PAR.MD then data.bg.Enabled=true data.hp.Size=UDim2.new(hum.Health/hum.MaxHealth,0,1,0)data.hp.BackgroundColor3=hum.Health>50 and Color3.fromRGB(0,255,0)or hum.Health>25 and Color3.fromRGB(255,255,0)or Color3.fromRGB(255,0,0)data.dist.Text=math.floor(d).."m"else data.bg.Enabled=false end else data.bg.Enabled=false end else data.bg.Enabled=false end end
    for _,hl in ipairs(HL)do local pl=nil for _,p in ipairs(valid)do if hl.Adornee==p.Character then pl=p break end end if pl then local isF=table.find(FL,pl.Name)~=nil hl.FillColor=isF and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)hl.OutlineColor=isF and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)end end
end

-- Drag & Collapse
local collapsed=false local dragData={dragging=false,start=nil,pos=nil}
local function startDrag(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragData.dragging=true dragData.start=i.Position dragData.pos=MF.Position end end
local function updateDrag(i)if dragData.dragging and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local delta=i.Position-dragData.start MF.Position=UDim2.new(dragData.pos.X.Scale,dragData.pos.X.Offset+delta.X,dragData.pos.Y.Scale,dragData.pos.Y.Offset+delta.Y)end end
local function endDrag(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragData.dragging=false end end
TBAR.InputBegan:Connect(startDrag)TBAR.InputChanged:Connect(updateDrag)TBAR.InputEnded:Connect(endDrag)
CBtn.Activated:Connect(function()collapsed=not collapsed CC.Visible=not collapsed MF.Size=collapsed and UDim2.new(0,240,0,30)or UDim2.new(0,240,0,340)CBtn.Text=collapsed and"+"or"−"end)

-- События
local function OnCharAdded(p)if p~=LP and S.E then RemoveESPForPlayer(p) UpdateESP()end end
local function OnCharRemoved(p)if p~=LP and S.E then RemoveESPForPlayer(p)end end
for _,p in ipairs(P:GetPlayers())do if p~=LP then p.CharacterAdded:Connect(function()OnCharAdded(p)end)p.CharacterRemoving:Connect(function()OnCharRemoved(p)end)end end
P.PlayerAdded:Connect(function(p)if p~=LP then p.CharacterAdded:Connect(function()OnCharAdded(p)end)p.CharacterRemoving:Connect(function()OnCharRemoved(p)end)end end)

-- Main loop
local last=tick()
RS.Heartbeat:Connect(function()
    local now=tick()local dt=now-last last=now
    AimLoop(dt)
    UpdateESP()
    UpdateFOV()
    UpdateMarkers()
    if S.SP and LP.Character then
        local root=LP.Character:FindFirstChild("HumanoidRootPart")
        local hum=LP.Character:FindFirstChildOfClass("Humanoid")
        if root and hum then
            hum.WalkSpeed=PAR.SPV
            if BV then BV.Velocity=hum.MoveDirection*PAR.SPV end
            if BP then BP.Position=root.Position end
            for _,p in ipairs(LP.Character:GetDescendants())do if p:IsA("BasePart")then p:SetNetworkOwner(LP)end end
        end
    end
    if S.NC and LP.Character then
        local root=LP.Character:FindFirstChild("HumanoidRootPart")
        if noclipBV and root then noclipBV.Velocity=Vector3.new(0,0,0) end
    end
    if S.FR and freezeBP and LP.Character then
        local root=LP.Character:FindFirstChild("HumanoidRootPart")
        if root then freezeBP.Position=root.Position end
    end
    if S.J and LP.Character then
        local hum=LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower=PAR.JP hum.JumpEnabled=true end
    end
end)

LP.CharacterAdded:Connect(function()
    if S.E then ClearESP() UpdateESP() end
    if S.SP then ApplySpeed() end
    if S.NC then ApplyNoClip(true) end
    if S.J then ApplyJump() end
    if S.FR then ApplyFreeze() end
end)

UpdateESP()
UpdateFOV()
UpdateMarkersUI()
