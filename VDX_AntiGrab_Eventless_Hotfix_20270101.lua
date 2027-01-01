-- VDX Anti Grab Eventless Hotfix (optional standalone fallback)
-- This is a client-only best-effort recovery, not a server-side override.
-- Use it as a temporary test with the main VDX Anti Grab toggle OFF.
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
if not player then return end

local env = _G
pcall(function()
    if type(getgenv) == "function" and type(getgenv()) == "table" then
        env = getgenv()
    end
end)
local key = "__VDX_ANTIGRAB_EVENTLESS_20270101"
local previous = env[key]
if type(previous) == "table" and type(previous.Stop) == "function" then
    pcall(previous.Stop)
end
local patch = {Active = true}
env[key] = patch

local elapsed, lastSend = 0, -math.huge
local lastSafe, lastSafeAt, safeChar = nil, -math.huge, nil
local savedHome, releasedAt, returnCount = nil, -math.huge, 0
local signals = {}

local function characterParts()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return nil end
    return char, hum, root
end

local function outboundCarry(char, hum)
    for _, name in ipairs({"Carrying", "IsCarrying", "HoldingPlayer"}) do
        if char:GetAttribute(name) == true or hum:GetAttribute(name) == true then
            return true
        end
    end
    return false
end

local function isHeld(char, hum, root)
    for _, name in ipairs({"Grabbed", "IsGrabbed", "BeingCarried", "Held"}) do
        if char:GetAttribute(name) == true or hum:GetAttribute(name) == true
            or player:GetAttribute(name) == true then return true end
    end
    for _, name in ipairs({"GrabbedByUserId", "CarriedByUserId", "HeldByUserId", "CarrierUserId"}) do
        for _, obj in ipairs({player, char, hum}) do
            local value = tonumber(obj:GetAttribute(name))
            if value and value > 0 and value ~= player.UserId then return true end
        end
    end
    if outboundCarry(char, hum) then return false end
    -- Main fallback: some games do not replicate their incoming grab event.
    return root.Anchored or hum.PlatformStand or (hum.Sit and hum.SeatPart == nil)
end

local cachedRemotes = {}
local function getRemote(name)
    local old = cachedRemotes[name]
    if old and old.Parent then return old end
    for _, obj in ipairs(RS:GetDescendants()) do
        if obj:IsA("RemoteEvent") and obj.Name == name then
            cachedRemotes[name] = obj
            return obj
        end
    end
    return nil
end

local function fire(name)
    local remote = getRemote(name)
    if not remote then return end
    pcall(function() remote:FireServer() end)
end

local function reset()
    lastSafe, lastSafeAt, safeChar = nil, -math.huge, nil
    savedHome, releasedAt, returnCount = nil, -math.huge, 0
end

signals[#signals + 1] = player.CharacterAdded:Connect(reset)
signals[#signals + 1] = RunService.Heartbeat:Connect(function(dt)
    if not patch.Active then return end
    elapsed += dt
    if elapsed < 0.05 then return end
    elapsed = 0
    local char, hum, root = characterParts()
    if not char then return end
    local now = os.clock()
    local held = isHeld(char, hum, root)
    if held and not outboundCarry(char, hum) then
        if not savedHome and safeChar == char and now - lastSafeAt <= 2 then
            savedHome = lastSafe
            returnCount = 0
        end
        releasedAt = -math.huge
        if now - lastSend >= 0.25 then
            lastSend = now
            fire("StopCarry")
            fire("DeclineRequest")
        end
        pcall(function()
            if root.Anchored then root.Anchored = false end
            if hum.PlatformStand then hum.PlatformStand = false end
            if hum.Sit and not hum.SeatPart then hum.Sit = false end
            if hum.WalkSpeed < 1 then hum.WalkSpeed = 16 end
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end)
        return
    end
    if savedHome then
        if releasedAt == -math.huge then releasedAt = now end
        local distance = (root.Position - savedHome.Position).Magnitude
        local moving = hum.MoveDirection.Magnitude > 0.1
        if now - releasedAt <= 1.1 and distance > 32 and not moving
            and returnCount < 2 then
            returnCount += 1
            pcall(function()
                char:PivotTo(savedHome * CFrame.new(0, 1.5, 0))
                root.AssemblyLinearVelocity = Vector3.zero
            end)
        elseif now - releasedAt > 1.1 or (moving and distance <= 18) then
            savedHome = nil
        end
    end
    if not savedHome and not hum.Sit and not hum.PlatformStand
        and not root.Anchored and hum.FloorMaterial ~= Enum.Material.Air
        and not outboundCarry(char, hum) then
        lastSafe, lastSafeAt, safeChar = char:GetPivot(), now, char
    end
end)

function patch.Stop()
    patch.Active = false
    for _, connection in ipairs(signals) do
        pcall(function() connection:Disconnect() end)
    end
    if env[key] == patch then env[key] = nil end
end
print("[VDX AntiGrab Eventless] optional fallback running (main Anti Grab should be OFF)")
return patch
