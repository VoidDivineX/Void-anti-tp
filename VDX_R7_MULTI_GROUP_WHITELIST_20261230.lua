-- VDX PRIME R7 | multiple TMK OG FOE safety groups and user exceptions
local BUILD="VDX_R7_MULTI_GROUP_WHITELIST_20261230"
local SOURCE="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/a5847d49dc97aef6a8c5526db558b0b156ec3400/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading multiple safety group matching")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(SOURCE.."?groups="..stamp) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Could not load source: "..tostring(packed),0)
end
if not packed:find("local _limit=382660",1,true) then
    error("["..BUILD.."] Stale cached source; expected decoded length 382660",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then error("["..BUILD.."] Compile error: "..tostring(err),0) end
print("["..BUILD.."] Correct source verified")
return fn()
