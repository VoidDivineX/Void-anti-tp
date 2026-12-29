-- VDX PRIME R7 | First-Hit Anti Farm Recovery | 2026-12-29
local BUILD="VDX_R7_ANTIFARM_FIX_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/170c481f5ab44a5283630e6ddae89a65647772f4/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading first-hit Anti Farm recovery")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?antifarm="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] GitHub fetch failed: "..tostring(source),0)
end
if not source:find("local _limit=362299",1,true) then
    error("["..BUILD.."] Old/stale source returned; expected size 362299",0)
end
print("["..BUILD.."] Source verified; starting")
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper syntax failed: "..tostring(err),0)
end
return fn()
