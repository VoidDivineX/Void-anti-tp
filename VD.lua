-- VDX PRIME 2027 MAIN / Anti-Grab and Gamepass Inspector (chat sequence removed)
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

    local function replaceRegion(startMarker,endMarker,replacement,title)
        local beginAt=source:find(startMarker,1,true)
        if not beginAt or source:find(startMarker,beginAt+1,true) then
            error("[VDX MAIN 2027] Source section missing/duplicated: "..title,0)
        end
        local endAt=source:find(endMarker,beginAt+#startMarker,true)
        if not endAt or source:find(endMarker,endAt+1,true) then
            error("[VDX MAIN 2027] Section end missing/duplicated: "..title,0)
        end
        source=source:sub(1,beginAt-1)..replacement..source:sub(endAt)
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

    replaceRegion(
        "    -- VDX chat admin-command sequence. Never infinite chat flooding:",
        "    -- No background Carry Request Loop. Keep manual Stop Carry.",
        [==[
    __VDX_ROOT.section(pages.Extras,"GAMEPASS CHECKER / PLAYER")
    local passTarget=create("TextBox",{
        Name="VDXPassTarget",Size=UDim2.new(1,0,0,40),
        BackgroundColor3=C.card,BorderSizePixel=0,
        Text="",PlaceholderText="Exact player username",
        PlaceholderColor3=C.muted,TextColor3=C.text,
        Font=Enum.Font.Gotham,TextSize=12,ClearTextOnFocus=false,
    },pages.Extras)
    corners(passTarget,11)
    create("UIPadding",{PaddingLeft=UDim.new(0,12)},passTarget)
    local passId=create("TextBox",{
        Name="VDXPassId",Size=UDim2.new(1,0,0,40),
        BackgroundColor3=C.card,BorderSizePixel=0,
        Text="",PlaceholderText="Gamepass ID (numeric)",
        PlaceholderColor3=C.muted,TextColor3=C.text,
        Font=Enum.Font.Gotham,TextSize=12,ClearTextOnFocus=false,
    },pages.Extras)
    corners(passId,11)
    create("UIPadding",{PaddingLeft=UDim.new(0,12)},passId)
    local passButton=create("TextButton",{
        Name="VDXCheckGamepass",Size=UDim2.new(1,0,0,41),
        BackgroundColor3=C.blue,BorderSizePixel=0,
        Text="CHECK GAMEPASS OWNERSHIP",
        Font=Enum.Font.GothamBold,TextColor3=C.bg,TextSize=11,
    },pages.Extras)
    corners(passButton,11)
    local passNote=note(pages.Extras,"GAMEPASS: Enter a username and pass ID.")
    link(__VDX_ROOT.allConnections,passButton.Activated,function()
        if not alive then return end
        local query=tostring(passTarget.Text or ""):gsub("^@","")
            :gsub("^%s+",""):gsub("%s+$",""):lower()
        local id=tonumber(passId.Text)
        if not id or id<1 or id~=math.floor(id) then
            passNote.Text="GAMEPASS: Enter a valid numeric ID"
            return
        end
        local target
        for _,who in ipairs(Players:GetPlayers()) do
            if who.Name:lower()==query then target=who;break end
        end
        if not target then
            passNote.Text="GAMEPASS: Exact player username not found online"
            return
        end
        passNote.Text="GAMEPASS: Checking @"..target.Name.."..."
        task.spawn(function()
            local ok,owns=pcall(function()
                return game:GetService("MarketplaceService"):UserOwnsGamePassAsync(target.UserId,id)
            end)
            if not alive or not passNote.Parent then return end
            if ok then
                passNote.Text="GAMEPASS: @"..target.Name
                    ..(owns and " OWNS " or " DOES NOT OWN ")..tostring(id)
            else
                passNote.Text="GAMEPASS: Roblox ownership check failed"
            end
        end)
    end)
    note(pages.Extras,"Ownership check only; does not grant any in-game commands.")

]==],"remove chat command sequence, preserve gamepass checker")

    replaceUnique(
        '        ["CHAT COMMAND SEQUENCE / PLAYER"]="Optional chat commands.",',
        '        ["GAMEPASS CHECKER / PLAYER"]="Check a player gamepass ownership.",',
        "replace chat sequence hint")

    replaceUnique([==[
        step("Chat commands",function()
            if __VDX_ROOT.V3Defense.stopChatCommands then __VDX_ROOT.V3Defense.stopChatCommands() end
        end)
]==],"", "remove chat sequence cleanup")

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
