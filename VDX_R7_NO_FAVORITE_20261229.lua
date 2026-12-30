-- VDX PRIME R7 | Freeze Fusion + native Favorite Item prompt guard
local BUILD="VDX_R7_NO_FAVORITE_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/0f1b53ff5e13486e8be44a4c9771efde27a74aed/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Fresh loader started")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(source),0)
end
if not source:find("local _limit=368598",1,true) then
    error("["..BUILD.."] Unexpected cached source, expected 368598",0)
end
print("["..BUILD.."] Verified updated source; starting")
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
return fn()
