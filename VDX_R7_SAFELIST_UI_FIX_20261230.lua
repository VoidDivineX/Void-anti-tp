-- VDX PRIME R7 / 2026-12-30 / EXACT SAFE LIST + REBUILT HOME UI
local BUILD="VDX_R7_SAFELIST_UI_FIX_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/368823a3d8176d83aaeb2553a7d7da616b22c894/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Loading updated exact safe list and organized interface")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(URL.."?safeUI="..stamp) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=403608",1,true) then
    error("["..BUILD.."] Cached old source found - expected 403608 decoded bytes",0)
end
print("["..BUILD.."] Correct source received. Starting...")
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper compile failed: "..tostring(err),0)
end
return fn()
