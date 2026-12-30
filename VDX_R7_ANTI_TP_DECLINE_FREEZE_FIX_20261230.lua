-- VDX PRIME R7 | Anti TP + dual Freeze / Auto Decline fix | 2026-12-30
local BUILD="VDX_R7_ANTI_TP_DECLINE_FREEZE_FIX_20261230"
local SOURCE="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/368823a3d8176d83aaeb2553a7d7da616b22c894/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading dual self-defense")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(SOURCE.."?defense="..stamp) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=403608",1,true) then
    error("["..BUILD.."] Wrong cached VDX source; expected 403608 decoded bytes",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then
    error("["..BUILD.."] Compile error: "..tostring(err),0)
end
print("["..BUILD.."] Correct release received")
return fn()
