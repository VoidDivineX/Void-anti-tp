-- Compatibility loader for MiniTools_R5_RoundLauncher_Resize_20261230.lua
-- Latest Mini Tools R6: four-user access, TP Walk 140, Auto Decline,
-- VDX Anti TP/Anti Grab, rounded UI, Freeze and Anti Ragdoll.
local VERSION="MINI_TOOLS_R6_FOUR_USERS_TP140_DEFENSE_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/MiniTools_R6_4Users_TP140_Defense_20261230.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,loader=pcall(function()return game:HttpGet(URL.."?r6compat="..stamp)end)
if not ok or type(loader)~="string" then
    error("["..VERSION.."] Could not fetch latest Mini Tools: "..tostring(loader),0)
end
if not loader:find('local BUILD="MINI_TOOLS_R6_FOUR_USERS_TP140_DEFENSE_20261230"',1,true) then
    error("["..VERSION.."] Old loader returned by cache",0)
end
local fn,err=(loadstring or load)(loader)
if type(fn)~="function" then error("["..VERSION.."] Parse: "..tostring(err),0) end
return fn()
