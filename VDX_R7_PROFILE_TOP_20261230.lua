-- VDX PRIME R7 | Profile picture first on HOME | 2026-12-30
local BUILD="VDX_R7_PROFILE_TOP_20261230"
local SOURCE_URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/368823a3d8176d83aaeb2553a7d7da616b22c894/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading premium Home with the Roblox profile on top")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(SOURCE_URL.."?profile="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Could not fetch source: "..tostring(source),0)
end
if not source:find("local _limit=403608",1,true) then
    error("["..BUILD.."] Wrong cached source; expected 403608 decoded bytes",0)
end
local fn,err=(loadstring or load)(source)
if not fn then error("["..BUILD.."] Compilation: "..tostring(err),0) end
print("["..BUILD.."] Correct updated source received.")
return fn()
