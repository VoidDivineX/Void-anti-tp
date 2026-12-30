-- VDX PRIME R7 | One-Loop Freeze Fusion | 2026-12-29
local BUILD="VDX_R7_FREEZE_FUSION_FAVORITE_GUARD_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/3f5351d12eb0a00585b3f750d500fa3895819a31/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Starting Freeze Fusion with Favorite Item guard")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?fusion="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] GitHub fetch failed: "..tostring(source),0)
end
if not source:find("local _limit=380479",1,true) then
    error("["..BUILD.."] Wrong cached source; expected decoded size 380479",0)
end
print("["..BUILD.."] Verified Freeze Fusion source - loading...")
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
return fn()
