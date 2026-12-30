-- VDX PRIME R7 | FREE MOVEMENT ANTI FREEZE + FAIR FAST FREEZE
-- Build: 2026-12-30
local BUILD="VDX_R7_FREEZE_MOVE_FAST_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/e12b1276d74b1583a31c8a4ffe0ba6af84118714/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Fetching Anti Freeze + fair 30/s Freeze")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(URL.."?freezeMove="..stamp) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=381024",1,true) then
    error("["..BUILD.."] Wrong cached source; expected length 381024",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then error("["..BUILD.."] Lua parse failed: "..tostring(err),0) end
print("["..BUILD.."] Correct source received")
return fn()
