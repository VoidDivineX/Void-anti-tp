-- VDX PRIME | CANONICAL VD.lua / OBSIDIAN UI
local BUILD="VDX_OBSIDIAN_UI_20261231"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDXPrime_R7_OBSIDIAN_UI_20261231.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function() return game:HttpGet(SRC.."?v="..nonce) end)
if not ok or type(code)~="string" then error("["..BUILD.."] Download failed",0) end
if not code:find("local _limit=410762",1,true) then error("["..BUILD.."] Unexpected source",0) end
local run,err=(loadstring or load)(code)
if type(run)~="function" then error("["..BUILD.."] Compile: "..tostring(err),0) end
return run()
