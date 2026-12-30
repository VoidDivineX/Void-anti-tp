-- VDX PRIME R7 | Profile picture first on HOME | 2026-12-30
local BUILD="VDX_R7_PROFILE_TOP_20261230"
local SOURCE_URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/de53027b5571282a84f411248bc42cba9c3e2f5d/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading premium Home with the Roblox profile on top")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(SOURCE_URL.."?profile="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Could not fetch source: "..tostring(source),0)
end
if not source:find("local _limit=370238",1,true) then
    error("["..BUILD.."] Wrong cached source; expected 370238 decoded bytes",0)
end
local fn,err=(loadstring or load)(source)
if not fn then error("["..BUILD.."] Compilation: "..tostring(err),0) end
print("["..BUILD.."] Correct updated source received.")
return fn()
