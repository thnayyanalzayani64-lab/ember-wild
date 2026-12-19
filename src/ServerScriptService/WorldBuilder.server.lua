local Workspace=game:GetService("Workspace")
local Lighting=game:GetService("Lighting")
local Players=game:GetService("Players")
Lighting.ClockTime=14.2
Lighting.Brightness=2.4
Lighting.Ambient=Color3.fromRGB(145,157,170)
Lighting.OutdoorAmbient=Color3.fromRGB(175,185,195)
Lighting.FogEnd=650
local old=Workspace:FindFirstChild("EmberwildWorld")
if old then old:Destroy() end
local world=Instance.new("Folder"); world.Name="EmberwildWorld"; world.Parent=Workspace
local function part(name,size,pos,color,material,parent)
    local p=Instance.new("Part"); p.Name=name; p.Size=size; p.Position=pos; p.Color=color
    p.Anchored=true; p.Material=material or Enum.Material.SmoothPlastic
    p.TopSurface=Enum.SurfaceType.Smooth; p.BottomSurface=Enum.SurfaceType.Smooth; p.Parent=parent or world
    return p
end
part("Meadow",Vector3.new(180,2,150),Vector3.new(0,-1,0),Color3.fromRGB(113,181,100),Enum.Material.Grass)
part("WindingPath",Vector3.new(18,.25,150),Vector3.new(0,.12,0),Color3.fromRGB(218,190,139),Enum.Material.Ground)
part("TownSquare",Vector3.new(58,.3,40),Vector3.new(-43,.16,-39),Color3.fromRGB(229,208,164),Enum.Material.Ground)
part("Pond",Vector3.new(28,.4,18),Vector3.new(49,.2,-42),Color3.fromRGB(72,164,205),Enum.Material.Glass)
for i=1,5 do part("SteppingStone",Vector3.new(5,.6,4),Vector3.new(36+i*5,.45,-42),Color3.fromRGB(165,166,151),Enum.Material.Slate) end
local function house(x,z,wall,roof)
    part("House",Vector3.new(18,12,15),Vector3.new(x,6,z),wall,Enum.Material.WoodPlanks)
    part("Roof",Vector3.new(21,2,18),Vector3.new(x,13,z),roof,Enum.Material.Slate)
    part("Door",Vector3.new(3,7,.5),Vector3.new(x,3.7,z-7.8),Color3.fromRGB(100,65,48),Enum.Material.Wood)
    part("Window",Vector3.new(4,4,.5),Vector3.new(x-5,7,z-7.8),Color3.fromRGB(152,220,235),Enum.Material.Glass)
end
house(-67,-43,Color3.fromRGB(245,211,153),Color3.fromRGB(192,100,83))
house(-25,-54,Color3.fromRGB(171,211,224),Color3.fromRGB(83,130,164))
for i=1,34 do
    local x=math.random(-82,82); local z=math.random(-68,68)
    if math.abs(x)>13 then
        part("TreeTrunk",Vector3.new(2.2,8,2.2),Vector3.new(x,4,z),Color3.fromRGB(112,77,51),Enum.Material.Wood)
        local crown=part("Canopy",Vector3.new(11,10,11),Vector3.new(x,11,z),Color3.fromRGB(math.random(65,105),math.random(145,185),math.random(75,110)),Enum.Material.Grass)
        crown.Shape=Enum.PartType.Ball
    end
end
local grass=part("WildGrass",Vector3.new(38,.35,27),Vector3.new(0,.18,49),Color3.fromRGB(65,145,75),Enum.Material.Grass)
grass.Transparency=.12; grass:SetAttribute("EncounterZone",true)
for i=1,18 do
    local x,z=math.random(-17,17),math.random(38,60)
    local blade=part("TallGrass",Vector3.new(.35,3.5,.35),Vector3.new(x,1.9,z),Color3.fromRGB(70,155,74),Enum.Material.Grass)
    blade.CFrame=blade.CFrame*CFrame.Angles(0,0,math.rad(math.random(-18,18)))
end
local npc=Instance.new("Model"); npc.Name="ProfessorFern"; npc.Parent=world
local torso=part("Torso",Vector3.new(3,4,1.5),Vector3.new(-43,3,-24),Color3.fromRGB(91,142,112),Enum.Material.SmoothPlastic,npc)
local head=part("Head",Vector3.new(2.5,2.5,2.5),Vector3.new(-43,6.2,-24),Color3.fromRGB(239,194,155),Enum.Material.SmoothPlastic,npc); head.Shape=Enum.PartType.Ball
local hair=part("Hair",Vector3.new(2.7,1,2.7),Vector3.new(-43,7.25,-24),Color3.fromRGB(76,61,48),Enum.Material.SmoothPlastic,npc); hair.Shape=Enum.PartType.Ball
part("LegL",Vector3.new(1.1,3,1.1),Vector3.new(-44,1.5,-24),Color3.fromRGB(65,78,104),Enum.Material.SmoothPlastic,npc)
part("LegR",Vector3.new(1.1,3,1.1),Vector3.new(-42,1.5,-24),Color3.fromRGB(65,78,104),Enum.Material.SmoothPlastic,npc)
local prompt=Instance.new("ProximityPrompt"); prompt.ActionText="Talk"; prompt.ObjectText="Professor Fern"; prompt.KeyboardKeyCode=Enum.KeyCode.E; prompt.HoldDuration=0; prompt.Parent=torso
npc.PrimaryPart=torso
local spawn=Instance.new("SpawnLocation"); spawn.Name="PlayerSpawn"; spawn.Size=Vector3.new(8,1,8); spawn.Position=Vector3.new(-43,1.2,-8); spawn.Anchored=true; spawn.Neutral=true; spawn.Color=Color3.fromRGB(255,221,128); spawn.Parent=world
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        task.wait(.25); local root=character:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame=CFrame.new(-43,5,-8) end
    end)
end)
