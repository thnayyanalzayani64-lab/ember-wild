local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local TweenService=game:GetService("TweenService")
local player=Players.LocalPlayer
local remotes=ReplicatedStorage:WaitForChild("GameRemotes")
local chooseStarter=remotes:WaitForChild("ChooseStarter")
local battleAction=remotes:WaitForChild("BattleAction")
local battleUpdate=remotes:WaitForChild("BattleUpdate")
local openStarter=remotes:WaitForChild("OpenStarter")
local notify=remotes:WaitForChild("Notify")
local Dex=require(ReplicatedStorage:WaitForChild("CreatureDex"))
local gui=Instance.new("ScreenGui"); gui.Name="EmberwildUI"; gui.ResetOnSpawn=false; gui.Parent=player:WaitForChild("PlayerGui")
local function corner(obj,radius)
    local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,radius or 12); c.Parent=obj
end
local function label(parent,text,size,pos,anchor)
    local l=Instance.new("TextLabel"); l.BackgroundTransparency=1; l.Text=text; l.TextColor3=Color3.fromRGB(255,250,235); l.Font=Enum.Font.GothamBold; l.TextSize=size; l.Position=pos; l.AnchorPoint=anchor or Vector2.zero; l.Size=UDim2.new(1,0,0,34); l.TextWrapped=true; l.Parent=parent; return l
end
local function panel(name,size,pos)
    local f=Instance.new("Frame"); f.Name=name; f.Size=size; f.Position=pos; f.BackgroundColor3=Color3.fromRGB(35,48,58); f.BackgroundTransparency=.06; f.Visible=false; f.Parent=gui; corner(f,16); return f
end
local starterPanel=panel("StarterSelection",UDim2.fromOffset(520,300),UDim2.fromScale(.5,.5)); starterPanel.AnchorPoint=Vector2.new(.5,.5)
label(starterPanel,"CHOOSE YOUR FIRST COMPANION",22,UDim2.fromOffset(12,15))
label(starterPanel,"A new adventure begins here.",13,UDim2.fromOffset(12,50))
for i,name in ipairs({"Spriglet","Cindercub","Brookit"}) do
    local c=Dex.Creatures[name]
    local btn=Instance.new("TextButton"); btn.Size=UDim2.fromOffset(150,175); btn.Position=UDim2.fromOffset(15+(i-1)*167,95); btn.BackgroundColor3=c.Color; btn.Text=c.DisplayName.."\n"..c.Element.."\n\n"..c.Description; btn.TextColor3=Color3.fromRGB(30,39,42); btn.Font=Enum.Font.GothamBold; btn.TextSize=15; btn.TextWrapped=true; btn.Parent=starterPanel; corner(btn,12)
    btn.Activated:Connect(function() chooseStarter:FireServer(name); starterPanel.Visible=false end)
end
local battlePanel=panel("BattlePanel",UDim2.new(.9,0,0,250),UDim2.new(.05,0,1,-270))
local message=label(battlePanel,"A wild creature appeared!",16,UDim2.fromOffset(14,8))
local function healthRow(parent,name,y)
    local title=label(parent,name,15,UDim2.fromOffset(18,y)); title.Size=UDim2.new(.5,0,0,24)
    local back=Instance.new("Frame"); back.Size=UDim2.new(.44,0,0,15); back.Position=UDim2.new(.52,0,0,y+4); back.BackgroundColor3=Color3.fromRGB(80,83,86); back.Parent=parent; corner(back,8)
    local fill=Instance.new("Frame"); fill.Size=UDim2.fromScale(1,1); fill.BackgroundColor3=Color3.fromRGB(100,210,120); fill.Parent=back; corner(fill,8); return fill
end
local playerFill=healthRow(battlePanel,"YOUR CREATURE",45)
local wildFill=healthRow(battlePanel,"WILD CREATURE",82)
local movesFrame=Instance.new("Frame"); movesFrame.BackgroundTransparency=1; movesFrame.Position=UDim2.fromOffset(12,125); movesFrame.Size=UDim2.new(1,-24,0,105); movesFrame.Parent=battlePanel
local function buildMoves(moves)
    for _,v in ipairs(movesFrame:GetChildren()) do v:Destroy() end
    for i,m in ipairs(moves or {}) do
        local b=Instance.new("TextButton"); b.Size=UDim2.new(.48,0,0,42); b.Position=UDim2.new(((i-1)%2)*.52,0,math.floor((i-1)/2)*.52,0); b.BackgroundColor3=Color3.fromRGB(244,192,104); b.Text=m; b.TextColor3=Color3.fromRGB(48,42,34); b.Font=Enum.Font.GothamBold; b.TextSize=15; b.Parent=movesFrame; corner(b,9)
        b.Activated:Connect(function() if battlePanel.Visible then battleAction:FireServer(m) end end)
    end
end
local function setHealth(fill,hp,maxhp)
    TweenService:Create(fill,TweenInfo.new(.55,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.fromScale(math.clamp(hp/maxhp,0,1),1)}):Play()
end
local function toast(text)
    local t=label(gui,text,16,UDim2.new(.5,0,.12,0),Vector2.new(.5,0)); t.Size=UDim2.fromOffset(460,48); t.BackgroundColor3=Color3.fromRGB(35,48,58); t.BackgroundTransparency=.08; corner(t,10)
    task.delay(3,function() if t then t:Destroy() end end)
end
openStarter.OnClientEvent:Connect(function() starterPanel.Visible=true end)
notify.OnClientEvent:Connect(toast)
local creatureStage=Instance.new("Folder"); creatureStage.Name="LocalBattleCreatures"; creatureStage.Parent=workspace
local playerModel,wildModel
local idleTweens={}
local function makeCreature(name,position)
    local info=Dex.Creatures[name]; if not info then return nil end
    local model=Instance.new("Model"); model.Name=name; model.Parent=creatureStage
    local function orb(partName,size,offset,color)
        local p=Instance.new("Part"); p.Name=partName; p.Shape=Enum.PartType.Ball; p.Size=size; p.Color=color; p.Material=Enum.Material.SmoothPlastic; p.Anchored=true; p.CanCollide=false; p.Position=position+offset; p.Parent=model; return p
    end
    local body=orb("Body",Vector3.new(4.2,3.3,3.1),Vector3.new(0,2.1,0),info.Color)
    orb("Head",Vector3.new(2.5,2.4,2.4),Vector3.new(0,4,-.5),info.Color)
    orb("Accent",Vector3.new(1.2,1.2,1.2),Vector3.new(0,4,-1.55),info.Accent)
    orb("EarLeft",Vector3.new(.8,2,.8),Vector3.new(-1.05,5.2,-.4),info.Accent)
    orb("EarRight",Vector3.new(.8,2,.8),Vector3.new(1.05,5.2,-.4),info.Accent)
    for _,x in ipairs({-.55,.55}) do
        local eye=Instance.new("Part"); eye.Shape=Enum.PartType.Ball; eye.Size=Vector3.new(.28,.32,.16); eye.Color=Color3.fromRGB(35,43,47); eye.Material=Enum.Material.SmoothPlastic; eye.Anchored=true; eye.CanCollide=false; eye.Position=position+Vector3.new(x,4.15,-1.62); eye.Parent=model
    end
    model.PrimaryPart=body
    local pivot=Instance.new("CFrameValue"); pivot.Value=model:GetPivot()
    pivot.Changed:Connect(function(cf) if model.Parent then model:PivotTo(cf) end end)
    local base=pivot.Value
    local tween=TweenService:Create(pivot,TweenInfo.new(.85,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Value=base*CFrame.new(0,.35,0)})
    tween:Play(); table.insert(idleTweens,tween)
    return model
end
local function clearCreatures()
    for _,t in ipairs(idleTweens) do t:Cancel() end
    table.clear(idleTweens); playerModel=nil; wildModel=nil; creatureStage:ClearAllChildren()
end
local function showCreatures(playerName,wildName)
    clearCreatures(); playerModel=makeCreature(playerName,Vector3.new(-5,0,49)); wildModel=makeCreature(wildName,Vector3.new(5,0,49))
end
local function animateCreature(side)
    local model=side=="player" and playerModel or wildModel
    if not model or not model.PrimaryPart then return end
    local pivot=Instance.new("CFrameValue"); pivot.Value=model:GetPivot()
    pivot.Changed:Connect(function(cf) if model.Parent then model:PivotTo(cf) end end)
    local origin=pivot.Value; local direction=side=="player" and Vector3.new(2.1,0,0) or Vector3.new(-2.1,0,0)
    local out=TweenService:Create(pivot,TweenInfo.new(.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Value=origin*CFrame.new(direction)})
    local back=TweenService:Create(pivot,TweenInfo.new(.24,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Value=origin})
    out:Play(); out.Completed:Once(function() back:Play() end)
end
local camera=workspace.CurrentCamera
local function battleCamera()
    camera.CameraType=Enum.CameraType.Scriptable
    local target=CFrame.new(Vector3.new(0,13,25),Vector3.new(0,4,49))
    TweenService:Create(camera,TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{CFrame=target}):Play()
end
local function restoreCamera()
    camera.CameraType=Enum.CameraType.Custom
    local char=player.Character
    if char then camera.CameraSubject=char:FindFirstChildOfClass("Humanoid") end
end
local function lunge(side)
    local character=player.Character; local root=character and character:FindFirstChild("HumanoidRootPart")
    if root and side=="player" then
        local original=root.CFrame; local goal=original*CFrame.new(0,0,-4)
        TweenService:Create(root,TweenInfo.new(.18),{CFrame=goal}):Play()
        task.delay(.2,function() if root.Parent then TweenService:Create(root,TweenInfo.new(.22),{CFrame=original}):Play() end end)
    end
end
battleUpdate.OnClientEvent:Connect(function(data)
    if data.type=="State" then
        battlePanel.Visible=true; message.Text=data.message; showCreatures(data.playerCreature,data.wildCreature); buildMoves(data.moves)
        setHealth(playerFill,data.playerHP,data.playerMax); setHealth(wildFill,data.wildHP,data.wildMax); battleCamera()
    elseif data.type=="Attack" then
        message.Text=data.message; lunge(data.side); animateCreature(data.side)
        setHealth(playerFill,data.playerHP,data.playerMax); setHealth(wildFill,data.wildHP,data.wildMax)
        if data.side=="wild" then toast(data.message) end
    elseif data.type=="End" then
        message.Text=data.message
        task.delay(2.2,function() battlePanel.Visible=false; restoreCamera(); clearCreatures(); toast(data.message) end)
    end
end)
player.CharacterAdded:Connect(function()
    task.wait(.5); if not battlePanel.Visible then restoreCamera() end
end)
