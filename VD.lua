-- VDX PRIME R7 | default loader | Auto Decline counters incoming V3 Freeze
local BUILD="VDX_R7_V3_FREEZE_AUTO_DECLINE_DEFENSE_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_V3_FREEZE_AUTO_DECLINE_DEFENSE_20261230.lua"
print("["..BUILD.."] Starting VDX defense build")
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function()return game:HttpGet(URL.."?fresh="..nonce)end)
if not ok or type(code)~="string" then error("["..BUILD.."] Download failed: "..tostring(code),0) end
if not code:find('local BUILD="VDX_R7_V3_FREEZE_AUTO_DECLINE_DEFENSE_20261230"',1,true) then
    error("["..BUILD.."] Old cached loader. Use unique version.",0)
end
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then error("["..BUILD.."] Syntax: "..tostring(err),0) end
return fn()
