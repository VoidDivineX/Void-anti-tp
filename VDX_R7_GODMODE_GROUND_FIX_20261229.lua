-- VDX PRIME R7 | GROUNDED GOD MODE FIX | 2026-12-29
-- Removes repeated sky teleport hops and invisible camera proxy.
local BUILD="VDX_R7_GODMODE_GROUND_FIX_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/8c6cd09adc7a84c323f80d3638863dff7edb8396/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading grounded God Mode build")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function() return game:HttpGet(URL.."?ground="..stamp) end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(code),0)
end
if not code:find("local _limit=370503",1,true) then
    error("["..BUILD.."] Cached or wrong code; expected decoded source size 370503",0)
end
print("["..BUILD.."] Correct source fetched. Starting...")
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
return fn()
