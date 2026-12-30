-- VDX R7 V3G27 | Native mouse, camera and Shift Lock controls
local BUILD="VDX_R7_GODMODE_FREE_MOUSE_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDXPrime_R7_FreeMouse_Godmode_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,src=pcall(function()return game:HttpGet(URL.."?fresh="..nonce)end)
if not ok or type(src)~="string" then error("["..BUILD.."] Download failed: "..tostring(src),0) end
if not src:find("local _limit=404750",1,true) then error("["..BUILD.."] Cached or unexpected file",0) end
local fn,err=(loadstring or load)(src)
if type(fn)~="function" then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
