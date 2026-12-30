-- VDX R7 | V2 hit-tracker Anti Farm void counter + God Mode fix
-- New canonical owner VoidDivineX; retain all R7 functionality
local BUILD="VDX_R7_ANTIFARM_VOID_GODMODE_FIX_20261230"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/55ecb8a722930ea27adaa7c001ab1a1dba83f187/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function()return game:HttpGet(SRC.."?v7="..nonce)end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Could not fetch VDX: "..tostring(source),0)
end
if not source:find("local _limit=396474",1,true) then
    error("["..BUILD.."] Old/cached main VDX source (expected 396474 bytes decoded)",0)
end
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then
    error("["..BUILD.."] Source compile failed: "..tostring(err),0)
end
return fn()
