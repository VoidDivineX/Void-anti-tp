-- VDX PRIME R7 | Populated Server Hop + Auto Rejoin + V3 Freeze defense
local BUILD="VDX_R7_HOP_REJOIN_DEFENSE_20261230"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/16bd1b5195a3b0cacd16e5033b8cb89d93c0d93c/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Loading VDX R7 from the renamed VoidDivineX repository")
local ok,packed=pcall(function()
    return game:HttpGet(SRC.."?build="..fresh)
end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=385618",1,true) then
    error("["..BUILD.."] Wrong/cached VDX main source; expected 385618 decoded bytes",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then
    error("["..BUILD.."] VDX main compile failed: "..tostring(err),0)
end
return fn()
