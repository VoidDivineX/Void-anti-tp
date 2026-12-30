-- VDX PRIME R7 | Anti TP + dual Freeze / Auto Decline fix | 2026-12-30
local BUILD="VDX_R7_ANTI_TP_DECLINE_FREEZE_FIX_20261230"
local SOURCE="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/2c954ed5953b45bdd97a28ca894f91059b0e2fa3/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading dual self-defense")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(SOURCE.."?defense="..stamp) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=396978",1,true) then
    error("["..BUILD.."] Wrong cached VDX source; expected 396978 decoded bytes",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then
    error("["..BUILD.."] Compile error: "..tostring(err),0)
end
print("["..BUILD.."] Correct release received")
return fn()
