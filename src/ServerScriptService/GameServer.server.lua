local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Workspace=game:GetService("Workspace")
local Dex=require(ReplicatedStorage:WaitForChild("CreatureDex"))
local remotes=ReplicatedStorage:FindFirstChild("GameRemotes") or Instance.new("Folder")
remotes.Name="GameRemotes"; remotes.Parent=ReplicatedStorage
local function remote(name)
    local r=remotes:FindFirstChild(name) or Instance.new("RemoteEvent")
    r.Name=name; r.Parent=remotes; return r
end
local chooseStarter=remote("ChooseStarter")
local battleAction=remote("BattleAction")
local battleUpdate=remote("BattleUpdate")
local openStarter=remote("OpenStarter")
local notify=remote("Notify")
local profiles,battles,encounterLock={},{},{}
local function send(player,data) battleUpdate:FireClient(player,data) end
local function snapshot(b)
    return {type="State",playerCreature=b.playerCreature,wildCreature=b.wildCreature,playerHP=b.playerHP,playerMax=b.playerMax,wildHP=b.wildHP,wildMax=b.wildMax,moves=b.moves,message=b.message}
end
local function startBattle(player)
    if battles[player] or not profiles[player] then return end
    local wild=({"Mossnail","Zephyroo"})[math.random(1,2)]
    local c=Dex.Creatures[wild]
    local b={player=player,playerCreature=profiles[player].starter,wildCreature=wild,playerHP=profiles[player].hp,playerMax=Dex.Creatures[profiles[player].starter].MaxHP,wildHP=c.MaxHP,wildMax=c.MaxHP,moves=Dex.StarterMoves[profiles[player].starter],turn="player"}
    b.message="A wild "..wild.." appeared!"; battles[player]=b; send(player,snapshot(b))
end
local function damage(attacker,defender,moveName)
    local move=Dex.Moves[moveName]
    return math.max(3,math.floor(move.Power+Dex.Creatures[attacker].Attack*.55-Dex.Creatures[defender].Defense*.25+math.random(0,3)))
end
local function endBattle(player,won)
    local b=battles[player]; if not b then return end
    if won then profiles[player].wins=(profiles[player].wins or 0)+1 end
    send(player,{type="End",won=won,message=won and "Victory! Your creature earned experience." or "Your creature needs a rest. Try again!"})
    battles[player]=nil
end
chooseStarter.OnServerEvent:Connect(function(player,starter)
    if typeof(starter)~="string" or not Dex.Creatures[starter] or not Dex.StarterMoves[starter] or profiles[player] then return end
    profiles[player]={starter=starter,hp=Dex.Creatures[starter].MaxHP,wins=0}
    notify:FireClient(player,"You chose "..starter.."! Explore the meadow to find a wild creature.")
end)
battleAction.OnServerEvent:Connect(function(player,moveName)
    local b=battles[player]
    if not b or b.turn~="player" or typeof(moveName)~="string" then return end
    local allowed=false
    for _,m in ipairs(b.moves) do if m==moveName then allowed=true end end
    if not allowed or not Dex.Moves[moveName] then return end
    local dmg=damage(b.playerCreature,b.wildCreature,moveName)
    b.wildHP=math.max(0,b.wildHP-dmg); b.message=b.playerCreature.." used "..moveName.."! "..dmg.." damage!"
    send(player,{type="Attack",side="player",move=moveName,damage=dmg,message=b.message,playerHP=b.playerHP,playerMax=b.playerMax,wildHP=b.wildHP,wildMax=b.wildMax})
    if b.wildHP<=0 then task.delay(1.1,function() if battles[player]==b then endBattle(player,true) end); return end
    b.turn="wild"
    task.delay(1.35,function()
        if battles[player]~=b then return end
        local wildMove=Dex.WildMoves[math.random(1,#Dex.WildMoves)]
        local hit=damage(b.wildCreature,b.playerCreature,wildMove)
        b.playerHP=math.max(0,b.playerHP-hit); b.message=b.wildCreature.." used "..wildMove.."! "..hit.." damage!"
        send(player,{type="Attack",side="wild",move=wildMove,damage=hit,message=b.message,playerHP=b.playerHP,playerMax=b.playerMax,wildHP=b.wildHP,wildMax=b.wildMax})
        if b.playerHP<=0 then task.delay(1.1,function() if battles[player]==b then endBattle(player,false) end); return end
        b.turn="player"; task.delay(.65,function() if battles[player]==b then send(player,snapshot(b)) end end)
    end)
end)
local function hookWorld()
    local world=Workspace:WaitForChild("EmberwildWorld",20)
    if not world then warn("EmberwildWorld was not created."); return end
    local prompt=world:FindFirstChildWhichIsA("ProximityPrompt",true)
    if prompt then prompt.Triggered:Connect(function(player)
        if not profiles[player] then openStarter:FireClient(player)
        else notify:FireClient(player,"Your "..profiles[player].starter.." is ready. The tall grass is just south of town!") end
    end) end
    local grass=world:FindFirstChild("WildGrass")
    if grass then grass.Touched:Connect(function(hit)
        local character=hit:FindFirstAncestorOfClass("Model")
        local player=character and Players:GetPlayerFromCharacter(character)
        if not player or not profiles[player] or battles[player] or encounterLock[player] then return end
        encounterLock[player]=true; startBattle(player)
        task.delay(4,function() encounterLock[player]=nil end)
    end) end
end
task.spawn(hookWorld)
Players.PlayerRemoving:Connect(function(p) profiles[p]=nil; battles[p]=nil; encounterLock[p]=nil end)
