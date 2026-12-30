-- MINI TOOLS R3 / FRESH ACCESS FIX / THREE USERS
local BUILD="MINI_TOOLS_3_USERS_FRESH_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/38273ac0ce9cc8bb4b47ab3fee29d874084d1b62/MiniTools_3UserAccess_Fresh_20261230.lua"
print("["..BUILD.."] Fetching fresh R3 from new URL")
local seed=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function()
    return game:HttpGet(URL.."?fresh="..seed)
end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Fetch failed: "..tostring(source),0)
end
if not source:find("local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true}",1,true)
    or not source:find("[MINI TOOLS R3] ACCESS GRANTED",1,true) then
    error("["..BUILD.."] Cached old Mini Tools source returned; R3 access check not found",0)
end
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then error("["..BUILD.."] Compile: "..tostring(err),0) end
return fn()
