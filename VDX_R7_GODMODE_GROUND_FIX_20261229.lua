-- VDX PRIME R7 | GROUNDED GOD MODE FIX | 2026-12-29
-- Removes repeated sky teleport hops and invisible camera proxy.
local BUILD="VDX_R7_GODMODE_GROUND_FIX_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/9bad7ddab5634e5d424728e5903a5e454b436e36/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading grounded God Mode build")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function() return game:HttpGet(URL.."?ground="..stamp) end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(code),0)
end
if not code:find("local _limit=377272",1,true) then
    error("["..BUILD.."] Cached or wrong code; expected decoded source size 377272",0)
end
print("["..BUILD.."] Correct source fetched. Starting...")
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
return fn()
