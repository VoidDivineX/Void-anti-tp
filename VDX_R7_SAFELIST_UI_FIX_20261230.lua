-- VDX PRIME R7 / 2026-12-30 / EXACT SAFE LIST + REBUILT HOME UI
local BUILD="VDX_R7_SAFELIST_UI_FIX_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/0f1b53ff5e13486e8be44a4c9771efde27a74aed/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading updated exact safe list and organized interface")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(URL.."?safeUI="..stamp) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=368598",1,true) then
    error("["..BUILD.."] Cached old source found - expected 368598 decoded bytes",0)
end
print("["..BUILD.."] Correct source received. Starting...")
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
return fn()
