-- VDX PRIME 2027 MAIN / V2 instant AntiGrab + classroom AntiFarm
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
    local signal=__VDX_ROOT.allConnections.grabReliability.signals
    local eventRecent=now-signal.at<=1.75
    local isCarryEvent=signal.source=="CarryStarted"
        or signal.source=="Grabbed" or signal.source=="BeingCarried"
    local attached=__VDX_ROOT.attachedToAnotherPlayer(char,root)
    -- An ordinary punch can briefly anchor or PlatformStand our avatar.
    -- Never infer a foreign grab from the lock alone.
    if locked and not __VDX_ROOT.ragdollTrip and not hum.SeatPart
        and ((eventRecent and isCarryEvent) or attached) then
        return true
    end
    return (hum.PlatformStand or (hum.Sit and not hum.SeatPart))
        and attached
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

    -- The vanilla EventTeleportEvent is a CLASSROOM teleport in this game.
    -- It must never be sent by Anti Grab: a local punch/animation lock could
    -- otherwise send OUR character to class with Anti Farm switched OFF.
    replaceUnique([==[
        local sent,controller=__VDX_ROOT.requestTFKAntiGrab(now)
]==],[==[
        -- Keep StopCarry/Decline and local GetUp; do not teleport the owner.
        local sent,controller=false,false
]==],"disable Anti Grab classroom escape")

    replaceUnique([==[
            __VDX_ROOT.allConnections.grabReliability.status("ESCAPE REQUEST PENDING / remote unavailable or cooldown")
]==],[==[
            __VDX_ROOT.allConnections.grabReliability.status("LOCAL RECOVERY / classroom teleport disabled")
]==],"accurate local recovery status")

    replaceRegion(
        "    -- VDX chat admin-command sequence. Never infinite chat flooding:",
        "    -- No background Carry Request Loop. Keep manual Stop Carry.",
        "",
        "remove deprecated chat sequence and gamepass UI")

    replaceUnique(
        '        ["CHAT COMMAND SEQUENCE / PLAYER"]="Optional chat commands.",',
        "",
        "remove old chat hint")

    replaceUnique([==[
        step("Chat commands",function()
            if __VDX_ROOT.V3Defense.stopChatCommands then __VDX_ROOT.V3Defense.stopChatCommands() end
        end)
]==],"", "remove chat sequence cleanup")

    replaceUnique([==[
__VDX_ROOT.FARM_COUNTER_OFFSET=
    __VDX_ROOT.FARM_COUNTER_EVENT_POSITION-__VDX_ROOT.FARM_CLASSROOM_POSITION
]==],[==[
-- Insta-style counter target: Y -100000, never a classroom coordinate.
-- The server still decides whether the target is moved.
__VDX_ROOT.FARM_COUNTER_OFFSET=Vector3.new(0,-100000,0)
]==],"Anti Farm void counter target coordinates")

    replaceUnique([==[
                    local off=__VDX_ROOT.FARM_COUNTER_OFFSET
                    local safeOffset=off.X==off.X and off.Y==off.Y and off.Z==off.Z
                        and math.abs(off.X)<=10 and math.abs(off.Y)<=10
                        and math.abs(off.Z)<=10
]==],[==[
                    -- Explicit coordinate lock: no arbitrary or stale offsets.
                    local off=__VDX_ROOT.FARM_COUNTER_OFFSET
                    local safeOffset=off.X==0 and off.Y==-100000 and off.Z==0
]==],"Anti Farm void coordinate validation")

    replaceUnique([==[
                    if sendOK then
                        task.wait(0.065)
                        -- The carry stage itself can teleport the initiator.
]==],[==[
                    if sendOK then
                        -- Match the working Insta carry handoff timing.
                        task.wait(0.045)
                        -- The carry stage itself can teleport the initiator.
]==],"Anti Farm use original Insta handoff delay")

    replaceUnique([==[
    if proof=="tag" then
        if currentTag~=target then return end
    elseif proof=="animation" then
]==],[==[
    if proof=="tag" then
        -- The tag was verified at the HP drop. It can expire during
        -- queue setup; only reject an actual conflicting tag.
        if currentTag and currentTag~=target then return end
    elseif proof=="animation" then
]==],"Anti Farm accept confirmed tagged attacker after tag expires")

    replaceUnique([==[
        for _,pause in ipairs({0.03,0.05,0.08,0.12}) do
]==],[==[
        for _,pause in ipairs({0.015,0.025,0.04,0.07}) do
]==],"Anti Farm faster delayed hit evidence retry")

    replaceUnique([==[
    local interval=enabled.AutoBlock and 0.025 or 0.045
]==],[==[
    local interval=enabled.AutoBlock and 0.02 or 0.03
]==],"Anti Farm faster nearby attacker sampling")

    replaceUnique([==[
        .." / CLASSROOM"
    __VDX_ROOT.V3Defense.FarmTelemetry.render(true)
]==],[==[
        .." / INSTA VOID -100000"
    __VDX_ROOT.V3Defense.FarmTelemetry.render(true)
]==],"Anti Farm Insta void queue telemetry")

    replaceUnique([==[
                        "CLASSROOM COUNTER SKIPPED / "..tostring(reason)
]==],[==[
                        "INSTA VOID SKIPPED / "..tostring(reason)
]==],"Anti Farm Insta void skip telemetry")

    replaceUnique([==[
                        tele.lastAction="CLASSROOM COUNTER SENT @"..victim.Name
]==],[==[
                        tele.lastAction="INSTA VOID REQUEST @"..victim.Name
]==],"Anti Farm Insta void request telemetry")

    replaceUnique([==[
                    -- V1 classroom handoff. Never send a lethal negative offset.
]==],[==[
                    -- Insta-style carry/event handoff, targeted at the attacker.
                    -- Do not move our own avatar; monitor and abort if relocated.
]==],"Anti Farm reset stage remote terminology")

    replaceUnique([==[
    "HIT TRACKER: OFF | guarded V1 classroom counter")
]==],[==[
    "HIT TRACKER: OFF | guarded Insta void counter (Y -100000)")
]==],"Anti Farm protected hit description")


    replaceUnique([==[            local item=table.remove(__VDX_ROOT.farmCounterQueue,1)
            local victim=item.target]==],[==[            local item=table.remove(__VDX_ROOT.farmCounterQueue,1)
            -- Queue may be cleared while this worker is waiting.
            if not item then break end
            local victim=item.target]==],"Multi-hit worker handles cleared queue")

    replaceUnique([==[                and os.clock()-item.queuedAt<=3.25 then]==],[==[                -- Preserve each verified hit in a bounded multi-hit queue.
                and os.clock()-item.queuedAt<=12.0 then]==],"Multi-hit queue keeps verified events")

    replaceUnique([==[                    and proofStillValid and (not liveTag or liveTag==victim)
                    and not __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot)]==],[==[                    -- Preserve the proof captured at each HP loss: a later
                    -- attacker may replace the current damage tag.
                    and proofStillValid
                    and not __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot)]==],"Multi-hit retain per-hit attacker proof")

    replaceUnique([==[                        or (function()
                            local observed=__VDX_ROOT.farmTaggedAttacker(myChar,myHum)
                            return observed~=nil and observed~=victim
                        end)()
                        or __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot)]==],[==[                        or __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot)]==],"Multi-hit do not veto old target by recent newer tag")

    replaceUnique([==[    if protectedNearby or (tag and __VDX_ROOT.farmProtected(tag)) then
        __VDX_ROOT.farmCancelCounters()
        __VDX_ROOT.v3Rescue.lastAttacker=nil]==],[==[    if protectedNearby or (tag and __VDX_ROOT.farmProtected(tag)) then
        -- Skip this uncertain hit without erasing previously verified hits.
        __VDX_ROOT.v3Rescue.lastAttacker=nil]==],"Multi-hit protected hit does not cancel older queue")

    replaceUnique([==[            if __VDX_ROOT.farmProtectedThreatNearby(os.clock(),r)
                or (lateTag and __VDX_ROOT.farmProtected(lateTag)) then
                __VDX_ROOT.farmCancelCounters()
                telemetry.lastAction="PROTECTED ATTACK POSSIBLE / no counter"]==],[==[            if __VDX_ROOT.farmProtectedThreatNearby(os.clock(),r)
                or (lateTag and __VDX_ROOT.farmProtected(lateTag)) then
                -- Leave older confirmed targets in the worker queue.
                telemetry.lastAction="PROTECTED ATTACK POSSIBLE / no counter"]==],"Multi-hit late protected hit does not cancel older queue")

    replaceUnique([==[function __VDX_ROOT.farmCounterAttacker(target,damageAt,proof)
    -- Do not run if an earlier attempt exposed self-teleport danger.
    if not __VDX_ROOT.FARM_COUNTER_SELF_SAFE then return end]==],[==[function __VDX_ROOT.farmCounterAttacker(target,damageAt,proof)
    -- If a prior counter sent our own avatar to void, fail closed.
    -- Rejoining is safer than repeating a server-induced self-teleport.
    if not __VDX_ROOT.FARM_COUNTER_SELF_SAFE then
        __VDX_ROOT.V3Defense.FarmTelemetry.lastAction=
            "COUNTER SAFETY LOCK / self-teleport detected; rejoin to reset"
        __VDX_ROOT.V3Defense.FarmTelemetry.render(true)
        return
    end]==],"Multi-hit report emergency self-teleport safety lock")


    replaceUnique([==[function __VDX_ROOT.farmProtected(other)
    if not other or other==player or other.Parent~=Players then return true end
    local username=tostring(other.Name or ""):lower()
    return FARM_APPROVED_ACCOUNTS[username]==true
        or AllowedUsers[username]==true or protected(other)
end]==],[==[function __VDX_ROOT.farmProtected(other)
    if not other or other==player or other.Parent~=Players then return true end
    -- The Safe List is the single authoritative gameplay protection list.
    -- Script-access accounts are not silently immune to Anti Farm.
    -- Head UI exclusions (!UserId) and removals take effect immediately.
    return protected(other)
end]==],"Anti Farm honor Head UI unwhitelist")

    replaceUnique([==[__VDX_ROOT.farmDedup={char=nil,at=-math.huge,value=nil}
__VDX_ROOT.v3Rescue.farmHitTimes={}]==],[==[__VDX_ROOT.farmDedup={char=nil,at=-math.huge,value=nil}
-- Accumulate rapid sub-2 HP damage changes for one confirmed hit.
__VDX_ROOT.farmDamageBuffer={char=nil,at=-math.huge,total=0}
__VDX_ROOT.FARM_MIN_HIT_DAMAGE=2
__VDX_ROOT.v3Rescue.farmHitTimes={}]==],"Anti Farm initialize 2 HP hit accumulator")

    replaceUnique([==[    __VDX_ROOT.farmDedup.char=char
    __VDX_ROOT.farmDedup.value=currentHealth
    __VDX_ROOT.farmDedup.at=now
    -- Prioritize the V2 Anti Farm counter if actual HP damage lands]==],[==[    __VDX_ROOT.farmDedup.char=char
    __VDX_ROOT.farmDedup.value=currentHealth
    __VDX_ROOT.farmDedup.at=now
    -- One 2-HP hit triggers immediately. If damage arrives as several
    -- smaller changes, collect changes for up to 0.7 seconds.
    -- Every qualifying damage event creates at most one hit record.
    local damage=math.max(0,oldHealth-currentHealth)
    local buffer=__VDX_ROOT.farmDamageBuffer
    if buffer.char~=char or now-buffer.at>0.70 then
        buffer.char=char
        buffer.total=0
    end
    buffer.total=buffer.total+damage
    buffer.at=now
    if buffer.total+0.001<__VDX_ROOT.FARM_MIN_HIT_DAMAGE then
        local tele=__VDX_ROOT.V3Defense.FarmTelemetry
        tele.lastAction=string.format("DAMAGE -%.1f HP / %.1f of 2 HP threshold",
            damage,buffer.total)
        tele.render(true)
        return
    end
    buffer.total=0
    -- Prioritize the V2 Anti Farm counter if actual HP damage lands]==],"Anti Farm detect each 2 HP damage")

    replaceUnique([==[    __VDX_ROOT.farmDedup.at=-math.huge
    table.clear(__VDX_ROOT.v3Rescue.farmHitTimes)
    __VDX_ROOT.stopFeatureConnections("V3FarmPlayers")]==],[==[    __VDX_ROOT.farmDedup.at=-math.huge
    __VDX_ROOT.farmDamageBuffer.char=nil
    __VDX_ROOT.farmDamageBuffer.total=0
    __VDX_ROOT.farmDamageBuffer.at=-math.huge
    table.clear(__VDX_ROOT.v3Rescue.farmHitTimes)
    __VDX_ROOT.stopFeatureConnections("V3FarmPlayers")]==],"Anti Farm reset threshold accumulator when stopped")

    replaceUnique([==[        __VDX_ROOT.farmDedup.at=-math.huge
        __VDX_ROOT.farmReturn.char=nil]==],[==[        __VDX_ROOT.farmDedup.at=-math.huge
        __VDX_ROOT.farmDamageBuffer.char=nil
        __VDX_ROOT.farmDamageBuffer.total=0
        __VDX_ROOT.farmDamageBuffer.at=-math.huge
        __VDX_ROOT.farmReturn.char=nil]==],"Anti Farm reset threshold accumulator on respawn")

    replaceUnique([==[    local protectedNearby=__VDX_ROOT.farmProtectedThreatNearby(now,root)
    if protectedNearby or (tag and __VDX_ROOT.farmProtected(tag)) then]==],[==[    -- A server attacker tag identifies who caused this HP loss.
    -- An unrelated protected bystander must not invalidate that proof.
    local protectedNearby=not tag and __VDX_ROOT.farmProtectedThreatNearby(now,root)
    if protectedNearby or (tag and __VDX_ROOT.farmProtected(tag)) then]==],"Anti Farm accept positively tagged attacker despite safe bystander")

    replaceUnique([==[        if __VDX_ROOT.farmProtectedThreatNearby(os.clock(),liveRoot) then return false end
        __VDX_ROOT.v3Rescue.lastAttacker=target]==],[==[        if proof~="tag"
            and __VDX_ROOT.farmProtectedThreatNearby(os.clock(),liveRoot) then
            return false
        end
        __VDX_ROOT.v3Rescue.lastAttacker=target]==],"Anti Farm tagged attacker not vetoed by unrelated protected bystander")

    replaceUnique([==[                    and not __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot)
                    and myHum.Health>0 and otherRoot]==],[==[                    and (item.proof=="tag"
                        or not __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot))
                    and myHum.Health>0 and otherRoot]==],"Anti Farm tagged queue proof survives bystander veto")

    replaceUnique([==[                        or __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot)
                        then sendOK=false end]==],[==[                        or (item.proof~="tag"
                            and __VDX_ROOT.farmProtectedThreatNearby(os.clock(),myRoot))
                        then sendOK=false end]==],"Anti Farm tagged final check survives bystander veto")

    replaceUnique([==[    if name==" " then return false end
    for _,word in ipairs({"idle","walk","run","dance","emote","block","parry","equip",]==],[==[    -- Nameless tracks may still be genuine R6 action-priority strikes.
    -- Don't discard them before the action-priority fallback runs.
    for _,word in ipairs({"idle","walk","run","dance","emote","block","parry","equip",]==],"Anti Farm unnamed R6 action can count as strike evidence")

    replaceUnique([==[        __VDX_ROOT.refreshSafeMatches()
        refreshTags()
        saveSettings()
    end
    local function closePopup()]==],[==[        __VDX_ROOT.refreshSafeMatches()
        refreshTags()
        __VDX_ROOT.showStatusToast("@"..other.Name
            ..(__VDX_ROOT.farmProtected(other)
                and " PROTECTED from Anti Farm"
                or " UNWHITELISTED / Anti Farm eligible"))
        saveSettings()
    end
    local function closePopup()]==],"Head UI shows Anti Farm whitelist eligibility after toggle")


    replaceUnique([==[    if __VDX_ROOT.farmProtectedThreatNearby(now,root)
        or (currentTag and currentTag~=target) then return end]==],[==[    if (proof~="tag" and __VDX_ROOT.farmProtectedThreatNearby(now,root))
        or (currentTag and currentTag~=target) then return end]==],"Multi-hit tagged attacker passes Anti Farm prequeue even near safe bystander")

    replaceUnique([==[            if __VDX_ROOT.farmProtectedThreatNearby(os.clock(),r)
                or (lateTag and __VDX_ROOT.farmProtected(lateTag)) then]==],[==[            if (not lateTag and __VDX_ROOT.farmProtectedThreatNearby(os.clock(),r))
                or (lateTag and __VDX_ROOT.farmProtected(lateTag)) then]==],"Multi-hit late known tag bypasses protected bystander veto")


    replaceUnique([==[    local now=os.clock()
    local signal=__VDX_ROOT.allConnections.grabReliability.signals
    local eventRecent=now-signal.at<=1.75
    local isCarryEvent=signal.source=="CarryStarted"
        or signal.source=="Grabbed" or signal.source=="BeingCarried"
    local attached=__VDX_ROOT.attachedToAnotherPlayer(char,root)
    -- An ordinary punch can briefly anchor or PlatformStand our avatar.
    -- Never infer a foreign grab from the lock alone.
    if locked and not __VDX_ROOT.ragdollTrip and not hum.SeatPart
        and ((eventRecent and isCarryEvent) or attached) then
        return true
    end
    return (hum.PlatformStand or (hum.Sit and not hum.SeatPart))
        and attached]==],[==[    local now=os.clock()
    local signal=__VDX_ROOT.allConnections.grabReliability.signals
    local recent=now-signal.at<=0.85
    local source=signal.source
    -- The game uses both carry events and incoming request UI events.
    -- Request GUI alone is not proof: require an actual movement lock.
    local fromIncoming=source=="CarryStarted" or source=="Grabbed"
        or source=="BeingCarried" or source=="SendRequestGui"
        or source=="GrabRequestGui" or source=="GrabbedGui"
    local attached=__VDX_ROOT.attachedToAnotherPlayer(char,root)
    local physicalLock=locked or hum:GetState()==Enum.HumanoidStateType.Physics
        or hum:GetState()==Enum.HumanoidStateType.PlatformStanding
    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart
        and (attached or (recent and fromIncoming and physicalLock)) then
        return true
    end
    return false]==],"Anti Grab recognize incoming request GUI grab plus movement lock")

    replaceUnique([==[        elseif now>=__VDX_ROOT.grabCorrectionAfter
            and __VDX_ROOT.grabCorrections<4 and now-__VDX_ROOT.lastCorrection>=0.12
            and inClassroom then]==],[==[        elseif now>=__VDX_ROOT.grabCorrectionAfter
            and __VDX_ROOT.grabCorrections<8 and now-__VDX_ROOT.lastCorrection>=0.16
            and (inClassroom or (held and displacement>=16)) then]==],"Anti Grab correct foreign carry displacement outside classroom")

    replaceUnique([==[                or "RETURN REQUEST FAILED ")..__VDX_ROOT.grabCorrections.."/4")]==],[==[                or "RETURN REQUEST FAILED ")..__VDX_ROOT.grabCorrections.."/8")]==],"Anti Grab update repeated return count")

    replaceUnique([==[        if hum.PlatformStand or (hum.Sit and not hum.SeatPart)
            or root.Anchored then
            recover(char,hum,root)
        end
        if hum.WalkSpeed<1 then]==],[==[        -- Already confirmed a foreign incoming restraint above.
        -- Local GetUp also covers game-specific carry modes with no anchor.
        recover(char,hum,root)
        if hum.WalkSpeed<1 then]==],"Anti Grab restore movement when held regardless of anchored status")

    replaceUnique([==[    return isHeld(char,hum,root)
        or now-__VDX_ROOT.allConnections.grabReliability.signals.at<=0.16]==],[==[    -- A UI request alone is not a movement lock.
    return isHeld(char,hum,root)]==],"Anti Grab movement lock does not persist after successful own recovery")


    replaceUnique([==[function __VDX_ROOT.attachedToAnotherPlayer(char, root)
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
end]==],[==[function __VDX_ROOT.attachedToAnotherPlayer(char,root)
    -- V3-style attachment search: a carry can weld Torso/Head without
    -- connecting HumanoidRootPart. Never treat our own carry as incoming.
    local body={root,char:FindFirstChild("Torso"),
        char:FindFirstChild("UpperTorso"),char:FindFirstChild("Head")}
    local visited={}
    for _,origin in ipairs(body) do
        if origin and origin:IsA("BasePart") and not visited[origin] then
            visited[origin]=true
            local ok,parts=pcall(function() return origin:GetConnectedParts(true) end)
            if ok and type(parts)=="table" then
                for _,part in ipairs(parts) do
                    if part:IsA("BasePart") and not part:IsDescendantOf(char) then
                        local model=part:FindFirstAncestorOfClass("Model")
                        local other=model and Players:GetPlayerFromCharacter(model)
                        if other and other~=player then
                            local oh=model:FindFirstChildOfClass("Humanoid")
                            local otherHeld=oh and (oh.PlatformStand
                                or (oh.Sit and not oh.SeatPart)
                                or oh:GetState()==Enum.HumanoidStateType.Physics)
                            if not otherHeld then return true end
                        end
                    end
                end
            end
        end
    end
    return false
end]==],"V3 anti-grab scan torso and head welds, filter outgoing carries")

    replaceUnique([==[    local now=os.clock()
    local signal=__VDX_ROOT.allConnections.grabReliability.signals
    local recent=now-signal.at<=0.85
    local source=signal.source
    -- The game uses both carry events and incoming request UI events.
    -- Request GUI alone is not proof: require an actual movement lock.
    local fromIncoming=source=="CarryStarted" or source=="Grabbed"
        or source=="BeingCarried" or source=="SendRequestGui"
        or source=="GrabRequestGui" or source=="GrabbedGui"
    local attached=__VDX_ROOT.attachedToAnotherPlayer(char,root)
    local physicalLock=locked or hum:GetState()==Enum.HumanoidStateType.Physics
        or hum:GetState()==Enum.HumanoidStateType.PlatformStanding
    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart
        and (attached or (recent and fromIncoming and physicalLock)) then
        return true
    end
    return false]==],[==[    local now=os.clock()
    local signal=__VDX_ROOT.allConnections.grabReliability.signals
    local recent=now-signal.at<=1.65
    local source=signal.source
    local incoming=source=="CarryStarted" or source=="Grabbed"
        or source=="BeingCarried" or source=="SendRequestGui"
        or source=="GrabRequestGui" or source=="GrabbedGui"
        or source=="Player.Grabbed" or source=="Player.IsGrabbed"
        or source=="Player.BeingCarried" or source=="Player.Held"
    local state=hum:GetState()
    local restrained=locked or state==Enum.HumanoidStateType.Physics
        or state==Enum.HumanoidStateType.PlatformStanding
        or state==Enum.HumanoidStateType.Ragdoll
    local attached=__VDX_ROOT.attachedToAnotherPlayer(char,root)
    -- Both paths require an incoming carry signal or confirmed connection.
    -- Punch animations alone can produce temporary Physics states.
    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart then
        if attached and restrained then return true end
        if incoming and recent and restrained then return true end
    end
    return false]==],"V3 reliable incoming grab signals and R6 physical lock detection")

    replaceUnique([==[            local char,hum=__VDX_ROOT.characterParts()
            if not char or __VDX_ROOT.outgoingCarry(char,hum) then return end
            -- The event was delivered to this client; never assume the]==],[==[            local char,hum=__VDX_ROOT.characterParts()
            if not char or __VDX_ROOT.outgoingCarry(char,hum) then return end
            -- V3-style early rejection: requests can arrive before the
            -- server applies PlatformStand. Do not wait for a Heartbeat lock.
            if inst.Name=="SendRequestGui" or inst.Name=="GrabRequestGui" then
                fire("DeclineRequest")
            end
            -- The event was delivered to this client; never assume the]==],"V3 anti-grab proactive decline on incoming carry request")

    replaceUnique([==[        __VDX_ROOT.featureLink("AntiGrabCharacter",
            root:GetPropertyChangedSignal("Anchored"),__VDX_ROOT.checkAntiGrabImmediate)
        __VDX_ROOT.featureLink("AntiGrabCharacter",char.AttributeChanged,function(name)]==],[==[        __VDX_ROOT.featureLink("AntiGrabCharacter",
            root:GetPropertyChangedSignal("Anchored"),__VDX_ROOT.checkAntiGrabImmediate)
        __VDX_ROOT.featureLink("AntiGrabCharacter",hum.StateChanged,function()
            __VDX_ROOT.checkAntiGrabImmediate()
        end)
        __VDX_ROOT.featureLink("AntiGrabCharacter",char.DescendantAdded,function(child)
            if child:IsA("WeldConstraint") or child:IsA("Weld")
                or child:IsA("Motor6D") then
                __VDX_ROOT.checkAntiGrabImmediate()
            end
        end)
        __VDX_ROOT.featureLink("AntiGrabCharacter",char.AttributeChanged,function(name)]==],"V3 AntiGrab immediate humanoid state and attachment observers")

    replaceUnique([==[    if now-__VDX_ROOT.antiGrabImmediateLast<0.012 then]==],[==[    if now-__VDX_ROOT.antiGrabImmediateLast<0.005 then]==],"V3 AntiGrab make direct tests responsive without artificial 12ms lock")

    replaceUnique([==[    if held and (not __VDX_ROOT.grabReturnState.home or __VDX_ROOT.grabReturnState.homeChar~=char
        or now>=__VDX_ROOT.grabReturnUntil) then
        -- This is the ONLY time we choose the pre-grab destination.]==],[==[    if held and (not __VDX_ROOT.grabReturnState.home or __VDX_ROOT.grabReturnState.homeChar~=char
        or now>=__VDX_ROOT.grabReturnUntil) then
        -- First confirmed hold: restore walking state immediately, without
        -- requiring a server teleport or waiting for return corrections.
        recover(char,hum,root)
        -- This is the ONLY time we choose the pre-grab destination.]==],"V3 AntiGrab recover immediately at first confirmed restraint")

    replaceUnique([==[    if held and now-__VDX_ROOT.lastGrabAction>=0.10 then]==],[==[    if held and now-__VDX_ROOT.lastGrabAction>=0.08 then]==],"V3 AntiGrab faster repeated carry-release checks")


    replaceUnique([==[    local body={root,char:FindFirstChild("Torso"),
        char:FindFirstChild("UpperTorso"),char:FindFirstChild("Head")}
    local visited={}]==],[==[    -- Build a dense array: R15 has no Torso, and ipairs stops at nil.
    local body={root}
    for _,name in ipairs({"Torso","UpperTorso","Head"}) do
        local part=char:FindFirstChild(name)
        if part then body[#body+1]=part end
    end
    local visited={}]==],"V3 AntiGrab dense R6 and R15 body part scan")

    replaceUnique([==[    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart then
        if attached and restrained then return true end
        if incoming and recent and restrained then return true end
    end
    return false]==],[==[    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart then
        if attached and restrained then return true end
        if incoming and recent and restrained then return true end
        -- Some grab scripts replicate no OnClientEvent and no cross-player
        -- weld. A sustained double restraint is a conservative fallback.
        -- Never use the game's classroom teleport to escape.
        local hardLock=root.Anchored and (hum.PlatformStand or hum.WalkSpeed<1)
        if hardLock then
            if __VDX_ROOT.grabHardLockChar~=char then
                __VDX_ROOT.grabHardLockChar=char
                __VDX_ROOT.grabHardLockAt=now
            elseif now-(__VDX_ROOT.grabHardLockAt or now)>=0.05 then
                return true
            end
        else
            __VDX_ROOT.grabHardLockChar=nil
            __VDX_ROOT.grabHardLockAt=nil
        end
    end
    return false]==],"V3 AntiGrab silent confirmed double-lock fallback")

    replaceUnique([==[            if now-__VDX_ROOT.lastPulse<(inboundPressure and 0.016
                or (enabled.AntiGrab or enabled.AutoDecline or enabled.AntiRagdoll)
                and 0.032 or 0.1) then return end]==],[==[            -- While Anti Grab is on, evaluate every Heartbeat. A 32ms
            -- throttle can miss a short carry state on a 60Hz client.
            if now-__VDX_ROOT.lastPulse<(enabled.AntiGrab and 0.010
                or inboundPressure and 0.016
                or (enabled.AutoDecline or enabled.AntiRagdoll)
                and 0.032 or 0.1) then return end]==],"AntiGrab every-heartbeat 10ms tracking")

    replaceUnique([==[    local attached=__VDX_ROOT.attachedToAnotherPlayer(char,root)
    -- Both paths require an incoming carry signal or confirmed connection.
    -- Punch animations alone can produce temporary Physics states.
    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart then
        if attached and restrained then return true end
        if incoming and recent and restrained then return true end]==],[==[    -- V3 speed path: check a genuine recent incoming event before scanning
    -- body welds; GetConnectedParts is relatively expensive on busy clients.
    if not __VDX_ROOT.ragdollTrip and not hum.SeatPart then
        if incoming and recent and restrained then return true end
        if restrained and __VDX_ROOT.attachedToAnotherPlayer(char,root) then
            return true
        end]==],"AntiGrab prioritize incoming signal before connected-part scan")

    replaceUnique([==[        local hardLock=root.Anchored and (hum.PlatformStand or hum.WalkSpeed<1)
        if hardLock then]==],[==[        local hardLock=(root.Anchored and (hum.PlatformStand or hum.WalkSpeed<1))
            or (hum.PlatformStand and hum.WalkSpeed<1)
            or (hum.Sit and not hum.SeatPart and hum.WalkSpeed<1)
        if hardLock then]==],"AntiGrab 16ms persistent hard-restraint fallback")

    replaceUnique([==[            elseif now-(__VDX_ROOT.grabHardLockAt or now)>=0.05 then]==],[==[            elseif now-(__VDX_ROOT.grabHardLockAt or now)>=0.016 then]==],"AntiGrab one-frame persistent-lock confirmation")

    replaceUnique([==[    if held and now-__VDX_ROOT.lastGrabAction>=0.08 then]==],[==[    if held and now-__VDX_ROOT.lastGrabAction>=0.045 then]==],"AntiGrab faster bounded Decline and StopCarry retries")

    replaceUnique([==[__VDX_ROOT.section(pages.Dashboard,"SESSION ACTIONS")]==],[==[-- Genuine Roblox server datacenter metadata is server-only. Never use
-- LocalizationService/player locale or a client IP lookup as server country.
__VDX_ROOT.section(pages.Dashboard,"SERVER COUNTRY")
do
    local regionMap={
        IAD="United States",ORD="United States",ATL="United States",
        LAX="United States",SJC="United States",SEA="United States",
        DFW="United States",MIA="United States",EWR="United States",
        PDX="United States",DEN="United States",PHX="United States",
        YYZ="Canada",YUL="Canada",YVR="Canada",
        FRA="Germany",HAM="Germany",MUC="Germany",
        AMS="Netherlands",LHR="United Kingdom",MAN="United Kingdom",
        CDG="France",ORY="France",BRU="Belgium",MAD="Spain",
        WAW="Poland",ZRH="Switzerland",ARN="Sweden",
        DUB="Ireland",SIN="Singapore",NRT="Japan",HND="Japan",
        KIX="Japan",HKG="Hong Kong",SYD="Australia",MEL="Australia",
        GRU="Brazil",GIG="Brazil",BOM="India",MAA="India",
        JNB="South Africa",CPT="South Africa",ICN="South Korea",
    }
    local country=note(pages.Dashboard,
        "SERVER COUNTRY: Unavailable (server has not published its region)")
    country.Name="VDXServerCountry"
    local function publishedRegion()
        for _,host in ipairs({ReplicatedStorage,workspace}) do
            local value=host:GetAttribute("ServerRegion")
                or host:GetAttribute("VDXServerRegion")
            if type(value)=="string" and value~="" then return value end
            for _,name in ipairs({"ServerRegion","VDXServerRegion"}) do
                local object=host:FindFirstChild(name)
                if object and object:IsA("StringValue")
                    and object.Value~="" then return object.Value end
            end
        end
        return nil
    end
    local function refreshCountry()
        if not alive or not country.Parent then return end
        local region=publishedRegion()
        if not region then
            country.Text="  SERVER COUNTRY: Unavailable - not exposed by this server"
            return
        end
        region=region:upper():gsub("^%s+",""):gsub("%s+$","")
        if not region:match("^[A-Z][A-Z][A-Z]$") then
            country.Text="  SERVER COUNTRY: Unavailable - invalid region data"
            return
        end
        local label=regionMap[region]
        country.Text=label and ("  SERVER COUNTRY: "..label.."  |  REGION: "..region)
            or ("  SERVER REGION: "..region.."  |  COUNTRY: Not mapped")
    end
    refreshCountry()
    task.spawn(function()
        while alive and country.Parent do
            task.wait(4)
            refreshCountry()
        end
    end)
end
__VDX_ROOT.section(pages.Dashboard,"SESSION ACTIONS")]==],"VDX Home server country from server-published region")


    replaceUnique([==[        elseif now>=__VDX_ROOT.grabCorrectionAfter
            and __VDX_ROOT.grabCorrections<8 and now-__VDX_ROOT.lastCorrection>=0.16
            and (inClassroom or (held and displacement>=16)) then]==],[==[        elseif now>=__VDX_ROOT.grabCorrectionAfter
            and __VDX_ROOT.grabCorrections<10
            and now-__VDX_ROOT.lastCorrection>=0.07
            -- Once a real incoming hold has been established, don't let
            -- the carrier drag us 16 studs before the first return.
            and (inClassroom or (held and displacement>=3.5)) then]==],"AntiGrab return as soon as carried three studs instead of sixteen")

    replaceUnique([==[                or "RETURN REQUEST FAILED ")..__VDX_ROOT.grabCorrections.."/8")]==],[==[                or "RETURN REQUEST FAILED ")..__VDX_ROOT.grabCorrections.."/10")]==],"AntiGrab accurate bounded return counter")

    replaceUnique([==[        elseif checkpoint and now-__VDX_ROOT.lastCheckpoint<=1.0 then
            origin=checkpoint
        end]==],[==[        elseif checkpoint and now-__VDX_ROOT.lastCheckpoint<=6.0
            and checkpoint.Position.Y>workspace.FallenPartsDestroyHeight+80
            and (root.Position-checkpoint.Position).Magnitude<=150 then
            -- A delayed client carry may not replicate a grab signal.
            -- Keep our pre-carry ground spot instead of losing it at 1s.
            origin=checkpoint
        end]==],"AntiGrab keep genuine pre-grab checkpoint through several seconds of carry")

    replaceUnique([==[            __VDX_ROOT.allConnections.grabReliability.status("GRAB DETECTED / old position saved")
        end
    end

    -- Continue rate-limited escape attempts]==],[==[            __VDX_ROOT.allConnections.grabReliability.status("GRAB DETECTED / old position saved")
            -- If detection arrives after the carrier moved us, restore on
            -- this SAME tick. Never wait for another displacement threshold.
            local carriedDistance=(root.Position-origin.Position).Magnitude
            if carriedDistance>=3.5 and not savedConfig.isOutboundActionActive() then
                pcall(function()
                    char:PivotTo(origin*CFrame.new(0,1.5,0))
                    root.AssemblyLinearVelocity=Vector3.zero
                    root.AssemblyAngularVelocity=Vector3.zero
                end)
                __VDX_ROOT.lastCorrection=now
                __VDX_ROOT.grabCorrections=1
                __VDX_ROOT.allConnections.grabReliability.status("INSTANT RETURN / confirmed grab")
            end
        end
    end

    -- Continue rate-limited escape attempts]==],"AntiGrab first confirmed carry immediately returns displaced avatar")

    replaceUnique([==[            .."  |  triggers "..__VDX_ROOT.allConnections.grabReliability.diagnostics.detected
            .."  |  requests "..__VDX_ROOT.allConnections.grabReliability.diagnostics.requests]==],[==[            .."  |  signals "..__VDX_ROOT.allConnections.grabReliability.signals.count
            .."  |  confirmed "..__VDX_ROOT.allConnections.grabReliability.diagnostics.detected
            .."  |  returns "..__VDX_ROOT.grabCorrections]==],"AntiGrab show incoming event count and return attempts")


    replaceUnique([==[    AntiSit = false,
    AntiFling = false,]==],[==[    AntiSit = false,
    AntiFling = false,
    AntiTrip = false,]==],"enable anti trip toggle")

    replaceRegion("-- VDX Anti Fling: self-only velocity stabilization.","-- Export a small API; implementation locals stay scoped to this module.",[==[-- VDX Anti Fling / self-only kinetic stabilization.
-- Avoids interfering with planned teleports, self-carry, and Anti Grab.
do
    local Stabilizer={triggers=0,lastAction=-math.huge,lastNote="OFF",
        statusLabel=nil,character=nil,lastVelocity=nil,
        safePivot=nil,safeAt=-math.huge}
    __VDX_ROOT.V3Defense.AntiFling=Stabilizer
    local function report(message)
        if Stabilizer.lastNote==message then return end
        Stabilizer.lastNote=message
        local label=Stabilizer.statusLabel
        if label and label.Parent then
            label.Text="ANTI FLING: "..message.." | blocked "..Stabilizer.triggers
        end
    end
    function Stabilizer.stop()
        __VDX_ROOT.stopFeatureConnections("VDXAntiFling")
        Stabilizer.character=nil
        Stabilizer.lastVelocity=nil
        Stabilizer.safePivot=nil
        Stabilizer.safeAt=-math.huge
        Stabilizer.lastAction=-math.huge
        Stabilizer.lastNote=""
        report("OFF")
    end
    function Stabilizer.start()
        Stabilizer.stop()
        Stabilizer.triggers=0
        report("ARMED / fast kinetic guard")
        __VDX_ROOT.featureLink("VDXAntiFling",RunService.Heartbeat,function()
            if not alive or not enabled.AntiFling then return end
            local char,hum,root=__VDX_ROOT.characterParts()
            if not char or not hum or not root then return end
            local now=os.clock()
            if char~=Stabilizer.character then
                Stabilizer.character=char
                Stabilizer.lastVelocity=root.AssemblyLinearVelocity
                Stabilizer.safePivot=nil
                Stabilizer.safeAt=-math.huge
                report("ARMED / character ready")
            end
            local vel=root.AssemblyLinearVelocity
            local spin=root.AssemblyAngularVelocity
            local last=Stabilizer.lastVelocity or vel
            Stabilizer.lastVelocity=vel
            local outbound=__VDX_ROOT.ragdollTrip or savedConfig.isOutboundActionActive()
                or __VDX_ROOT.V3Defense.phase=="sky"
                or now<__VDX_ROOT.V3Defense.recoveryUntil
                or __VDX_ROOT.V3Defense.ActionReturn.isActive()
                or (__VDX_ROOT.V3Defense.Movement
                    and __VDX_ROOT.V3Defense.Movement.isActive())
                or (enabled.AntiGrab and (isHeld(char,hum,root)
                    or now<__VDX_ROOT.grabReturnUntil))
            if outbound or hum.Sit or hum.SeatPart or hum.PlatformStand
                or root.Anchored then return end
            local flat=Vector3.new(vel.X,0,vel.Z).Magnitude
            local horizontalLimit=enabled.TPWalk and 215 or 155
            local angular=spin.Magnitude
            local extreme=flat>horizontalLimit or vel.Y>135
                or angular>21
            local sudden=(vel-last).Magnitude>115
                and vel.Magnitude>95 and angular>9
            if not extreme and not sudden then
                if hum.FloorMaterial~=Enum.Material.Air
                    and flat<95 and angular<7
                    and root.Position.Y>workspace.FallenPartsDestroyHeight+90 then
                    Stabilizer.safePivot=char:GetPivot()
                    Stabilizer.safeAt=now
                end
                return
            end
            if now-Stabilizer.lastAction<0.035 then return end
            Stabilizer.lastAction=now
            local ok=pcall(function()
                root.AssemblyAngularVelocity=Vector3.zero
                root.AssemblyLinearVelocity=Vector3.new(
                    math.clamp(vel.X,-35,35),
                    math.clamp(vel.Y,-48,48),
                    math.clamp(vel.Z,-35,35))
                -- Only severe, clearly anomalous launched displacements
                -- qualify for a bounded local return. Ordinary jumping
                -- or TP Walk never triggers a position lock.
                local home=Stabilizer.safePivot
                if home and now-Stabilizer.safeAt<=1.6
                    and (root.Position-home.Position).Magnitude>32
                    and (angular>45 or flat>290 or vel.Y>220) then
                    char:PivotTo(home*CFrame.new(0,1.5,0))
                end
            end)
            if ok then
                Stabilizer.triggers=Stabilizer.triggers+1
                report(angular>21 and "SPIN STOPPED" or "FLING DAMPED")
            else
                report("PHYSICS CORRECTION FAILED")
            end
        end)
    end
end

-- VDX Anti Trip / self-only event-driven humanoid recovery.
-- Distinct from the eight-hit Anti Ragdoll/classroom feature.
do
    local Trip={count=0,last=-math.huge,statusLabel=nil,character=nil,
        message="OFF"}
    __VDX_ROOT.V3Defense.AntiTrip=Trip
    local function report(message)
        Trip.message=message
        if Trip.statusLabel and Trip.statusLabel.Parent then
            Trip.statusLabel.Text="ANTI TRIP: "..message.." | recovered "..Trip.count
        end
    end
    local function check()
        if not alive or not enabled.AntiTrip then return end
        local char,hum,root=__VDX_ROOT.characterParts()
        if not char or hum.Health<=0 or not root then return end
        local now=os.clock()
        if __VDX_ROOT.ragdollTrip or savedConfig.isOutboundActionActive()
            or __VDX_ROOT.V3Defense.phase=="sky"
            or __VDX_ROOT.V3Defense.ActionReturn.isActive()
            or (enabled.AntiGrab and (isHeld(char,hum,root)
                or now<__VDX_ROOT.grabReturnUntil
                or now-__VDX_ROOT.allConnections.grabReliability.signals.at<0.65))
            or __VDX_ROOT.outgoingCarry(char,hum)
            or hum.SeatPart or hum.Sit
            or now-Trip.last<0.08 then return end
        local state=hum:GetState()
        local fallen=state==Enum.HumanoidStateType.FallingDown
        local ragdolled=state==Enum.HumanoidStateType.Ragdoll
            or state==Enum.HumanoidStateType.Physics
            or state==Enum.HumanoidStateType.PlatformStanding
            or hum.PlatformStand
        local tilted=root.CFrame.UpVector.Y<0.55
        if not ragdolled and not (fallen and tilted) then return end
        Trip.last=now
        local ok=pcall(function()
            hum.PlatformStand=false
            root.Anchored=false
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            root.AssemblyAngularVelocity=Vector3.zero
            local v=root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity=Vector3.new(
                math.clamp(v.X,-35,35),
                math.clamp(v.Y,-18,30),
                math.clamp(v.Z,-35,35))
        end)
        if ok then
            Trip.count+=1
            report("GETTING UP")
        else
            report("RECOVERY FAILED")
        end
    end
    local function bindCharacter(char)
        __VDX_ROOT.stopFeatureConnections("VDXAntiTripCharacter")
        Trip.character=char
        if not char or not enabled.AntiTrip then return end
        local hum=char:FindFirstChildOfClass("Humanoid")
            or char:WaitForChild("Humanoid",6)
        if not hum or player.Character~=char then return end
        __VDX_ROOT.featureLink("VDXAntiTripCharacter",hum.StateChanged,check)
        __VDX_ROOT.featureLink("VDXAntiTripCharacter",
            hum:GetPropertyChangedSignal("PlatformStand"),check)
        report("ARMED / waiting for trips")
    end
    function Trip.stop()
        __VDX_ROOT.stopFeatureConnections("VDXAntiTrip")
        __VDX_ROOT.stopFeatureConnections("VDXAntiTripCharacter")
        Trip.character=nil
        report("OFF")
    end
    function Trip.start()
        Trip.stop()
        Trip.count=0
        Trip.last=-math.huge
        report("ARMED / waiting for trips")
        __VDX_ROOT.featureLink("VDXAntiTrip",player.CharacterAdded,function(char)
            task.spawn(bindCharacter,char)
        end)
        local lastPoll=-math.huge
        __VDX_ROOT.featureLink("VDXAntiTrip",RunService.Heartbeat,function()
            local now=os.clock()
            if now-lastPoll<0.06 then return end
            lastPoll=now
            check()
        end)
        if player.Character then task.spawn(bindCharacter,player.Character) end
    end
end

]==],"V3 stronger anti fling and event-driven anti trip")

    replaceUnique([==[__VDX_ROOT.section(pages.Protection,"Anti Fling / self protection")
switch(pages.Protection,"Anti Fling  /  velocity guard","AntiFling",function(on)
    if on then __VDX_ROOT.V3Defense.AntiFling.start() else __VDX_ROOT.V3Defense.AntiFling.stop() end
end,"Dampen extreme self spin or knockback; no position lock or other-player effects")
__VDX_ROOT.V3Defense.AntiFling.statusLabel=note(pages.Protection,"ANTI FLING: OFF | blocked 0")
note(pages.Protection,"Only reacts to extraordinary velocity/spin. TP Walk, Follow/Orbit, grabs and planned teleports have priority.")]==],[==[__VDX_ROOT.section(pages.Protection,"Anti Fling / Anti Trip")
switch(pages.Protection,"ANTI FLING / FAST GUARD","AntiFling",function(on)
    if on then __VDX_ROOT.V3Defense.AntiFling.start() else __VDX_ROOT.V3Defense.AntiFling.stop() end
end,"Fast velocity and spin protection; respects TP Walk, Grab and planned teleports")
__VDX_ROOT.V3Defense.AntiFling.statusLabel=note(pages.Protection,"ANTI FLING: OFF | blocked 0")
switch(pages.Protection,"ANTI TRIP / AUTO GET UP","AntiTrip",function(on)
    if on then __VDX_ROOT.V3Defense.AntiTrip.start() else __VDX_ROOT.V3Defense.AntiTrip.stop() end
end,"React to Physics, Ragdoll, PlatformStanding and tilted FallingDown states")
__VDX_ROOT.V3Defense.AntiTrip.statusLabel=note(pages.Protection,"ANTI TRIP: OFF | recovered 0")
note(pages.Protection,"Anti Trip only restores your character; it does not trigger a classroom teleport. Both guards yield to confirmed grabs and intentional actions.")]==],"AntiFling AntiTrip switches")

    replaceRegion("-- VDX ALL ONCE: one sequential carry-request pass, not a repeating broadcast.","end -- Player action UI function scope",[==[]==],"remove carry requests all once feature")

    replaceUnique([==[        step("Carry requests",function()
            if __VDX_ROOT.V3Defense.stopAllCarryRequests then
                __VDX_ROOT.V3Defense.stopAllCarryRequests()
            end
        end)]==],[==[]==],"remove all once unload cleanup")

    replaceUnique([==[        step("Anti Fling",function() __VDX_ROOT.V3Defense.AntiFling.stop() end)
        step("Death TP"]==],[==[        step("Anti Fling",function() __VDX_ROOT.V3Defense.AntiFling.stop() end)
        step("Anti Trip",function() __VDX_ROOT.V3Defense.AntiTrip.stop() end)
        step("Death TP"]==],"unload anti trip cleanly")

    replaceUnique([==[__VDX_ROOT.__VDX_UI.TOTAL_CONTROLS = 25]==],[==[__VDX_ROOT.__VDX_UI.TOTAL_CONTROLS = 26]==],"Home active control count anti trip")

    replaceUnique([==[        if incoming and recent and restrained then return true end
        if restrained and __VDX_ROOT.attachedToAnotherPlayer(char,root) then
            return true
        end]==],[==[        if incoming and recent and restrained then return true end
        -- Some carries weld the victim before setting PlatformStand/Physics.
        -- Scan for cross-character welds every 80ms while unrestricted.
        -- Never interpret our own active carry as an incoming grab.
        if not __VDX_ROOT.outgoingCarry(char,hum)
            and (restrained or recent
                or now-(__VDX_ROOT.grabLastWeldScan or -math.huge)>=0.08) then
            __VDX_ROOT.grabLastWeldScan=now
            if __VDX_ROOT.attachedToAnotherPlayer(char,root) then
                return true
            end
        end]==],"AntiGrab detect positive foreign weld immediately, even before Physics replication")

    replaceUnique([==[            if inst.Name=="SendRequestGui" or inst.Name=="GrabRequestGui" then
                fire("DeclineRequest")
            end]==],[==[            if inst.Name=="SendRequestGui" or inst.Name=="GrabRequestGui"
                or inst.Name=="GrabbedGui" then
                fire("DeclineRequest")
            elseif inst.Name=="CarryStarted" or inst.Name=="Grabbed"
                or inst.Name=="BeingCarried" then
                -- Positive incoming carry: send release before Physics,
                -- PlatformStand, or a displacement threshold appears.
                local stopOK=fire("StopCarry")
                local declineOK=fire("DeclineRequest")
                if stopOK or declineOK then
                    __VDX_ROOT.allConnections.grabReliability.diagnostics.requests+=1
                end
            end]==],"AntiGrab send StopCarry on positive incoming carry signal before humanoid lock")

    replaceUnique([==[                    local checkpointFresh=checkpoint and signalNow-__VDX_ROOT.lastCheckpoint<=0.40
                        and (checkpoint.Position-pivot.Position).Magnitude<=14
                    local canCapture=not h.PlatformStand and not h.Sit
                        and not r.Anchored and h.Health>0
                        and not isHeld(char,h,r)
                    local heldCheckpoint=checkpoint and signalNow-__VDX_ROOT.lastCheckpoint<=1.0
                    if canCapture then
                        __VDX_ROOT.grabReturnState.signalHome=checkpointFresh and checkpoint or pivot
                    elseif heldCheckpoint then
                        __VDX_ROOT.grabReturnState.signalHome=checkpoint
                    end]==],[==[                    -- Prefer a checkpoint from before the event; an
                    -- already-moved victim should not save the carried spot.
                    local checkpointFresh=checkpoint
                        and signalNow-__VDX_ROOT.lastCheckpoint<=2.0
                        and checkpoint.Position.Y>workspace.FallenPartsDestroyHeight+80
                    local canCapture=not h.PlatformStand and not h.Sit
                        and not r.Anchored and h.Health>0
                        and not isHeld(char,h,r)
                    if checkpointFresh then
                        __VDX_ROOT.grabReturnState.signalHome=checkpoint
                    elseif canCapture then
                        __VDX_ROOT.grabReturnState.signalHome=pivot
                    end]==],"AntiGrab save freshest pregrab checkpoint at incoming event")

    replaceUnique([==[        and (signal.source=="CarryStarted" or signal.source=="Grabbed"
            or signal.source=="BeingCarried")
        and (root.Position-__VDX_ROOT.grabReturnState.signalHome.Position).Magnitude>=18 then]==],[==[        and (signal.source=="CarryStarted" or signal.source=="Grabbed"
            or signal.source=="BeingCarried")
        and not __VDX_ROOT.outgoingCarry(char,hum)
        and (root.Position-__VDX_ROOT.grabReturnState.signalHome.Position).Magnitude>=3 then]==],"AntiGrab release after 3 studs on positive carry instead of 18")

    replaceUnique([==[            __VDX_ROOT.allConnections.grabReliability.status("GRAB DETECTED / old position saved")
            -- If detection arrives after the carrier moved us, restore on]==],[==[            local reaction=now-__VDX_ROOT.allConnections.grabReliability.signals.at
            local timing=(reaction>=0 and reaction<10)
                and (tostring(math.floor(reaction*1000+0.5)).."ms since signal")
                or "no incoming event"
            __VDX_ROOT.allConnections.grabReliability.status("GRAB DETECTED / "..timing)
            -- If detection arrives after the carrier moved us, restore on]==],"AntiGrab measure replication delay from positive incoming signal")

    replaceUnique([==[        fire("StopCarry")
        fire("DeclineRequest")
        -- Release locally only when an incoming hold is confirmed.]==],[==[        local stopOK=fire("StopCarry")
        local declineOK=fire("DeclineRequest")
        if stopOK or declineOK then
            __VDX_ROOT.allConnections.grabReliability.diagnostics.requests+=1
        end
        -- Release locally only when an incoming hold is confirmed.]==],"AntiGrab accurate release request counter for confirmed grabs")


    replaceUnique([==[-- Insta-style counter target: Y -100000, never a classroom coordinate.
-- The server still decides whether the target is moved.
__VDX_ROOT.FARM_COUNTER_OFFSET=Vector3.new(0,-100000,0)]==],[==[-- V1-style classroom counter offset, no deep void coordinates.
-- The game server ultimately determines which character is moved.
__VDX_ROOT.FARM_COUNTER_OFFSET=
    __VDX_ROOT.FARM_COUNTER_EVENT_POSITION-__VDX_ROOT.FARM_CLASSROOM_POSITION]==],"Restore V1 Anti Farm classroom counter offset")

    replaceUnique([==[                    -- Explicit coordinate lock: no arbitrary or stale offsets.
                    local off=__VDX_ROOT.FARM_COUNTER_OFFSET
                    local safeOffset=off.X==0 and off.Y==-100000 and off.Z==0]==],[==[                    -- Only allow the bounded original classroom offset.
                    local off=__VDX_ROOT.FARM_COUNTER_OFFSET
                    local expected=__VDX_ROOT.FARM_COUNTER_EVENT_POSITION
                        -__VDX_ROOT.FARM_CLASSROOM_POSITION
                    local safeOffset=math.abs(off.X-expected.X)<0.01
                        and math.abs(off.Y-expected.Y)<0.01
                        and math.abs(off.Z-expected.Z)<0.01
                        and math.abs(off.X)<=10 and math.abs(off.Y)<=10
                        and math.abs(off.Z)<=10]==],"Validate original classroom offset without void")

    replaceUnique([==[        .." / INSTA VOID -100000"
    __VDX_ROOT.V3Defense.FarmTelemetry.render(true)]==],[==[        .." / CLASSROOM"
    __VDX_ROOT.V3Defense.FarmTelemetry.render(true)]==],"Show classroom Anti Farm queue status")

    replaceUnique([==[                        "INSTA VOID SKIPPED / "..tostring(reason)]==],[==[                        "CLASSROOM COUNTER SKIPPED / "..tostring(reason)]==],"Show classroom skipped counter status")

    replaceUnique([==[                        tele.lastAction="INSTA VOID REQUEST @"..victim.Name]==],[==[                        tele.lastAction="CLASSROOM COUNTER REQUEST @"..victim.Name]==],"Show classroom counter request status")

    replaceUnique([==[    "HIT TRACKER: OFF | guarded Insta void counter (Y -100000)")]==],[==[    "HIT TRACKER: OFF | guarded classroom counter")]==],"Update classroom hit tracker label")

    replaceUnique([==[                    -- Insta-style carry/event handoff, targeted at the attacker.
                    -- Do not move our own avatar; monitor and abort if relocated.]==],[==[                    -- V1 classroom handoff for the verified attacker.
                    -- Abort and return if the game moves our own avatar.]==],"Keep self-teleport safeguards for classroom counter")

    replaceRegion("local function isHeld(char, hum, root)","-- An incoming event can be an echo of our own outgoing Freeze's CarryRequest.",[==[-- VoidHub V3 incoming-only Anti Grab detection adapted to VDX.
-- Uses explicit carrier ID, victim attributes and linked-character evidence.
-- Never interrupt the user's own Freeze or outgoing carry.
local function isHeld(char,hum,root)
    if not char or not hum or not root or hum.Health<=0 then return false end
    local now=os.clock()
    local objects={player,char,hum}
    -- Highest-confidence evidence: server tags a different player as carrier.
    for _,obj in ipairs(objects) do
        for _,key in ipairs({"GrabbedByUserId","CarriedByUserId",
            "HeldByUserId","CarrierUserId","GrabbedBy"}) do
            local id=tonumber(obj:GetAttribute(key))
            if id and id>0 and id~=player.UserId then return true end
        end
    end
    -- V3 incoming-only guard: carrying somebody else is not being grabbed.
    if __VDX_ROOT.outgoingCarry(char,hum) then return false end
    for _,obj in ipairs(objects) do
        for _,key in ipairs({"Grabbed","IsGrabbed","BeingCarried","Held"}) do
            if obj:GetAttribute(key)==true then return true end
        end
    end
    if __VDX_ROOT.ragdollTrip then return false end
    local state=hum:GetState()
    local restrained=hum.PlatformStand or root.Anchored
        or (hum.Sit and not hum.SeatPart)
        or state==Enum.HumanoidStateType.Physics
        or state==Enum.HumanoidStateType.PlatformStanding
        or state==Enum.HumanoidStateType.Ragdoll
        or (hum.WalkSpeed<1 and hum.SeatPart==nil)
    local signal=__VDX_ROOT.allConnections.grabReliability.signals
    local source=signal.source
    local incoming=source=="CarryStarted" or source=="Grabbed"
        or source=="BeingCarried" or source=="GrabbedGui"
        or source=="GrabRequestGui" or source=="SendRequestGui"
        or source=="Player.Grabbed" or source=="Player.IsGrabbed"
        or source=="Player.Held" or source=="Player.BeingCarried"
    if incoming and now-signal.at<=1.5 and restrained then return true end
    -- V3 physical carrier detection: root, R6 Torso, R15 UpperTorso, Head.
    if restrained or now-(__VDX_ROOT.v3GrabScanAt or -math.huge)>=0.06 then
        __VDX_ROOT.v3GrabScanAt=now
        if __VDX_ROOT.attachedToAnotherPlayer(char,root) then return true end
    end
    -- Silent double-lock fallback for custom carries that replicate no flags.
    local hardLock=(root.Anchored and (hum.PlatformStand or hum.WalkSpeed<1))
        or (hum.PlatformStand and hum.WalkSpeed<1)
        or (hum.Sit and not hum.SeatPart and hum.WalkSpeed<1)
    if hardLock then
        if __VDX_ROOT.v3GrabLockChar~=char then
            __VDX_ROOT.v3GrabLockChar=char
            __VDX_ROOT.v3GrabLockAt=now
        elseif now-(__VDX_ROOT.v3GrabLockAt or now)>=0.016 then
            return true
        end
    else
        __VDX_ROOT.v3GrabLockChar=nil
        __VDX_ROOT.v3GrabLockAt=nil
    end
    return false
end

]==],"Replace VDX Anti Grab detector with V3 incoming-only implementation")

    replaceUnique([==[    if __VDX_ROOT.ragdollTrip then return false end
    local state=hum:GetState()]==],[==[    -- Anti Grab must work without enabling the separate Anti Ragdoll toggle.
    if enabled.AntiRagdoll and __VDX_ROOT.ragdollTrip then return false end
    -- V2 used PlatformStandChanged as its immediate trip/grab trigger.
    -- Keep the outgoing-carry guard above to protect our own Freeze.
    if enabled.AntiGrab and hum.PlatformStand and not hum.SeatPart then
        return true
    end
    local state=hum:GetState()]==],"Anti Grab V2 instant PlatformStand without Anti Ragdoll")

    replaceUnique([==[    if savedConfig.isOutboundActionActive() then
        -- A deliberate Bring/TP must never fight a stale incoming-grab return.]==],[==[    local action=__VDX_ROOT.V3Defense.ActionReturn
    if __VDX_ROOT.farmCounterBusy or (action and action.isLocked()) then
        -- Only pause while an outbound handoff is ACTUALLY position-locked,
        -- not for the 1.85s passive post-counter watcher.
        -- A deliberate Bring/TP must never fight a stale incoming-grab return.]==],"Anti Grab never pause during inactive post-counter return window")

    replaceUnique([==[    if not alive or not enabled.AntiGrab or savedConfig.isOutboundActionActive()
        or __VDX_ROOT.antiGrabImmediateBusy or not __VDX_ROOT.antiGrabTick then return end]==],[==[    local handoff=__VDX_ROOT.V3Defense.ActionReturn
    if not alive or not enabled.AntiGrab or __VDX_ROOT.farmCounterBusy
        or (handoff and handoff.isLocked())
        or __VDX_ROOT.antiGrabImmediateBusy or not __VDX_ROOT.antiGrabTick then return end]==],"Anti Grab immediate callback bypass passive ActionReturn window")

    replaceUnique([==[                if not alive or not enabled.AntiGrab
                    or savedConfig.isOutboundActionActive() or __VDX_ROOT.antiGrabImmediateBusy
                    or not __VDX_ROOT.antiGrabTick then return end]==],[==[                local handoff=__VDX_ROOT.V3Defense.ActionReturn
                if not alive or not enabled.AntiGrab or __VDX_ROOT.farmCounterBusy
                    or (handoff and handoff.isLocked())
                    or __VDX_ROOT.antiGrabImmediateBusy
                    or not __VDX_ROOT.antiGrabTick then return end]==],"Anti Grab deferred callback bypass passive return window")

    replaceUnique([==[            if not alive or not enabled.AntiGrab or savedConfig.isOutboundActionActive() then return end]==],[==[            local handoff=__VDX_ROOT.V3Defense.ActionReturn
            if not alive or not enabled.AntiGrab or __VDX_ROOT.farmCounterBusy
                or (handoff and handoff.isLocked()) then return end]==],"Anti Grab listen to events during post-counter return monitoring")

    replaceUnique([==[__VDX_ROOT.farmDamageBuffer={char=nil,at=-math.huge,total=0}
__VDX_ROOT.FARM_MIN_HIT_DAMAGE=2]==],[==[__VDX_ROOT.farmDamageBuffer={char=nil,at=-math.huge,total=0}
-- A previous verified hit is reusable briefly for a NEW 2+ HP drop,
-- but only if that attacker remains the sole very-close candidate.
__VDX_ROOT.farmVerifiedCombo={char=nil,target=nil,at=-math.huge}
__VDX_ROOT.FARM_MIN_HIT_DAMAGE=2]==],"Anti Farm remember positively confirmed hitter for next hit")

    replaceUnique([==[                and now-strikeAt<=1.25]==],[==[                and now-strikeAt<=1.65]==],"Anti Farm allow one animation to identify adjacent combo hits")

    replaceUnique([==[                        and item.strikeAt>=item.hitAt-0.8
                        and item.strikeAt<=item.hitAt+0.12)]==],[==[                        and item.strikeAt>=item.hitAt-1.65
                        and item.strikeAt<=item.hitAt+0.12)
                    or (item.proof=="combo" and item.comboAt
                        and item.hitAt-item.comboAt>=0
                        and item.hitAt-item.comboAt<=1.45)]==],"Anti Farm retain prior confirmed combo proof in worker")

    replaceUnique([==[    elseif proof=="animation" then
        if __VDX_ROOT.farmNearestVerifiedStriker(damageAt,root)~=target then return end
    else
        return
    end]==],[==[    elseif proof=="animation" then
        if __VDX_ROOT.farmNearestVerifiedStriker(damageAt,root)~=target then return end
    elseif proof=="combo" then
        local combo=__VDX_ROOT.farmVerifiedCombo
        if combo.char~=char or combo.target~=target
            or damageAt-combo.at<0 or damageAt-combo.at>1.45
            or __VDX_ROOT.farmSoleCloseCandidate(now,root)~=target then return end
    else
        return
    end]==],"Anti Farm accept second hit only with verified adjacent combo source")

    replaceUnique([==[        strikeAt=proof=="animation" and __VDX_ROOT.farmStrikeHistory[target] or nil,
        epoch=__VDX_ROOT.farmCounterEpoch,]==],[==[        strikeAt=proof=="animation" and __VDX_ROOT.farmStrikeHistory[target] or nil,
        comboAt=proof=="combo" and __VDX_ROOT.farmVerifiedCombo.at or nil,
        epoch=__VDX_ROOT.farmCounterEpoch,]==],"Anti Farm queue each combo as independently confirmed damage event")

    replaceUnique([==[        __VDX_ROOT.farmCounterAttacker(target,now,proof)
        return true]==],[==[        __VDX_ROOT.farmCounterAttacker(target,now,proof)
        -- New HP loss can be a separate punch even if no new AnimationPlayed
        -- fires; refresh proof only after damage + protected checks pass.
        local combo=__VDX_ROOT.farmVerifiedCombo
        combo.char,combo.target,combo.at=char,target,now
        return true]==],"Anti Farm remember successful hit attribution for immediate next hit")

    replaceUnique([==[    local target=tag or __VDX_ROOT.farmNearestVerifiedStriker(now,root)
    if target then
        accept(target,tag and "tag" or "animation")
        return
    end]==],[==[    local target=tag or __VDX_ROOT.farmNearestVerifiedStriker(now,root)
    local proof=tag and "tag" or "animation"
    if not target then
        local combo=__VDX_ROOT.farmVerifiedCombo
        if combo.char==char and combo.target
            and now-combo.at>=0 and now-combo.at<=1.45
            and __VDX_ROOT.farmSoleCloseCandidate(now,root)==combo.target then
            target=combo.target
            proof="combo"
        end
    end
    if target then
        accept(target,proof)
        return
    end]==],"Anti Farm recognize new combo hit without waiting for another animation")

    replaceUnique([==[            local candidate=lateTag or __VDX_ROOT.farmNearestVerifiedStriker(now,r)
            if candidate then
                accepted=accept(candidate,lateTag and "tag" or "animation")
                break
            end]==],[==[            local candidate=lateTag or __VDX_ROOT.farmNearestVerifiedStriker(now,r)
            local proof=lateTag and "tag" or "animation"
            if not candidate then
                local combo=__VDX_ROOT.farmVerifiedCombo
                if combo.char==char and combo.target
                    and now-combo.at>=0 and now-combo.at<=1.45
                    and __VDX_ROOT.farmSoleCloseCandidate(os.clock(),r)==combo.target then
                    candidate=combo.target
                    proof="combo"
                end
            end
            if candidate then
                accepted=accept(candidate,proof)
                break
            end]==],"Anti Farm delayed next-hit evidence supports verified combo")

    replaceUnique([==[            local untilFree=os.clock()+0.65
            while alive and enabled.AntiFarm
                and __VDX_ROOT.V3Defense.ActionReturn.isLocked()
                and tostring(__VDX_ROOT.V3Defense.ActionReturn.status())
                    :find("ANTI FARM COUNTER",1,true)
                and os.clock()<untilFree do
                task.wait(0.02)
            end]==],[==[            local untilFree=os.clock()+1.0
            while alive and enabled.AntiFarm
                and __VDX_ROOT.V3Defense.ActionReturn.isLocked()
                and tostring(__VDX_ROOT.V3Defense.ActionReturn.status())
                    :find("ANTI FARM COUNTER",1,true)
                and os.clock()<untilFree do
                task.wait(0.01)
            end]==],"Anti Farm shorten queue polling while preserving self-return lock")

    replaceUnique([==[            task.wait(0.02)
        end
        __VDX_ROOT.farmCounterBusy=false
        __VDX_ROOT.farmCounterWorker=false]==],[==[            task.wait(0.005)
        end
        __VDX_ROOT.farmCounterBusy=false
        __VDX_ROOT.farmCounterWorker=false]==],"Anti Farm reduce next counter scheduling yield")

    replaceUnique([==[    if not rescued and telemetry.pendingRescues<2 then]==],[==[    if not rescued and telemetry.pendingRescues<4 then]==],"Anti Farm allow additional parallel local stun recovery observations")

    replaceUnique([==[    __VDX_ROOT.farmDamageBuffer.at=-math.huge
    table.clear(__VDX_ROOT.v3Rescue.farmHitTimes)
    __VDX_ROOT.stopFeatureConnections("V3FarmPlayers")]==],[==[    __VDX_ROOT.farmDamageBuffer.at=-math.huge
    __VDX_ROOT.farmVerifiedCombo.char=nil
    __VDX_ROOT.farmVerifiedCombo.target=nil
    __VDX_ROOT.farmVerifiedCombo.at=-math.huge
    table.clear(__VDX_ROOT.v3Rescue.farmHitTimes)
    __VDX_ROOT.stopFeatureConnections("V3FarmPlayers")]==],"Anti Farm reset combo evidence on disable")

    replaceUnique([==[        __VDX_ROOT.farmDamageBuffer.at=-math.huge
        __VDX_ROOT.farmReturn.char=nil]==],[==[        __VDX_ROOT.farmDamageBuffer.at=-math.huge
        __VDX_ROOT.farmVerifiedCombo.char=nil
        __VDX_ROOT.farmVerifiedCombo.target=nil
        __VDX_ROOT.farmVerifiedCombo.at=-math.huge
        __VDX_ROOT.farmReturn.char=nil]==],"Anti Farm reset combo proof on respawn")


    replaceUnique([==[    -- Anti Grab must work without enabling the separate Anti Ragdoll toggle.
    if enabled.AntiRagdoll and __VDX_ROOT.ragdollTrip then return false end
    -- V2 used PlatformStandChanged as its immediate trip/grab trigger.
    -- Keep the outgoing-carry guard above to protect our own Freeze.
    if enabled.AntiGrab and hum.PlatformStand and not hum.SeatPart then
        return true
    end
    local state=hum:GetState()]==],[==[    -- Keep V3 incoming-grab attribution separate from a generic punch.
    -- The dedicated character listener below handles instant GetUp even if
    -- Anti Ragdoll is OFF, without mislabeling a punch as a verified grab.
    if enabled.AntiRagdoll and __VDX_ROOT.ragdollTrip then return false end
    local state=hum:GetState()]==],"Anti Grab avoid treating punch as verified grab")

    replaceUnique([==[        __VDX_ROOT.featureLink("AntiGrabCharacter",hum.StateChanged,function()
            __VDX_ROOT.checkAntiGrabImmediate()
        end)]==],[==[        -- Independent V2-style instant recovery on the first replicated
        -- PlatformStand lock. It needs no Anti Ragdoll toggle and never
        -- sends the classroom teleport.
        local function instantGetUp()
            if not alive or not enabled.AntiGrab or player.Character~=char
                or hum.Health<=0 or __VDX_ROOT.outgoingCarry(char,hum)
                or __VDX_ROOT.farmCounterBusy or __VDX_ROOT.ragdollTrip then return end
            local controller=__VDX_ROOT.V3Defense.ActionReturn
            if controller and controller.isLocked() then return end
            local state=hum:GetState()
            local restrained=hum.PlatformStand
                or (hum.WalkSpeed<1 and (state==Enum.HumanoidStateType.Physics
                    or state==Enum.HumanoidStateType.PlatformStanding))
            if restrained and not hum.SeatPart then
                recover(char,hum,root)
                __VDX_ROOT.allConnections.grabReliability.status(
                    "INSTANT GET-UP / Anti Ragdoll not required")
            end
        end
        __VDX_ROOT.featureLink("AntiGrabCharacter",hum.StateChanged,function()
            instantGetUp()
            __VDX_ROOT.checkAntiGrabImmediate()
        end)
        __VDX_ROOT.featureLink("AntiGrabCharacter",
            hum:GetPropertyChangedSignal("PlatformStand"),instantGetUp)]==],"Anti Grab independent immediate GetUp listener")


    replaceUnique([==[    local held=isHeld(char,hum,root)
    local signal=__VDX_ROOT.allConnections.grabReliability.signals]==],[==[    local held=isHeld(char,hum,root)
    -- ILOVESCRIPTS V2: PlatformStand is the immediate incoming-carry
    -- trigger. Anti Ragdoll never needs to be ON for this check.
    -- Keep this fallback local to Anti Grab so Anti Farm's hit attribution
    -- is not mistaken for a confirmed attacker.
    if not held and hum.PlatformStand and not hum.SeatPart
        and not __VDX_ROOT.outgoingCarry(char,hum)
        and not __VDX_ROOT.ragdollTrip then
        held=true
        __VDX_ROOT.allConnections.grabReliability.status(
            "V2 PLATFORMSTAND / instant incoming recovery")
    end
    local signal=__VDX_ROOT.allConnections.grabReliability.signals]==],"V2 AntiGrab trigger on first PlatformStand independently of AntiRagdoll")

    replaceUnique([==[function __VDX_ROOT.checkAntiGrabImmediate()
    local handoff=__VDX_ROOT.V3Defense.ActionReturn]==],[==[function __VDX_ROOT.checkAntiGrabImmediate(force)
    local handoff=__VDX_ROOT.V3Defense.ActionReturn]==],"V2 AntiGrab force immediate first lock check")

    replaceUnique([==[    if now-__VDX_ROOT.antiGrabImmediateLast<0.005 then]==],[==[    if not force and now-__VDX_ROOT.antiGrabImmediateLast<0.005 then]==],"V2 AntiGrab skip 5ms coalescing on confirmed PlatformStand")

    replaceUnique([==[        __VDX_ROOT.featureLink("AntiGrabCharacter",hum.StateChanged,function()
            instantGetUp()
            __VDX_ROOT.checkAntiGrabImmediate()
        end)
        __VDX_ROOT.featureLink("AntiGrabCharacter",
            hum:GetPropertyChangedSignal("PlatformStand"),instantGetUp)]==],[==[        -- Detect and save the pre-grab checkpoint BEFORE clearing
        -- PlatformStand. The previous order destroyed the evidence.
        __VDX_ROOT.featureLink("AntiGrabCharacter",hum.StateChanged,function()
            __VDX_ROOT.checkAntiGrabImmediate(hum.PlatformStand)
            instantGetUp()
        end)
        __VDX_ROOT.featureLink("AntiGrabCharacter",
            hum:GetPropertyChangedSignal("PlatformStand"),function()
                if hum.PlatformStand then
                    __VDX_ROOT.checkAntiGrabImmediate(true)
                end
                instantGetUp()
            end)]==],"V2 AntiGrab detect lock before local GetUp clears evidence")

    replaceUnique([==[        -- Keep StopCarry/Decline and local GetUp; do not teleport the owner.
        local sent,controller=false,false]==],[==[        -- ILOVESCRIPTS V2: EventTeleportEvent:FireServer() after an
        -- incoming PlatformStand lock. This teleports OUR character and
        -- is followed by an old-position return; never target another user.
        -- A guard inside requestTFKAntiGrab allows only one escape per hold.
        local sent,controller=__VDX_ROOT.requestTFKAntiGrab(now)]==],"V2 AntiGrab restore EventTeleportEvent self escape from supplied reference")

    replaceUnique([==[            __VDX_ROOT.allConnections.grabReliability.status("LOCAL RECOVERY / classroom teleport disabled")]==],[==[            __VDX_ROOT.allConnections.grabReliability.status(
                "LOCAL GET-UP / remote unavailable or return checkpoint missing")]==],"V2 AntiGrab show actual escape request status")

    replaceUnique([==[    if not alive or not enabled.AntiGrab or savedConfig.isOutboundActionActive()
        or not __VDX_ROOT.grabReturnState.home or __VDX_ROOT.grabReturnState.homeChar~=player.Character
        or __VDX_ROOT.grabReturnState.escapeTeleported then]==],[==[    local handoff=__VDX_ROOT.V3Defense.ActionReturn
    if not alive or not enabled.AntiGrab or __VDX_ROOT.farmCounterBusy
        or (handoff and handoff.isLocked())
        or not __VDX_ROOT.grabReturnState.home
        or __VDX_ROOT.grabReturnState.homeChar~=player.Character
        or __VDX_ROOT.grabReturnState.escapeTeleported then]==],"V2 AntiGrab do not block self escape for passive ActionReturn watcher")

    replaceUnique([==[        if not origin then
            __VDX_ROOT.allConnections.grabReliability.status("GRAB FOUND / no safe pre-grab location")
        else]==],[==[        -- If the game grabbed us before the first grounded checkpoint,
        -- use the FIRST detected position, never a classroom/void snap.
        if not origin and root.Position.Y>workspace.FallenPartsDestroyHeight+80
            and (root.Position-Vector3.new(53.5,4,118.2)).Magnitude>65 then
            origin=char:GetPivot()
        end
        if not origin then
            __VDX_ROOT.allConnections.grabReliability.status("GRAB FOUND / no safe pre-grab location")
        else]==],"V2 AntiGrab use safe current location only if no earlier checkpoint exists")


    replaceUnique([==[    -- ILOVESCRIPTS V2: PlatformStand is the immediate incoming-carry
    -- trigger. Anti Ragdoll never needs to be ON for this check.
    -- Keep this fallback local to Anti Grab so Anti Farm's hit attribution
    -- is not mistaken for a confirmed attacker.
    if not held and hum.PlatformStand and not hum.SeatPart
        and not __VDX_ROOT.outgoingCarry(char,hum)
        and not __VDX_ROOT.ragdollTrip then]==],[==[    -- Remember the first PlatformStand edge, even if GetUp has already
    -- cleared it before the deferred tick. This is Anti Grab only.
    local recentV2Lock=__VDX_ROOT.v2PlatformStandChar==char
        and now-(__VDX_ROOT.v2PlatformStandAt or -math.huge)<=0.16
    if not held and (hum.PlatformStand or recentV2Lock) and not hum.SeatPart
        and not __VDX_ROOT.outgoingCarry(char,hum)
        and not __VDX_ROOT.ragdollTrip then]==],"V2 AntiGrab remember first PlatformStand after local GetUp")

    replaceUnique([==[        __VDX_ROOT.featureLink("AntiGrabCharacter",hum.StateChanged,function()
            __VDX_ROOT.checkAntiGrabImmediate(hum.PlatformStand)
            instantGetUp()
        end)
        __VDX_ROOT.featureLink("AntiGrabCharacter",
            hum:GetPropertyChangedSignal("PlatformStand"),function()
                if hum.PlatformStand then
                    __VDX_ROOT.checkAntiGrabImmediate(true)
                end
                instantGetUp()
            end)]==],[==[        local function rememberV2Lock()
            if hum.PlatformStand and not __VDX_ROOT.outgoingCarry(char,hum) then
                __VDX_ROOT.v2PlatformStandChar=char
                __VDX_ROOT.v2PlatformStandAt=os.clock()
            end
        end
        __VDX_ROOT.featureLink("AntiGrabCharacter",hum.StateChanged,function()
            rememberV2Lock()
            __VDX_ROOT.checkAntiGrabImmediate(hum.PlatformStand)
            instantGetUp()
        end)
        __VDX_ROOT.featureLink("AntiGrabCharacter",
            hum:GetPropertyChangedSignal("PlatformStand"),function()
                if hum.PlatformStand then
                    rememberV2Lock()
                    __VDX_ROOT.checkAntiGrabImmediate(true)
                end
                instantGetUp()
            end)]==],"V2 AntiGrab capture state before immediate getup")

    replaceUnique([==[    if enabled.Freeze and not __VDX_ROOT.grabReturnState.home
        and now-(__VDX_ROOT.freezeRecentOutboundAt or -math.huge)<=0.14
        and not isHeld(char,hum,root) then]==],[==[    if enabled.Freeze and not __VDX_ROOT.grabReturnState.home
        and now-(__VDX_ROOT.freezeRecentOutboundAt or -math.huge)<=0.14
        and not hum.PlatformStand and not root.Anchored
        and not (__VDX_ROOT.v2PlatformStandChar==char
            and now-(__VDX_ROOT.v2PlatformStandAt or -math.huge)<=0.16)
        and not isHeld(char,hum,root) then]==],"V2 AntiGrab real lock defeats outgoing Freeze-echo suppression")

    replaceUnique([==[    __VDX_ROOT.grabWasActive = false
    __VDX_ROOT.grabCorrectionAfter = 0
    __VDX_ROOT.grabReturnState.home, __VDX_ROOT.grabReturnState.homeChar = nil, nil]==],[==[    __VDX_ROOT.grabWasActive = false
    __VDX_ROOT.grabCorrectionAfter = 0
    __VDX_ROOT.v2PlatformStandChar=nil
    __VDX_ROOT.v2PlatformStandAt=-math.huge
    __VDX_ROOT.grabReturnState.home, __VDX_ROOT.grabReturnState.homeChar = nil, nil]==],"V2 AntiGrab reset remembered lock with grab state")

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
