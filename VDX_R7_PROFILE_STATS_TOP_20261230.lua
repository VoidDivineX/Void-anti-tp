-- VDX PRIME R7 | Home profile + four live stats first | 2026-12-30
local BUILD="VDX_R7_PROFILE_STATS_TOP_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/3f5351d12eb0a00585b3f750d500fa3895819a31/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading profile and live stats first")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?stats="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(source),0)
end
if not source:find("local _limit=380479",1,true) then
    error("["..BUILD.."] Wrong cached source; expected 380479 decoded bytes",0)
end
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then error("["..BUILD.."] Compilation failed: "..tostring(err),0) end
print("["..BUILD.."] Correct source received")
return fn()
