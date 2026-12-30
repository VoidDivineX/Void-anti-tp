-- VDX PRIME R7 | Populated Server Hop + Auto Rejoin + V3 Freeze defense
local BUILD="VDX_R7_HOP_REJOIN_DEFENSE_20261230"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/55ecb8a722930ea27adaa7c001ab1a1dba83f187/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Loading VDX R7 from the renamed VoidDivineX repository")
local ok,packed=pcall(function()
    return game:HttpGet(SRC.."?build="..fresh)
end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=396474",1,true) then
    error("["..BUILD.."] Wrong/cached VDX main source; expected 396474 decoded bytes",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then
    error("["..BUILD.."] VDX main compile failed: "..tostring(err),0)
end
return fn()
