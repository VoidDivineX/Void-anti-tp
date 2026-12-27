-- VoidDivine V1 | KILL BOT TEST LAB (ROBLOX STUDIO / SERVER)
-- INSTALL in ServerScriptService of a Roblox experience YOU OWN.
-- This is an isolated NPC for testing your own anti-grab/combat defenses.
-- It NEVER selects or attacks random players; only the tester who spawned it.
-- No Kill Aura, hitbox expansion, exploit executor, or external loadstring.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PathfindingService = game:GetService("PathfindingService")

local ACCESS = {
    ["voidslayer88"] = true,
    ["kaximbojorge"] = true,
}
local REMOTE_NAME = "VoidDivineBotLabRemote"
local MODES = {
    Chase = {health=120, speed=15, damage=0, gap=1.00, reach=0},
    Duel = {health=160, speed=17, damage=9, gap=1.1, reach=4.4},
    Tank = {health=350, speed=12, damage=13, gap=1.6, reach=4.4},
}
local MAX_CHASE_RANGE = 95
local IDLE_DESPAWN_SECONDS = 120

local remote = ReplicatedStorage:FindFirstChild(REMOTE_NAME)
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = REMOTE_NAME
    remote.Parent = ReplicatedStorage
end
assert(remote:IsA("RemoteEvent"), REMOTE_NAME.." must be RemoteEvent")

local folder = workspace:FindFirstChild("VoidDivineBotLab")
if not folder then
    folder = Instance.new("Folder")
    folder.Name = "VoidDivineBotLab"
    folder.Parent = workspace
end
local active = {}
local generations = setmetatable({}, {__mode = "k"})
local lastCommand = setmetatable({}, {__mode="k"})

local function allowed(user)
    return ACCESS[user.Name:lower()] == true or (
        game.CreatorType == Enum.CreatorType.User and game.CreatorId == user.UserId
    )
end

local function reply(user, kind, message)
    if user.Parent == Players then
        remote:FireClient(user, kind, tostring(message))
    end
end

local function rootAndHum(model)
    local hum = model and model:FindFirstChildOfClass("Humanoid")
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if hum and hum.Health > 0 and root then return root, hum end
end

local function cleanup(user)
    local entry = active[user]
    active[user] = nil
    if entry then
        entry.alive = false
        if entry.model and entry.model.Parent then
            entry.model:Destroy()
        end
    end
end

local function spawnModel(user)
    local description = Instance.new("HumanoidDescription")
    local okay, model = pcall(function()
        return Players:CreateHumanoidModelFromDescriptionAsync(
            description, Enum.HumanoidRigType.R6
        )
    end)
    if not okay or not model then
        okay, model = pcall(function()
            return Players:CreateHumanoidModelFromDescription(
                description, Enum.HumanoidRigType.R6
            )
        end)
    end
    description:Destroy()
    if not okay or not model then return nil, "Could not create R6 bot rig" end
    local root, hum = rootAndHum(model)
    if not root or not hum then
        model:Destroy()
        return nil, "Bot rig missing Humanoid or HumanoidRootPart"
    end
    model.Name = "VoidDivine_KillBot_"..user.UserId
    hum.DisplayName = "VOID KILL BOT"
    hum.BreakJointsOnDeath = false
    model.Parent = folder
    local highlight = Instance.new("Highlight")
    highlight.Name = "BotOutline"
    highlight.Adornee = model
    highlight.FillTransparency = 0.80
    highlight.OutlineColor = Color3.fromRGB(255, 80, 80)
    highlight.FillColor = Color3.fromRGB(180, 30, 30)
    highlight.Parent = model
    pcall(function() root:SetNetworkOwner(nil) end)
    return model
end

local function hasLineOfSight(botRoot, targetRoot, botModel, targetModel)
    local ray = RaycastParams.new()
    ray.FilterType = Enum.RaycastFilterType.Exclude
    ray.FilterDescendantsInstances = {botModel, targetModel}
    local hit = workspace:Raycast(botRoot.Position,
        targetRoot.Position - botRoot.Position, ray)
    return not hit or hit.Instance:IsDescendantOf(targetModel)
end

local function runBot(user, entry)
    local botRoot, botHum = rootAndHum(entry.model)
    if not botRoot or not botHum then return end
    local lastHit = -math.huge
    local lastPath = -math.huge
    local nextPoint = nil
    local lastReport = -math.huge
    local lastActivity = os.clock()
    local token = entry
    while active[user] == token and entry.alive and botHum.Health > 0 do
        local now = os.clock()
        local char = user.Character
        local theirRoot, theirHum = rootAndHum(char)
        local cfg = MODES[entry.mode] or MODES.Chase

        if theirRoot and theirHum then
            local delta = theirRoot.Position - botRoot.Position
            local distance = delta.Magnitude
            if distance < MAX_CHASE_RANGE then
                lastActivity = now
                if distance > 4 then
                    -- The NPC follows the requesting tester only, never
                    -- other people. Replan occasionally to navigate obstacles.
                    if now-lastPath > 1.0 then
                        lastPath = now
                        local ok, path = pcall(function()
                            local p = PathfindingService:CreatePath({
                                AgentRadius=2,AgentHeight=5,AgentCanJump=true
                            })
                            p:ComputeAsync(botRoot.Position,theirRoot.Position)
                            return p
                        end)
                        if ok and path and path.Status == Enum.PathStatus.Success then
                            local points = path:GetWaypoints()
                            nextPoint = points[math.min(2,#points)]
                        else
                            nextPoint = nil
                        end
                    end
                    if nextPoint then
                        if nextPoint.Action == Enum.PathWaypointAction.Jump then
                            botHum.Jump = true
                        end
                        botHum:MoveTo(nextPoint.Position)
                    else
                        botHum:MoveTo(theirRoot.Position)
                    end
                else
                    botHum:MoveTo(botRoot.Position)
                end

                if cfg.damage > 0 and distance <= cfg.reach
                    and now-lastHit >= cfg.gap
                    and hasLineOfSight(botRoot,theirRoot,entry.model,char) then
                    -- SERVER-VALIDATED PVE CONTACT: only the tester,
                    -- only the configured damage/range/cooldown.
                    lastHit = now
                    theirHum:TakeDamage(cfg.damage)
                    reply(user,"hit","Bot attack: -" .. cfg.damage .. " HP")
                end
            else
                botHum:MoveTo(entry.origin)
            end
        end
        if now-lastReport >= 2.0 then
            lastReport = now
            reply(user,"status",entry.mode.." | Bot HP " ..
                math.floor(botHum.Health).."/"..math.floor(botHum.MaxHealth))
        end
        if now-lastActivity >= IDLE_DESPAWN_SECONDS then
            reply(user,"status","Bot stopped (idle timeout)")
            break
        end
        task.wait(0.25)
    end
    if active[user] == token then cleanup(user) end
end

local function startBot(user, mode)
    local cfg = MODES[mode]
    if not cfg then return reply(user,"error","Invalid bot mode") end
    local char = user.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 then
        return reply(user,"error","Spawn your character first")
    end
    cleanup(user)
    local thisGeneration = (generations[user] or 0) + 1
    generations[user] = thisGeneration
    local model, why = spawnModel(user)
    if not model then return reply(user,"error",why) end
    -- Creating a R6 rig can yield. STOP must cancel an in-flight spawn.
    if generations[user] ~= thisGeneration or user.Parent ~= Players then
        model:Destroy()
        return
    end
    local botRoot, botHum = rootAndHum(model)
    if not botRoot or not botHum then model:Destroy();return end
    botHum.MaxHealth = cfg.health
    botHum.Health = cfg.health
    botHum.WalkSpeed = cfg.speed
    local pos = root.Position - root.CFrame.LookVector*14
    local targetCFrame = CFrame.new(pos + Vector3.new(0,4,0))
    model:PivotTo(targetCFrame)
    local entry = {model=model,mode=mode,origin=targetCFrame.Position,alive=true}
    active[user]=entry
    botHum.Died:Connect(function()
        if active[user]==entry then
            reply(user,"status","Kill Bot defeated! Spawn again to retry.")
            cleanup(user)
        end
    end)
    reply(user,"status","Spawned "..mode.." Kill Bot. It targets ONLY you.")
    task.spawn(runBot,user,entry)
end

remote.OnServerEvent:Connect(function(user, command, mode)
    if not allowed(user) or type(command)~="string" then return end
    local now=os.clock()
    if now-(lastCommand[user] or -math.huge) < 0.35 then return end
    lastCommand[user]=now
    if command=="spawn" then
        startBot(user,mode)
    elseif command=="stop" then
        generations[user] = (generations[user] or 0) + 1
        cleanup(user)
        reply(user,"status","Kill Bot stopped")
    elseif command=="status" then
        local entry=active[user]
        reply(user,"status",entry and ("Active: "..entry.mode) or "No bot active")
    end
end)
Players.PlayerRemoving:Connect(function(user)
    generations[user] = (generations[user] or 0) + 1
    cleanup(user)
    lastCommand[user]=nil
    generations[user]=nil
end)
print("[VoidDivine V1] Kill Bot Studio test lab ready")
