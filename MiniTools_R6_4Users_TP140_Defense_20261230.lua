-- MINI TOOLS R6 | FOUR USERS | 140 TP WALK + V3 / VDX DEFENSE
local BUILD="MINI_TOOLS_R6_FOUR_USERS_TP140_DEFENSE_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/8971e001af5a79b4d8ba94f7fa28e6f406950f11/MiniTools_R6_TPWalk140_AutoDecline_AntiTP_AntiGrab_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Loading Mini Tools R6")
local ok,script=pcall(function()return game:HttpGet(URL.."?r6="..nonce)end)
if not ok or type(script)~="string" then
    error("["..BUILD.."] Could not download source: "..tostring(script),0)
end
for _,signature in ipairs({
    'local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true,itzme_alex1214=true}',
    'local KEY = "__MINI_TOOLS_ANNOUNCE_BLOCK_R6"',
    'Name="MiniFloatingRoundToggle"',
    'Name="AntiRagdollToggle"',
    'rowToggle(412,"TPWalk"',
    'rowToggle(516,"AutoDecline"',
    'rowToggle(620,"AntiTP"',
    'rowToggle(724,"AntiGrab"',
    'local function freezeTick()'
}) do
    if not script:find(signature,1,true) then
        error("["..BUILD.."] Old or incorrect Mini Tools script: missing "..signature,0)
    end
end
local fn,err=(loadstring or load)(script)
if type(fn)~="function" then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
