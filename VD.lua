-- VDX PRIME 2027 MAIN / Anti-Grab eventless fix + Gamepass Inspector
-- Canonical entrypoint remains VD.lua. Loads the previous full encoded release
-- at an immutable commit, applies only verified source patches in memory.
local pinned="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/53cb7b27b870f12d3f1b10a942a46138449306f5/VD.lua"
local ok,original=pcall(function() return game:HttpGet(pinned) end)
if not ok or type(original)~="string" then
    error("[VDX MAIN 2027] Original release unavailable: "..tostring(original),0)
end
local needle="local _fn,_err=(loadstring or load)(_src)"
local first,last=original:find(needle,1,true)
if not first or original:find(needle,last+1,true) then
    error("[VDX MAIN 2027] Original wrapper changed; refusing unsafe patch",0)
end
local patcher=[====[
local function __VDX_PATCH_MAIN(source)
    local function replaceUnique(old,new,title)
        local startIndex,endIndex=source:find(old,1,true)
        if not startIndex or source:find(old,endIndex+1,true) then
            error("[VDX MAIN 2027] Source patch mismatch: "..title,0)
        end
        source=source:sub(1,startIndex-1)..new..source:sub(endIndex+1)
    end

    replaceUnique([==[
    if locked and os.clock()-__VDX_ROOT.allConnections.grabReliability.signals.at <= 1.75 then return true end
    return (hum.PlatformStand or (hum.Sit and not hum.SeatPart))
        and __VDX_ROOT.attachedToAnotherPlayer(char, root)
]==],[==[
    local now=os.clock()
    local eventRecent=now-__VDX_ROOT.allConnections.grabReliability.signals.at<=1.75
    local declineRecent=__VDX_ROOT.declineState
        and now-(__VDX_ROOT.declineState.lastIncoming or -math.huge)<=1.75
    if locked and (eventRecent or declineRecent) then return true end
    -- Some games lock the local avatar without replicating CarryStarted.
    -- A true anchor/PlatformStand is stronger evidence than proximity.
    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart
        and (root.Anchored or hum.PlatformStand) then return true end
    return (hum.PlatformStand or (hum.Sit and not hum.SeatPart))
        and __VDX_ROOT.attachedToAnotherPlayer(char, root)
]==],"eventless Anti-Grab detection")

    replaceUnique([==[
        fire("StopCarry")
        fire("DeclineRequest")
        local sent,controller=__VDX_ROOT.requestTFKAntiGrab(now)
]==],[==[
        fire("StopCarry")
        fire("DeclineRequest")
        -- Release locally only when an incoming hold is confirmed.
        -- Freeze's outgoing carry is filtered earlier by the original guards.
        if hum.PlatformStand or (hum.Sit and not hum.SeatPart)
            or root.Anchored then
            recover(char,hum,root)
        end
        if hum.WalkSpeed<1 then
            pcall(function()
                hum.WalkSpeed=enabled.WalkSpeed
                    and math.clamp(tonumber(savedConfig.walkSpeed) or 16,16,30) or 16
            end)
        end
        local sent,controller=__VDX_ROOT.requestTFKAntiGrab(now)
]==],"Anti-Grab movement recovery")

    replaceUnique([==[
    local function sendChat(message)
]==],[==[
    -- Gamepass ownership inspector for the same target field used by
    -- the existing chat command sequence. This grants NO admin commands.
    local inspectPassId=create("TextBox",{
        Name="VDXGamepassId",Size=UDim2.new(1,0,0,40),
        BackgroundColor3=C.card,BorderSizePixel=0,
        Text="",PlaceholderText="Gamepass ID (numeric)",
        PlaceholderColor3=C.muted,TextColor3=C.text,
        Font=Enum.Font.Gotham,TextSize=12,
        ClearTextOnFocus=false
    },pages.Extras)
    corners(inspectPassId,11)
    create("UIPadding",{PaddingLeft=UDim.new(0,12)},inspectPassId)
    local passCheck=create("TextButton",{
        Name="VDXCheckPlayerGamepass",Size=UDim2.new(1,0,0,40),
        BackgroundColor3=C.card,BorderSizePixel=0,
        Text="CHECK TARGET GAMEPASS",TextColor3=C.text,
        Font=Enum.Font.GothamBold,TextSize=11
    },pages.Extras)
    corners(passCheck,11)
    local passResult=note(pages.Extras,"GAMEPASS: Enter target above and an ID to check.")
    link(__VDX_ROOT.allConnections,passCheck.Activated,function()
        if not alive then return end
        local id=tonumber(inspectPassId.Text)
        if not id or id<1 or id~=math.floor(id) then
            passResult.Text="GAMEPASS: Enter a valid numeric gamepass ID"
            return
        end
        local query=tostring(cmdBox.Text or ""):gsub("^@","")
            :gsub("^%s+",""):gsub("%s+$",""):lower()
        local target
        for _,other in ipairs(Players:GetPlayers()) do
            if other.Name:lower()==query or other.DisplayName:lower()==query then
                if target then
                    passResult.Text="GAMEPASS: Ambiguous name; use exact username"
                    return
                end
                target=other
            end
        end
        if not target then
            passResult.Text="GAMEPASS: Enter an exact online player name"
            return
        end
        passResult.Text="GAMEPASS: Checking "..target.Name.."..."
        task.spawn(function()
            local success,owns=pcall(function()
                return game:GetService("MarketplaceService"):UserOwnsGamePassAsync(target.UserId,id)
            end)
            if not alive or not passResult.Parent then return end
            if success then
                passResult.Text="GAMEPASS: @"..target.Name
                    ..(owns and " OWNS " or " DOES NOT OWN ")..tostring(id)
            else
                passResult.Text="GAMEPASS: Could not verify this pass / Roblox API error"
            end
        end)
    end)
    note(pages.Extras,
        "Gamepass ownership alone does not reveal hidden commands or give you permission to use them.")

    local function sendChat(message)
]==],"gamepass inspector UI")

    return source
end
]====]
local inject="local _fn,_err=(loadstring or load)(__VDX_PATCH_MAIN(_src))"
original=original:sub(1,first-1)..inject..original:sub(last+1)
local compile=(loadstring or load)
if type(compile)~="function" then error("[VDX MAIN 2027] No Lua loader available",0) end
local runner,why=compile(patcher.."\n"..original)
if not runner then error("[VDX MAIN 2027] Boot compile failed: "..tostring(why),0) end
return runner()
