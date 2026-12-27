-- VoidDivine V1 • Premium UI + Whitelist Intro
-- Eleven toggles: Freeze, Auto Decline, Anti Grab, Anti Ragdoll, Auto Block,
-- TP Walk, God Mode, Anti Farm, Anti TP, Anti Void, Death TP. Plus Announcements.
-- PC Head UI: hover player + E, then press action keys; L toggles hub.
-- Per-player Freeze protection by UserId can be saved from the Head UI.
-- Fixes: grounded camera subject during God Mode, damage-confirmed Anti Farm
-- with verified attacker targeting, Defense Auto Block, V3-style player actions.
-- V3 protection functions are adapted to this standalone script. They are
-- client-side behavior and never guarantee invincibility or server authority.
-- Designed for Roblox interfaces; does not bypass anti-cheat or server checks.
-- Control choices and Freeze protected names are restored when supported. OFF stops its work.
-- Integrates the TFK source's EventTeleportEvent:FireServer(), GetUp recovery,
-- and VoidHub V3 M3.1 Auto Decline (adapted),
-- and CombatService.RF.y block calls; adds guards and reliable OFF cleanup.
-- Existing game servers decide whether those calls have any effect.
-- No anti-cheat bypass is included.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
if not player then return end

-- ============================================================
-- VOIDDIVINE V1 : CLIENT-SIDE ACCESS INTRO
-- Edit usernames in lowercase (UserIds are optional for your own game).
-- A client-only whitelist is a convenience gate, NOT secure access control;
-- games requiring actual authorization must validate on the server.
-- ============================================================
local AllowedUsers = {
    -- Script access: usernames are always stored in lowercase.
    ["kaximbojorge"] = true,
    ["voidslayer88"] = true,
    ["sunax111"] = true,          -- SUNAX111
    ["cloudctut"] = true,         -- CloudcTuT
    ["rip_xettri"] = true,        -- Rip_xettri
    ["suley596"] = true,          -- suley596
    ["jemyynew0"] = true,         -- Jemyynew0
    ["whost4y"] = true,           -- WhosT4y
    ["keylessdenim777"] = true,   -- Keylessdenim777
    ["mitsurii_678"] = true,      -- mitsurii_678
    ["tmkmakerloui"] = true,      -- TMKMakerloui
    ["freepalistine7845"] = true, -- freepalistine7845
}
local loginState = {}
do
local AllowedUserIds = {
    -- [123456789] = true,  -- Optional: add a stable Roblox UserId.
}
local authorized = AllowedUsers[player.Name:lower()] == true
    or AllowedUserIds[player.UserId] == true

local loginGuiParent = player:WaitForChild("PlayerGui")
local oldLogin = loginGuiParent:FindFirstChild("VoidDivineV1Intro")
if oldLogin then oldLogin:Destroy() end
local loginGui = Instance.new("ScreenGui")
loginGui.Name = "VoidDivineV1Intro"
loginGui.ResetOnSpawn = false
loginGui.IgnoreGuiInset = true
loginGui.DisplayOrder = 999
loginGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
loginGui.Parent = loginGuiParent
local loginShade = Instance.new("Frame")
loginShade.Name = "DimBackdrop"
loginShade.Size = UDim2.fromScale(1, 1)
loginShade.BackgroundColor3 = Color3.fromRGB(3, 4, 6)
loginShade.BackgroundTransparency = 0.08
loginShade.BorderSizePixel = 0
loginShade.Parent = loginGui
local loginCard = Instance.new("Frame")
loginCard.Name = "AccessCard"
loginCard.AnchorPoint = Vector2.new(0.5, 0.5)
loginCard.Position = UDim2.fromScale(0.5, 0.5)
loginCard.Size = UDim2.fromOffset(490, 354)
loginCard.BackgroundColor3 = Color3.fromRGB(12, 13, 16)
loginCard.BorderSizePixel = 0
loginCard.Parent = loginShade
local loginCorner = Instance.new("UICorner", loginCard)
loginCorner.CornerRadius = UDim.new(0, 15)
local loginBorder = Instance.new("UIStroke", loginCard)
loginBorder.Color = Color3.fromRGB(168, 172, 184)
loginBorder.Thickness = 1.35
local loginGradient = Instance.new("UIGradient", loginCard)
loginGradient.Rotation = 115
loginGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(29, 31, 36)),
    ColorSequenceKeypoint.new(0.43, Color3.fromRGB(15, 16, 19)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 6, 9))
})
local loginIcon = Instance.new("TextLabel")
loginIcon.Name = "Logo"
loginIcon.Position = UDim2.fromOffset(25, 26)
loginIcon.Size = UDim2.fromOffset(55, 55)
loginIcon.BackgroundColor3 = Color3.fromRGB(246, 246, 246)
loginIcon.Text = "V"
loginIcon.TextColor3 = Color3.fromRGB(9, 9, 11)
loginIcon.Font = Enum.Font.GothamBlack
loginIcon.TextSize = 29
loginIcon.Parent = loginCard
Instance.new("UICorner", loginIcon).CornerRadius = UDim.new(0, 14)
local logoGrad = Instance.new("UIGradient", loginIcon)
logoGrad.Color = ColorSequence.new(Color3.fromRGB(244, 244, 245), Color3.fromRGB(154, 155, 158))
logoGrad.Rotation = 25
local function loginLabel(text, x, y, w, h, size, color, font)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position = UDim2.fromOffset(x,y)
    l.Size = UDim2.fromOffset(w,h)
    l.Text = text
    l.TextSize = size
    l.Font = font or Enum.Font.Gotham
    l.TextColor3 = color
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = loginCard
    return l
end
loginLabel("VOID DIVINE", 94, 27, 340, 32, 26, Color3.fromRGB(250, 250, 251), Enum.Font.GothamBlack)
loginLabel("V1    /    V3-STYLE PRIVATE CONSOLE", 95, 59, 355, 17, 10, Color3.fromRGB(169, 174, 184), Enum.Font.GothamBold)
local loginDivider = Instance.new("Frame")
loginDivider.Position = UDim2.fromOffset(24, 103)
loginDivider.Size = UDim2.new(1, -48, 0, 1)
loginDivider.BackgroundColor3 = Color3.fromRGB(78, 80, 89)
loginDivider.BorderSizePixel = 0
loginDivider.Parent = loginCard
local loginStep = loginLabel("●  VERIFYING PRIVATE ACCESS", 27, 122, 435, 23, 13,
    Color3.fromRGB(204, 207, 214), Enum.Font.GothamBold)
local loginName = loginLabel("@" .. player.Name, 27, 155, 435, 27, 20,
    Color3.fromRGB(250, 250, 251), Enum.Font.GothamBold)
local loginHint = loginLabel("Checking script permissions...", 27, 195, 435, 21, 11,
    Color3.fromRGB(159, 162, 171), Enum.Font.Gotham)
local loginProgress = Instance.new("Frame")
loginProgress.Position = UDim2.fromOffset(27, 253)
loginProgress.Size = UDim2.new(1, -54, 0, 7)
loginProgress.BackgroundColor3 = Color3.fromRGB(51, 53, 60)
loginProgress.BorderSizePixel = 0
loginProgress.Parent = loginCard
Instance.new("UICorner", loginProgress).CornerRadius = UDim.new(1, 0)
local loginFill = Instance.new("Frame")
loginFill.Size = UDim2.fromScale(0, 1)
loginFill.BackgroundColor3 = Color3.fromRGB(249, 249, 250)
loginFill.BorderSizePixel = 0
loginFill.Parent = loginProgress
Instance.new("UICorner", loginFill).CornerRadius = UDim.new(1, 0)
local loginFooter = loginLabel("01  IDENTITY      /      02  MODULES      /      03  READY", 27, 295, 435, 19, 10,
    Color3.fromRGB(151, 154, 161), Enum.Font.GothamBold)
loginLabel("V1    •    PRIVATE BUILD    •    PC / MOUSE / KEYBOARD", 27, 322, 440, 14, 9,
    Color3.fromRGB(102, 106, 115), Enum.Font.GothamBold)
-- Two non-interactive accent rails frame the verified-access screen.
local accessTop = Instance.new("Frame")
accessTop.Position = UDim2.fromOffset(25, 0)
accessTop.Size = UDim2.new(1, -50, 0, 2)
accessTop.BackgroundColor3 = Color3.fromRGB(242, 244, 247)
accessTop.BorderSizePixel = 0
accessTop.Parent = loginCard
local accessRight = Instance.new("Frame")
accessRight.Position = UDim2.new(1, -3, 0, 103)
accessRight.Size = UDim2.new(0, 2, 0, 54)
accessRight.BackgroundColor3 = Color3.fromRGB(228, 231, 235)
accessRight.BorderSizePixel = 0
accessRight.Parent = loginCard
-- Header scanline: one short sweep, no permanent background thread.
local scanline = Instance.new("Frame")
scanline.Size = UDim2.fromOffset(66, 2)
scanline.Position = UDim2.fromOffset(25, 0)
scanline.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
scanline.BorderSizePixel = 0
scanline.Parent = loginCard
TweenService:Create(scanline, TweenInfo.new(1.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
    Position=UDim2.new(1, -92, 0, 0)
}):Play()
local loginStart = os.clock()
TweenService:Create(loginFill,
    TweenInfo.new(0.78, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    {Size = UDim2.fromScale(0.46, 1)}):Play()
-- Pulse the access card border subtly while modules initialize.
TweenService:Create(loginBorder,
    TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    {Transparency = 0.54}):Play()

if not authorized then
    loginStep.Text = "×  ACCESS DENIED  /  UNRECOGNIZED ACCOUNT"
    loginStep.TextColor3 = Color3.fromRGB(253, 145, 150)
    loginHint.Text = "Your account is not on the private script whitelist."
    loginFill.BackgroundColor3 = Color3.fromRGB(198, 82, 91)
    TweenService:Create(loginFill, TweenInfo.new(0.32),
        {Size = UDim2.fromScale(1, 1)}):Play()
    local leaveButton = Instance.new("TextButton")
    leaveButton.Position = UDim2.fromOffset(336, 293)
    leaveButton.Size = UDim2.fromOffset(125, 29)
    leaveButton.BackgroundColor3 = Color3.fromRGB(78, 35, 53)
    leaveButton.Text = "CLOSE"
    leaveButton.TextColor3 = Color3.fromRGB(255, 220, 226)
    leaveButton.TextSize = 11
    leaveButton.Font = Enum.Font.GothamBold
    leaveButton.Parent = loginCard
    Instance.new("UICorner", leaveButton).CornerRadius = UDim.new(0, 7)
    leaveButton.Activated:Connect(function() loginGui:Destroy() end)
    warn("[VoidDivine V1] Access denied: " .. player.Name .. " is not whitelisted.")
    return
end
loginStep.Text = "✓  VERIFIED ACCOUNT  /  ACCESS GRANTED"
loginStep.TextColor3 = Color3.fromRGB(248, 249, 251)
loginHint.Text = "Initializing V3-style modules, player controls and Head UI..."

loginState.gui = loginGui
loginState.step = loginStep
loginState.hint = loginHint
loginState.start = loginStart
loginState.fill = loginFill
loginState.card = loginCard
loginState.shade = loginShade
loginState.footer = loginFooter
loginState.border = loginBorder
end -- access intro setup; release temporary UI locals

-- PERSISTENT PREFERENCES (no network required, no extra permissions).
-- When readfile/writefile are available (some local Lua environments),
-- settings survive rejoining and running the script again. Normal Roblox
-- LocalScripts cannot access those APIs, so the fallback is this session.
-- Settings are per Roblox UserId and contain no secrets or auth tokens.
local SETTINGS_PATH = "VoidDivineV1_Settings_" .. tostring(player.UserId) .. ".json"
local SETTINGS_KEY = "__VOID_DIVINE_V1_PREFS_" .. tostring(player.UserId)
local sessionEnv = _G
pcall(function()
    if type(getgenv) == "function" and type(getgenv()) == "table" then
        sessionEnv = getgenv()
    end
end)
local settingsMode = "SESSION"
local savedConfig = {}
if type(sessionEnv[SETTINGS_KEY]) == "table" then
    savedConfig = sessionEnv[SETTINGS_KEY]
end
if type(readfile) == "function" then
    local ok, data = pcall(function() return readfile(SETTINGS_PATH) end)
    if ok and type(data) == "string" then
        local decoded, value = pcall(function() return HttpService:JSONDecode(data) end)
        if decoded and type(value) == "table" then savedConfig = value end
    end
end
if type(readfile) == "function" and type(writefile) == "function" then
    settingsMode = "FILE"
end
-- The old Kill Aura preferences are intentionally ignored (and not re-saved).
-- Announcement message is saved per account; the game validates broadcasts.
local announcementMessage = type(savedConfig.announcementMessage) == "string"
    and savedConfig.announcementMessage:sub(1, 180) or ""
savedConfig.bringTarget = type(savedConfig.bringTarget) == "string"
    and savedConfig.bringTarget:sub(1,100) or ""
savedConfig.favoriteOfferSeen = true  -- Legacy preference retained; prompt permanently off in this version.
-- New Head UI defaults ON once; after the user changes its toggle,
-- that explicit choice remains saved, including OFF.
if savedConfig.headUIPreferenceSet == true then
    savedConfig.headUIEnabled = savedConfig.headUIEnabled == true
else
    savedConfig.headUIEnabled = true
end
savedConfig.gymbanEnabled = savedConfig.gymbanEnabled == true
savedConfig.movementTarget = type(savedConfig.movementTarget)=="string"
    and savedConfig.movementTarget:sub(1,60) or ""
savedConfig.walkSpeed = math.clamp(math.floor(tonumber(savedConfig.walkSpeed) or 16),16,30)
local windowScale = math.clamp(tonumber(savedConfig.windowScale) or 1.0, 0.72, 1.28)
local activeTab = ({Dashboard=true,Freeze=true,Defense=true,Protection=true,Requests=true,Movement=true,Bring=true,Announcements=true,Settings=true})[savedConfig.activeTab]
    and savedConfig.activeTab or "Dashboard"
local saveSettings -- assigned below after settings are initialized

local alive = true
local enabled = {
    AutoDecline = false,
    Freeze = false,
    AntiGrab = false,
    AntiRagdoll = false,
    AutoBlock = false,
    TPWalk = false,
    WalkSpeed = false,
    Follow = false,
    Orbit = false,
    NoSlow = false,
    GodMode = false,
    AntiFarm = false,
    AntiTP = false,
    AntiVoid = false,
    DeathTP = false,
}
-- V3G29 guard shared by Auto Decline, Anti Grab and Anti Ragdoll.
-- An intentional outgoing Bring/INSTA/Gymban action must not be misread as
-- an incoming carry attack or canceled by the owner's own safety switches.
savedConfig.isOutboundActionActive = function() return false end
local restoredEnabled = {}
for key in pairs(enabled) do
    restoredEnabled[key] = type(savedConfig.enabled) == "table"
        and savedConfig.enabled[key] == true
end

-- Freeze SAFE LIST: case-insensitive substring match against both Roblox
-- username and DisplayName; numeric UserIds stay exact. Commas, spaces and
-- semicolons split filters. Example: "tmk OG Shadow" protects any match.
-- Loader-authorized accounts and the current account remain protected.
local safeInput = ""
local safeWords = {}
local safeIds = {}
local safeMatchesLabel
local function updateSafeList(value)
    safeInput = tostring(value or "")
    table.clear(safeWords)
    table.clear(safeIds)
    local seen = {}
    for word in safeInput:gmatch("[^,%s;]+") do
        word = word:gsub("^@", ""):lower()
        if word ~= "" and not seen[word] then
            seen[word] = true
            if word:match("^%d+$") then
                safeIds[word] = true
            else
                safeWords[#safeWords + 1] = word
            end
        end
    end
end
if type(savedConfig.safeInput) == "string" then
    updateSafeList(savedConfig.safeInput)
else
    updateSafeList("Jemyynew0 CloudcTuT kaximbojorge")
end

saveSettings = function()
    if not alive then return end
    local flags = {}
    for key, value in pairs(enabled) do flags[key] = value == true end
    local snapshot = {
        version = 5, enabled = flags, safeInput = safeInput,
        announcementMessage = announcementMessage, bringTarget = savedConfig.bringTarget,
        movementTarget = savedConfig.movementTarget,
        walkSpeed = savedConfig.walkSpeed,
        favoriteOfferSeen = savedConfig.favoriteOfferSeen == true,
        headUIEnabled = savedConfig.headUIEnabled,
        headUIPreferenceSet = savedConfig.headUIPreferenceSet == true,
        gymbanEnabled = savedConfig.gymbanEnabled,
        windowScale = windowScale,
        activeTab = activeTab,
    }
    sessionEnv[SETTINGS_KEY] = snapshot
    if settingsMode == "FILE" then
        local ok, why = pcall(function()
            writefile(SETTINGS_PATH, HttpService:JSONEncode(snapshot))
        end)
        if not ok then
            settingsMode = "SESSION"
            warn("[VoidDivine] File save unavailable; preferences kept for this session: " .. tostring(why))
        end
    end
end

local function protected(other)
    if typeof(other) ~= "Instance" or not other:IsA("Player") then return true end
    if other == player then return true end
    if AllowedUsers[other.Name:lower()] == true then return true end
    if safeIds[tostring(other.UserId)] then return true end
    local name = other.Name:lower()
    local display = other.DisplayName:lower()
    for _, fragment in ipairs(safeWords) do
        if name:find(fragment, 1, true) or display:find(fragment, 1, true) then
            return true
        end
    end
    return false
end

local function refreshSafeMatches()
    if not safeMatchesLabel or not safeMatchesLabel.Parent then return end
    local matches = {}
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and protected(other) then
            matches[#matches+1] = other.Name
        end
    end
    table.sort(matches)
    local shown = {}
    for i = 1, math.min(#matches, 4) do shown[#shown+1] = matches[i] end
    local suffix = (#matches > #shown) and (" +" .. tostring(#matches-#shown) .. " more") or ""
    safeMatchesLabel.Text = "  PROTECTED ONLINE: " .. tostring(#matches)
        .. (#matches > 0 and (" | " .. table.concat(shown, ", ") .. suffix) or " | No matches yet")
end

local function event(name)
    local found = ReplicatedStorage:FindFirstChild(name)
    return found and found:IsA("RemoteEvent") and found or nil
end
local function fire(name, ...)
    local remote = event(name)
    if not remote then return false end
    local args = table.pack(...)
    local ok = pcall(function()
        remote:FireServer(table.unpack(args, 1, args.n))
    end)
    return ok
end

local allConnections = {}
local featureConnections = {}
local function link(bucket, signal, callback)
    local c = signal:Connect(callback)
    table.insert(bucket, c)
    return c
end
local function disconnect(bucket)
    for _, c in ipairs(bucket) do pcall(function() c:Disconnect() end) end
    table.clear(bucket)
end
local function stopFeatureConnections(name)
    disconnect(featureConnections[name] or {})
    featureConnections[name] = nil
end
local function featureLink(name, signal, callback)
    if not featureConnections[name] then featureConnections[name] = {} end
    return link(featureConnections[name], signal, callback)
end

-- FREEZE: quicker complete coverage of eligible online players.
-- First pass sends ONE request to each eligible player before repeating.
-- Subsequent passes use the source's two-request style.
-- Up to 30 requests/sec with seven credits, not per-frame flooding.
-- The same ON toggle survives death; only the remote listener is reattached.
local freezeCursor = 0
local lastFreeze = -math.huge
local FREEZE_INTERVAL = 0.033
local FREEZE_BATCH = 10
local FREEZE_TARGET_GAP = 0.20
local FREEZE_REQUESTS_PER_TARGET = 2
local FREEZE_RATE = 30
local FREEZE_CREDIT_CAP = 7
local freezeCredits = FREEZE_CREDIT_CAP
local freezeBudgetAt = os.clock()
local freezeLastByPlayer = setmetatable({}, {__mode = "k"})
local freezeReached = setmetatable({}, {__mode = "k"})
local freezeCoverageLabel
local lastFreezeCoverageLabelAt = -math.huge

local function replenishFreezeCredits(now)
    freezeCredits = math.min(FREEZE_CREDIT_CAP,
        freezeCredits + math.max(0, now - freezeBudgetAt) * FREEZE_RATE)
    freezeBudgetAt = now
end

local function refreshFreezeCoverage(now, force)
    if not freezeCoverageLabel or not freezeCoverageLabel.Parent then return end
    now = now or os.clock()
    if not force and now - lastFreezeCoverageLabelAt < 0.50 then return end
    lastFreezeCoverageLabelAt = now
    local eligible, contacted = 0, 0
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and not protected(other) then
            eligible = eligible + 1
            if freezeReached[other] then contacted = contacted + 1 end
        end
    end
    freezeCoverageLabel.Text = "  REQUEST COVERAGE: " .. contacted .. "/" .. eligible
        .. " eligible players | " .. (enabled.Freeze and "ON" or "OFF")
        .. " (attempts only, not confirmed freezes)"
end

local function sendFreezeTarget(target, now)
    if not alive or not enabled.Freeze or protected(target)
        or target.Parent ~= Players then return false end
    now = now or os.clock()
    if now - (freezeLastByPlayer[target] or -math.huge) < FREEZE_TARGET_GAP then
        return false
    end
    local remote = event("CarryRequest")
    if not remote then return false end
    replenishFreezeCredits(now)
    if freezeCredits < 1 then return false end

    -- Contact every eligible player once before spending the budget on
    -- additional attempts. Never send to protected players.
    local requested = freezeReached[target] and FREEZE_REQUESTS_PER_TARGET or 1
    local succeeded = false
    freezeLastByPlayer[target] = now
    for _ = 1, requested do
        if not alive or not enabled.Freeze or protected(target)
            or target.Parent ~= Players or freezeCredits < 1 then break end
        freezeCredits = freezeCredits - 1
        local ok = pcall(function()
            remote:FireServer(target, 1, 0, 1, 0, 180, 0)
        end)
        succeeded = succeeded or ok
    end
    if succeeded then freezeReached[target] = true end
    return succeeded
end

local function freezeTick(now)
    if not alive or not enabled.Freeze then return end
    if now - lastFreeze < FREEZE_INTERVAL then return end
    lastFreeze = now
    replenishFreezeCredits(now)
    if freezeCredits < 1 then
        refreshFreezeCoverage(now)
        return
    end

    local eligible = {}
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and not protected(other) then
            eligible[#eligible + 1] = other
        end
    end
    local count = #eligible
    if count == 0 then
        freezeCursor = 0
        refreshFreezeCoverage(now)
        return
    end

    -- Priority to players not yet sent a request in this Freeze session.
    -- Cursor avoids restarting at the first user on each update.
    local examined, sent = 0, 0
    local pending = {}
    local startIndex = (freezeCursor % count) + 1
    -- Advance the starting point on every tick. Without this, the
    -- first few names can repeatedly consume the budget.
    freezeCursor = startIndex
    while examined < count do
        local idx = ((startIndex + examined - 1) % count) + 1
        local target = eligible[idx]
        if freezeReached[target] then
            pending[#pending + 1] = target
        elseif freezeCredits >= 1 and sent < FREEZE_BATCH then
            if sendFreezeTarget(target, now) then sent = sent + 1 end
        end
        examined = examined + 1
    end
    -- After initial contact, revisit players at the original two-send rate.
    for _, target in ipairs(pending) do
        if freezeCredits < 1 or sent >= FREEZE_BATCH then break end
        if sendFreezeTarget(target, now) then sent = sent + 1 end
    end
    refreshFreezeCoverage(now)
end

local function startFreeze()
    local function bindFreezeIncomingRemote()
        -- Rebind after respawn without creating a second Freeze heartbeat.
        stopFeatureConnections("FreezeIncoming")
        local remote=event("SendRequestGui")
        if remote then
            featureLink("FreezeIncoming",remote.OnClientEvent,function(requester)
                if not alive or not enabled.Freeze then return end
                if requester and requester:IsA("Player") then
                    sendFreezeTarget(requester,os.clock())
                end
            end)
        end
    end
    stopFeatureConnections("Freeze")
    stopFeatureConnections("FreezeIncoming")
    freezeCursor=0
    lastFreeze=-math.huge
    freezeCredits=FREEZE_CREDIT_CAP
    freezeBudgetAt=os.clock()
    lastFreezeCoverageLabelAt=-math.huge
    table.clear(freezeLastByPlayer)
    table.clear(freezeReached)
    bindFreezeIncomingRemote()
    -- Keep one heartbeat loop throughout death and respawn. Respawn does not
    -- alter enabled.Freeze or the remembered ON/OFF preference.
    featureLink("Freeze",player.CharacterAdded,function()
        if not alive or not enabled.Freeze then return end
        task.defer(function()
            if not alive or not enabled.Freeze then return end
            bindFreezeIncomingRemote()
            freezeCredits=FREEZE_CREDIT_CAP
            freezeBudgetAt=os.clock()
            freezeCursor=0
            lastFreeze=-math.huge
            -- Recheck everyone after the avatar respawns; do not retain stale
            -- success markers from before the death/respawn transition.
            table.clear(freezeReached)
            table.clear(freezeLastByPlayer)
            freezeTick(os.clock())
            refreshFreezeCoverage(os.clock(),true)
        end)
    end)
    featureLink("Freeze",RunService.Heartbeat,function()
        if alive and enabled.Freeze then freezeTick(os.clock()) end
    end)
    freezeTick(os.clock())
    refreshFreezeCoverage(os.clock(),true)
end

local function stopFreeze()
    stopFeatureConnections("Freeze")
    stopFeatureConnections("FreezeIncoming")
    lastFreeze=-math.huge
    freezeCursor=0
    freezeCredits=0
    freezeBudgetAt=os.clock()
    table.clear(freezeLastByPlayer)
    table.clear(freezeReached)
    refreshFreezeCoverage(os.clock(),true)
end

-- DEFENSE: server-validated protocol, with client-only fallback.
-- In a game you own, put VoidDivine_Recovery_Server.lua in ServerScriptService.
-- That server creates ReplicatedStorage.EventInviteSystem.EventTeleportEvent with a protocol marker.
-- The existing remote in an unrelated game is NOT called: its argument protocol is unknown.
local RECOVERY_REMOTE_NAME = "EventTeleportEvent"
local RECOVERY_PROTOCOL = "VoidDivineRecoveryV1"
local recoveryRemote, recoveryConnection
local ragdollTrip
local lastRecoveryWarning = -math.huge

local function getRecoveryRemote()
    if recoveryRemote and recoveryRemote.Parent
        and recoveryRemote:GetAttribute("VoidDivineRecoveryProtocol") == RECOVERY_PROTOCOL then
        return recoveryRemote
    end
    local container = ReplicatedStorage:FindFirstChild("EventInviteSystem")
    local candidate = container and container:FindFirstChild(RECOVERY_REMOTE_NAME)
    if not candidate or not candidate:IsA("RemoteEvent")
        or candidate:GetAttribute("VoidDivineRecoveryProtocol") ~= RECOVERY_PROTOCOL then
        return nil
    end
    recoveryRemote = candidate
    if recoveryConnection then recoveryConnection:Disconnect() end
    recoveryConnection = candidate.OnClientEvent:Connect(function(operation, ok, message)
        if not alive then return end
        if operation == "EightHitTripDone" or (operation == "EightHitTrip" and not ok) then
            ragdollTrip = nil
        end
        if operation == "AntiGrabEscape" or operation == "EightHitTrip"
            or operation == "EightHitTripDone" then
            if not ok then
                warn("[VoidDivine Lite] Server " .. tostring(operation) .. ": " .. tostring(message))
            else
                print("[VoidDivine Lite] " .. tostring(operation) .. ": " .. tostring(message))
            end
        end
    end)
    return recoveryRemote
end

local function requestRecovery(operation)
    local remote = getRecoveryRemote()
    if not remote then
        if os.clock() - lastRecoveryWarning > 10 then
            lastRecoveryWarning = os.clock()
            warn("[VoidDivine Lite] EventInviteSystem.EventTeleportEvent exists only with unknown protocol, or authorized recovery controller unavailable. " ..
                "Client-only recovery may be overridden by the game server.")
        end
        return false
    end
    return pcall(function() remote:FireServer(operation) end)
end

local function characterParts()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return nil end
    return char, hum, root
end

local function outgoingCarry(char, hum)
    for _, attr in ipairs({"Carrying", "IsCarrying", "HoldingPlayer"}) do
        if char:GetAttribute(attr) == true or hum:GetAttribute(attr) == true then
            return true
        end
    end
    return false
end

local function attachedToAnotherPlayer(char, root)
    -- This is checked only when the humanoid is restrained. A ragdoll alone
    -- is not proof that someone grabbed you.
    local ok, connected = pcall(function() return root:GetConnectedParts(true) end)
    if not ok then return false end
    for _, part in ipairs(connected) do
        if not part:IsDescendantOf(char) then
            local otherCharacter = part:FindFirstAncestorOfClass("Model")
            local other = otherCharacter and Players:GetPlayerFromCharacter(otherCharacter)
            if other and other ~= player then return true end
        end
    end
    return false
end

allConnections.grabReliability={signals={at=-math.huge,source="None",count=0},diagnostics={detected=0,requests=0,status="READY"}}
local function isHeld(char, hum, root)
    if outgoingCarry(char, hum) then return false end
    for _, attr in ipairs({"GrabbedByUserId", "CarriedByUserId", "HeldByUserId", "CarrierUserId"}) do
        for _, obj in ipairs({char, hum}) do
            local id = tonumber(obj:GetAttribute(attr))
            if id and id > 0 and id ~= player.UserId then return true end
        end
    end
    for _, attr in ipairs({"Grabbed", "IsGrabbed", "BeingCarried", "Held"}) do
        if char:GetAttribute(attr) == true or hum:GetAttribute(attr) == true then
            return true
        end
    end
    -- Some games don't replicate the grab weld or carrier attributes.
    -- A recent, client-directed grab event PLUS a real movement lock is
    -- stronger evidence than ragdoll or proximity alone.
    local state=hum:GetState()
    local locked=hum.PlatformStand or (hum.Sit and not hum.SeatPart)
        or root.Anchored or hum.WalkSpeed<1
        or state==Enum.HumanoidStateType.PlatformStanding
        or state==Enum.HumanoidStateType.Physics
    if locked and os.clock()-allConnections.grabReliability.signals.at <= 1.75 then return true end
    return (hum.PlatformStand or (hum.Sit and not hum.SeatPart))
        and attachedToAnotherPlayer(char, root)
end

-- VOIDHUB V3 Auto Decline+ M3.1: adapted from the real V3 branch.
-- Event-driven response, overlapping-request handling and short bounded rescue.
-- No remote calls while idle; no continuous per-frame remote spam.
-- This uses only the single existing VoidDivine Auto Decline toggle.
-- The server determines whether DeclineRequest/StopCarry succeeds.
local declineState = {
    requestEvents = 0, carryEvents = 0, promptEvents = 0,
    sends = 0, stops = 0, locks = 0, recoveries = 0,
    activeUntil = 0, overlapUntil = 0, lastIncoming = -math.huge,
    lastDecline = -math.huge, lastStop = -math.huge,
    lastPrompt = -math.huge, lastProactive = -math.huge,
    lastRescue = -math.huge, lockBudget = 0,
    locked = false, lastWalk = 16,
    eventTimes = {}, attackers = {},
}
local declineStatusLabel
local declineKnownRemotes = {}
local function resetDeclineState()
    local st = declineState
    st.activeUntil, st.overlapUntil = 0, 0
    st.lastIncoming, st.lastProactive = -math.huge, -math.huge
    st.lastRescue, st.lastPrompt = -math.huge, -math.huge
    st.lockBudget, st.locked = 0, false
    table.clear(st.eventTimes)
    table.clear(st.attackers)
end
local function declineRemote(name)
    local r = ReplicatedStorage:FindFirstChild(name, true)
    return r and r:IsA("RemoteEvent") and r or nil
end
local function sendDecline(now)
    if now - declineState.lastDecline < 0.08 then return false end
    local r = declineRemote("DeclineRequest")
    if not r then return false end
    declineState.lastDecline = now
    local ok = pcall(function() r:FireServer() end)
    if ok then declineState.sends = declineState.sends + 1 end
    return ok
end
local function sendStopCarry(now)
    if now - declineState.lastStop < 0.08 then return false end
    local r = declineRemote("StopCarry")
    if not r then return false end
    declineState.lastStop = now
    local ok = pcall(function() r:FireServer() end)
    if ok then declineState.stops = declineState.stops + 1 end
    return ok
end
local function refreshDeclineStatus()
    if declineStatusLabel and declineStatusLabel.Parent then
        declineStatusLabel.Text = string.format(
            "  V3 M3 | Requests %d | Carries %d | Prompts %d | Declined %d | Locks %d",
            declineState.requestEvents, declineState.carryEvents,
            declineState.promptEvents, declineState.sends, declineState.locks)
    end
end
local function markDeclinePressure(now, ...)
    local st = declineState
    for i = 1, select("#", ...) do
        local other = select(i, ...)
        if typeof(other) == "Instance" and other:IsA("Player")
            and other ~= player and other.Parent == Players then
            st.attackers[other.UserId] = now
        end
    end
    local overlapping = 0
    for id, timeSeen in pairs(st.attackers) do
        if now - timeSeen <= 3 then overlapping = overlapping + 1
        else st.attackers[id] = nil end
    end
    st.eventTimes[#st.eventTimes + 1] = now
    if #st.eventTimes > 3 then table.remove(st.eventTimes, 1) end
    while #st.eventTimes > 0 and now - st.eventTimes[1] > 1.5 do
        table.remove(st.eventTimes, 1)
    end
    local highPressure = overlapping >= 2 or #st.eventTimes >= 3
    if highPressure then st.overlapUntil = math.max(st.overlapUntil, now + 3.2) end
    st.activeUntil = math.max(st.activeUntil, now + (highPressure and 3.4 or 2.0))
    st.lockBudget = math.min(16, math.max(st.lockBudget, 3) + (highPressure and 5 or 2))
    if highPressure then st.lastProactive = -math.huge end
end
local function knownProtectedSender(...)
    -- Keep previous VoidDivine behavior when a single explicit requester is
    -- provided; unknown/empty payloads are handled rather than ignored.
    if select("#", ...) ~= 1 then return false end
    local other = select(1, ...)
    return typeof(other) == "Instance" and other:IsA("Player")
        and other ~= player and protected(other)
end
local function handleDeclineEvent(kind, ...)
    if not alive or not enabled.AutoDecline or savedConfig.isOutboundActionActive() then return end
    local char, hum = characterParts()
    if char and outgoingCarry(char, hum) then return end
    if knownProtectedSender(...) then return end
    local now = os.clock()
    local st = declineState
    if kind == "request" then st.requestEvents = st.requestEvents + 1
    elseif kind == "carry" then st.carryEvents = st.carryEvents + 1
    else st.promptEvents = st.promptEvents + 1 end
    st.lastIncoming = now
    markDeclinePressure(now, ...)
    if kind == "prompt" then
        local prompt = declineRemote("TogglePrompts")
        if prompt and now - st.lastPrompt >= 0.2 then
            st.lastPrompt = now
            pcall(function() prompt:FireServer(false) end)
        end
    end
    sendDecline(now)
    sendStopCarry(now)
    refreshDeclineStatus()
end
local function watchDeclineRemote(remote)
    if not alive or not enabled.AutoDecline
        or declineKnownRemotes[remote] or not remote:IsA("RemoteEvent") then return end
    local kind = remote.Name == "SendRequestGui" and "request"
        or (remote.Name == "CarryStarted" and "carry")
        or (remote.Name == "TogglePrompts" and "prompt")
    if not kind then return end
    declineKnownRemotes[remote] = true
    featureLink("AutoDecline", remote.OnClientEvent, function(...)
        if alive and enabled.AutoDecline then handleDeclineEvent(kind, ...) end
    end)
end
local function startAutoDecline()
    stopFeatureConnections("AutoDecline")
    table.clear(declineKnownRemotes)
    resetDeclineState()
    local _, hum = characterParts()
    declineState.lastWalk = (hum and hum.WalkSpeed > 1) and hum.WalkSpeed or 16
    for _, remote in ipairs(ReplicatedStorage:GetDescendants()) do
        watchDeclineRemote(remote)
    end
    featureLink("AutoDecline", ReplicatedStorage.DescendantAdded, watchDeclineRemote)
    refreshDeclineStatus()
end
local function stopAutoDecline()
    stopFeatureConnections("AutoDecline")
    table.clear(declineKnownRemotes)
    resetDeclineState()
    refreshDeclineStatus()
end
local function autoDeclineTick(now)
    if not alive or not enabled.AutoDecline or savedConfig.isOutboundActionActive() then return end
    local st = declineState
    local char, hum, root = characterParts()
    if not char or hum.SeatPart or outgoingCarry(char, hum) then return end
    local state = hum:GetState()
    local physicsLock = (state == Enum.HumanoidStateType.Physics
        or state == Enum.HumanoidStateType.PlatformStanding)
    local hardLock = (hum.WalkSpeed < 1 or hum.PlatformStand or root.Anchored)
    local suspicious = hardLock or physicsLock
    local recentIncoming = now - st.lastIncoming <= 1.1
    -- Eventless lock detection, but do not interpret ordinary ragdoll as a
    -- request unless an incoming event or strong movement lock is present.
    local stuck = suspicious and (recentIncoming or now <= st.activeUntil
        or st.locked or hum.WalkSpeed < 1 or root.Anchored)
    if stuck then
        if not st.locked then
            st.locked = true
            st.locks = st.locks + 1
            st.lockBudget = math.max(st.lockBudget, 7)
            st.activeUntil = math.max(st.activeUntil, now + 1.5)
            st.lastRescue = -math.huge
        end
    elseif not suspicious then
        st.locked, st.lockBudget = false, 0
        if now - st.lastIncoming > 0.25 then
            st.activeUntil = math.min(st.activeUntil, now)
        end
    end
    if (now <= st.activeUntil or st.locked) and suspicious then
        if hum.WalkSpeed < 1 then
            pcall(function() hum.WalkSpeed = math.max(8, st.lastWalk) end)
            st.recoveries = st.recoveries + 1
        elseif hum.WalkSpeed > 1 and not st.locked then
            st.lastWalk = hum.WalkSpeed
        end
        if hum.PlatformStand then pcall(function() hum.PlatformStand = false end) end
        if hum.Sit then pcall(function() hum.Sit = false end) end
        if root.Anchored then pcall(function() root.Anchored = false end) end
        if physicsLock then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end) end
    elseif hum.WalkSpeed > 1 and not st.locked then
        st.lastWalk = hum.WalkSpeed
    end
    -- Short follow-up only when an actual event or lock has been observed.
    if now <= st.activeUntil or st.locked then
        local interval = now <= st.overlapUntil and 0.11 or 0.14
        if now - st.lastProactive >= interval then
            st.lastProactive = now
            sendDecline(now)
            sendStopCarry(now)
        end
    end
    if st.locked and st.lockBudget > 0 and now - st.lastRescue >= 0.22 then
        st.lastRescue = now
        st.lockBudget = st.lockBudget - 1
        sendStopCarry(now)
    end
    refreshDeclineStatus()
end


local function recover(char, hum, root)
    pcall(function()
        root.Anchored = false
        hum.Sit = false
        hum.PlatformStand = false
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        local v = root.AssemblyLinearVelocity
        root.AssemblyLinearVelocity = Vector3.new(v.X, math.max(0, v.Y), v.Z)
    end)
end

-- SOURCE: ILOVESCRIPTS.txt, Anti Grab near lines 2087-2143.
-- It calls EventInviteSystem.EventTeleportEvent:FireServer() with ZERO arguments
-- after PlatformStand, and snaps back after a 0.2s delay.
-- Keep the exact no-argument call, but require stronger evidence of an
-- incoming grab to avoid triggering it on ragdoll or when carrying someone.
local function gameTeleportRemote()
    local system = ReplicatedStorage:FindFirstChild("EventInviteSystem")
    local remote = system and system:FindFirstChild("EventTeleportEvent")
    return remote and remote:IsA("RemoteEvent") and remote or nil
end

local checkpoint
local lastCheckpoint = 0
local lastGrabAction = -math.huge
local lastCorrection = -math.huge
local grabReturnUntil = 0
local grabCorrections = 0
local grabWasActive = false
local lastEventTeleport = -math.huge
local grabCorrectionAfter = 0
-- One pre-grab anchor is kept for the entire rescue and a brief release grace
-- period. The previous implementation stopped correcting on the same frame
-- the game cleared the Held/PlatformStand flag, missing delayed server snaps.
local grabReturnState = {
    home=nil, homeChar=nil, signalHome=nil, signalChar=nil,
    signalSavedAt=-math.huge, startedAt=-math.huge,
    releasedAt=-math.huge, escapeRequests=0,
}
function allConnections.grabReliability.status(message)
    allConnections.grabReliability.diagnostics.status=message
    if allConnections.grabReliability.statusLabel and allConnections.grabReliability.statusLabel.Parent then
        allConnections.grabReliability.statusLabel.Text="  ANTI GRAB: "..message
            .."  |  triggers "..allConnections.grabReliability.diagnostics.detected
            .."  |  requests "..allConnections.grabReliability.diagnostics.requests
    end
end
local function resetGrab()
    checkpoint, lastCheckpoint, lastGrabAction = nil, 0, -math.huge
    lastCorrection, grabReturnUntil, grabCorrections = -math.huge, 0, 0
    grabWasActive = false
    grabCorrectionAfter = 0
    grabReturnState.home, grabReturnState.homeChar = nil, nil
    grabReturnState.signalHome, grabReturnState.signalChar = nil, nil
    grabReturnState.signalSavedAt = -math.huge
    grabReturnState.startedAt, grabReturnState.releasedAt = -math.huge, -math.huge
    grabReturnState.escapeRequests = 0
    allConnections.grabReliability.signals.at=-math.huge
    allConnections.grabReliability.signals.source="None"
end

local function requestTFKAntiGrab(now)
    local remote = gameTeleportRemote()
    if not remote then
        warn("[VoidDivine Lite] EventInviteSystem.EventTeleportEvent missing")
        return false, false
    end
    if remote:GetAttribute("VoidDivineRecoveryProtocol") == RECOVERY_PROTOCOL then
        -- In an owned game using our server: use its validated escape command.
        return requestRecovery("AntiGrabEscape"), true
    end
    if now - lastEventTeleport < 0.75 then return false, false end
    lastEventTeleport = now
    -- EXACT TFK remote method and argument count, as found in uploaded file.
    -- The game's actual response cannot be verified from this call.
    local sent, err = pcall(function()
        remote:FireServer()
    end)
    if not sent then warn("[VoidDivine Lite] EventTeleportEvent call failed: " .. tostring(err)) end
    return sent, false
end

function allConnections.grabReliability.start()
    stopFeatureConnections("AntiGrabSignals")
    local known=setmetatable({}, {__mode="k"})
    local names={SendRequestGui=true,CarryStarted=true,Grabbed=true,
        BeingCarried=true,GrabbedGui=true,GrabRequestGui=true}
    local function watch(inst)
        if not inst:IsA("RemoteEvent") or not names[inst.Name] or known[inst] then return end
        known[inst]=true
        featureLink("AntiGrabSignals",inst.OnClientEvent,function(...)
            if not alive or not enabled.AntiGrab or savedConfig.isOutboundActionActive() then return end
            local char,hum=characterParts()
            if not char or outgoingCarry(char,hum) then return end
            -- The event was delivered to this client; never assume the
            -- sender is identified from an untyped payload.
            local signalNow=os.clock()
            -- Capture position at the INCOMING event, before a grab-induced
            -- snap. Prefer an earlier grounded checkpoint if already known.
            -- Never replace an origin belonging to an active rescue.
            if not grabReturnState.home and char==player.Character then
                local _,h,r=characterParts()
                if h and r then
                    if checkpoint and signalNow-lastCheckpoint<=4.0 then
                        grabReturnState.signalHome=checkpoint
                        grabReturnState.signalChar=char
                        grabReturnState.signalSavedAt=signalNow
                    elseif not h.Sit and not h.PlatformStand
                        and not r.Anchored and h.WalkSpeed>=1
                        and h.FloorMaterial~=Enum.Material.Air then
                        grabReturnState.signalHome=char:GetPivot()
                        grabReturnState.signalChar=char
                        grabReturnState.signalSavedAt=signalNow
                    end
                end
            end
            allConnections.grabReliability.signals.at=signalNow
            allConnections.grabReliability.signals.source=inst.Name
            allConnections.grabReliability.signals.count=allConnections.grabReliability.signals.count+1
            allConnections.grabReliability.status("INCOMING "..inst.Name.." / checking restraint")
        end)
    end
    for _,inst in ipairs(ReplicatedStorage:GetDescendants()) do watch(inst) end
    featureLink("AntiGrabSignals",ReplicatedStorage.DescendantAdded,watch)
    allConnections.grabReliability.status("ARMED / waiting for incoming grab")
end
function allConnections.grabReliability.stop()
    stopFeatureConnections("AntiGrabSignals")
    resetGrab()
    allConnections.grabReliability.status("OFF")
end

local function grounded(char, hum, root)
    if hum.Sit or hum.PlatformStand or root.Anchored
        or hum.FloorMaterial == Enum.Material.Air
        or root.Position.Y < workspace.FallenPartsDestroyHeight + 80 then
        return false
    end
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.FilterDescendantsInstances = {char}
    rayParams.IgnoreWater = true
    local hit = workspace:Raycast(root.Position + Vector3.new(0, 1, 0),
        Vector3.new(0, -8, 0), rayParams)
    return hit ~= nil and hit.Instance.CanCollide
end

local function updateCheckpoint(now)
    if ragdollTrip or savedConfig.isOutboundActionActive()
        or grabReturnState.home or now < grabReturnUntil
        or now - lastCheckpoint < 0.12 then return end
    local char, hum, root = characterParts()
    if not char or isHeld(char, hum, root) then return end
    if grounded(char, hum, root) then
        checkpoint = char:GetPivot()
        lastCheckpoint = now
    end
end

-- Anti Grab is distinct from Anti Farm, Auto Block and outbound player actions.
-- We never overwrite home during a grab. Correction works AFTER release too.
-- Limit snaps: no permanent character anchoring or walking-speed suppression.
local function antiGrabTick(now)
    if ragdollTrip then return end
    if savedConfig.isOutboundActionActive() then
        -- A deliberate Bring/TP must never fight a stale incoming-grab return.
        if grabReturnState.home then resetGrab() end
        return
    end
    local char,hum,root=characterParts()
    if not char then return end
    local held=isHeld(char,hum,root)
    local signal=allConnections.grabReliability.signals

    -- Some experiences expose CarryStarted/Grabbed only for a single frame,
    -- without persisting PlatformStand. Use an explicit incoming carry signal
    -- plus displacement from a pre-signal anchor as a conservative fallback.
    if not held and not grabReturnState.home and grabReturnState.signalHome
        and grabReturnState.signalChar==char and now-grabReturnState.signalSavedAt<=1.25
        and (signal.source=="CarryStarted" or signal.source=="Grabbed"
            or signal.source=="BeingCarried")
        and (root.Position-grabReturnState.signalHome.Position).Magnitude>=22
        and hum.MoveDirection.Magnitude<0.07 then
        held=true
        allConnections.grabReliability.status("INCOMING CARRY / position changed")
    end

    if not held and not grabReturnState.home and now>=grabReturnUntil then
        updateCheckpoint(now)
    end
    if held and (not grabReturnState.home or grabReturnState.homeChar~=char
        or now>=grabReturnUntil) then
        -- This is the ONLY time we choose the pre-grab destination. Do NOT
        -- re-capture it after a server warp or a repeated escape request.
        local origin
        if grabReturnState.signalChar==char and grabReturnState.signalHome
            and now-grabReturnState.signalSavedAt<=2.0 then
            origin=grabReturnState.signalHome
        elseif checkpoint and now-lastCheckpoint<=5.0 then
            origin=checkpoint
        end
        if not origin then
            allConnections.grabReliability.status("GRAB FOUND / no safe pre-grab location")
        else
            grabReturnState.home=origin
            grabReturnState.homeChar=char
            grabReturnState.startedAt=now
            grabReturnState.releasedAt=-math.huge
            grabReturnUntil=now+4.5
            grabCorrectionAfter=now+0.18
            grabCorrections=0
            grabReturnState.escapeRequests=0
            lastCorrection=-math.huge
            allConnections.grabReliability.diagnostics.detected=
                allConnections.grabReliability.diagnostics.detected+1
            allConnections.grabReliability.status("GRAB DETECTED / old position saved")
        end
    end

    if held and now-lastGrabAction>=0.86 and grabReturnState.escapeRequests<5 then
        lastGrabAction=now
        grabReturnState.escapeRequests=grabReturnState.escapeRequests+1
        -- Both work while Auto Block is ON; a blocked hit can still grab.
        fire("StopCarry")
        fire("DeclineRequest")
        local sent,controller=requestTFKAntiGrab(now)
        if sent then
            allConnections.grabReliability.diagnostics.requests=
                allConnections.grabReliability.diagnostics.requests+1
        end
        if not grabReturnState.home then
            allConnections.grabReliability.status("ESCAPE REQUEST / no return checkpoint")
        elseif sent then
            allConnections.grabReliability.status("ESCAPE REQUEST SENT / return armed")
        else
            allConnections.grabReliability.status("LOCAL ESCAPE / remote unavailable")
        end
    end

    if grabReturnState.home and grabReturnState.homeChar==char and now<grabReturnUntil then
        if not held and grabReturnState.releasedAt == -math.huge then
            grabReturnState.releasedAt=now
            -- The game may snap the player AFTER clearing Grabbed. Keep one
            -- short post-release window, but stop before normal walking.
            grabReturnUntil=math.min(grabReturnState.startedAt+5.0,now+1.85)
            grabCorrectionAfter=math.min(grabCorrectionAfter,now)
            allConnections.grabReliability.status("RELEASED / watching for delayed snap")
        end
        if not held and hum.MoveDirection.Magnitude>0.10 then
            -- Don't pull the player back after intentional WASD movement.
            grabReturnState.home,grabReturnState.homeChar=nil,nil
            grabReturnUntil=now
            allConnections.grabReliability.status("RETURN MONITOR ENDED / walking")
        elseif now>=grabCorrectionAfter
            and grabCorrections<7 and now-lastCorrection>=0.17
            and (root.Position-grabReturnState.home.Position).Magnitude>6.0 then
            grabCorrections=grabCorrections+1
            lastCorrection=now
            -- Try on both sides of release; server-authoritative positions
            -- may override this best-effort client correction.
            recover(char,hum,root)
            local desired=grabReturnState.home*CFrame.new(0,1.5,0)
            local ok=pcall(function()
                char:PivotTo(desired)
                root.AssemblyLinearVelocity=Vector3.zero
                root.AssemblyAngularVelocity=Vector3.zero
            end)
            allConnections.grabReliability.status((ok and "RETURN TO OLD PLACE "
                or "RETURN REQUEST FAILED ")..grabCorrections.."/7")
        end
    end
    if grabReturnState.home and (now>=grabReturnUntil or grabReturnState.homeChar~=char) then
        grabReturnState.home,grabReturnState.homeChar=nil,nil
        allConnections.grabReliability.status("RETURN WINDOW FINISHED / free movement")
    end
    grabWasActive=held
end

-- ANTI RAGDOLL: immediate GettingUp + fast 8-hit classroom round trip.
-- The uploaded TFK source did not include an eight-hit classroom trip;
-- this combines its get-up logic with the separately requested trip behavior.
-- Count real Humanoid.Health reductions (one event is not always one punch).
local CLASSROOM_HOLD = 0.12      -- time at classroom after observed arrival
local EVENT_TP_TIMEOUT = 0.48    -- wait for server to execute teleport
local HIT_WINDOW = 14
local HIT_THRESHOLD = 8
local hitTimes = {}
local ragdollToken = 0
local ragdollStatusLabel = nil
local ragdollLastNote = "Ready"
local lastTripAt = -math.huge

local function setRagdollStatus(message)
    ragdollLastNote = message
    if ragdollStatusLabel and ragdollStatusLabel.Parent then
        ragdollStatusLabel.Text = "HITS: " .. tostring(#hitTimes) .. "/8   |   " .. message
    end
    print("[VoidDivine Anti Ragdoll] " .. message)
end

local function findClassroom()
    for _, name in ipairs({"ClassroomSpawn", "ClassroomTeleport", "ClassroomDestination", "ClassroomSpawnLocation"}) do
        local part = workspace:FindFirstChild(name, true)
        if part and part:IsA("BasePart") then
            return part.CFrame * CFrame.new(0, 3, 0)
        end
    end
    return nil
end

local function returnFromTrip(trip)
    if not trip or trip.server or player.Character ~= trip.char
        or not trip.hum or trip.hum.Health <= 0 then return end
    pcall(function()
        trip.char:PivotTo(trip.returnTo)
        trip.root.AssemblyAngularVelocity = Vector3.zero
        trip.root.AssemblyLinearVelocity = Vector3.zero
    end)
    recover(trip.char, trip.hum, trip.root)
end

local function stopAntiRagdoll()
    stopFeatureConnections("RagdollSpawn")
    stopFeatureConnections("RagdollCharacter")
    table.clear(hitTimes)
    ragdollToken = ragdollToken + 1
    if ragdollTrip then
        if ragdollTrip.server then
            requestRecovery("CancelEightHitTrip")
        else
            returnFromTrip(ragdollTrip)
        end
    end
    ragdollTrip = nil
    setRagdollStatus("OFF / reset")
end

local function beginTrip()
    if not alive or not enabled.AntiRagdoll or ragdollTrip then return false end
    local char, hum, root = characterParts()
    if not char then
        setRagdollStatus("No living character; can't teleport")
        return false
    end
    local now = os.clock()
    if now - lastTripAt < 0.8 then return false end
    lastTripAt = now
    ragdollToken = ragdollToken + 1
    local token = ragdollToken
    local returnTo = root.CFrame
    -- If actually restrained/ragdolled, use a recent pre-hit checkpoint.
    if checkpoint and now - lastCheckpoint <= 2.0
        and (hum.PlatformStand or hum:GetState() == Enum.HumanoidStateType.Ragdoll
            or hum:GetState() == Enum.HumanoidStateType.Physics) then
        returnTo = checkpoint
    end

    -- For the user's own game, use the server-authorized eight-hit trip.
    local approved = getRecoveryRemote()
    if approved then
        ragdollTrip = {server = true}
        setRagdollStatus("Requesting validated 8-hit trip")
        if not requestRecovery("EightHitTrip") then
            ragdollTrip = nil
            setRagdollStatus("Server trip request failed")
            return false
        end
        task.delay(3, function()
            if alive and token == ragdollToken and ragdollTrip
                and ragdollTrip.server then
                ragdollTrip = nil
                setRagdollStatus("Server did not confirm trip")
            end
        end)
        return true
    end

    local eventRemote = gameTeleportRemote()
    local destination = findClassroom()
    if not eventRemote and not destination then
        setRagdollStatus("No EventTeleportEvent or ClassroomSpawn found")
        warn("[VoidDivine] No EventTeleportEvent or ClassroomSpawn part is available")
        return false
    end

    local trip = {server = false, char = char, hum = hum, root = root, returnTo = returnTo}
    ragdollTrip = trip
    local function valid()
        return alive and enabled.AntiRagdoll and ragdollToken == token
            and ragdollTrip == trip and player.Character == char
            and hum.Health > 0 and root.Parent ~= nil
    end

    task.spawn(function()
        if not valid() then return end
        -- The uploaded TFK uses this remote with ZERO arguments.
        -- It is a request only; the game server can ignore it.
        local movedToClassroom = false
        if eventRemote and eventRemote:GetAttribute("VoidDivineRecoveryProtocol") ~= RECOVERY_PROTOCOL then
            setRagdollStatus("8 hits: sending EventTeleportEvent")
            local sent, err = pcall(function() eventRemote:FireServer() end)
            if not sent then
                warn("[VoidDivine Anti Ragdoll] EventTeleportEvent error: " .. tostring(err))
            else
                local deadline = os.clock() + EVENT_TP_TIMEOUT
                while valid() and os.clock() < deadline do
                    if (root.Position - returnTo.Position).Magnitude > 12 then
                        movedToClassroom = true
                        break
                    end
                    task.wait(0.025)
                end
            end
        end

        if not valid() then return end
        if movedToClassroom then
            setRagdollStatus("Classroom TP seen: returning")
        elseif destination then
            setRagdollStatus("Local classroom trip (server may override)")
            recover(char, hum, root)
            local ok = pcall(function() char:PivotTo(destination) end)
            if not ok then setRagdollStatus("Local teleport failed") end
        else
            setRagdollStatus("Remote did not move character; server may reject")
            ragdollTrip = nil
            return
        end

        task.wait(CLASSROOM_HOLD)
        if not valid() then return end
        -- Bounded short return window, not a permanent teleport loop.
        for attempt = 1, 4 do
            if not valid() then return end
            returnFromTrip(trip)
            if (root.Position - returnTo.Position).Magnitude < 5 then break end
            task.wait(0.06)
        end
        if valid() then
            ragdollTrip = nil
            setRagdollStatus("Returned; ready for next 8 hits")
        end
    end)
    return true
end

local function startAntiRagdoll()
    stopAntiRagdoll()
    setRagdollStatus("ON; 8 separate HP drops needed")
    local function bind(char)
        stopFeatureConnections("RagdollCharacter")
        table.clear(hitTimes)
        local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 8)
        if not alive or not enabled.AntiRagdoll or not hum then return end
        local previous = hum.Health
        featureLink("RagdollCharacter", hum.HealthChanged, function(health)
            if not alive or not enabled.AntiRagdoll then return end
            if health > 0 and health < previous - 0.01 then
                local now = os.clock()
                table.insert(hitTimes, now)
                while #hitTimes > 0 and now - hitTimes[1] > HIT_WINDOW do
                    table.remove(hitTimes, 1)
                end
                setRagdollStatus("Damage event " .. tostring(#hitTimes) .. "/8")
                if #hitTimes >= HIT_THRESHOLD then
                    table.clear(hitTimes)
                    setRagdollStatus("8 registered: teleporting")
                    beginTrip() -- immediate: no extra 10Hz polling delay
                end
            end
            previous = health
        end)
        featureLink("RagdollCharacter", hum.StateChanged, function(_, state)
            if not alive or not enabled.AntiRagdoll or ragdollTrip then return end
            if state == Enum.HumanoidStateType.Ragdoll
                or state == Enum.HumanoidStateType.Physics
                or state == Enum.HumanoidStateType.FallingDown then
                local c, h, r = characterParts()
                if c == char and not isHeld(c, h, r) then recover(c, h, r) end
            end
        end)
        featureLink("RagdollCharacter", hum:GetPropertyChangedSignal("PlatformStand"), function()
            if not alive or not enabled.AntiRagdoll or ragdollTrip then return end
            local c, h, r = characterParts()
            if c == char and h.PlatformStand and not isHeld(c, h, r) then recover(c, h, r) end
        end)
    end
    featureLink("RagdollSpawn", player.CharacterAdded, bind)
    if player.Character then task.spawn(bind, player.Character) end
end

-- SOURCE: ILOVESCRIPTS.txt, Anti Ragdoll near lines 2179-2224.
-- Original checks PlatformStand/Physics/Ragdoll every Heartbeat and forces
-- GettingUp. This bounded 10Hz version keeps the behavior without a busy loop.
local lastRagdollGetUp = -math.huge
local function antiRagdollTick(now)
    if savedConfig.isOutboundActionActive() then return end
    if not alive or not enabled.AntiRagdoll or ragdollTrip
        or now - lastRagdollGetUp < 0.10 then return end
    local char, hum, root = characterParts()
    if not char or isHeld(char, hum, root) then return end
    local state = hum:GetState()
    if hum.PlatformStand or state == Enum.HumanoidStateType.Physics
        or state == Enum.HumanoidStateType.Ragdoll
        or state == Enum.HumanoidStateType.FallingDown then
        lastRagdollGetUp = now
        recover(char, hum, root)
    end
end

-- Reset state across respawns, so neither defense moves the next character.
link(allConnections, player.CharacterAdded, function()
    resetGrab()
    table.clear(hitTimes)
    ragdollToken = ragdollToken + 1
    ragdollTrip = nil
end)

-- SOURCE: ILOVESCRIPTS.txt, Auto Block near lines 2156-2169.
-- Keep RF.y:InvokeServer(true) every 1 second. Fix its original 'while true'
-- bug so toggling OFF stops new requests; release block once using false.
local lastBlock = 0
local blockInFlight = false
local blockEpoch = 0
local function blockRemote()
    local packages = ReplicatedStorage:FindFirstChild("Packages")
    local knit = packages and packages:FindFirstChild("Knit")
    local services = knit and knit:FindFirstChild("Services")
    local combat = services and services:FindFirstChild("CombatService")
    local rf = combat and combat:FindFirstChild("RF")
    local y = rf and rf:FindFirstChild("y")
    return y and y:IsA("RemoteFunction") and y or nil
end
local function requestBlock(value)
    local remote = blockRemote()
    if not remote then return end
    task.spawn(function()
        pcall(function() remote:InvokeServer(value == true) end)
    end)
end
local function autoBlockTick(now)
    if blockInFlight or now - lastBlock < 1.0 then return end
    local remote = blockRemote()
    if not remote then return end
    lastBlock = now
    blockInFlight = true
    local epoch = blockEpoch
    task.spawn(function()
        if alive and enabled.AutoBlock and epoch == blockEpoch then
            pcall(function() remote:InvokeServer(true) end)
        end
        blockInFlight = false
    end)
end

-- One shared 10Hz update for decline, grab/ragdoll recovery, and Auto Block.
local pulseConnection = nil
local lastPulse = 0
local function shouldPulse()
    return enabled.AutoDecline or enabled.AntiGrab or enabled.AntiRagdoll or enabled.AutoBlock
end
local function refreshPulse()
    if not alive then return end
    if shouldPulse() and not pulseConnection then
        lastPulse = 0
        pulseConnection = RunService.Heartbeat:Connect(function()
            if not alive then return end
            local now = os.clock()
            if now - lastPulse < (enabled.AntiGrab and 0.05 or 0.1) then return end
            lastPulse = now
            if enabled.AutoDecline then autoDeclineTick(now) end
            if enabled.AntiGrab then antiGrabTick(now)
            elseif enabled.AntiRagdoll then updateCheckpoint(now) end
            if enabled.AntiRagdoll then antiRagdollTick(now) end
            if enabled.AutoBlock then autoBlockTick(now) end
        end)
    elseif not shouldPulse() and pulseConnection then
        pulseConnection:Disconnect()
        pulseConnection = nil
    end
end

local V3Defense = {phase = "home", recoveryUntil = -math.huge}

-- V3-inspired outgoing teleport anchor: Bring / Bring All / Insta / Gymban /
-- Void / Jail / Locker share one home for a complete queued action.
-- Keep the user at that original position ONLY during active handoffs, then
-- release promptly. Continue monitoring for delayed, unexpected server snaps.
-- Client-only movement corrections are not guaranteed by the game server.
V3Defense.ActionReturn = (function()
    local active, watcher
    local lastResult = "IDLE"
    local EVENT_CENTER = Vector3.new(53.5, 4, 118.2)
    local MAX_CORRECTIONS = 3
    local WINDOW_SECONDS = 1.85
    local MIN_CORRECTION_GAP = 0.20
    local HOLD_AFTER_RELEASE = 0.32
    local SINGLE_HOLD_SECONDS = 0.32
    local MAX_HOLD_SECONDS = 20.0  -- never leave a lock alive indefinitely
    local api = {}

    local function endWatch()
        active = nil
        if watcher then watcher:Disconnect(); watcher = nil end
    end
    function api.stop() endWatch() end
    function api.isActive()
        return active ~= nil and os.clock() < active.untilAt
    end
    function api.isLocked()
        local state=active
        return state ~= nil and os.clock() < state.lockUntil
            and (state.holding or state.releasing)
    end
    function api.status() return lastResult end

    -- A batch token keeps the ORIGINAL pivot across every Bring All target.
    -- Nil token (for anti-farm counters) means a single short hold instead.
    function api.begin(reason, character, original, batchToken)
        if not alive or not character or character ~= player.Character
            or typeof(original) ~= "CFrame" then return false end
        local hum = character:FindFirstChildOfClass("Humanoid")
        local root = character:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health <= 0 then return false end
        local now = os.clock()
        local same = batchToken ~= nil and active
            and active.batchToken == batchToken
            and active.character == character and now < active.untilAt
        if same then
            active.reason=reason
            active.holding=true
            active.releasing=false
            active.lastActionAt=now
            active.untilAt=math.max(active.untilAt, now + WINDOW_SECONDS)
            active.lockUntil=math.min(active.hardDeadline,
                math.max(active.lockUntil, now + SINGLE_HOLD_SECONDS))
        else
            active = {
                reason=reason, character=character, root=root, hum=hum,
                batchToken=batchToken, original=original, offset=Vector3.zero,
                lastPos=root.Position, lastAt=now, startedAt=now,
                lastActionAt=now, untilAt=now+WINDOW_SECONDS,
                lockUntil=now+SINGLE_HOLD_SECONDS,
                hardDeadline=now+MAX_HOLD_SECONDS,
                holding=(batchToken ~= nil), releasing=(batchToken == nil),
                attempts=0, lastFixAt=-math.huge,
            }
        end
        lastResult=reason.." / anchored at original position"
        if watcher then return true end
        watcher=RunService.Heartbeat:Connect(function()
            local state=active
            if not state or not alive or state.character ~= player.Character
                or not state.root.Parent or state.hum.Health <= 0 then
                endWatch()
                return
            end
            local t=os.clock()
            if t>=state.untilAt then
                lastResult=state.reason.." / released; "..state.attempts
                    .." late snap correction(s)"
                endWatch()
                return
            end
            if t>=state.hardDeadline then
                state.holding=false
                state.releasing=false
            end
            local part,h=state.root,state.hum
            local pos=part.Position
            local locked=t < state.lockUntil
                and (state.holding or state.releasing)
                and t < state.hardDeadline
            if locked then
                -- Do NOT anchor the part or permanently modify WalkSpeed.
                -- Pin only during active outbound teleport handoffs.
                local home=state.original
                if (pos-home.Position).Magnitude > 0.25 then
                    pcall(function()
                        state.character:PivotTo(home)
                    end)
                end
                pcall(function()
                    part.AssemblyLinearVelocity=Vector3.zero
                    part.AssemblyAngularVelocity=Vector3.zero
                end)
                state.lastPos=part.Position
                state.lastAt=t
                return
            end
            -- Holding has expired, so restore normal free WASD movement.
            state.holding=false
            state.releasing=false
            local dt=math.clamp(t-state.lastAt,0,0.13)
            local before=state.original.Position+state.offset
            if (pos-before).Magnitude < 24 and not h.Sit and not h.SeatPart then
                local dir=h.MoveDirection
                local flat=Vector3.new(dir.X,0,dir.Z)
                if flat.Magnitude>0.08 then
                    local walkSpeed=enabled.TPWalk and 140 or math.max(0,h.WalkSpeed)
                    state.offset=state.offset+flat.Unit*walkSpeed*dt
                end
            end
            local expected=state.original.Position+state.offset
            local unexpected=(pos-expected).Magnitude
            local delta=(pos-state.lastPos).Magnitude
            local speed=enabled.TPWalk and 140 or math.max(16,h.WalkSpeed)
            local abrupt=dt>0 and delta>math.max(30,speed*dt+16)
            local nearClass=(pos-EVENT_CENTER).Magnitude<37
                and (expected-EVENT_CENTER).Magnitude>65
            local high=math.abs(pos.Y-expected.Y)>=95
            local delayed=unexpected>=90 and t-state.lastActionAt<=1.6
            if unexpected>=43 and (nearClass or abrupt or high or delayed)
                and state.attempts<MAX_CORRECTIONS
                and t-state.lastFixAt>=MIN_CORRECTION_GAP then
                state.attempts=state.attempts+1
                state.lastFixAt=t
                pcall(function()
                    if h.PlatformStand then h.PlatformStand=false end
                    if part.Anchored then part.Anchored=false end
                    state.character:PivotTo(CFrame.new(expected+Vector3.new(0,0.5,0))
                        * part.CFrame.Rotation)
                end)
                lastResult=state.reason.." / late return "
                    ..state.attempts.."/"..MAX_CORRECTIONS
                if type(api.onCorrection)=="function" then
                    pcall(api.onCorrection,lastResult)
                end
                pos=part.Position
            end
            state.lastPos=pos
            state.lastAt=t
        end)
        return true
    end

    function api.finish(batchToken)
        local state=active
        if not state or state.batchToken ~= batchToken then return end
        local now=os.clock()
        state.holding=false
        state.releasing=true
        state.lockUntil=math.min(state.hardDeadline,now+HOLD_AFTER_RELEASE)
        state.untilAt=math.max(state.untilAt,now+WINDOW_SECONDS)
        state.lastActionAt=now
        lastResult=state.reason.." / releasing position lock"
    end
    return api
end)()
savedConfig.isOutboundActionActive = V3Defense.ActionReturn.isActive

-- MOVEMENT: V3-style TP Walk, requested 140 studs/second.
-- Direction comes from Humanoid.MoveDirection (WASD); movement updates by dt.
-- Use a single Heartbeat listener while enabled; no leftover work when OFF.
-- Add only the difference above normal walk speed to approximate 140 total.
-- Server-authoritative game movement may correct or prevent the local shift.
local TP_WALK_SPEED = 140
local tpWalkConnection
local function stopTPWalk()
    if tpWalkConnection then
        tpWalkConnection:Disconnect()
        tpWalkConnection = nil
    end
end
local function startTPWalk()
    stopTPWalk()
    if not alive or not enabled.TPWalk then return end
    tpWalkConnection = RunService.Heartbeat:Connect(function(deltaTime)
        if not alive or not enabled.TPWalk then return end
        -- Follow / Orbit manage their own position and must not stack TP Walk.
        if enabled.Follow or enabled.Orbit then return end
        -- Do not conflict with 8-hit classroom recovery or incoming-grab returns.
        if ragdollTrip or grabWasActive or os.clock() < grabReturnUntil
            or V3Defense.phase == "sky" or os.clock() < V3Defense.recoveryUntil
            or V3Defense.ActionReturn.isLocked() then return end
        local char, hum, root = characterParts()
        if not char or not hum or not root or hum.Health <= 0 then return end
        if hum.Sit or hum.SeatPart or hum.PlatformStand or root.Anchored then return end
        if enabled.AntiGrab and isHeld(char, hum, root) then return end
        local direction = hum.MoveDirection
        local flat = Vector3.new(direction.X, 0, direction.Z)
        if flat.Magnitude < 0.05 then return end
        local defaultSpeed = math.max(0, hum.WalkSpeed)
        local boost = math.max(0, TP_WALK_SPEED - defaultSpeed)
        local dt = math.clamp(deltaTime, 0, 0.05)
        if dt <= 0 or boost <= 0 then return end
        local shift = flat.Unit * (boost * dt)
        pcall(function() root.CFrame = root.CFrame + shift end)
    end)
end

do
-- NO SLOW: a reversible, self-only movement-speed floor.
-- Restores native speed after a speed debuff, without fighting manual teleports,
-- carries, seated states or ragdoll recovery. Rebinds after every respawn.
-- The game server remains authoritative over real movement speed.
do
    local state = {
        link = nil, humanoid = nil, baseline = 16,
        lastSuppressed = nil, lastTick = 0, lastStatus = 0, repaired = 0,
    }
    local function stop()
        if state.link then
            state.link:Disconnect()
            state.link = nil
        end
        -- Stop overriding speed immediately. Let the game's next native
        -- speed update decide the new value; do not force a stale zero speed.
        state.humanoid = nil
        state.lastSuppressed = nil
    end
    V3Defense.NoSlow = {}
    function V3Defense.NoSlow.setEnabled(on)
        stop()
        if not on or not alive then return end
        state.baseline = 16
        state.lastTick = 0
        state.link = RunService.Heartbeat:Connect(function()
            if not alive or not enabled.NoSlow then return end
            local now = os.clock()
            if now - state.lastTick < 0.06 then return end
            state.lastTick = now
            local char, hum, root = characterParts()
            if not char or not hum or not root or hum.Health <= 0 then
                state.humanoid = nil
                state.lastSuppressed = nil
                return
            end
            if hum ~= state.humanoid then
                state.humanoid = hum
                state.baseline = enabled.WalkSpeed and savedConfig.walkSpeed
                    or math.max(16, hum.WalkSpeed)
                state.lastSuppressed = nil
            end
            if enabled.WalkSpeed then
                -- Walk Speed control always wins; its ceiling is exactly 30.
                state.baseline = savedConfig.walkSpeed
            end
            if hum.Sit or hum.SeatPart or hum.PlatformStand or root.Anchored
                or ragdollTrip or grabWasActive or now < grabReturnUntil
                or V3Defense.ActionReturn.isLocked()
                or V3Defense.phase == "sky"
                or now < V3Defense.recoveryUntil
                or (enabled.AntiGrab and isHeld(char,hum,root)) then
                return
            end
            local speed = hum.WalkSpeed
            -- Respect changes to legitimate faster movement settings.
            if speed > state.baseline and not enabled.WalkSpeed then
                state.baseline = speed
                state.lastSuppressed = nil
            elseif speed < state.baseline then
                state.lastSuppressed = speed
                pcall(function() hum.WalkSpeed = state.baseline end)
                state.repaired = state.repaired + 1
            end
            if now - state.lastStatus >= 0.75 then
                state.lastStatus = now
                if V3Defense.NoSlow.statusLabel
                    and V3Defense.NoSlow.statusLabel.Parent then
                    V3Defense.NoSlow.statusLabel.Text =
                        "NO SLOW: ON  |  SPEED FLOOR "
                        .. tostring(math.floor(state.baseline + 0.5))
                        .. "  |  DEBUFFS RESTORED " .. tostring(state.repaired)
                end
            end
        end)
    end
    function V3Defense.NoSlow.shutdown()
        stop()
    end
end

-- V3-inspired Movement: 4-stud rigid Follow, horizontal Orbit and WalkSpeed.
-- RenderStepped controls only the local avatar. All systems are reversible.
-- They do not grant authority to move another player on the server.
do
    local Move = {mode=nil, connection=nil, target=nil, targetStatus="IDLE",
        nextScan=0, orbitAngle=0, lastPaint=0,
        speedLink=nil, speedHumanoid=nil, originalSpeed=nil,
        lastAppliedSpeed=nil, speedLastAt=0}
    V3Defense.Movement = Move

    function Move.isActive()
        return (enabled.Follow or enabled.Orbit) and Move.connection~=nil
    end
    function Move.status(message)
        Move.targetStatus=message
        if Move.statusLabel and Move.statusLabel.Parent then
            Move.statusLabel.Text="MOVEMENT: "..message
        end
    end
    function Move.resolvePlayer()
        local query=tostring(savedConfig.movementTarget or "")
            :match("^%s*(.-)%s*$"):gsub("^@",""):lower()
        if query=="" or query=="all" then
            return nil,"Enter one target player (not ALL)"
        end
        local exact,matching={},{}
        for _,candidate in ipairs(Players:GetPlayers()) do
            if candidate~=player then
                local user=candidate.Name:lower()
                local display=candidate.DisplayName:lower()
                if user==query or display==query then
                    exact[#exact+1]=candidate
                elseif user:find(query,1,true) or display:find(query,1,true) then
                    matching[#matching+1]=candidate
                end
            end
        end
        local list=(#exact>0) and exact or matching
        if #list==0 then return nil,"Player not found: "..query end
        if #list>1 then return nil,"Several matches: use full username" end
        return list[1]
    end
    local function stopMotion()
        if Move.connection then Move.connection:Disconnect(); Move.connection=nil end
        Move.mode=nil
        Move.target=nil
        Move.status("IDLE / movement stopped")
    end
    local function beginMotion(mode)
        if not alive or not enabled[mode] then return end
        stopMotion()
        Move.mode=mode
        Move.nextScan=0
        Move.orbitAngle=0
        Move.lastPaint=0
        Move.status(mode:upper().." / looking for player")
        Move.connection=RunService.RenderStepped:Connect(function(dt)
            if not alive or Move.mode~=mode or not enabled[mode] then return end
            local t=os.clock()
            if t>=Move.nextScan then
                Move.nextScan=t+0.30
                local nextPlayer,reason=Move.resolvePlayer()
                if nextPlayer~=Move.target then
                    Move.target=nextPlayer
                    if nextPlayer then
                        local char=player.Character
                        local myRoot=char and char:FindFirstChild("HumanoidRootPart")
                        local otherRoot=nextPlayer.Character
                            and nextPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if myRoot and otherRoot then
                            local off=myRoot.Position-otherRoot.Position
                            Move.orbitAngle=math.atan2(off.Z,off.X)
                        end
                    end
                end
                if not Move.target then Move.status(mode:upper().." / "..tostring(reason)) end
            end
            local other=Move.target
            if not other or other.Parent~=Players then return end
            local theirChar=other.Character
            local theirRoot=theirChar and theirChar:FindFirstChild("HumanoidRootPart")
            local theirHum=theirChar and theirChar:FindFirstChildOfClass("Humanoid")
            if not theirRoot or not theirHum or theirHum.Health<=0 then
                if t-Move.lastPaint>1.0 then
                    Move.lastPaint=t
                    Move.status(mode:upper().." / target respawning")
                end
                return
            end
            local char,hum,root=characterParts()
            if not char or not hum or not root or hum.Health<=0 then return end
            if root.Anchored or hum.Sit or hum.SeatPart or hum.PlatformStand
                or ragdollTrip or grabWasActive or t<grabReturnUntil
                or V3Defense.phase=="sky" or t<V3Defense.recoveryUntil
                or V3Defense.ActionReturn.isActive()
                or (enabled.AntiGrab and isHeld(char,hum,root)) then return end
            local goal
            if mode=="Follow" then
                -- V3 FH1: four studs behind target; same target-relative facing.
                goal=theirRoot.CFrame*CFrame.new(0,0,4)
            else
                -- Keep a horizontal circular orbit around the selected player.
                Move.orbitAngle=(Move.orbitAngle+math.clamp(dt,0,0.06)*1.75)%(math.pi*2)
                local center=theirRoot.Position
                local pos=center+Vector3.new(math.cos(Move.orbitAngle)*7,0,
                    math.sin(Move.orbitAngle)*7)
                local look=Vector3.new(center.X,pos.Y,center.Z)
                goal=CFrame.lookAt(pos,look)
            end
            if (root.Position-goal.Position).Magnitude>0.03 then
                pcall(function() char:PivotTo(goal) end)
            end
            if t-Move.lastPaint>0.85 then
                Move.lastPaint=t
                Move.status(mode:upper().." / @"..other.Name
                    ..(mode=="Follow" and " / behind 4 studs" or " / radius 7"))
            end
        end)
    end
    function Move.setMode(mode,on)
        if on then
            beginMotion(mode)
        elseif Move.mode==mode then
            stopMotion()
        end
    end
    function Move.targetChanged()
        Move.target=nil
        Move.nextScan=0
    end
    local function stopSpeed()
        if Move.speedLink then Move.speedLink:Disconnect(); Move.speedLink=nil end
        local hum=Move.speedHumanoid
        if hum and hum.Parent and Move.originalSpeed~=nil
            and Move.lastAppliedSpeed~=nil
            and math.abs(hum.WalkSpeed-Move.lastAppliedSpeed)<0.05 then
            pcall(function() hum.WalkSpeed=Move.originalSpeed end)
        end
        Move.speedHumanoid=nil
        Move.originalSpeed=nil
        Move.lastAppliedSpeed=nil
        Move.speedLastAt=0
    end
    local function applySpeed()
        local hum=Move.speedHumanoid
        if not hum or not hum.Parent or not enabled.WalkSpeed then return end
        local speed=math.clamp(tonumber(savedConfig.walkSpeed) or 16,16,30)
        if math.abs(hum.WalkSpeed-speed)>0.05 then
            pcall(function() hum.WalkSpeed=speed end)
        end
        Move.lastAppliedSpeed=speed
    end
    function Move.setSpeed(on)
        stopSpeed()
        -- Rebind No Slow to the new speed floor (or restored normal speed)
        -- so switching Walk Speed OFF never leaves No Slow pinning 30.
        if enabled.NoSlow and V3Defense.NoSlow then
            V3Defense.NoSlow.setEnabled(true)
        end
        if not on or not alive then return end
        Move.speedLink=RunService.Heartbeat:Connect(function()
            if not alive or not enabled.WalkSpeed then return end
            local t=os.clock()
            if t-Move.speedLastAt<0.12 then return end
            Move.speedLastAt=t
            local char,hum,root=characterParts()
            if not char or not hum or not root or hum.Health<=0 then
                Move.speedHumanoid=nil
                Move.originalSpeed=nil
                Move.lastAppliedSpeed=nil
                return
            end
            if hum~=Move.speedHumanoid then
                Move.speedHumanoid=hum
                Move.originalSpeed=hum.WalkSpeed
                Move.lastAppliedSpeed=nil
            end
            if hum.Sit or hum.SeatPart or hum.PlatformStand or root.Anchored
                or ragdollTrip or grabWasActive or t<grabReturnUntil
                or V3Defense.ActionReturn.isLocked() or V3Defense.phase=="sky"
                or t<V3Defense.recoveryUntil
                or (enabled.AntiGrab and isHeld(char,hum,root)) then return end
            applySpeed()
        end)
    end
    function Move.speedChanged()
        savedConfig.walkSpeed=math.clamp(
            math.floor(tonumber(savedConfig.walkSpeed) or 16),16,30)
        if enabled.WalkSpeed then applySpeed() end
        -- No Slow must not restore a previous, higher walk-speed setting.
        if enabled.NoSlow and V3Defense.NoSlow then
            V3Defense.NoSlow.setEnabled(true)
        end
    end
    function Move.shutdown()
        stopMotion()
        stopSpeed()
    end
end

-- V3 DEFENSE ADAPTATIONS (V337 / V3G15 behavioral basis)
-- V3's God Mode pulses sky position (1,400,0) after confirmed HP loss.
-- V3's Anti Farm / Counter TP is damage-confirmed and avoids speculative
-- attack attribution. This adaptation sends a bounded counter only when
-- the attacker is identified, with walking-preserving return aftercare.
-- Anti TP avoids overriding manual walking and standard movement; Anti Void
-- keeps a recently grounded recovery spot. Server rules remain authoritative.

local v3Rescue = {
    safe=nil, safeAt=-math.huge, prev=nil, prevAt=0,
    lastHit=-math.huge, hitAnchor=nil, lastAttacker=nil, hits=0, counterAttempts=0,
    lastCounterAt=-math.huge, lastRecovery=-math.huge,
    lastRecoveryKind="Ready", total=0, lastSample=0,
}
local V3_CLASSROOM = Vector3.new(50.6816, 3.7, 117.8504)
local function v3SetStatus(message)
    v3Rescue.lastRecoveryKind = message
    if V3Defense.v3StatusLabel and V3Defense.v3StatusLabel.Parent then
        V3Defense.v3StatusLabel.Text = "  DEFENSE: " .. message .. "  |  returns "
            .. tostring(v3Rescue.total)
    end
end
local godHome, godChar, godRoot, godHum = nil, nil, nil, nil
local godToken, godHits, godHops = 0, 0, 0
local godUntil = -math.huge
local godLastHop = -math.huge
local godForce = false
local godAwayAt, godWalkDirection = 0, Vector3.zero
local godCameraProxy, godCameraSubject, godCameraMode
local godCameraLastGround
local function godCameraRelease()
    local cam = workspace.CurrentCamera
    if cam and godCameraProxy and cam.CameraSubject == godCameraProxy then
        local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.Parent then
            pcall(function()
                cam.CameraType = godCameraMode or Enum.CameraType.Custom
                cam.CameraSubject = humanoid
            end)
        elseif godCameraSubject and godCameraSubject.Parent then
            pcall(function()
                cam.CameraType = godCameraMode or Enum.CameraType.Custom
                cam.CameraSubject = godCameraSubject
            end)
        end
    end
    if godCameraProxy then pcall(function() godCameraProxy:Destroy() end) end
    godCameraProxy, godCameraSubject, godCameraMode = nil, nil, nil
    godCameraLastGround = nil
end
local function godCameraTrack(position)
    local cam = workspace.CurrentCamera
    if not cam or not position then return end
    if not godCameraProxy or not godCameraProxy.Parent then
        local proxy = Instance.new("Part")
        proxy.Name="VoidDivineV1GroundCameraProxy"
        proxy.Anchored=true; proxy.Transparency=1
        proxy.CanCollide=false; proxy.CanTouch=false; proxy.CanQuery=false
        proxy.Size=Vector3.new(0.2,0.2,0.2)
        proxy.Parent=workspace
        godCameraProxy=proxy
        godCameraSubject=cam.CameraSubject
        godCameraMode=cam.CameraType
    end
    godCameraLastGround=position
    godCameraProxy.CFrame=CFrame.new(position + Vector3.new(0,1.6,0))
    if cam.CameraSubject ~= godCameraProxy then
        pcall(function()
            cam.CameraType=Enum.CameraType.Custom
            cam.CameraSubject=godCameraProxy
        end)
    end
end
local GOD_V3_TARGET = Vector3.new(1,400,0)
local GOD_V3_HOLD = 0.075
local GOD_V3_GAP = 0.10
local GOD_V3_HIT_WINDOW = 1.0

local function godStatus(message)
    if V3Defense.godStatusLabel and V3Defense.godStatusLabel.Parent then
        V3Defense.godStatusLabel.Text = "  GOD MODE: " .. message .. " | hits "
            .. tostring(godHits) .. " | hops " .. tostring(godHops)
    end
end
local function godRestore()
    if V3Defense.phase ~= "sky" then return end
    local home, char, root, hum = godHome, godChar, godRoot, godHum
    V3Defense.phase = "home"
    godHome = nil
    if not home or not char or char ~= player.Character
        or not root or not root.Parent or not hum or hum.Health <= 0 then return end
    local elapsed = math.clamp(os.clock()-godAwayAt, 0, GOD_V3_HOLD+0.04)
    local expectedWalk = enabled.TPWalk and 140 or math.max(0,hum.WalkSpeed)
    local move = godWalkDirection * math.min(140, expectedWalk) * elapsed
    local ground = home.Position + Vector3.new(move.X,0,move.Z)
    pcall(function() char:PivotTo(CFrame.new(ground)*home.Rotation) end)
    if godCameraProxy then godCameraTrack(ground) end
end
local function stopGodMode()
    godToken = godToken + 1
    godForce = false
    if V3Defense.godForceButton and V3Defense.godForceButton.Parent then
        V3Defense.godForceButton.Text = "FORCE MODE  /  OFF"
        V3Defense.godForceButton.BackgroundColor3 = Color3.fromRGB(45,46,50)
        V3Defense.godForceButton.TextColor3 = Color3.fromRGB(242,243,244)
    end
    godRestore()
    godCameraRelease()
    godUntil = -math.huge
    stopFeatureConnections("GodMode")
    stopFeatureConnections("GodModeCharacter")
    godStatus("OFF")
end
local function godHop(now)
    if V3Defense.phase == "sky" or now - godLastHop < GOD_V3_GAP then return end
    if ragdollTrip or grabWasActive or now < grabReturnUntil
        or now < V3Defense.recoveryUntil
        or V3Defense.ActionReturn.isActive() then return end
    local char,hum,root=characterParts()
    if not char or hum.Sit or hum.PlatformStand or root.Anchored
        or hum.Health <= 0 then return end
    godChar,godHum,godRoot = char,hum,root
    godHome = char:GetPivot()
    godCameraTrack(godHome.Position)
    godLastHop, godAwayAt = now, now
    godWalkDirection = hum.MoveDirection
    V3Defense.phase = "sky"
    godHops = godHops + 1
    local token = godToken
    pcall(function()
        char:PivotTo(CFrame.new(GOD_V3_TARGET) * godHome.Rotation)
    end)
    godStatus(godForce and "FORCE ACTIVE" or "HIT RESPONSE ACTIVE")
    task.delay(GOD_V3_HOLD, function()
        if token ~= godToken then return end
        godRestore()
    end)
end
local function startGodMode()
    stopGodMode()
    if not alive or not enabled.GodMode then return end
    godHits, godHops = 0,0
    godStatus("ARMED / waiting for actual health loss")
    local function bindCharacter(char)
        stopFeatureConnections("GodModeCharacter")
        local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid",8)
        if not alive or not enabled.GodMode or not hum then return end
        local previous = hum.Health
        featureLink("GodModeCharacter",hum.HealthChanged,function(current)
            if not alive or not enabled.GodMode or player.Character ~= char then return end
            if current > 0 and current < previous - 0.01 then
                godHits = godHits + 1
                godUntil = os.clock() + GOD_V3_HIT_WINDOW
                godStatus("HIT CONFIRMED / ACTIVE")
            end
            previous = current
        end)
    end
    featureLink("GodMode",player.CharacterAdded,function(char)
        godRestore()
        godCameraRelease()
        godUntil=-math.huge
        godForce=false
        if V3Defense.godForceButton and V3Defense.godForceButton.Parent then
            V3Defense.godForceButton.Text = "FORCE MODE  /  OFF"
        end
        task.spawn(bindCharacter,char)
    end)
    if player.Character then task.spawn(bindCharacter,player.Character) end
    featureLink("GodMode",RunService.Heartbeat,function()
        if not alive or not enabled.GodMode then return end
        local now=os.clock()
        if V3Defense.phase == "sky" then
            if now-godAwayAt >= GOD_V3_HOLD then godRestore() end
            return
        end
        if godForce or now <= godUntil then
            godHop(now)
        elseif godCameraProxy then
            godCameraRelease()
        end
    end)
    -- When the physical character is in the sky, the local view remains at
    -- its grounded location. Track a single proxy across repeated pulses.
    featureLink("GodMode",RunService.RenderStepped,function()
        if not alive or not enabled.GodMode or not godCameraProxy then return end
        local ground
        if V3Defense.phase=="sky" and godHome then
            local elapsed=math.clamp(os.clock()-godAwayAt,0,GOD_V3_HOLD+0.04)
            local speed=enabled.TPWalk and 140 or math.max(0, godHum and godHum.WalkSpeed or 16)
            ground=godHome.Position + godWalkDirection * speed * elapsed
        else
            local char=player.Character
            local root=char and char:FindFirstChild("HumanoidRootPart")
            ground=root and root.Position or godCameraLastGround
        end
        godCameraTrack(ground)
    end)
end

local function v3ValidReturn(char, hum, root, now)
    return char and hum and root and hum.Health > 0
        and not ragdollTrip and not grabWasActive
        and now > grabReturnUntil and V3Defense.phase ~= "sky"
        and not hum.Sit and not hum.SeatPart
end
local function v3Return(kind, now, checkpointToUse)
    if now - v3Rescue.lastRecovery < 1.25 then return false end
    local char,hum,root = characterParts()
    if not v3ValidReturn(char,hum,root,now) or not checkpointToUse then return false end
    if (root.Position-checkpointToUse.Position).Magnitude < 8 then return false end
    v3Rescue.lastRecovery=now
    v3Rescue.total=v3Rescue.total+1
    V3Defense.recoveryUntil=now+0.42
    pcall(function()
        if hum.PlatformStand or root.Anchored then recover(char,hum,root) end
        char:PivotTo(checkpointToUse * CFrame.new(0, 1.5, 0))
        root.AssemblyLinearVelocity=Vector3.new(0,0,0)
    end)
    v3SetStatus(kind .. " / local return requested")
    return true
end
local function v3ResetRecovery()
    v3Rescue.safe=nil
    v3Rescue.safeAt=-math.huge
    v3Rescue.prev=nil
    v3Rescue.prevAt=0
    v3Rescue.lastHit=-math.huge
    v3Rescue.hitAnchor=nil
    v3Rescue.lastSample=0
    V3Defense.recoveryUntil=-math.huge
end
local function v3RecoveryTick(now)
    if now - v3Rescue.lastSample < 0.045 then return end
    v3Rescue.lastSample=now
    if V3Defense.Movement and V3Defense.Movement.isActive() then
        -- Follow/Orbit are intentional self moves; don't interpret as a forced TP.
        v3Rescue.prev=nil
        return
    end
    if V3Defense.phase == "sky" or ragdollTrip or grabWasActive
        or V3Defense.ActionReturn.isActive()
        or now <= grabReturnUntil or now < V3Defense.recoveryUntil then
        v3Rescue.prev=nil
        return
    end
    local char,hum,root=characterParts()
    if not char or not hum or not root or hum.Health<=0 then
        v3Rescue.prev=nil
        return
    end
    local pos=root.Position
    local move = hum.MoveDirection.Magnitude
    local previous,prevAt=v3Rescue.prev,v3Rescue.prevAt
    local elapsed=now-prevAt
    local moved=previous and (pos-previous).Magnitude or 0
    local recentSafe=v3Rescue.safe and now-v3Rescue.safeAt <= 4.0

    -- V3 Anti Void: only rescue a real downward fall relative to a grounded
    -- checkpoint, avoiding ordinary jumping and planned movement.
    if enabled.AntiVoid and recentSafe and root.AssemblyLinearVelocity.Y < -28 then
        local lostHeight=v3Rescue.safe.Position.Y-pos.Y
        if lostHeight >= 85 or (pos.Y < workspace.FallenPartsDestroyHeight+80
            and lostHeight >= 20) then
            if v3Return("ANTI VOID",now,v3Rescue.safe) then
                v3Rescue.prev=nil
                return
            end
        end
    end
    if previous and elapsed>0.005 and elapsed<0.27
        and moved>=70 and recentSafe and move<0.05 then
        local state=hum:GetState()
        local locked=hum.PlatformStand or root.Anchored
            or state==Enum.HumanoidStateType.Physics
            or state==Enum.HumanoidStateType.Ragdoll
        local classroom=(pos-V3_CLASSROOM).Magnitude<37
            and (v3Rescue.safe.Position-V3_CLASSROOM).Magnitude>70
        local farmHit=enabled.AntiFarm and now-v3Rescue.lastHit<1.5
        local farmAnchor=v3Rescue.hitAnchor or v3Rescue.safe
        if farmHit and (locked or classroom) then
            if v3Return("ANTI FARM / damage-correlated",now,farmAnchor) then
                v3Rescue.prev=nil
                return
            end
        elseif enabled.AntiTP and (locked or classroom) then
            if v3Return("ANTI TP / forced snap",now,v3Rescue.safe) then
                v3Rescue.prev=nil
                return
            end
        end
    end
    v3Rescue.prev=pos
    v3Rescue.prevAt=now
    -- Walking fast must remain possible: do not save unsafe midair/lock states
    -- as safe checkpoints, and never force a return merely due to movement.
    if grounded(char,hum,root) and not isHeld(char,hum,root)
        and now-v3Rescue.lastRecovery>0.6 then
        v3Rescue.safe=char:GetPivot()
        v3Rescue.safeAt=now
    end
end
-- V3-style Anti Farm: target identification is damage-correlated only.
-- A character creator/attacker tag is preferred; otherwise a UNIQUE player
-- with a recent, explicitly named combat animation within 16 studs is used.
-- Never counter an arbitrary nearest person based only on proximity.
local farmStrikeHistory=setmetatable({}, {__mode="k"})
local farmMonitored=setmetatable({}, {__mode="k"})
local farmTargetHistory={}
local farmNearbyHistory=setmetatable({}, {__mode="k"})
local farmNearSampleAt=-math.huge
-- Separate combat signals from verified damage. Auto Block may prevent all
-- HP loss, so a nearby swing is ONLY a possible blocked attack, not a hit.
V3Defense.FarmTelemetry={
    nearbySwings=0, possibleBlocks=0, lastSwingAt=-math.huge,
    pending=0, lastRenderAt=-math.huge, statusLabel=nil,
}
function V3Defense.FarmTelemetry.render(force)
    local telemetry=V3Defense.FarmTelemetry
    local now=os.clock()
    if not force and now-telemetry.lastRenderAt<0.10 then return end
    telemetry.lastRenderAt=now
    local label=telemetry.statusLabel
    if not label or not label.Parent then return end
    if not enabled.AntiFarm then
        label.Text="ANTI FARM: OFF  |  Enable to monitor real HP loss and attack signals"
        return
    end
    local char=player.Character
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    local hp=hum and math.floor(hum.Health*10+0.5)/10 or 0
    local maxHp=hum and math.floor(hum.MaxHealth*10+0.5)/10 or 0
    label.Text=("ANTI FARM: HP %s/%s | HITS %d | NEARBY SWINGS %d | POSSIBLE BLOCKS %d %s")
        :format(tostring(hp),tostring(maxHp),v3Rescue.hits,
            telemetry.nearbySwings,telemetry.possibleBlocks,
            enabled.AutoBlock and "| AUTO BLOCK ON" or "| AUTO BLOCK OFF")
end
local function farmSampleNearby(now)
    -- Nearby snapshots are refreshed quickly even while Auto Block is active;
    -- HP confirmation is handled independently by HealthChanged events.
    local interval=enabled.AutoBlock and 0.025 or 0.045
    if not enabled.AntiFarm or now-farmNearSampleAt < interval then return end
    farmNearSampleAt=now
    local own=player.Character
    local root=own and own:FindFirstChild("HumanoidRootPart")
    if not root then return end
    for _,other in ipairs(Players:GetPlayers()) do
        if other~=player and other.Character then
            local theirRoot=other.Character:FindFirstChild("HumanoidRootPart")
            if theirRoot then
                local distance=(theirRoot.Position-root.Position).Magnitude
                if distance <= 25 then
                    farmNearbyHistory[other]={at=now,distance=distance}
                end
            end
        end
    end
end
local function farmPlayerFromValue(raw)
    if typeof(raw)=="Instance" then
        if raw:IsA("Player") then return raw end
        if raw:IsA("Model") then return Players:GetPlayerFromCharacter(raw) end
        if raw:IsA("BasePart") then
            local character=raw:FindFirstAncestorOfClass("Model")
            return character and Players:GetPlayerFromCharacter(character) or nil
        end
    end
    if type(raw)=="number" or (type(raw)=="string" and tonumber(raw)) then
        return Players:GetPlayerByUserId(tonumber(raw))
    end
    if type(raw)=="string" then
        for _,other in ipairs(Players:GetPlayers()) do
            if other.Name:lower()==raw:lower() then return other end
        end
    end
    return nil
end
local function farmTaggedAttacker(char, hum)
    local root=char and char:FindFirstChild("HumanoidRootPart")
    for _,obj in ipairs({hum,char,root,player}) do
        if obj then
            for _,name in ipairs({"creator","Creator","LastAttacker","Attacker",
                "DamageSource","LastHitBy","CombatAttacker","LastDamager",
                "Damager","HitBy","AttackingPlayer","LastDamageBy"}) do
                local tag=obj:FindFirstChild(name)
                if tag and tag:IsA("ObjectValue") then
                    local other=farmPlayerFromValue(tag.Value)
                    if other and other~=player then return other end
                elseif tag and (tag:IsA("IntValue") or tag:IsA("StringValue")) then
                    local other=farmPlayerFromValue(tag.Value)
                    if other and other~=player then return other end
                end
                local attribute=obj:GetAttribute(name)
                if attribute~=nil then
                    local other=farmPlayerFromValue(attribute)
                    if other and other~=player then return other end
                end
            end
            for _,name in ipairs({"LastAttackerUserId","AttackerUserId","LastHitUserId",
                "LastDamagerUserId","DamageDealerUserId","HitByUserId"}) do
                local other=farmPlayerFromValue(obj:GetAttribute(name))
                if other and other~=player then return other end
            end
        end
    end
end
local FARM_ATTACK_WORDS={"punch","jab","swing","attack","strike","kick",
    "slash","melee","uppercut","hook","combo","barrage","m1","m2","smash","brawl"}
local function farmLooksLikeStrike(track)
    local name=tostring(track.Name or ""):lower()
    if name=="" then return false end
    for _,word in ipairs({"idle","walk","run","dance","emote","block","parry","equip"}) do
        if name:find(word,1,true) then return false end
    end
    for _,word in ipairs(FARM_ATTACK_WORDS) do
        if name:find(word,1,true) then return true end
    end
    -- V3 also observes action-priority animations when their names are
    -- generic. These are *candidates* only; unique close-range correlation
    -- AND actual HP damage are still required to identify an attacker.
    local p=track.Priority
    local action = p==Enum.AnimationPriority.Action
        or p==Enum.AnimationPriority.Action2
        or p==Enum.AnimationPriority.Action3
        or p==Enum.AnimationPriority.Action4
    -- An animation's Length may be 0 at the moment AnimationPlayed fires.
    -- Keep that initial event; still require recent proximity + HP damage
    -- before treating the candidate as a confirmed attacker.
    return action and track.Looped==false
        and (track.Length==0 or (track.Length>0.10 and track.Length<=2.0))
end
local function farmNearestVerifiedStriker(now,root)
    if not root then return end
    local possible={}
    for _,other in ipairs(Players:GetPlayers()) do
        if other~=player and other.Character and other.Parent==Players then
            local r=other.Character:FindFirstChild("HumanoidRootPart")
            local h=other.Character:FindFirstChildOfClass("Humanoid")
            local near=farmNearbyHistory[other]
            local nearNow=r and (r.Position-root.Position).Magnitude<=22
            local nearAtHit=near and now-near.at<=1.45 and near.distance<=23
            if r and h and h.Health>0 and (nearNow or nearAtHit) then
                local recent=farmStrikeHistory[other]
                local striking=recent and now-recent<=1.65 and now-recent>=-0.12
                if not striking then
                    local animator=h:FindFirstChildOfClass("Animator")
                    if animator then
                        local ok,tracks=pcall(function()
                            return animator:GetPlayingAnimationTracks()
                        end)
                        if ok and tracks then
                            for _,track in ipairs(tracks) do
                                if track.IsPlaying and farmLooksLikeStrike(track) then
                                    striking=true
                                    farmStrikeHistory[other]=now
                                    break
                                end
                            end
                        end
                    end
                end
                if striking then possible[#possible+1]=other end
            end
        end
    end
    -- Never invent an attacker in a fight involving several candidates.
    return #possible==1 and possible[1] or nil
end
local function farmCounterAttacker(target,damageAt)
    if not alive or not enabled.AntiFarm or not target or target==player then return end
    local now=os.clock()
    if now-v3Rescue.lastCounterAt<2.5 then return end
    v3Rescue.lastCounterAt=now
    if V3Defense.ActionReturn.isActive() then
        v3SetStatus("HIT @"..target.Name.." / another teleport still returning")
        return
    end
    local char,hum,root=characterParts()
    if not char or not root then return end
    local carry=event("CarryRequest")
    local folder=ReplicatedStorage:FindFirstChild("EventInviteSystem")
    local eventTeleport=folder and folder:FindFirstChild("EventTeleportEvent")
    local stop=event("StopCarry")
    if not carry or not eventTeleport or not eventTeleport:IsA("RemoteEvent") or not stop then
        v3SetStatus("HIT FROM @"..target.Name.." / counter remotes unavailable")
        return
    end
    -- This is the request / event-teleport / stop-carry sequence used by the
    -- supplied hub family. The third-party game server can reject it.
    if V3Defense.BringV3 and V3Defense.BringV3.busy then
        v3SetStatus("HIT @"..target.Name.." / manual Bring busy")
        return
    end
    local original=char:GetPivot()
    v3Rescue.counterAttempts=v3Rescue.counterAttempts+1
    -- Manual Insta is 0,400,0; V3 Anti Farm uses a separate counter route.
    -- Preserve the local player's original position and walking without
    -- constantly setting CFrame to the same spot.
    V3Defense.ActionReturn.begin("ANTI FARM",char,original)
    local ok=pcall(function() carry:FireServer(target,0,300,0,0,0,0) end)
    if not ok then
        v3SetStatus("HIT FROM @"..target.Name.." / counter request failed")
        return
    end
    task.spawn(function()
        task.wait(0.07)
        if not alive or not enabled.AntiFarm then
            pcall(function() stop:FireServer() end)
            return
        end
        pcall(function() eventTeleport:FireServer() end)
        task.wait(0.08)
        pcall(function() stop:FireServer() end)
        -- Delayed server snaps are handled by bounded ActionReturn checks.
        -- No forced frame-by-frame home lock or movement velocity reset.
    end)
    v3SetStatus("HIT @"..target.Name.." / counter attempted (server decides)")
end
local function farmRecordHit(now,char,hum,oldHealth,currentHealth)
    if not alive or not enabled.AntiFarm or currentHealth>=oldHealth-0.01 then return end
    v3Rescue.hits=v3Rescue.hits+1
    v3Rescue.lastHit=now
    v3Rescue.hitAnchor=v3Rescue.safe or char:GetPivot()
    -- HP loss is confirmed even if Auto Block is running; the block toggle
    -- never short-circuits this damage recorder.
    V3Defense.FarmTelemetry.render(true)
    local _,_,root=characterParts()
    local target=farmTaggedAttacker(char,hum) or farmNearestVerifiedStriker(now,root)
    v3Rescue.lastAttacker=target
    if target then
        v3SetStatus("HIT #"..v3Rescue.hits.." / @"..target.Name.." identified")
        farmCounterAttacker(target,now)
    else
        local hitIndex=v3Rescue.hits
        v3SetStatus("HIT #"..hitIndex.." / checking delayed attacker signal")
        -- Tags and combat animations may arrive just AFTER the HP event.
        -- Start first follow-up at 30ms, not 120ms. Allow each confirmed
        -- hit its own bounded check so a second hit won't cancel the first.
        local telemetry=V3Defense.FarmTelemetry
        if telemetry.pending>=6 then
            v3SetStatus("HIT #"..hitIndex.." / attribution queue full")
            return
        end
        telemetry.pending=telemetry.pending+1
        task.spawn(function()
            local confirmed=nil
            for _,delaySeconds in ipairs({0.03,0.04,0.06,0.08,0.12,0.16}) do
                task.wait(delaySeconds)
                if not alive or not enabled.AntiFarm or player.Character~=char
                    or hum.Health<=0 then break end
                local _,_,liveRoot=characterParts()
                confirmed=farmTaggedAttacker(char,hum)
                    or farmNearestVerifiedStriker(os.clock(),liveRoot)
                if confirmed then
                    v3Rescue.lastAttacker=confirmed
                    if v3Rescue.hits==hitIndex then
                        v3SetStatus("HIT #"..hitIndex.." / @"..confirmed.Name.." confirmed")
                    end
                    farmCounterAttacker(confirmed,now)
                    break
                end
            end
            telemetry.pending=math.max(0,telemetry.pending-1)
            if not confirmed and alive and enabled.AntiFarm
                and player.Character==char and v3Rescue.hits==hitIndex then
                v3SetStatus("HIT #"..hitIndex.." / attacker unknown (no counter)")
            end
        end)
    end
end
local function farmWatchPlayer(other)
    if other==player or farmMonitored[other] then return end
    local list={}; farmMonitored[other]=list
    local function bindChar(char)
        if other.Character~=char then return end
        for _,c in ipairs(list) do pcall(function()c:Disconnect()end) end
        table.clear(list)
        local hum=char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid",5)
        if not hum then return end
        local animator=hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator",5)
        if not animator or other.Character~=char then return end
        list[#list+1]=animator.AnimationPlayed:Connect(function(track)
            if not enabled.AntiFarm or not farmLooksLikeStrike(track) then return end
            local now=os.clock()
            farmStrikeHistory[other]=now
            -- Take the proximity snapshot at swing START, before knockback
            -- separates the players. Don't turn a swing into a confirmed hit.
            local ownChar=player.Character
            local ownRoot=ownChar and ownChar:FindFirstChild("HumanoidRootPart")
            local theirRoot=other.Character and other.Character:FindFirstChild("HumanoidRootPart")
            if not ownRoot or not theirRoot then return end
            local distance=(theirRoot.Position-ownRoot.Position).Magnitude
            if distance>23 then return end
            farmNearbyHistory[other]={at=now,distance=distance}
            local telemetry=V3Defense.FarmTelemetry
            telemetry.nearbySwings=telemetry.nearbySwings+1
            telemetry.lastSwingAt=now
            if enabled.AutoBlock and distance<=18 then
                local hitBefore=v3Rescue.hits
                task.delay(0.13,function()
                    if not alive or not enabled.AntiFarm or not enabled.AutoBlock
                        or player.Character~=ownChar then return end
                    if v3Rescue.hits==hitBefore then
                        -- A nearby animation with no HP damage is only a
                        -- possible blocked attack, not proof of a hit.
                        telemetry.possibleBlocks=telemetry.possibleBlocks+1
                        telemetry.render(true)
                    end
                end)
            end
            telemetry.render(false)
        end)
    end
    local charConnection=other.CharacterAdded:Connect(bindChar)
    farmTargetHistory[other]=charConnection
    if other.Character then task.spawn(bindChar,other.Character) end
end
local function farmStopWatchers()
    for _,connections in pairs(farmMonitored) do
        for _,c in ipairs(connections) do pcall(function()c:Disconnect()end) end
    end
    for _,c in pairs(farmTargetHistory) do pcall(function()c:Disconnect()end) end
    table.clear(farmMonitored); table.clear(farmStrikeHistory)
    table.clear(farmNearbyHistory)
    table.clear(farmTargetHistory)
    farmNearSampleAt=-math.huge
    stopFeatureConnections("V3FarmPlayers")
end

local v3RecoveryRunning = false
local function stopV3Recovery()
    v3RecoveryRunning = false
    farmStopWatchers()
    V3Defense.FarmTelemetry.render(true)
    stopFeatureConnections("V3Recovery")
    stopFeatureConnections("V3RecoveryCharacter")
    v3ResetRecovery()
    v3SetStatus("OFF")
end
local function startV3Recovery()
    if v3RecoveryRunning or not alive then return end
    v3RecoveryRunning = true
    local function bindCharacter(char)
        stopFeatureConnections("V3RecoveryCharacter")
        v3ResetRecovery()
        -- New character: no late previous-life attacker callbacks should
        -- be considered a live hit, even when Auto Block is ON.
        V3Defense.FarmTelemetry.render(true)
        local hum=char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid",8)
        if not alive or not hum then return end
        local previous=hum.Health
        local function sample(health)
            if not alive or player.Character~=char then return end
            health=tonumber(health) or hum.Health
            if health<previous-0.01 then
                farmRecordHit(os.clock(),char,hum,previous,health)
            end
            previous=health
        end
        featureLink("V3RecoveryCharacter",hum.HealthChanged,sample)
        featureLink("V3RecoveryCharacter",hum:GetPropertyChangedSignal("Health"),function()
            sample(hum.Health)
        end)
        featureLink("V3RecoveryCharacter",RunService.Heartbeat,function()
            if enabled.AntiFarm then
                sample(hum.Health)
                V3Defense.FarmTelemetry.render(false)
            end
        end)
    end
    featureLink("V3Recovery",player.CharacterAdded,function(char)
        task.spawn(bindCharacter,char)
    end)
    if player.Character then task.spawn(bindCharacter,player.Character) end
    featureLink("V3Recovery",RunService.Heartbeat,function()
        if alive then
            local now=os.clock()
            if enabled.AntiFarm then farmSampleNearby(now) end
            v3RecoveryTick(now)
        end
    end)
    v3SetStatus("ARMED / monitoring grounded position")
end
local function refreshV3Recovery()
    if not alive then return end
    if enabled.AntiFarm then
        for _,other in ipairs(Players:GetPlayers()) do farmWatchPlayer(other) end
        if not featureConnections["V3FarmPlayers"] then
            featureLink("V3FarmPlayers",Players.PlayerAdded,farmWatchPlayer)
        end
    else
        farmStopWatchers()
    end
    if enabled.AntiFarm or enabled.AntiTP or enabled.AntiVoid then
        if not v3RecoveryRunning then startV3Recovery() end
    elseif v3RecoveryRunning then
        stopV3Recovery()
    end
end

-- Export a small API; implementation locals stay scoped to this module.
V3Defense.startGodMode = startGodMode
V3Defense.stopGodMode = stopGodMode
V3Defense.refreshRecovery = refreshV3Recovery
V3Defense.stopRecovery = stopV3Recovery
V3Defense.toggleForce = function()
    godForce = not godForce
    if V3Defense.godForceButton and V3Defense.godForceButton.Parent then
        local b=V3Defense.godForceButton
        b.Text=godForce and "FORCE MODE  /  ON" or "FORCE MODE  /  OFF"
        b.BackgroundColor3=godForce and Color3.fromRGB(249,249,250)
            or Color3.fromRGB(29,30,34)
        b.TextColor3=godForce and Color3.fromRGB(8,9,11)
            or Color3.fromRGB(250,250,251)
    end
    godStatus(godForce and "FORCE ACTIVE" or "ARMED / waiting for hit")
end
end -- V3Defense private scope

-- DEATH TP (V3-inspired safe checkpoint return, adapted to standalone UI).
-- Save an actual grounded location, not the void or a damage/teleport frame.
-- After Roblox respawns the character, request a single local return.
-- The server may reject it; this is not death prevention or immortality.
do
    local deathTp = {checkpoint=nil, seen=-math.huge, pending=nil,
        revision=0, total=0, lastSampling=-math.huge, statusLabel=nil}
    V3Defense.DeathTP = deathTp
    local function render(message)
        if deathTp.statusLabel and deathTp.statusLabel.Parent then
            deathTp.statusLabel.Text = "  DEATH TP: " .. message
                .. " | returns " .. deathTp.total
        end
    end
    local function bindCharacter(char)
        stopFeatureConnections("DeathTPCharacter")
        local generation=deathTp.revision
        local hum=char:FindFirstChildOfClass("Humanoid")
            or char:WaitForChild("Humanoid",8)
        if not alive or not enabled.DeathTP or generation~=deathTp.revision
            or not hum or player.Character~=char then return end
        featureLink("DeathTPCharacter",hum.Died,function()
            if not alive or not enabled.DeathTP or generation~=deathTp.revision then return end
            if deathTp.checkpoint and os.clock()-deathTp.seen<=25 then
                deathTp.pending=deathTp.checkpoint
                render("death detected; waiting for respawn")
            else
                deathTp.pending=nil
                render("no recent safe ground checkpoint")
            end
        end)
        local spot=deathTp.pending
        deathTp.pending=nil
        if not spot then render("armed / saving safe ground") return end
        task.spawn(function()
            local root=char:FindFirstChild("HumanoidRootPart")
                or char:WaitForChild("HumanoidRootPart",9)
            if not root then return end
            task.wait(0.30)
            if not alive or not enabled.DeathTP or generation~=deathTp.revision
                or player.Character~=char or hum.Health<=0 then return end
            if spot.Position.Y <= workspace.FallenPartsDestroyHeight+85 then
                render("old checkpoint unsafe; staying at spawn")
                return
            end
            -- Avoid contesting recovery or an intentional outgoing queue.
            if V3Defense.ActionReturn.isActive() then
                render("another teleport active; staying at spawn")
                return
            end
            V3Defense.recoveryUntil=os.clock()+2.25
            local worked=pcall(function()
                char:PivotTo(spot * CFrame.new(0,3,0))
                root.AssemblyLinearVelocity=Vector3.zero
            end)
            if worked then
                deathTp.total=deathTp.total+1
                render("returned to saved ground (server unconfirmed)")
            else
                render("checkpoint return failed")
            end
        end)
    end
    function deathTp.start()
        deathTp.stop()
        deathTp.revision=deathTp.revision+1
        deathTp.checkpoint=nil
        deathTp.seen=-math.huge
        deathTp.lastSampling=-math.huge
        featureLink("DeathTP",player.CharacterAdded,function(char)
            task.spawn(bindCharacter,char)
        end)
        featureLink("DeathTP",RunService.Heartbeat,function()
            if not alive or not enabled.DeathTP then return end
            local now=os.clock()
            if now-deathTp.lastSampling<0.14 then return end
            deathTp.lastSampling=now
            local char,hum,root=characterParts()
            if not char or not hum or not root or hum.Health<=0
                or V3Defense.phase=="sky" or V3Defense.ActionReturn.isActive()
                or ragdollTrip or grabWasActive or os.clock()<V3Defense.recoveryUntil then return end
            if grounded(char,hum,root) and not isHeld(char,hum,root) then
                deathTp.checkpoint=char:GetPivot()
                deathTp.seen=now
            end
        end)
        if player.Character then task.spawn(bindCharacter,player.Character) end
        render("armed / saving safe ground")
    end
    function deathTp.stop()
        deathTp.revision=deathTp.revision+1
        stopFeatureConnections("DeathTP")
        stopFeatureConnections("DeathTPCharacter")
        deathTp.checkpoint=nil
        deathTp.pending=nil
        render("OFF")
    end
end

-- V3 ACTIONS: shared Bring / Insta / Gymban request protocol.
-- Freeze-whitelisted players remain eligible for Bring One, Bring All and Head UI Bring.
-- Insta uses the requested precise (0, 400, 0) carry offset.
-- Jail/Locker use the real V3 decoded command destinations and carry handoff.
-- The player never needs to enter coordinates; Gymban has its own timed action.
-- All requests are one-shot per target and never certify a server result.
V3Defense.BringV3 = {status="IDLE",busy=false,token=0,done=0,update=nil,
    gymban=false,gymbanToken=0,onGymbanChanged=nil}
do
    local eventCenter=Vector3.new(53.5,4,118.2)
    local actions=V3Defense.BringV3
    V3Defense.ActionReturn.onCorrection=function(message)
        if actions.update then actions.update(message) end
    end
    local function setStatus(message)
        actions.status=message
        if type(actions.update)=="function" then actions.update(message) end
    end
    local function validTarget(other)
        return other and other:IsA("Player") and other~=player
            and other.Parent==Players
            and other.Character and other.Character:FindFirstChild("HumanoidRootPart")
    end
    -- A Freeze whitelist does NOT block manual Bring.
    -- Keep protected accounts excluded from Insta, Gymban, Jail and Locker.
    local function canUseAction(other,mode)
        return validTarget(other) and (mode=="bring" or not protected(other))
    end
    local function normalize(query)
        return tostring(query or ""):gsub("^%s+",""):gsub("%s+$","")
    end
    local function collect(query,mode)
        local name=normalize(query):lower()
        if name=="" then return nil,"Enter a username or type ALL" end
        local eligible={}
        for _,other in ipairs(Players:GetPlayers()) do
            if canUseAction(other,mode) then eligible[#eligible+1]=other end
        end
        if name=="all" then
            -- V3 Jail/Locker ALL selects the complete eligible roster, even if
            -- a player is temporarily respawning. The queue checks readiness
            -- when it reaches each player and refreshes for its second pass.
            if mode=="jail" or mode=="locker" then
                eligible={}
                for _,other in ipairs(Players:GetPlayers()) do
                    if other~=player and other.Parent==Players
                        and not protected(other) then
                        eligible[#eligible+1]=other
                    end
                end
            end
            table.sort(eligible,function(a,b) return a.UserId<b.UserId end)
            return eligible
        end
        local best,rank,ambiguous=nil,0,false
        for _,other in ipairs(eligible) do
            local user,display=other.Name:lower(),other.DisplayName:lower()
            local score=(user==name or display==name) and 3
                or (user:sub(1,#name)==name or display:sub(1,#name)==name) and 2
                or (user:find(name,1,true) or display:find(name,1,true)) and 1 or 0
            if score>rank then best,rank,ambiguous=other,score,false
            elseif score==rank and score>0 then ambiguous=true end
        end
        if not best then
            for _,other in ipairs(Players:GetPlayers()) do
                if other~=player and other.Parent==Players then
                    local username,display=other.Name:lower(),other.DisplayName:lower()
                    local matches=username==name or display==name
                        or username:sub(1,#name)==name or display:sub(1,#name)==name
                        or username:find(name,1,true) or display:find(name,1,true)
                    if matches then
                        if protected(other) and mode~="bring" then
                            return nil,other.Name.." is WHITELISTED: "
                                ..string.upper(mode).." blocked (Bring still allowed)"
                        end
                        if not other.Character
                            or not other.Character:FindFirstChild("HumanoidRootPart") then
                            return nil,other.Name.." is online but not spawned/ready"
                        end
                    end
                end
            end
            return nil,"No eligible online player matches '"..name.."'"
        end
        if ambiguous then return nil,"Multiple matches — type more letters" end
        return {best}
    end
    -- Decoded from the V3 .locker and .jail chat-command implementation.
    -- Internal map locations: not configurable user inputs.
    local V3_JAIL_DEST = Vector3.new(
        -9.670867919921875, 4.304945468902588, 49.68714141845703)
    local V3_LOCKER_DEST = Vector3.new(
        81.0669937133789, 4.828463077545166, 73.2466812133789)
    local function landmark(mode)
        if mode=="jail" then return V3_JAIL_DEST end
        if mode=="locker" then return V3_LOCKER_DEST end
        return nil
    end
    local function observedNear(target,destination)
        if not destination then return false end
        local char=target and target.Character
        local part=char and char:FindFirstChild("HumanoidRootPart")
        return part~=nil and (part.Position-destination).Magnitude<=15
    end
    local function requestOne(target,mode,token,place)
        if not alive or token~=actions.token or not canUseAction(target,mode) then return false end
        local char,hum,root=characterParts()
        if not char or not hum or hum.Health<=0 then return false end
        if V3Defense.phase=="sky" or ragdollTrip or grabWasActive then
            setStatus("Recovery active — wait, then retry")
            return false
        end
        local folder=ReplicatedStorage:FindFirstChild("EventInviteSystem")
        local tp=folder and folder:FindFirstChild("EventTeleportEvent")
        local carry=event("CarryRequest")
        local stopCarry=event("StopCarry")
        if not carry or not stopCarry or not tp or not tp:IsA("RemoteEvent") then
            setStatus("This game is missing the required Bring remotes")
            return false
        end
        local home=char:GetPivot()
        local delta
        if mode=="insta" then
            -- Explicit user-requested Insta arguments (X=0, Y=400, Z=0).
            delta=Vector3.new(0,400,0)
        elseif mode=="void" then
            -- V3-style Void action; independent of Insta's 0,400,0 offset.
            delta=Vector3.new(0,300,0)
        elseif mode=="gymban" then
            delta=Vector3.new(0,400,0)
        else
            local destination=(mode=="bring") and root.Position or place
            if not destination then return false end
            delta=eventCenter-destination
        end
        -- One original anchor for the whole queue; auto-release after
        -- the last handoff. Retains a brief delayed-teleport correction window.
        V3Defense.ActionReturn.begin(string.upper(mode),char,home,token)
        local sent=pcall(function()
            carry:FireServer(target,delta.X,delta.Y,delta.Z,0,0,0)
        end)
        if not sent then
            pcall(function() stopCarry:FireServer() end)
            return false
        end
        task.wait(0.045)
        if not alive or token~=actions.token then
            pcall(function() stopCarry:FireServer() end)
            return false
        end
        pcall(function() tp:FireServer() end)
        task.wait(0.055)
        pcall(function() stopCarry:FireServer() end)
        -- Do not release here: Bring All retains its first home position
        -- through the entire queue; execute() releases once at the end.
        return true
    end
    local function execute(mode,query)
        if not alive then return end
        if actions.busy then setStatus("A queue is already running — use STOP") return end
        local targets,reason=collect(query,mode)
        if not targets then setStatus(reason) return end
        if #targets==0 then setStatus("No eligible players online") return end
        local destination=landmark(mode)
        local isMultiV3 = (mode=="jail" or mode=="locker")
            and normalize(query):lower()=="all"
        actions.token=actions.token+1
        local job=actions.token
        actions.busy=true
        actions.done=0
        setStatus(string.upper(mode).."  0 / "..#targets.." requested")
        task.spawn(function()
            -- V3 Jail ALL uses a second pass. Refresh the online roster
            -- and retry only when the target is not observed near Jail.
            local totalRequests=0
            local finishedPlayers={}
            local passes=isMultiV3 and 2 or 1
            for pass=1,passes do
                if not alive or job~=actions.token then break end
                if pass>1 then
                    local refreshed=collect(query,mode)
                    if refreshed then targets=refreshed end
                    task.wait(0.30)
                end
                for index,other in ipairs(targets) do
                    if not alive or job~=actions.token then break end
                    if other and other.Parent==Players
                        and (mode=="bring" or not protected(other))
                        and not (pass>1 and observedNear(other,destination)) then
                        -- If a target is respawning, leave it for pass two.
                        if canUseAction(other,mode) then
                            if requestOne(other,mode,job,destination) then
                                totalRequests=totalRequests+1
                                finishedPlayers[other.UserId]=true
                            end
                        end
                    end
                    if not alive or job~=actions.token then break end
                    local unique=0
                    for _ in pairs(finishedPlayers) do unique=unique+1 end
                    actions.done=unique
                    setStatus(string.upper(mode).."  PASS "..pass.."/"..passes
                        .."  "..unique.." player(s) contacted / "..#targets)
                    if index<#targets then task.wait(0.12) end
                end
            end
            V3Defense.ActionReturn.finish(job)
            if job==actions.token then
                actions.busy=false
                setStatus(string.upper(mode).." DONE — "..actions.done
                    .." player(s), "..totalRequests
                    .." request(s) sent; server result unconfirmed")
            end
        end)
    end
    function actions.execute(mode,query)
        if mode=="bring" or mode=="insta" or mode=="void"
            or mode=="jail" or mode=="locker" or mode=="gymban" then
            execute(mode,query)
        end
    end
    function actions.start(mode,query)
        actions.execute("bring",mode=="all" and "all" or query)
    end
    function actions.stop()
        if actions.gymban then actions.setGymban(false) end
        actions.token=actions.token+1
        actions.busy=false
        -- STOP must release the position lock immediately.
        V3Defense.ActionReturn.stop()
        setStatus("QUEUE STOPPED / unlocked")
    end
    function actions.setGymban(on,query)
        actions.gymbanToken=actions.gymbanToken+1
        actions.gymban=on==true and alive
        if type(actions.onGymbanChanged)=="function" then
            actions.onGymbanChanged(actions.gymban)
        end
        if not actions.gymban then
            setStatus("GYMBAN OFF")
            return
        end
        -- Read the text box each cycle, rather than trapping the activation-time
        -- player name. Exact / prefix / substring DisplayName matching is shared
        -- with Bring. Never use a guessed substitute player.
        local function currentQuery()
            if type(actions.getGymbanQuery)=="function" then
                local ok,result=pcall(actions.getGymbanQuery)
                if ok and type(result)=="string" then
                    -- A cleared field must not keep targeting the old name.
                    return normalize(result)
                end
            end
            return normalize(query)
        end
        local initial=currentQuery()
        local list,reason=collect(initial,"gymban")
        if not list or #list==0 then
            actions.gymban=false
            if actions.onGymbanChanged then actions.onGymbanChanged(false) end
            setStatus(reason or "GYMBAN: no eligible online targets")
            return
        end
        local revision=actions.gymbanToken
        setStatus("GYMBAN ON / target "..initial.." / 2-second cycle")
        task.spawn(function()
            while alive and actions.gymban and revision==actions.gymbanToken do
                if not actions.busy then
                    local live=currentQuery()
                    local batch,why=collect(live,"gymban")
                    if not batch or #batch==0 then
                        setStatus("GYMBAN "..live..": "..(why or "no eligible targets"))
                    else
                        local submitted,lastFailure=0,nil
                        -- One pass, then pause; no continuous Heartbeat spam.
                        for _,other in ipairs(batch) do
                            if not alive or revision~=actions.gymbanToken then break end
                            if not actions.busy and canUseAction(other,"gymban") then
                                actions.token=actions.token+1
                                local singleToken=actions.token
                                local ok=requestOne(other,"gymban",singleToken,nil)
                                V3Defense.ActionReturn.finish(singleToken)
                                if ok then submitted=submitted+1
                                else lastFailure=actions.status end
                            end
                            task.wait(0.18)
                        end
                        if alive and revision==actions.gymbanToken then
                            if submitted>0 then
                                setStatus("GYMBAN "..live..": "..submitted.."/"..#batch
                                    .." request(s) sent; server result unconfirmed")
                            elseif lastFailure then
                                setStatus("GYMBAN "..live.." FAILED: "..lastFailure)
                            else
                                setStatus("GYMBAN "..live..": no requests sent")
                            end
                        end
                    end
                else
                    setStatus("GYMBAN waiting: another player-action queue is active")
                end
                task.wait(2)
            end
        end)
    end
    function actions.shutdown()
        actions.setGymban(false)
        actions.stop()
        V3Defense.ActionReturn.stop()
    end
end

-- UI, still built from ScreenGui (Roblox's normal user-interface container).
local C = {
    bg = Color3.fromRGB(8, 9, 11),
    panel = Color3.fromRGB(19, 20, 23),
    card = Color3.fromRGB(29, 30, 34),
    stroke = Color3.fromRGB(72, 74, 82),
    text = Color3.fromRGB(250, 250, 251),
    muted = Color3.fromRGB(164, 166, 174),
    blue = Color3.fromRGB(249, 249, 250),
    purple = Color3.fromRGB(224, 225, 227),
    cyan = Color3.fromRGB(255, 255, 255),
    softBlue = Color3.fromRGB(42, 44, 49),
    green = Color3.fromRGB(248, 248, 248),
    off = Color3.fromRGB(69, 71, 76),
    red = Color3.fromRGB(95, 55, 58),
}
local function create(class, properties, parent)
    local obj = Instance.new(class)
    for k, v in pairs(properties) do obj[k] = v end
    if parent then obj.Parent = parent end
    return obj
end
local function corners(parent, r)
    create("UICorner", {CornerRadius = UDim.new(0, r or 8)}, parent)
end
local function stroke(parent)
    create("UIStroke", {Color = C.stroke, Thickness = 1}, parent)
end

local playerGui = player:WaitForChild("PlayerGui")
-- Destroying the previous version calls its own cleanup if that version is running.
for _, parent in ipairs({playerGui, game:GetService("CoreGui")}) do
    pcall(function()
        local old = parent:FindFirstChild("VoidDivineV1")
        if old then old:Destroy() end
    end)
end
local screen = create("ScreenGui", {
    Name = "VoidDivineV1", ResetOnSpawn = false, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)
-- A single reusable toast, visible only to this local player.
local toast = create("Frame", {
    Name = "VoidDivineStatusToast", AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, -72), Size = UDim2.fromOffset(340, 58),
    BackgroundColor3 = C.panel, BorderSizePixel = 0, Visible = false,
    ZIndex = 30,
}, screen)
corners(toast, 10)
stroke(toast)
local toastTitle = create("TextLabel", {
    Position = UDim2.fromOffset(12, 7), Size = UDim2.new(1, -24, 0, 17),
    BackgroundTransparency = 1, Text = "VOIDDIVINE / SYSTEM",
    Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.blue,
    TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 31,
}, toast)
local toastText = create("TextLabel", {
    Position = UDim2.fromOffset(12, 25), Size = UDim2.new(1, -24, 0, 26),
    BackgroundTransparency = 1, Text = "",
    Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = C.text,
    TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 31,
}, toast)
local notifyGeneration = 0
local notifyInTween
local notifyOutTween
local function showStatusToast(message)
    if not alive or not screen.Parent then return end
    notifyGeneration = notifyGeneration + 1
    local generation = notifyGeneration
    toastText.Text = (message ~= "" and message) or "Notify"
    if notifyInTween then notifyInTween:Cancel() end
    if notifyOutTween then notifyOutTween:Cancel() end
    toast.Position = UDim2.new(0.5, 0, 0, -72)
    toast.Visible = true
    notifyInTween = TweenService:Create(toast, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0, 14)
    })
    notifyInTween:Play()
    task.delay(0.72, function()
        if not alive or not toast.Parent or generation ~= notifyGeneration then return end
        notifyOutTween = TweenService:Create(toast, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, 0, 0, -72)
        })
        notifyOutTween:Play()
        task.delay(0.20, function()
            if toast.Parent and generation == notifyGeneration then toast.Visible = false end
        end)
    end)
end
-- V1 / V3-inspired monochrome command centre; no third-party GUI library.
local WIN_W, WIN_H = 800, 636
local panel = create("Frame", {
    Name = "VoidDivineV1Window", Size = UDim2.fromOffset(WIN_W, WIN_H),
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
    BackgroundColor3 = C.bg, BorderSizePixel = 0, Active = true, Visible = false,
}, screen)
corners(panel, 17)
local panelUIScale = create("UIScale", {Scale = windowScale}, panel)
-- Subtle window entrance animation; scaling is restored to the user's saved size.
do
    local shadowRail=create("Frame",{
        Name="BottomAccent",AnchorPoint=Vector2.new(0,1),
        Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,2),
        BackgroundColor3=Color3.fromRGB(72,74,80),BorderSizePixel=0,
        ZIndex=2,
    },panel)
    create("UIGradient",{
        Color=ColorSequence.new({
            ColorSequenceKeypoint.new(0,Color3.fromRGB(16,18,22)),
            ColorSequenceKeypoint.new(0.5,Color3.fromRGB(217,220,225)),
            ColorSequenceKeypoint.new(1,Color3.fromRGB(16,18,22))
        })
    },shadowRail)
end
create("UIStroke", {Color = Color3.fromRGB(167, 169, 174), Thickness = 1.5}, panel)
local bgGradient = create("UIGradient", {
    Rotation = 120,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(29, 30, 35)),
        ColorSequenceKeypoint.new(0.35, Color3.fromRGB(17, 18, 22)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 8, 10)),
    }),
}, panel)
local accentLine = create("Frame", {
    Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, 0, 0, 3),
    BorderSizePixel = 0, BackgroundColor3 = C.blue,
}, panel)
create("UIGradient", {
    Color = ColorSequence.new(C.blue, C.purple), Rotation = 0,
}, accentLine)
local sidebar = create("Frame", {
    Name = "Sidebar", Position = UDim2.fromOffset(0, 3),
    Size = UDim2.new(0, 178, 1, -3),
    BackgroundColor3 = Color3.fromRGB(14, 15, 17), BorderSizePixel = 0,
}, panel)
local sideBorder = create("Frame", {
    Position = UDim2.new(1, -1, 0, 0), Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = Color3.fromRGB(53, 55, 60), BorderSizePixel = 0,
}, sidebar)
local brandIcon = create("TextLabel", {
    Name = "BrandMark", Position = UDim2.fromOffset(14, 17),
    Size = UDim2.fromOffset(39, 39), BackgroundColor3 = C.blue,
    Text = "V", TextColor3 = C.bg,
    TextSize = 23, Font = Enum.Font.GothamBlack,
}, sidebar)
corners(brandIcon, 11)
create("UIGradient", {
    Color = ColorSequence.new(C.blue, C.purple), Rotation = 35,
}, brandIcon)
create("TextLabel", {
    Position = UDim2.fromOffset(61, 17), Size = UDim2.fromOffset(103, 24),
    BackgroundTransparency = 1, Text = "VoidDivine V1", TextSize = 12,
    Font = Enum.Font.GothamBold, TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sidebar)
create("TextLabel", {
    Position = UDim2.fromOffset(61, 40), Size = UDim2.fromOffset(103, 15),
    BackgroundTransparency = 1, Text = "V3-STYLE  /  PRIVATE", TextSize = 9,
    Font = Enum.Font.GothamBold, TextColor3 = C.muted,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sidebar)
create("TextLabel", {
    Position = UDim2.fromOffset(17, 94), Size = UDim2.fromOffset(145, 18),
    BackgroundTransparency = 1, Text = "◦   CONTROL MODULES", TextSize = 10,
    Font = Enum.Font.GothamBold, TextColor3 = C.muted,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sidebar)
local nav = create("Frame", {
    Position = UDim2.fromOffset(10, 122), Size = UDim2.new(1, -20, 0, 409),
    BackgroundTransparency = 1, BorderSizePixel = 0,
}, sidebar)
create("UIListLayout", {
    FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 6),
}, nav)
local signedIn = create("Frame", {
    Position = UDim2.new(0, 12, 1, -52),
    Size = UDim2.new(1, -24, 0, 39), BackgroundColor3 = C.card,
    BorderSizePixel = 0,
}, sidebar)
corners(signedIn, 9)
create("TextLabel", {
    Position = UDim2.fromOffset(9, 5), Size = UDim2.new(1, -17, 0, 17),
    BackgroundTransparency = 1, Text = "✓  ACCESS VERIFIED", TextSize = 9,
    Font = Enum.Font.GothamBold, TextColor3 = C.green,
    TextXAlignment = Enum.TextXAlignment.Left,
}, signedIn)
create("TextLabel", {
    Position = UDim2.fromOffset(9, 19), Size = UDim2.new(1, -17, 0, 15),
    BackgroundTransparency = 1, Text = "@" .. player.Name,
    TextSize = 10, Font = Enum.Font.Gotham, TextColor3 = C.muted,
    TextTruncate = Enum.TextTruncate.AtEnd,
    TextXAlignment = Enum.TextXAlignment.Left,
}, signedIn)
local header = create("Frame", {
    Name = "TopBar", Position = UDim2.fromOffset(198, 10),
    Size = UDim2.new(1, -211, 0, 70), BackgroundTransparency = 1,
}, panel)
local pageTitle = create("TextLabel", {
    Position = UDim2.fromOffset(0, 4), Size = UDim2.new(1, -205, 0, 28),
    BackgroundTransparency = 1, Text = "VoidDivine V1",
    Font = Enum.Font.GothamBlack, TextSize = 21,
    TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left,
}, header)
local pageSubtitle = create("TextLabel", {
    Position = UDim2.fromOffset(1, 35), Size = UDim2.new(1, -190, 0, 18),
    BackgroundTransparency = 1, Text = "Select a category in the sidebar",
    Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.muted,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)
create("TextLabel",{
    Position=UDim2.new(1,-158,0,39),Size=UDim2.fromOffset(155,17),
    BackgroundTransparency=1,Text="● PRIVATE SESSION   /   [ L ] HUB",
    TextColor3=C.muted,Font=Enum.Font.GothamBold,TextSize=8,
    TextXAlignment=Enum.TextXAlignment.Right,
},header)
local zoomOut = create("TextButton", {
    Position = UDim2.new(1, -155, 0, 5), Size = UDim2.fromOffset(32, 30),
    Text = "−", Font = Enum.Font.GothamBold, TextSize = 17,
    BackgroundColor3 = C.card, BorderSizePixel = 0, TextColor3 = C.cyan,
}, header)
corners(zoomOut, 8)
local zoomIn = create("TextButton", {
    Position = UDim2.new(1, -115, 0, 5), Size = UDim2.fromOffset(32, 30),
    Text = "+", Font = Enum.Font.GothamBold, TextSize = 17,
    BackgroundColor3 = C.card, BorderSizePixel = 0, TextColor3 = C.cyan,
}, header)
corners(zoomIn, 8)
local minimize = create("TextButton", {
    Position = UDim2.new(1, -75, 0, 5), Size = UDim2.fromOffset(32, 30),
    Text = "−", Font = Enum.Font.GothamBold, TextSize = 19,
    BackgroundColor3 = C.card, BorderSizePixel = 0, TextColor3 = C.text,
}, header)
corners(minimize, 8)
local close = create("TextButton", {
    Position = UDim2.new(1, -36, 0, 5), Size = UDim2.fromOffset(32, 30),
    Text = "×", Font = Enum.Font.GothamBold, TextSize = 19,
    BackgroundColor3 = Color3.fromRGB(74, 75, 80), BorderSizePixel = 0,
    TextColor3 = Color3.fromRGB(250, 250, 250),
}, header)
corners(close, 8)
local separator = create("Frame", {
    Position = UDim2.fromOffset(198, 80),
    Size = UDim2.new(1, -213, 0, 1), BorderSizePixel = 0,
    BackgroundColor3 = Color3.fromRGB(48, 50, 55),
}, panel)
local shell = create("Frame", {
    Position = UDim2.fromOffset(198, 91),
    Size = UDim2.new(1, -215, 1, -142), BackgroundTransparency = 1,
}, panel)
local status = create("TextLabel", {
    Position = UDim2.new(0, 198, 1, -38),
    Size = UDim2.new(1, -215, 0, 27),
    BackgroundColor3 = C.panel, BorderSizePixel = 0,
    Text = "  ● READY   •   All systems idle",
    Font = Enum.Font.GothamBold, TextSize = 10,
    TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left,
}, panel)
corners(status, 7)
local pages, tabButtons, tabBars = {}, {}, {}
local tabNames = {"Dashboard", "Freeze", "Defense", "Protection", "Requests", "Movement", "Bring", "Announcements", "Settings"}
local icons = {Dashboard="▦", Freeze="❄", Defense="⬡", Protection="⛨", Requests="⚑", Movement="➤", Bring="↣", Announcements="◈", Settings="⚙"}
local subtitles = {
    Dashboard="V3-inspired command centre  •  all modules at a glance",
    Freeze="Fast coverage and protected players",
    Defense="Anti-Grab, Anti-Ragdoll, Auto Block and God Mode",
    Protection="Anti Farm, Anti TP, Anti Void and Death TP",
    Requests="Carry request protection and Auto Decline",
    Movement="Follow / Orbit / Walk 16-30 / TP Walk 140",
    Bring="Target player / ALL  •  Bring, Insta, Jail, Locker & Gymban",
    Announcements="Send one announcement using the game's remote",
    Settings="UI scale, keyboard shortcuts, access and unload",
}
local function paintTab(name)
    for n, p in pairs(pages) do p.Visible = n == name end
    for n, b in pairs(tabButtons) do
        b.BackgroundColor3 = n == name and C.blue or C.panel
        b.TextColor3 = n == name and C.bg or C.muted
        local indicator = tabBars[n]
        if indicator then indicator.BackgroundTransparency = n == name and 0 or 1 end
    end
    pageTitle.Text = "VOID DIVINE  /  " .. name:upper()
    pageSubtitle.Text = subtitles[name] or "Private console"
end
for index, name in ipairs(tabNames) do
    local page = create("ScrollingFrame", {
        Name = name .. "Page", Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1, BorderSizePixel = 0,
        CanvasSize = UDim2.fromScale(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4, ScrollBarImageColor3 = C.muted,
        Visible = name == activeTab,
    }, shell)
    create("UIPadding", {
        PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 9),
        PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 12),
    }, page)
    create("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 9),
    }, page)
    pages[name] = page
    local button = create("TextButton", {
        Name = "Open" .. name,
        Size = UDim2.new(1, 0, 0, 38), LayoutOrder = index,
        BackgroundColor3 = name == activeTab and C.blue or C.panel,
        BorderSizePixel = 0, Text = "  " .. (icons[name] or "•") .. "    " .. name,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = name == activeTab and C.bg or C.muted,
        AutoButtonColor = false,
    }, nav)
    corners(button, 9)
    local navBorder = create("UIStroke", {
        Color = C.stroke, Thickness = 1,
        Transparency = name == activeTab and 0.55 or 0.94,
    }, button)
    create("UIPadding", {PaddingLeft = UDim.new(0, 13)}, button)
    local bar = create("Frame", {
        Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(3, 24),
        BackgroundColor3 = C.bg,
        BackgroundTransparency = name == activeTab and 0 or 1,
        BorderSizePixel = 0,
    }, button)
    corners(bar, 2)
    tabButtons[name], tabBars[name] = button, bar
    -- UIStroke stays passive and is used only for hover feedback.
    button:SetAttribute("VDNav", name)
    link(allConnections, button.Activated, function()
        if not alive then return end
        activeTab = name
        paintTab(name)
        saveSettings()
    end)
    link(allConnections, button.MouseEnter, function()
        if name ~= activeTab then
            TweenService:Create(button, TweenInfo.new(0.15), {
                BackgroundColor3 = Color3.fromRGB(56, 58, 65),
            }):Play()
            TweenService:Create(navBorder, TweenInfo.new(0.15), {Transparency=0.48}):Play()
        end
    end)
    link(allConnections, button.MouseLeave, function()
        if name ~= activeTab then
            TweenService:Create(button, TweenInfo.new(0.15), {
                BackgroundColor3 = C.panel,
            }):Play()
            TweenService:Create(navBorder, TweenInfo.new(0.15), {Transparency=0.94}):Play()
        end
    end)
end
paintTab(activeTab)

local function section(parent, title)
    local strip = create("Frame", {
        Size=UDim2.new(1,0,0,35), BackgroundTransparency=1,
    }, parent)
    create("Frame", {
        Position=UDim2.fromOffset(0,6), Size=UDim2.fromOffset(3,22),
        BackgroundColor3=C.blue, BorderSizePixel=0,
    },strip)
    create("TextLabel", {
        Position=UDim2.fromOffset(13,2), Size=UDim2.new(1,-16,0,27),
        BackgroundTransparency=1, Text=title:upper(),
        Font=Enum.Font.GothamBold, TextColor3=C.text, TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,
    },strip)
end
local function note(parent, message)
    local label = create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 61), BackgroundColor3 = C.panel,
        BorderSizePixel = 0, Text = "  " .. message, TextWrapped = true,
        Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = C.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, parent)
    corners(label, 9)
    create("UIPadding", {PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,9)},label)
    return label
end
local dashboardActiveLabel
local TOTAL_CONTROLS = 15
local function refreshStatus()
    local n = 0
    for _, v in pairs(enabled) do if v then n = n + 1 end end
    status.Text = n == 0 and "  ●  READY   /   ALL SYSTEMS IDLE"
        or string.format("  ●  ACTIVE   /   %d OF %d CONTROLS ENABLED", n, TOTAL_CONTROLS)
    if dashboardActiveLabel and dashboardActiveLabel.Parent then
        dashboardActiveLabel.Text = tostring(n) .. " / " .. tostring(TOTAL_CONTROLS)
    end
    status.TextColor3 = n == 0 and C.muted or C.green
end
local switchRestore = {}
local function switch(parent, label, key, onChange, description)
    local card = create("Frame", {
        Name = key .. "Card", Size = UDim2.new(1, 0, 0, 66),
        BackgroundColor3 = C.card, BorderSizePixel=0,
    }, parent)
    corners(card, 11)
    stroke(card)
    local indicator = create("Frame", {
        Position=UDim2.fromOffset(11,19), Size=UDim2.fromOffset(4,29),
        BackgroundColor3=C.off, BorderSizePixel=0,
    },card)
    corners(indicator,2)
    create("TextLabel", {
        Position=UDim2.fromOffset(25,8), Size=UDim2.new(1,-126,0,24),
        BackgroundTransparency=1, Text=label,
        TextColor3=C.text, Font=Enum.Font.GothamBold, TextSize=12,
        TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
    },card)
    create("TextLabel", {
        Position=UDim2.fromOffset(25,31), Size=UDim2.new(1,-132,0,25),
        BackgroundTransparency=1, Text=description or "Click to enable or disable",
        TextColor3=C.muted, Font=Enum.Font.Gotham,
        TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,
    },card)
    local button = create("TextButton", {
        Name=key.."Toggle", Position=UDim2.new(1,-94,0.5,-17),
        Size=UDim2.fromOffset(82,34), BorderSizePixel=0,
        Font=Enum.Font.GothamBold, TextColor3=C.text, TextSize=11,
        BackgroundColor3=C.off, Text="○  OFF", AutoButtonColor=false,
    },card)
    corners(button,9)
    create("UIStroke", {Color=C.stroke,Thickness=1,Transparency=0.55}, button)
    local function apply()
        local on=enabled[key]
        button.Text=on and "●  ON" or "○  OFF"
        button.TextColor3=on and C.bg or C.text
        TweenService:Create(button,TweenInfo.new(0.16,Enum.EasingStyle.Quad),{
            BackgroundColor3=on and C.blue or C.off,
        }):Play()
        indicator.BackgroundColor3=on and C.blue or C.off
        onChange(on)
    end
    switchRestore[key]=apply
    link(allConnections,button.MouseEnter,function()
        TweenService:Create(button,TweenInfo.new(0.12),{
            BackgroundTransparency = enabled[key] and 0 or 0.12
        }):Play()
    end)
    link(allConnections,button.MouseLeave,function()
        TweenService:Create(button,TweenInfo.new(0.12),{BackgroundTransparency=0}):Play()
    end)
    link(allConnections,button.Activated,function()
        if not alive then return end
        enabled[key]=not enabled[key]
        apply()
        refreshPulse()
        refreshStatus()
        saveSettings()
    end)
    return card,button
end
local function textField(parent, label, placeholder)
    local card = create("Frame", {
        Size = UDim2.new(1, 0, 0, 75), BackgroundColor3 = C.card,
        BorderSizePixel = 0,
    }, parent)
    corners(card, 8)
    create("TextLabel", {
        Position = UDim2.fromOffset(10, 6), Size = UDim2.new(1, -20, 0, 20),
        BackgroundTransparency = 1, Text = label, TextColor3 = C.muted,
        Font = Enum.Font.Gotham, TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local input = create("TextBox", {
        Position = UDim2.fromOffset(10, 30), Size = UDim2.new(1, -20, 0, 35),
        BackgroundColor3 = C.bg, BorderSizePixel = 0, TextColor3 = C.text,
        Text = safeInput, PlaceholderText = placeholder,
        PlaceholderColor3 = C.muted,
        ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 12,
    }, card)
    corners(input, 6)
    create("UIPadding", {PaddingLeft = UDim.new(0, 9)}, input)
    link(allConnections, input:GetPropertyChangedSignal("Text"), function()
        if alive then
            updateSafeList(input.Text)
            refreshSafeMatches()
            if V3Defense.HeadUI and V3Defense.HeadUI.refreshTags then
                V3Defense.HeadUI.refreshTags()
            end
        end
    end)
    -- Apply protection immediately while typing; write to disk only after edit.
    link(allConnections, input.FocusLost, function()
        if alive then updateSafeList(input.Text); refreshSafeMatches(); saveSettings() end
    end)
    return input
end

section(pages.Freeze, "Freeze")
switch(pages.Freeze, "Enable Freeze", "Freeze", function(on)
    if on then startFreeze() else stopFreeze() end
end, "Fast requests to eligible players, respecting the saved safe list")
V3Defense.safeListInput = textField(pages.Freeze, "Protected players (username / display fragment / UserId)", "tmk OG Shadow 123456")
note(pages.Freeze, "30Hz target selection / maximum 30 requests/sec. New players are prioritized; Freeze stays ON through death and re-arms after respawn. Server decides effects.")
freezeCoverageLabel = note(pages.Freeze, "REQUEST COVERAGE: 0/0 | OFF")
refreshFreezeCoverage(os.clock(), true)
safeMatchesLabel = note(pages.Freeze, "Protected online: checking...")
note(pages.Freeze, settingsMode == "FILE"
    and "Settings: saved per account in a local JSON file when you change buttons or finish editing."
    or "Settings: saved for this session only. Permanent saving needs readfile/writefile support.")
refreshSafeMatches()
link(allConnections, Players.PlayerAdded, refreshSafeMatches)
link(allConnections, Players.PlayerRemoving, function() task.defer(refreshSafeMatches) end)

section(pages.Defense, "Defensive controls")
switch(pages.Defense, "Auto Block", "AutoBlock", function(on)
    blockEpoch = blockEpoch + 1
    if not on then requestBlock(false) else lastBlock = -math.huge end
end, "V3-style automatic block; requires CombatService.RF.y")
switch(pages.Defense, "Anti Grab", "AntiGrab", function(on)
    if on then
        resetGrab()
        allConnections.grabReliability.start()
    else
        allConnections.grabReliability.stop()
    end
end, "Saves your pre-grab spot and checks for delayed teleports after release")
allConnections.grabReliability.statusLabel=note(pages.Defense,"ANTI GRAB: OFF | triggers 0 | requests 0")
switch(pages.Defense, "Anti Ragdoll (8 health drops)", "AntiRagdoll", function(on)
    if on then startAntiRagdoll() else stopAntiRagdoll() end
end, "Stand up locally; 8 registered HP drops trigger a trip")
ragdollStatusLabel = note(pages.Defense, "HITS: 0/8   |   " .. ragdollLastNote)
section(pages.Defense,"V3 God Mode / experimental")
switch(pages.Defense,"God Mode / V3-style","GodMode",function(on)
    if on then V3Defense.startGodMode() else V3Defense.stopGodMode() end
end,"After confirmed damage: temporary sky-hop and return")
V3Defense.godStatusLabel=note(pages.Defense,"GOD MODE: OFF | hits 0 | hops 0")
V3Defense.godForceButton=create("TextButton",{
    Size=UDim2.new(1,0,0,43), BackgroundColor3=C.card,
    BorderSizePixel=0, Text="FORCE MODE  /  OFF",Font=Enum.Font.GothamBold,
    TextColor3=C.text,TextSize=12,
},pages.Defense)
corners(V3Defense.godForceButton,9)
stroke(V3Defense.godForceButton)
link(allConnections,V3Defense.godForceButton.Activated,function()
    if not alive or not enabled.GodMode then
        showStatusToast("Enable God Mode before Force")
        return
    end
    V3Defense.toggleForce()
end)
note(pages.Defense,"V3 sky hop: ground camera stays at your position, not in the sky. ~0.075s pulses after HP loss. Server damage is NOT prevented.")

section(pages.Protection,"V3 Recovery Systems")
switch(pages.Protection,"Anti Farm / V3-style","AntiFarm",function()
    V3Defense.refreshRecovery()
    V3Defense.FarmTelemetry.render(true)
end,"Immediate HP events + fast attacker checks, including when Auto Block is ON")
V3Defense.FarmTelemetry.statusLabel=note(pages.Protection,
    "ANTI FARM: OFF  |  Enable to monitor real HP loss and attack signals")
switch(pages.Protection,"Anti TP / V3-style","AntiTP",function()
    V3Defense.refreshRecovery()
end,"Return from abrupt forced snaps; avoids normal walking")
switch(pages.Protection,"Anti Void / V3-style","AntiVoid",function()
    V3Defense.refreshRecovery()
end,"Return to recent grounded spot during a dangerous fall")
switch(pages.Protection,"Death TP / save position","DeathTP",function(on)
    if on then V3Defense.DeathTP.start() else V3Defense.DeathTP.stop() end
end,"Save a safe grounded checkpoint and return there after respawn")
V3Defense.DeathTP.statusLabel=note(pages.Protection,"DEATH TP: OFF | returns 0")
V3Defense.v3StatusLabel=note(pages.Protection,"DEFENSE: OFF  |  returns 0")
note(pages.Protection,"Anti Farm uses immediate HP signals plus 30ms first recheck; it stays active alongside Auto Block. Nearby swings with unchanged HP are POSSIBLE blocks only, not proven hits. No attacker is guessed.")
note(pages.Protection,"Anti TP / Anti Void use fresh grounded checkpoints. Death TP saves a checkpoint and requests a return AFTER respawn; it cannot prevent death or bypass server corrections.")


note(pages.Defense, "8 HP drops in 14s. Auto-detects EventTeleportEvent or ClassroomSpawn. Teleporting depends on server rules.")

section(pages.Requests, "Request protection")
switch(pages.Requests, "Auto Decline V3 M3+", "AutoDecline", function(on)
    if on then startAutoDecline() else stopAutoDecline() end
end, "Declines incoming carry requests when pressure is detected")
declineStatusLabel = note(pages.Requests, "V3 M3 | Requests 0 | Carries 0 | Prompts 0 | Declined 0 | Locks 0")
note(pages.Requests, "V3-style: event-triggered decline, overlap handling, short lock recovery. No idle remote spam. Freeze ON may compete with Auto Decline.")


do -- Movement tab: V3 Follow and Orbit plus configurable 16-30 Walk Speed.
    section(pages.Movement, "V3 Player Movement")
    local targetCard=create("Frame",{Size=UDim2.new(1,0,0,81),
        BackgroundColor3=C.card,BorderSizePixel=0},pages.Movement)
    corners(targetCard,10);stroke(targetCard)
    create("TextLabel",{Position=UDim2.fromOffset(12,6),
        Size=UDim2.new(1,-24,0,19),BackgroundTransparency=1,
        Text="TARGET PLAYER  /  FOLLOW OR ORBIT",Font=Enum.Font.GothamBold,
        TextSize=11,TextColor3=C.muted,TextXAlignment=Enum.TextXAlignment.Left},targetCard)
    local targetField=create("TextBox",{Position=UDim2.fromOffset(12,31),
        Size=UDim2.new(1,-24,0,37),BackgroundColor3=C.bg,BorderSizePixel=0,
        Text=savedConfig.movementTarget,PlaceholderText="Enter username or unique display name",
        PlaceholderColor3=C.muted,TextColor3=C.text,
        Font=Enum.Font.Gotham,TextSize=12,ClearTextOnFocus=false},targetCard)
    corners(targetField,8)
    create("UIPadding",{PaddingLeft=UDim.new(0,10)},targetField)
    link(allConnections,targetField:GetPropertyChangedSignal("Text"),function()
        if not alive then return end
        savedConfig.movementTarget=targetField.Text:sub(1,60)
        V3Defense.Movement.targetChanged()
    end)
    link(allConnections,targetField.FocusLost,function()
        if alive then saveSettings() end
    end)

    switch(pages.Movement,"FOLLOW PLAYER  •  4 STUDS BEHIND","Follow",function(on)
        if on then
            enabled.Orbit=false
            if switchRestore.Orbit then switchRestore.Orbit() end
        end
        V3Defense.Movement.setMode("Follow",on)
    end,"Match the player's rotation every frame; reconnect after respawns")
    switch(pages.Movement,"ORBIT PLAYER  •  RADIUS 7","Orbit",function(on)
        if on then
            enabled.Follow=false
            if switchRestore.Follow then switchRestore.Follow() end
        end
        V3Defense.Movement.setMode("Orbit",on)
    end,"Move in a horizontal circle around the selected player")
    V3Defense.Movement.statusLabel=note(pages.Movement,"MOVEMENT: IDLE / select a target")
    note(pages.Movement,"Follow and Orbit cannot run together. They pause during grabs, outgoing teleport locks and God Mode recovery. The target's respawn is handled automatically.")

    section(pages.Movement,"Walk Speed  /  16-30 MAX")
    switch(pages.Movement,"WALK SPEED  •  CUSTOM","WalkSpeed",function(on)
        V3Defense.Movement.setSpeed(on)
    end,"Adjust normal Humanoid WalkSpeed; always capped at 30")
    local speedCard=create("Frame",{Size=UDim2.new(1,0,0,81),
        BackgroundColor3=C.card,BorderSizePixel=0},pages.Movement)
    corners(speedCard,10);stroke(speedCard)
    create("TextLabel",{Size=UDim2.new(1,-24,0,19),
        Position=UDim2.fromOffset(12,5),BackgroundTransparency=1,
        Text="WALK SPEED  /  MIN 16  •  MAX 30",Font=Enum.Font.GothamBold,
        TextSize=11,TextColor3=C.muted,TextXAlignment=Enum.TextXAlignment.Left},speedCard)
    local valueInput=create("TextBox",{Size=UDim2.fromOffset(66,36),
        Position=UDim2.fromOffset(57,31),BackgroundColor3=C.bg,
        Text=tostring(savedConfig.walkSpeed),TextColor3=C.text,
        Font=Enum.Font.GothamBold,TextSize=17,ClearTextOnFocus=false},speedCard)
    corners(valueInput,7)
    local speedMinus=create("TextButton",{Size=UDim2.fromOffset(36,36),
        Position=UDim2.fromOffset(12,31),BackgroundColor3=C.off,
        Text="−",TextColor3=C.text,Font=Enum.Font.GothamBold,TextSize=19},speedCard)
    corners(speedMinus,7)
    local speedPlus=create("TextButton",{Size=UDim2.fromOffset(36,36),
        Position=UDim2.fromOffset(132,31),BackgroundColor3=C.off,
        Text="+",TextColor3=C.text,Font=Enum.Font.GothamBold,TextSize=18},speedCard)
    corners(speedPlus,7)
    local speedRail=create("Frame",{Size=UDim2.new(1,-200,0,7),
        Position=UDim2.new(0,183,0,47),BackgroundColor3=C.off,
        BorderSizePixel=0},speedCard)
    corners(speedRail,4)
    local speedFill=create("Frame",{Size=UDim2.fromScale(0,1),
        BackgroundColor3=C.blue,BorderSizePixel=0},speedRail)
    corners(speedFill,4)
    local function setSpeed(n)
        if not alive then return end
        local value=math.clamp(math.floor((tonumber(n) or savedConfig.walkSpeed)+0.5),16,30)
        savedConfig.walkSpeed=value
        valueInput.Text=tostring(value)
        speedFill.Size=UDim2.fromScale((value-16)/14,1)
        V3Defense.Movement.speedChanged()
        saveSettings()
    end
    link(allConnections,speedMinus.Activated,function() setSpeed(savedConfig.walkSpeed-1) end)
    link(allConnections,speedPlus.Activated,function() setSpeed(savedConfig.walkSpeed+1) end)
    link(allConnections,valueInput.FocusLost,function()
        setSpeed(tonumber(valueInput.Text) or savedConfig.walkSpeed)
    end)
    speedFill.Size=UDim2.fromScale((savedConfig.walkSpeed-16)/14,1)
    note(pages.Movement,"Walk Speed and No Slow affect normal walking only. TP Walk remains the separate 140-stud movement toggle; Roblox server rules can override client speed.")
end -- Movement UI scope

section(pages.Movement, "Movement")
switch(pages.Movement, "TP WALK  •  140 STUDS/S", "TPWalk", function(on)
    if on then startTPWalk() else stopTPWalk() end
end, "Move with WASD at about 140 studs/sec, where allowed")
note(pages.Movement, "WASD-controlled, V3-style TP Walk. Adds movement toward approximately 140 studs/sec while walking; stops when OFF.")
note(pages.Movement, "Pauses during grabs, ragdoll recovery, and while seated. The server may correct client-side teleport movement.")
switch(pages.Movement, "NO SLOW  •  MOVEMENT RECOVERY", "NoSlow", function(on)
    V3Defense.NoSlow.setEnabled(on)
    if not on and V3Defense.NoSlow.statusLabel then
        V3Defense.NoSlow.statusLabel.Text = "NO SLOW: OFF"
    end
end, "Restore walk speed after slowdowns; automatically re-arms on respawn")
V3Defense.NoSlow.statusLabel=note(pages.Movement, "NO SLOW: OFF")
note(pages.Movement, "Restores local WalkSpeed when a slowing effect reduces it. Pauses while grabbed, seated or teleport-locked; servers may override the speed.")

do
-- PLAYER ACTIONS: a single name field drives all actions. Type ALL for all eligible players.
section(pages.Bring,"V3 PLAYER ACTIONS")
note(pages.Bring,"Bring works on whitelisted and non-whitelisted players. Type ALL for everyone else online, or a player's username. Other actions still skip protected players.")
local inputCard=create("Frame",{Size=UDim2.new(1,0,0,77),BackgroundColor3=C.card,BorderSizePixel=0},pages.Bring)
corners(inputCard,10);stroke(inputCard)
create("TextLabel",{Position=UDim2.fromOffset(12,6),Size=UDim2.new(1,-24,0,20),
    BackgroundTransparency=1,Text="TARGET PLAYER  /  OR TYPE ALL",Font=Enum.Font.GothamBold,
    TextSize=11,TextColor3=C.muted,TextXAlignment=Enum.TextXAlignment.Left},inputCard)
local targetInput=create("TextBox",{Position=UDim2.fromOffset(12,32),Size=UDim2.new(1,-24,0,35),
    BackgroundColor3=C.bg,BorderSizePixel=0,TextColor3=C.text,Font=Enum.Font.Gotham,
    TextSize=13,Text=savedConfig.bringTarget,ClearTextOnFocus=false,
    PlaceholderText="all / exact name / partial name",PlaceholderColor3=C.muted},inputCard)
corners(targetInput,7)
create("UIPadding",{PaddingLeft=UDim.new(0,9)},targetInput)
local function currentTarget()
    local query=targetInput.Text:sub(1,100)
    savedConfig.bringTarget=query
    saveSettings()
    return query
end
V3Defense.BringV3.getGymbanQuery=function() return targetInput.Text end
link(allConnections,targetInput.FocusLost,function()
    if not alive then return end
    local current=currentTarget()
    if V3Defense.BringV3.gymban and V3Defense.BringV3.update then
        V3Defense.BringV3.update("GYMBAN targeting "..current.." next pass")
    end
end)
local function actionButton(label,highlight)
    local button=create("TextButton",{Size=UDim2.new(1,0,0,43),
        BackgroundColor3=highlight and C.blue or C.card,
        BorderSizePixel=0,Text=label,Font=Enum.Font.GothamBold,TextSize=12,
        TextColor3=highlight and C.bg or C.text,AutoButtonColor=true},pages.Bring)
    corners(button,9)
    if not highlight then stroke(button) end
    local baseColor = highlight and C.blue or C.card
    link(allConnections,button.MouseEnter,function()
        if alive then TweenService:Create(button,TweenInfo.new(0.11),{
            BackgroundColor3 = highlight and Color3.fromRGB(216,218,223)
                or Color3.fromRGB(59,61,67)
        }):Play() end
    end)
    link(allConnections,button.MouseLeave,function()
        if alive then TweenService:Create(button,TweenInfo.new(0.11),{
            BackgroundColor3 = label:find("GYMBAN",1,true) and V3Defense.BringV3.gymban
                and C.blue or baseColor
        }):Play() end
    end)
    return button
end
local bringButton=actionButton("↣   BRING  /  TARGET OR ALL",true)
local instaButton=actionButton("⚡   INSTA  /  TARGET OR ALL",false)
local gymbanButton=actionButton("◎   GYMBAN  /  OFF",false)
local jailButton=actionButton("▣   JAIL  /  TARGET OR ALL",false)
local lockerButton=actionButton("▥   LOCKER  /  TARGET OR ALL",false)
local stopButton=actionButton("×   STOP CURRENT QUEUE",false)
local stateLabel=note(pages.Bring,"PLAYER ACTIONS: IDLE")
V3Defense.BringV3.update=function(message)
    if stateLabel.Parent then stateLabel.Text="  ACTION: "..message end
end
V3Defense.BringV3.onGymbanChanged=function(on)
    if gymbanButton.Parent then
        gymbanButton.Text=on and "◎   GYMBAN  /  ON — CLICK TO STOP" or "◎   GYMBAN  /  OFF"
        gymbanButton.BackgroundColor3=on and C.blue or C.card
        gymbanButton.TextColor3=on and C.bg or C.text
    end
    savedConfig.gymbanEnabled=on
    if alive then saveSettings() end
end
link(allConnections,bringButton.Activated,function()
    if alive then V3Defense.BringV3.execute("bring",currentTarget()) end
end)
link(allConnections,instaButton.Activated,function()
    if alive then V3Defense.BringV3.execute("insta",currentTarget()) end
end)
link(allConnections,gymbanButton.Activated,function()
    if alive then
        V3Defense.BringV3.setGymban(not V3Defense.BringV3.gymban,currentTarget())
    end
end)
link(allConnections,jailButton.Activated,function()
    if alive then V3Defense.BringV3.execute("jail",currentTarget()) end
end)
link(allConnections,lockerButton.Activated,function()
    if alive then V3Defense.BringV3.execute("locker",currentTarget()) end
end)
link(allConnections,stopButton.Activated,function()
    if alive then V3Defense.BringV3.stop() end
end)
note(pages.Bring,"JAIL / LOCKER: type ALL to queue every eligible player (Jail/Locker ALL run a V3-style second pass). Type a name for one player. No XYZ field needed; the decoded V3 destinations are built in. Server results are not guaranteed.")
note(pages.Bring,"GYMBAN FIX: type a current player's exact username or DisplayName (e.g. Byron), then click GYMBAN. While ON it follows edits to this box. Whitelisted targets remain protected.")
note(pages.Bring,"INSTA remains exactly (0, 400, 0). Jail, Locker and Gymban use CarryRequest, StopCarry and EventTeleportEvent. The server decides whether they work.")
note(pages.Bring,"V3-style temporary position lock: stays at your ORIGINAL location while Bring All / Insta / Gymban requests are sent. Unlocks after the queue, then checks for late server teleports. STOP unlocks immediately.")
note(pages.Bring,"All actions require the game's carry/event remotes. The UI reports requests, not confirmed server teleports.")
end -- Player action UI scope

-- VOIDDIVINE V1 : V3-style keyboard HEAD UI for PC.
-- Aim the mouse cursor at a player's character and press E to show their head UI.
-- After selection: B=Bring, V=Void, I=Insta, J=Jail, K=Locker,
-- G=Gymban Once, P=toggle whitelist, X/Escape=Close; L=main hub.
-- Clickable overhead labels/buttons remain as an optional mouse backup.
-- Whitelist protects from Freeze and offensive actions, but NOT from Bring.
-- Authorized script-loader users stay permanently safe in the whitelist.
V3Defense.HeadUI={enabled=false}
do
    local function installHeadUI()
    local HeadUI=V3Defense.HeadUI
    local charConnections={}
    local tagConnections={}
    local headTags={}
    local headLabels={}
    local activePopup=nil
    local activeTarget=nil
    local popupLinks={}
    local lastOpenAt=-math.huge
    local activeWhitelistAction=nil
    local mouse=player:GetMouse()
    local function playerHead(other)
        local c=other and other.Character
        return c and c:FindFirstChild("Head") or nil
    end
    local function eligible(other)
        return other and other:IsA("Player") and other~=player
            and other.Parent==Players and playerHead(other)~=nil
    end
    local function isSystemSafe(other)
        return other and AllowedUsers[other.Name:lower()]==true
    end
    local function safeStatus(other)
        if isSystemSafe(other) then return "SYSTEM SAFE", "system" end
        if safeIds[tostring(other.UserId)] then return "WHITELISTED", "direct" end
        if protected(other) then return "GROUP SAFE", "group" end
        return "NOT WHITELISTED", "normal"
    end
    local function refreshTag(other)
        local badge=headLabels[other]
        if not badge or not badge.Parent then return end
        local label,mode=safeStatus(other)
        local prefix=(mode=="system" or mode=="direct" or mode=="group")
            and "[E SAFE]  " or "[E]  "
        badge.Text=prefix..other.DisplayName
        badge.BackgroundColor3=protected(other) and C.blue or C.card
        badge.TextColor3=protected(other) and C.bg or C.text
    end
    local function refreshTags()
        for other in pairs(headLabels) do refreshTag(other) end
    end
    HeadUI.refreshTags=refreshTags
    local function setUserProtection(other,protectUser)
        if not eligible(other) or isSystemSafe(other) then return end
        local id=tostring(other.UserId)
        local tokens={}
        for word in tostring(safeInput):gmatch("[^,%s;]+") do
            if word:gsub("^@","")~=id then
                tokens[#tokens+1]=word
            end
        end
        if protectUser then tokens[#tokens+1]=id end
        updateSafeList(table.concat(tokens," "))
        if V3Defense.safeListInput and V3Defense.safeListInput.Parent then
            V3Defense.safeListInput.Text=safeInput
        end
        refreshSafeMatches()
        refreshTags()
        saveSettings()
    end
    local function closePopup()
        disconnect(popupLinks)
        if activePopup then pcall(function() activePopup:Destroy() end) end
        activePopup=nil
        activeTarget=nil
        activeWhitelistAction=nil
    end
    local function showPopup(other)
        if not alive or not HeadUI.enabled or not eligible(other) then return end
        local _,_,ownRoot=characterParts()
        local head=playerHead(other)
        if not head or not ownRoot or (head.Position-ownRoot.Position).Magnitude>60 then return end
        local now=os.clock()
        if now-lastOpenAt<0.17 then return end
        lastOpenAt=now
        if activePopup and activePopup.Parent and activeTarget==other then
            closePopup()
            return
        end
        closePopup()
        local billboard=create("BillboardGui",{
            Name="VoidDivineV1HeadMenu", Adornee=head,
            AlwaysOnTop=true,Active=true,Enabled=true,
            Size=UDim2.fromOffset(286,429),
            StudsOffsetWorldSpace=Vector3.new(0,6.8,0),
            MaxDistance=100,LightInfluence=0,
            ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
        },player:WaitForChild("PlayerGui"))
        activePopup=billboard
        activeTarget=other
        local frame=create("Frame",{
            Size=UDim2.fromScale(1,1), BackgroundColor3=C.bg,
            BorderSizePixel=0,Active=true,
        },billboard)
        corners(frame,12)
        stroke(frame)
        create("Frame",{Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,3),
            BorderSizePixel=0,BackgroundColor3=C.blue},frame)
        create("TextLabel",{Position=UDim2.fromOffset(13,11),
            Size=UDim2.new(1,-26,0,23),BackgroundTransparency=1,
            Text="VOIDDIVINE V1  /  E SELECTED",
            Font=Enum.Font.GothamBold,TextSize=13,TextColor3=C.text,
            TextXAlignment=Enum.TextXAlignment.Left},frame)
        create("TextLabel",{Position=UDim2.fromOffset(13,35),
            Size=UDim2.new(1,-26,0,21),BackgroundTransparency=1,
            Text="@"..other.Name,TextTruncate=Enum.TextTruncate.AtEnd,
            Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.muted,
            TextXAlignment=Enum.TextXAlignment.Left},frame)
        local stateLabel=create("TextLabel",{
            Position=UDim2.fromOffset(13,58),Size=UDim2.new(1,-26,0,19),
            BackgroundTransparency=1,Text="",
            Font=Enum.Font.GothamBold,TextSize=10,TextColor3=C.muted,
            TextXAlignment=Enum.TextXAlignment.Left,
        },frame)
        local safeButton=create("TextButton",{
            Position=UDim2.fromOffset(12,83),Size=UDim2.new(1,-24,0,34),
            BackgroundColor3=C.blue,BorderSizePixel=0,Text="[P]  ADD TO WHITELIST",
            Font=Enum.Font.GothamBold,TextSize=11,TextColor3=C.bg,
            AutoButtonColor=true,
        },frame)
        corners(safeButton,7)
        local choices={
            {"B","BRING","bring"},
            {"I","INSTA  /  0,400,0","insta"},
            {"V","VOID","void"},
            {"J","JAIL","jail"},
            {"K","LOCKER","locker"},
            {"G","GYMBAN ONCE","gymban"},
        }
        local actionButtons={}
        local function performAction(mode)
            if not alive or not HeadUI.enabled or not eligible(other) then return end
            if mode~="bring" and protected(other) then
                stateLabel.Text="WHITELISTED: only Bring allowed"
                return
            end
            V3Defense.BringV3.execute(mode,other.Name)
            closePopup()
        end
        for index,entry in ipairs(choices) do
            local button=create("TextButton",{
                Position=UDim2.fromOffset(12,122+(index-1)*36),
                Size=UDim2.new(1,-24,0,32),
                BackgroundColor3=index==1 and C.blue or C.card,
                BorderSizePixel=0,Text="["..entry[1].."]   "..entry[2],
                Font=Enum.Font.GothamBold,TextSize=11,
                TextColor3=index==1 and C.bg or C.text,
                AutoButtonColor=true,
            },frame)
            corners(button,7)
            actionButtons[#actionButtons+1]=button
            link(popupLinks,button.Activated,function()
                performAction(entry[3])
            end)
        end
        local function repaint()
            if not activePopup or activeTarget~=other then return end
            local label,mode=safeStatus(other)
            stateLabel.Text="STATUS  /  "..label
            stateLabel.TextColor3=protected(other) and C.text or C.muted
            if mode=="system" then
                safeButton.Text="[P]  SYSTEM WHITELIST  /  LOCKED"
            elseif mode=="direct" then
                safeButton.Text="[P]  REMOVE FROM WHITELIST"
            elseif mode=="group" then
                safeButton.Text="[P]  SAFE VIA GROUP FILTER"
            else
                safeButton.Text="[P]  ADD TO WHITELIST"
            end
            local editable=mode=="direct" or mode=="normal"
            safeButton.Active=editable
            safeButton.AutoButtonColor=editable
            safeButton.BackgroundColor3=editable and C.blue or C.off
            safeButton.TextColor3=editable and C.bg or C.text
            for index,button in ipairs(actionButtons) do
                -- The first Head UI button is Bring: usable even when protected.
                local allowed=(index==1 or not protected(other))
                button.Active=allowed
                button.AutoButtonColor=allowed
                button.BackgroundColor3=allowed and (index==1 and C.blue or C.card) or C.off
                button.TextColor3=allowed and (index==1 and C.bg or C.text) or C.muted
            end
        end
        local function toggleSelectedWhitelist()
            if not alive or not HeadUI.enabled or not eligible(other) then return end
            local _,mode=safeStatus(other)
            if mode=="direct" then
                setUserProtection(other,false)
            elseif mode=="normal" then
                setUserProtection(other,true)
            end
            repaint()
        end
        activeWhitelistAction=toggleSelectedWhitelist
        link(popupLinks,safeButton.Activated,toggleSelectedWhitelist)
        local closeButton=create("TextButton",{
            Position=UDim2.fromOffset(12,342),Size=UDim2.new(1,-24,0,31),
            BackgroundColor3=C.off,BorderSizePixel=0,Text="[X]  CLOSE PLAYER MENU",
            Font=Enum.Font.GothamBold,TextSize=10,TextColor3=C.text,
        },frame)
        corners(closeButton,6)
        link(popupLinks,closeButton.Activated,closePopup)
        create("TextLabel",{
            Position=UDim2.fromOffset(10,383),Size=UDim2.new(1,-20,0,32),
            BackgroundTransparency=1,
            Text="E = SELECT PLAYER  •  P = WHITELIST\nL = HUB  •  X = CLOSE",
            TextWrapped=true,
            Font=Enum.Font.Gotham,TextSize=10,TextColor3=C.muted,
            TextXAlignment=Enum.TextXAlignment.Center,
        },frame)
        repaint()
    end
    -- E only selects the player actually under the mouse; it never picks
    -- an arbitrary nearby character. Accessory handles count as character hits.
    local function hoveredPlayer()
        local _,_,ownRoot=characterParts()
        if not ownRoot then return nil end
        local target=mouse.Target
        local node=target
        while node and node~=workspace do
            if node:IsA("Model") then
                local other=Players:GetPlayerFromCharacter(node)
                if eligible(other) then
                    local head=playerHead(other)
                    if head and (head.Position-ownRoot.Position).Magnitude<=60 then
                        return other
                    end
                end
            end
            node=node.Parent
        end
        -- A small screen-space fallback helps with thin R6 limbs/hair.
        -- Never select through a solid world obstacle if mouse.Target exists.
        if target then return nil end
        local camera=workspace.CurrentCamera
        if not camera then return nil end
        local pointer=Vector2.new(mouse.X,mouse.Y)
        local best,bestPixels=nil,26
        for _,other in ipairs(Players:GetPlayers()) do
            if eligible(other) then
                local head=playerHead(other)
                local root=other.Character and other.Character:FindFirstChild("HumanoidRootPart")
                if head and root
                    and (head.Position-ownRoot.Position).Magnitude<=60 then
                    local top,visible=camera:WorldToViewportPoint(head.Position)
                    local bottom,visible2=camera:WorldToViewportPoint(root.Position)
                    if visible and visible2 and top.Z>0 and bottom.Z>0 then
                        local pa=Vector2.new(top.X,top.Y)
                        local pb=Vector2.new(bottom.X,bottom.Y)
                        local line=pb-pa
                        local factor=math.clamp((pointer-pa):Dot(line)
                            / math.max(line:Dot(line),1),0,1)
                        local pixels=(pointer-(pa+line*factor)).Magnitude
                        if pixels<bestPixels then
                            best,bestPixels=other,pixels
                        end
                    end
                end
            end
        end
        return best
    end
    local function removeTag(other)
        if tagConnections[other] then
            disconnect(tagConnections[other])
            tagConnections[other]=nil
        end
        if headTags[other] then pcall(function() headTags[other]:Destroy() end) end
        headTags[other],headLabels[other]=nil,nil
    end
    local function attachToCharacter(other,char)
        if not HeadUI.enabled or not alive or other==player then return end
        local head=char:FindFirstChild("Head") or char:WaitForChild("Head",6)
        if not head or not HeadUI.enabled or not alive then return end
        removeTag(other)
        local tag=create("BillboardGui",{
            Name="VoidDivineV1ClickHead",Adornee=head,AlwaysOnTop=true,
            Active=true,Enabled=true,
            Size=UDim2.fromOffset(174,33),
            StudsOffsetWorldSpace=Vector3.new(0,3.6,0),
            MaxDistance=55,LightInfluence=0,
        },player:WaitForChild("PlayerGui"))
        headTags[other]=tag
        local badge=create("TextButton",{
            Name="ClickToOpen",Size=UDim2.fromScale(1,1),
            BackgroundColor3=C.card,BorderSizePixel=0,
            Font=Enum.Font.GothamBold,TextSize=11,
            Text="[+]  "..other.DisplayName,
            TextColor3=C.text,TextTruncate=Enum.TextTruncate.AtEnd,
            AutoButtonColor=true,
        },tag)
        corners(badge,7)
        stroke(badge)
        headLabels[other]=badge
        refreshTag(other)
        tagConnections[other]={}
        link(tagConnections[other],badge.Activated,function()
            showPopup(other)
        end)
    end
    local function addPlayer(other)
        if other==player then return end
        if charConnections[other] then charConnections[other]:Disconnect() end
        charConnections[other]=other.CharacterAdded:Connect(function(char)
            task.spawn(attachToCharacter,other,char)
        end)
        if other.Character then task.spawn(attachToCharacter,other,other.Character) end
    end
    local function shutdown()
        HeadUI.enabled=false
        closePopup()
        stopFeatureConnections("HeadUI")
        for other in pairs(headTags) do removeTag(other) end
        for _,con in pairs(charConnections) do pcall(function() con:Disconnect() end) end
        table.clear(charConnections)
    end
    function HeadUI.setEnabled(on)
        shutdown()
        if not on or not alive then return end
        HeadUI.enabled=true
        featureLink("HeadUI",Players.PlayerAdded,addPlayer)
        featureLink("HeadUI",Players.PlayerRemoving,function(other)
            if activeTarget==other then closePopup() end
            removeTag(other)
            if charConnections[other] then
                charConnections[other]:Disconnect()
                charConnections[other]=nil
            end
        end)
        -- Keyboard flow: aim mouse at player -> E -> action letter.
        -- L remains the separate main-hub toggle, handled below.
        featureLink("HeadUI",UserInputService.InputBegan,function(input,processed)
            if processed or not alive or not HeadUI.enabled then return end
            if UserInputService:GetFocusedTextBox() then return end
            if input.UserInputType~=Enum.UserInputType.Keyboard then return end
            local key=input.KeyCode
            if key==Enum.KeyCode.E then
                local target=hoveredPlayer()
                if target then
                    showPopup(target) -- same target toggles it off
                elseif activePopup then
                    closePopup()
                end
                return
            end
            if not activePopup or not activePopup.Parent
                or not eligible(activeTarget) then return end
            if key==Enum.KeyCode.X or key==Enum.KeyCode.Escape then
                closePopup()
                return
            end
            if key==Enum.KeyCode.P then
                if activeWhitelistAction then activeWhitelistAction() end
                return
            end
            local modes={
                [Enum.KeyCode.B]="bring",
                [Enum.KeyCode.I]="insta",
                [Enum.KeyCode.V]="void",
                [Enum.KeyCode.J]="jail",
                [Enum.KeyCode.K]="locker",
                [Enum.KeyCode.G]="gymban",
            }
            local mode=modes[key]
            if not mode then return end
            local selected=activeTarget
            if mode~="bring" and protected(selected) then return end
            V3Defense.BringV3.execute(mode,selected.Name)
            closePopup()
        end)
        featureLink("HeadUI",RunService.Heartbeat,function()
            if not activePopup then return end
            if not activePopup.Parent or not eligible(activeTarget) then
                closePopup()
                return
            end
            local _,_,root=characterParts()
            local head=playerHead(activeTarget)
            if root and head and (root.Position-head.Position).Magnitude>65 then
                closePopup()
            end
        end)
        for _,other in ipairs(Players:GetPlayers()) do addPlayer(other) end
    end
    HeadUI.shutdown=shutdown
    HeadUI.openUnderMouse=function()
        if HeadUI.enabled then
            local other=hoveredPlayer()
            if other then showPopup(other) end
        end
    end
    end -- installHeadUI (separate function scope avoids Luau local budget)
    installHeadUI()
end

local requestUnload
do

-- DASHBOARD: overview and quick navigation. Cards are informational, not extra loops.
section(pages.Dashboard, "Control Center")
local welcome = create("Frame", {
    Size = UDim2.new(1, 0, 0, 96), BackgroundColor3 = C.card, BorderSizePixel = 0,
}, pages.Dashboard)
corners(welcome, 13)
create("UIStroke",{Color=C.stroke,Thickness=1,Transparency=0.35},welcome)
create("UIGradient", {Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.softBlue),
    ColorSequenceKeypoint.new(1, C.card),
}), Rotation = 10}, welcome)
create("TextLabel", {
    Position = UDim2.fromOffset(15, 13), Size = UDim2.new(1,-30,0,29),
    BackgroundTransparency = 1, Text = "Welcome back, @" .. player.Name,
    Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
}, welcome)
create("TextLabel", {
    Position = UDim2.fromOffset(15, 51), Size = UDim2.new(1,-30,0,35),
    BackgroundTransparency = 1,
    Text = "PRIVATE BUILD  /  V3-STYLE INTERFACE  /  WHITELIST VERIFIED",
    Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = C.muted,
    TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
}, welcome)
local dashboardStat = create("Frame", {
    Size = UDim2.new(1, 0, 0, 75), BackgroundColor3 = C.panel, BorderSizePixel = 0,
}, pages.Dashboard)
corners(dashboardStat, 10)
create("TextLabel", {
    Position = UDim2.fromOffset(15, 12), Size = UDim2.fromOffset(200, 18),
    BackgroundTransparency = 1, Text = "ACTIVE CONTROLS", Font = Enum.Font.GothamBold,
    TextSize = 10, TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left,
}, dashboardStat)
dashboardActiveLabel = create("TextLabel", {
    Position = UDim2.fromOffset(15, 30), Size = UDim2.fromOffset(160, 38),
    BackgroundTransparency = 1, Text = "0 / 11", Font = Enum.Font.GothamBlack,
    TextSize = 25, TextColor3 = C.cyan, TextXAlignment = Enum.TextXAlignment.Left,
}, dashboardStat)
local dashboardDetail = create("TextLabel", {
    Position = UDim2.new(1,-210,0,22), Size = UDim2.fromOffset(197, 37),
    BackgroundTransparency = 1, Text = "11 MODULES   •   V3 UI\nSERVER RULES STILL APPLY",
    Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.muted,
    TextXAlignment = Enum.TextXAlignment.Right,
}, dashboardStat)
section(pages.Dashboard, "Quick Navigation")
local function dashboardLink(title, description, tab)
    local button = create("TextButton", {
        Size = UDim2.new(1,0,0,47), BackgroundColor3 = C.card,
        BorderSizePixel = 0, Text = "    " .. title .. "    /    " .. description,
        TextSize = 11, Font = Enum.Font.GothamBold, TextColor3 = C.text,
        TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false,
    }, pages.Dashboard)
    corners(button, 9)
    link(allConnections, button.Activated, function()
        if not alive then return end
        activeTab = tab
        paintTab(tab)
        saveSettings()
    end)
    link(allConnections, button.MouseEnter, function()
        TweenService:Create(button, TweenInfo.new(0.15), {BackgroundColor3 = C.softBlue}):Play()
    end)
    link(allConnections, button.MouseLeave, function()
        TweenService:Create(button, TweenInfo.new(0.15), {BackgroundColor3 = C.card}):Play()
    end)
end
dashboardLink("FREEZE", "Players & protection", "Freeze")
dashboardLink("PROTECTION", "Anti Farm / Death TP / Anti Void", "Protection")
dashboardLink("BRING", "One player or all eligible", "Bring")
dashboardLink("ANNOUNCEMENTS", "Broadcast message", "Announcements")
dashboardLink("SETTINGS", "UI size & unload", "Settings")

-- ANNOUNCEMENTS: from ILOVESCRIPTS(1).txt, one message per button press.
section(pages.Announcements, "Announcement System")
note(pages.Announcements, "Uses ReplicatedStorage.AnnouncementRequest (RemoteEvent). This is a one-shot button, not a spam loop.")
local announceCard = create("Frame", {
    Size = UDim2.new(1, 0, 0, 113), BackgroundColor3 = C.card, BorderSizePixel = 0,
}, pages.Announcements)
corners(announceCard, 10)
stroke(announceCard)
create("TextLabel", {
    Position = UDim2.fromOffset(12,8), Size = UDim2.new(1,-24,0,20),
    BackgroundTransparency = 1, Text = "YOUR MESSAGE", Font = Enum.Font.GothamBold,
    TextSize = 11, TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left,
}, announceCard)
local announcementInput = create("TextBox", {
    Position = UDim2.fromOffset(12,35), Size = UDim2.new(1,-24,0,65),
    BackgroundColor3 = C.bg, BorderSizePixel = 0, TextColor3 = C.text,
    Text = announcementMessage, PlaceholderText = "Type an announcement...",
    PlaceholderColor3 = C.muted, TextWrapped = true, MultiLine = true,
    ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
}, announceCard)
corners(announcementInput, 8)
create("UIPadding", {PaddingLeft=UDim.new(0,10), PaddingTop=UDim.new(0,7)}, announcementInput)
link(allConnections, announcementInput.FocusLost, function()
    if not alive then return end
    announcementMessage = announcementInput.Text:sub(1,180)
    if announcementInput.Text ~= announcementMessage then announcementInput.Text = announcementMessage end
    saveSettings()
end)
local announceButton = create("TextButton", {
    Size = UDim2.new(1,0,0,43), BackgroundColor3 = C.purple,
    BorderSizePixel = 0, Text = "◈    SEND ANNOUNCEMENT", Font = Enum.Font.GothamBold,
    TextColor3 = C.text, TextSize = 12, AutoButtonColor = true,
}, pages.Announcements)
corners(announceButton, 10)
local announcementStatus = note(pages.Announcements, "READY / Send once. Server delivery is not guaranteed.")
local lastAnnouncementAt = -math.huge
link(allConnections, announceButton.Activated, function()
    if not alive then return end
    announcementMessage = announcementInput.Text:sub(1,180)
    saveSettings()
    local msg = announcementMessage:match("^%s*(.-)%s*$")
    if msg == "" then
        announcementStatus.Text = "  ERROR / Type a message first."
        showStatusToast("Type a message before sending")
        return
    end
    local remote = ReplicatedStorage:FindFirstChild("AnnouncementRequest")
    if not remote or not remote:IsA("RemoteEvent") then
        announcementStatus.Text = "  UNAVAILABLE / AnnouncementRequest remote not found."
        showStatusToast("Announcement remote unavailable")
        return
    end
    local now = os.clock()
    if now - lastAnnouncementAt < 5 then
        announcementStatus.Text = "  COOLDOWN / Please avoid repeated announcements."
        return
    end
    lastAnnouncementAt = now
    local ok, why = pcall(function() remote:FireServer(msg) end)
    if ok then
        announcementStatus.Text = "  SENT / Request submitted. Server determines delivery."
        showStatusToast("Announcement request sent")
    else
        announcementStatus.Text = "  ERROR / Remote call failed."
        warn("[VoidDivine V1] Announcement request failed: " .. tostring(why))
        showStatusToast("Announcement could not be sent")
    end
end)

-- SETTINGS: change overall window scale; unload disconnects every active feature.
section(pages.Settings, "Interface Scale")
local resizeFrame = create("Frame", {
    Size = UDim2.new(1,0,0,78), BackgroundColor3 = C.card, BorderSizePixel = 0,
}, pages.Settings)
corners(resizeFrame, 10)
local scaleValueLabel = create("TextLabel", {
    Position = UDim2.fromOffset(14,8), Size = UDim2.new(1,-28,0,22),
    BackgroundTransparency = 1, Text = "WINDOW SIZE: 100%",
    Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
}, resizeFrame)
local function applyWindowScale(value, persist)
    windowScale = math.clamp(math.floor(value*100+0.5)/100, 0.72, 1.28)
    panelUIScale.Scale = windowScale
    scaleValueLabel.Text = "WINDOW SIZE: " .. tostring(math.floor(windowScale*100+0.5)) .. "%"
    if persist ~= false then saveSettings() end
end
local sizeDown = create("TextButton", {
    Position = UDim2.fromOffset(14,41), Size = UDim2.fromOffset(110,29),
    BackgroundColor3 = C.panel, BorderSizePixel = 0, Text = "−  SMALLER",
    Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text,
}, resizeFrame)
corners(sizeDown, 7)
local sizeUp = create("TextButton", {
    Position = UDim2.fromOffset(134,41), Size = UDim2.fromOffset(110,29),
    BackgroundColor3 = C.panel, BorderSizePixel = 0, Text = "+  BIGGER",
    Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text,
}, resizeFrame)
corners(sizeUp, 7)
local resetSize = create("TextButton", {
    Position = UDim2.fromOffset(254,41), Size = UDim2.fromOffset(110,29),
    BackgroundColor3 = C.softBlue, BorderSizePixel = 0, Text = "RESET 100%",
    Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text,
}, resizeFrame)
corners(resetSize, 7)
link(allConnections, sizeDown.Activated, function() if alive then applyWindowScale(windowScale-0.10) end end)
link(allConnections, sizeUp.Activated, function() if alive then applyWindowScale(windowScale+0.10) end end)
link(allConnections, resetSize.Activated, function() if alive then applyWindowScale(1.0) end end)
link(allConnections, zoomOut.Activated, function() if alive then applyWindowScale(windowScale-0.10) end end)
link(allConnections, zoomIn.Activated, function() if alive then applyWindowScale(windowScale+0.10) end end)
applyWindowScale(windowScale, false)
note(pages.Settings, "Scale persists when local file storage is available. The header −/+ buttons also resize this window.")
do -- Keep Head UI settings locals out of the large main function.
section(pages.Settings, "V3 Head UI")
note(pages.Settings,"PC Head UI: point mouse at a player, press E, then B=Bring / V=Void / I=Insta / J=Jail / K=Locker / G=Gymban / P=Whitelist. X closes; L toggles hub. Whitelisted players can still be brought.")
local headUIToggle=create("TextButton",{Size=UDim2.new(1,0,0,44),
    BackgroundColor3=C.card,BorderSizePixel=0,Text="HEAD UI: OFF",
    Font=Enum.Font.GothamBold,TextSize=12,TextColor3=C.text},pages.Settings)
corners(headUIToggle,9)
local function paintHeadUI()
    local active=V3Defense.HeadUI.enabled
    headUIToggle.Text=active and "HEAD UI: ON  •  HOVER PLAYER + E" or "HEAD UI: OFF"
    headUIToggle.BackgroundColor3=active and C.blue or C.card
    headUIToggle.TextColor3=active and C.bg or C.text
end
link(allConnections,headUIToggle.Activated,function()
    if not alive then return end
    V3Defense.HeadUI.setEnabled(not V3Defense.HeadUI.enabled)
    savedConfig.headUIEnabled=V3Defense.HeadUI.enabled
    savedConfig.headUIPreferenceSet=true
    paintHeadUI()
    saveSettings()
end)
V3Defense.HeadUI.setEnabled(savedConfig.headUIEnabled)
paintHeadUI()
end -- Head UI settings scope

section(pages.Settings, "Session Control")
local unloadBtn = create("TextButton", {
    Size = UDim2.new(1,0,0,46), BackgroundColor3 = Color3.fromRGB(107,39,61),
    BorderSizePixel = 0, Text = "⏻     UNLOAD VOIDDIVINE V1",
    Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.text,
}, pages.Settings)
corners(unloadBtn, 10)
link(allConnections, unloadBtn.Activated, function()
    if requestUnload then requestUnload() end
end)
note(pages.Settings, "Unload disconnects features, releases Auto Block, and removes the UI. Your saved preferences remain available for next run.")

end -- Dashboard, Announcement and Settings UI

-- Favorite Game prompts intentionally disabled: VoidDivine V1 does not
-- create, request or display a favorite-game popup.
-- Other scripts and native Roblox UI remain outside this script's control.

-- Restore the last selected ON/OFF buttons. This also starts each saved feature.
for _, key in ipairs({"AutoDecline", "Freeze", "AntiGrab", "AntiRagdoll", "AutoBlock", "TPWalk", "WalkSpeed", "Follow", "Orbit", "NoSlow", "GodMode", "AntiFarm", "AntiTP", "AntiVoid", "DeathTP"}) do
    if restoredEnabled[key] then
        enabled[key] = true
        if switchRestore[key] then switchRestore[key]() end
    end
end
refreshPulse()

-- Resume Gymban only after restoring all main toggles, so the first
-- preference save does not accidentally overwrite their ON states.
if savedConfig.gymbanEnabled then
    V3Defense.BringV3.setGymban(true,savedConfig.bringTarget)
end

-- Dragging, minimizing, and full cleanup.
local dragging = false
local startPos, startPanelPos, dragEndConnection
link(allConnections, header.InputBegan, function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    dragging = true
    startPos, startPanelPos = input.Position, panel.Position
    if dragEndConnection then dragEndConnection:Disconnect() end
    dragEndConnection = input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
            dragging = false
            if dragEndConnection then dragEndConnection:Disconnect(); dragEndConnection = nil end
        end
    end)
end)
link(allConnections, UserInputService.InputChanged, function(input)
    if not dragging or not startPos then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local delta = input.Position - startPos
    panel.Position = UDim2.new(startPanelPos.X.Scale, startPanelPos.X.Offset + delta.X,
        startPanelPos.Y.Scale, startPanelPos.Y.Offset + delta.Y)
end)
local minimized = false
link(allConnections, minimize.Activated, function()
    minimized = not minimized
    sidebar.Visible, shell.Visible, status.Visible, separator.Visible =
        not minimized, not minimized, not minimized, not minimized
    panel.Size = minimized and UDim2.fromOffset(WIN_W, 75) or UDim2.fromOffset(WIN_W, WIN_H)
    minimize.Text = minimized and "+" or "−"
end)
link(allConnections, UserInputService.InputBegan, function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.L then
        panel.Visible = not panel.Visible
    end
end)

local cleaned = false
local function cleanup()
    if cleaned then return end
    cleaned = true
    -- Save before resetting switches so their preferences survive closing.
    saveSettings()
    alive = false
    for key in pairs(enabled) do enabled[key] = false end
    if pulseConnection then pulseConnection:Disconnect(); pulseConnection = nil end
    stopFreeze()
    stopTPWalk()
    V3Defense.Movement.shutdown()
    V3Defense.NoSlow.shutdown()
    V3Defense.BringV3.shutdown()
    V3Defense.HeadUI.shutdown()
    V3Defense.stopGodMode()
    V3Defense.stopRecovery()
    V3Defense.DeathTP.stop()
    stopAutoDecline()
    stopAntiRagdoll()
    allConnections.grabReliability.stop()
    blockEpoch = blockEpoch + 1
    if recoveryConnection then recoveryConnection:Disconnect(); recoveryConnection = nil end
    requestBlock(false)
    disconnect(allConnections)
    if dragEndConnection then dragEndConnection:Disconnect(); dragEndConnection = nil end
end
screen.Destroying:Connect(cleanup)
requestUnload = function()
    if cleaned then return end
    cleanup()
    if screen.Parent then screen:Destroy() end
end
link(allConnections, close.Activated, requestUnload)

refreshStatus()
-- Finish the authenticated loading intro only after the full UI exists.
local function finishIntro()
    if not loginState.gui.Parent then
        if alive then panel.Visible = true end
        return
    end
    loginState.step.Text = "✓  ALL MODULES INITIALIZED  /  READY"
    loginState.hint.Text = "Access granted. Your private command centre is online."
    if loginState.footer then
        loginState.footer.Text = "01  VERIFIED      /      02  LOADED      /      03  READY  ✓"
        loginState.footer.TextColor3 = Color3.fromRGB(245,246,248)
    end
    local remaining = math.max(0, 1.1 - (os.clock() - loginState.start))
    task.delay(remaining, function()
        if not loginState.gui.Parent then
            if alive then panel.Visible = true end
            return
        end
        TweenService:Create(loginState.fill, TweenInfo.new(0.32, Enum.EasingStyle.Quad),
            {Size = UDim2.fromScale(1, 1)}):Play()
        task.delay(0.42, function()
            if not loginState.gui.Parent then return end
            if alive then
                panelUIScale.Scale = math.max(0.55, windowScale * 0.91)
                panel.Visible = true
                TweenService:Create(panelUIScale,
                    TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    {Scale=windowScale}):Play()
            end
            TweenService:Create(loginState.card, TweenInfo.new(0.18),
                {BackgroundTransparency = 1}):Play()
            TweenService:Create(loginState.shade, TweenInfo.new(0.18),
                {BackgroundTransparency = 1}):Play()
            for _, obj in ipairs(loginState.card:GetDescendants()) do
                if obj:IsA("TextLabel") then
                    TweenService:Create(obj, TweenInfo.new(0.18),
                        {TextTransparency = 1}):Play()
                end
            end
            task.delay(0.20, function()
                if loginState.gui.Parent then loginState.gui:Destroy() end
            end)
        end)
    end)
end
finishIntro()
-- No Favorite Game offer is scheduled or created by this hub.
print("[VoidDivine V1] Insta=(0,400,0) | Mouse-click overhead badges or V | L main hub | per-player safe list | defenses | Unload")
print("[VoidDivine V1] Client-only whitelist is not secure authorization; server controls gameplay outcomes.")
