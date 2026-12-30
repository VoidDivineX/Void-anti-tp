-- VDX R7 GOD MODE SMOOTH | Keeps V3 Anti Farm and Anti Ragdoll untouched
local BUILD="VDX_R7_GODMODE_SMOOTH_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDXPrime_R7_Godmode_SmoothMovement_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,src=pcall(function() return game:HttpGet(URL.."?fresh="..nonce) end)
if not ok or type(src)~="string" then error("["..BUILD.."] Download failed: "..tostring(src),0) end
if not src:find("local _limit=403983",1,true) then error("["..BUILD.."] Cached or unexpected source",0) end
local fn,err=(loadstring or load)(src)
if not fn then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
