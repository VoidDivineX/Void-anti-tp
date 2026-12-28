-- VoidDivine V1 | true knockback Forcefield (server side)
-- INSTALL in YOUR OWN Roblox experience:
-- Roblox Studio > ServerScriptService > Script, then paste this file.
-- Clients using VoidDivineV1_Premium.lua communicate through this remote.
-- Never install this in another creator's experience without permission.
--
-- This script is the authoritative part of the knockback: there is no
-- CarryRequest / EventTeleportEvent / coordinate-based teleport.
-- Edit the usernames below to choose who can use the feature.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CASTERS = {
    ["voidslayer88"] = true,
    ["kaximbojorge"] = true,
}
-- Always-safe accounts. Add additional friends here or set their
-- Player attribute "VoidDivineProtected" to true on the server.
local PROTECTED = {
    ["voidslayer88"] = true,
    ["kaximbojorge"] = true,
    ["cloudctut"] = true,
    ["jemyynew0"] = true,
}
local REMOTE_NAME = "VoidDivineForcefieldPush"
local MAX_RADIUS = 50
local MIN_RADIUS = 3
local GLOBAL_GAP = 0.22
local TARGET_GAP = 1.2
local PUSH_HORIZONTAL = 82
local PUSH_VERTICAL = 13

local remote = ReplicatedStorage:FindFirstChild(REMOTE_NAME)
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = REMOTE_NAME
    remote.Parent = ReplicatedStorage
end
assert(remote:IsA("RemoteEvent"), REMOTE_NAME .. " must be a RemoteEvent")

local lastGlobal = setmetatable({}, {__mode = "k"})
local lastTarget = setmetatable({}, {__mode = "k"})

local function result(caster, ok, message)
    if caster.Parent == Players then
        remote:FireClient(caster, ok, message)
    end
end

local function livingRoot(plr)
    local char = plr and plr.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or hum.Health <= 0 or not root
        or not root:IsA("BasePart") or root.Anchored then return nil end
    return root
end

remote.OnServerEvent:Connect(function(caster, target, requestedRadius)
    if not caster or caster.Parent ~= Players
        or not CASTERS[caster.Name:lower()] then return end
    if typeof(target) ~= "Instance" or not target:IsA("Player")
        or target.Parent ~= Players or target == caster then return end
    if PROTECTED[target.Name:lower()]
        or target:GetAttribute("VoidDivineProtected") == true then return end

    local radius = tonumber(requestedRadius)
    if not radius or radius ~= radius
        or radius < MIN_RADIUS or radius > MAX_RADIUS then
        result(caster, false, "invalid radius")
        return
    end
    local myRoot = livingRoot(caster)
    local theirRoot = livingRoot(target)
    if not myRoot or not theirRoot then return end

    local delta = theirRoot.Position - myRoot.Position
    local horizontal = Vector3.new(delta.X, 0, delta.Z)
    if delta.Magnitude > radius + 2 then return end
    if horizontal.Magnitude < 0.05 then
        horizontal = myRoot.CFrame.LookVector
        horizontal = Vector3.new(horizontal.X, 0, horizontal.Z)
    end
    if horizontal.Magnitude < 0.05 then return end

    local now = os.clock()
    if now - (lastGlobal[caster] or -math.huge) < GLOBAL_GAP then return end
    local cooldowns = lastTarget[caster]
    if not cooldowns then
        cooldowns = setmetatable({}, {__mode = "k"})
        lastTarget[caster] = cooldowns
    end
    if now - (cooldowns[target] or -math.huge) < TARGET_GAP then return end
    lastGlobal[caster], cooldowns[target] = now, now

    -- The server, never the requesting client, chooses force and direction.
    -- Physics must be applied on the server. The Humanoid can counteract a
    -- single impulse, so establish a brief, controlled outward velocity.
    local tookOwnership = false
    pcall(function()
        if theirRoot:CanSetNetworkOwnership() then
            theirRoot:SetNetworkOwner(nil)
            tookOwnership = true
        end
    end)
    local direction=horizontal.Unit
    local ok,why=pcall(function()
        local current=theirRoot.AssemblyLinearVelocity
        theirRoot.AssemblyLinearVelocity=Vector3.new(
            direction.X*PUSH_HORIZONTAL,
            math.max(current.Y,PUSH_VERTICAL),
            direction.Z*PUSH_HORIZONTAL
        )
        theirRoot:ApplyImpulse((direction*18 + Vector3.new(0,3,0))
            *theirRoot.AssemblyMass)
    end)
    if tookOwnership then
        task.delay(0.24,function()
            if theirRoot and theirRoot.Parent then
                pcall(function() theirRoot:SetNetworkOwnershipAuto() end)
            end
        end)
    end
    result(caster,ok,ok and ("pushed @"..target.Name)
        or ("physics rejected: "..tostring(why)))
end)
print("[VoidDivine V1 Forcefield] server physics push ready")