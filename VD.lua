-- VDX PRIME R7 | default loader | Anti TP + dual Freeze / Auto Decline
local BUILD="VDX_R7_ANTI_TP_DECLINE_FREEZE_FIX_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_ANTI_TP_DECLINE_FREEZE_FIX_20261230.lua"
print("["..BUILD.."] Starting newest VDX build")
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function()return game:HttpGet(URL.."?fresh="..nonce)end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Could not fetch loader: "..tostring(source),0)
end
if not source:find('local BUILD="VDX_R7_ANTI_TP_DECLINE_FREEZE_FIX_20261230"',1,true) then
    error("["..BUILD.."] Unexpected old cached loader",0)
end
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then error("["..BUILD.."] Syntax: "..tostring(err),0) end
return fn()
