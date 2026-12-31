-- Mini Tools R7 | V3+ incoming Bring / Freeze / Carry defense
-- Five authorized users; preserves 140 TP Walk, V3 Freeze and Anti Ragdoll.
local BUILD="MINI_TOOLS_R7_INCOMING_V3_BURST_20261230"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/MiniTools_R7_Incoming_Bring_Freeze_Decline_20261230.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,script=pcall(function()return game:HttpGet(SRC.."?r7="..stamp)end)
if not ok or type(script)~="string" then
    error("["..BUILD.."] Could not download R7: "..tostring(script),0)
end
for _,signature in ipairs({
    'local KEY = "__MINI_TOOLS_ANNOUNCE_BLOCK_R7"',
    'local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true,itzme_alex1214=true,jemyynew0=true}',
    'local function approvedNotRevoked()',
    'local function captureIncomingHome(char,hum,root,now)',
    'playerGui.DescendantAdded:Connect(watchGui)',
    'rowToggle(516,"AutoDecline"',
    'rowToggle(620,"AntiTP"',
    'rowToggle(724,"AntiGrab"',
    'local function freezeTick()',
    'Name="MiniFloatingRoundToggle"',
    'local HIT_THRESHOLD=8'
}) do
    if not script:find(signature,1,true) then
        error("["..BUILD.."] Cached/invalid source, missing "..signature,0)
    end
end
local fn,why=(loadstring or load)(script)
if type(fn)~="function" then error("["..BUILD.."] Compile error: "..tostring(why),0) end
return fn()
