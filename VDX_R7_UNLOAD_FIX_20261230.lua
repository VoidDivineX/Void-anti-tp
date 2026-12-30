-- VDX PRIME R7 | Responsive Unload fix | 2026-12-30
local BUILD="VDX_R7_UNLOAD_FIX_20261230"
local SOURCE="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/e12b1276d74b1583a31c8a4ffe0ba6af84118714/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading responsive Unload build")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(SOURCE.."?unload="..stamp) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=381024",1,true) then
    error("["..BUILD.."] Wrong cached source; expected decoded size 381024",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
print("["..BUILD.."] Correct updated source fetched.")
return fn()
