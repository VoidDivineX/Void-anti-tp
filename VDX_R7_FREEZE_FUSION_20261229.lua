-- VDX PRIME R7 | One-Loop Freeze Fusion | 2026-12-29
local BUILD="VDX_R7_FREEZE_FUSION_FAVORITE_GUARD_20261229"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/368823a3d8176d83aaeb2553a7d7da616b22c894/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Starting Freeze Fusion with Favorite Item guard")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?fusion="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] GitHub fetch failed: "..tostring(source),0)
end
if not source:find("local _limit=403608",1,true) then
    error("["..BUILD.."] Wrong cached source; expected decoded size 403608",0)
end
print("["..BUILD.."] Verified Freeze Fusion source - loading...")
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
return fn()
