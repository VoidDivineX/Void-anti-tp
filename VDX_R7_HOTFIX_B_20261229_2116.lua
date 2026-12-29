-- VDX R7 HOTFIX B 2116 - NEW UNIQUE FILE, NOT THE OLD CACHED 2108 LOADER
local BUILD="VDX_R7_HOTFIX_B_2116"
local SOURCE_URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/56696393ccbe82d89a9d590f7d5df30f7781281d/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] New direct loader started - NOT BUILD 2108")
local srcUrl=SOURCE_URL.."?hotfixB="..tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(srcUrl) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=359660",1,true) then
    error("["..BUILD.."] Wrong source returned; expected hotfix B source length 359660",0)
end
print("["..BUILD.."] CORRECTED SOURCE RECEIVED - compiling fixed wrapper")
local compile=loadstring or load
local fn,err=compile(packed)
if type(fn)~="function" then error("["..BUILD.."] Wrapper compilation: "..tostring(err),0) end
local success,result=pcall(fn)
if not success then error("["..BUILD.."] Fixed source runtime: "..tostring(result),0) end
return result
