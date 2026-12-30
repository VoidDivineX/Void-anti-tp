-- VDX R7 | Original VoidHub V3G27 Godmode port
local BUILD="VDX_R7_ORIGINAL_V3_GODMODE_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDXPrime_R7_OriginalV3_Godmode_20261230.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,src=pcall(function()return game:HttpGet(URL.."?v3="..stamp)end)
if not ok or type(src)~="string" then error("["..BUILD.."] Fetch failed: "..tostring(src),0) end
if not src:find("local _limit=406352",1,true) then error("["..BUILD.."] Unexpected or cached source",0) end
local fn,err=(loadstring or load)(src)
if type(fn)~="function" then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
