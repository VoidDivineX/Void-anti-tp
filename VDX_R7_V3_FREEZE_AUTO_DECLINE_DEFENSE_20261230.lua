-- VDX PRIME R7 | Incoming V3 Freeze Auto Decline Defense | 2026-12-30
local BUILD="VDX_R7_V3_FREEZE_AUTO_DECLINE_DEFENSE_20261230"
local SOURCE="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/a5847d49dc97aef6a8c5526db558b0b156ec3400/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading reactive Auto Decline vs V3 Freeze")
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(SOURCE.."?v3Defense="..nonce) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch error: "..tostring(packed),0)
end
if not packed:find("local _limit=382660",1,true) then
    error("["..BUILD.."] Wrong cached source - expected 382660 decoded bytes",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then error("["..BUILD.."] Lua compile error: "..tostring(err),0) end
return fn()
