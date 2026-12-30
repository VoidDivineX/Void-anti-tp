-- VDX R7 automatic-only Godmode + emote invite Auto Decline
local BUILD="VDX_R7_AUTO_GOD_EMOTE_DECLINE_REGISTERFIX_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDXPrime_R7_AutoGod_EmoteDecline_REGISTERFIX_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,src=pcall(function()return game:HttpGet(URL.."?fresh="..nonce)end)
if not ok or type(src)~="string" then error("["..BUILD.."] Download failed: "..tostring(src),0) end
if not src:find("local _limit=405420",1,true) then error("["..BUILD.."] Cached/wrong main source",0) end
local fn,err=(loadstring or load)(src)
if type(fn)~="function" then error("["..BUILD.."] Compile error: "..tostring(err),0) end
return fn()
