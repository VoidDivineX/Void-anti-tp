-- VDX PRIME R7 | previous UI / compile fixes
local BUILD="VDX_R7_REGISTER_SAFE_V3_20261231"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDX_R7_REGISTER_SAFE_BUILD_20261231_V3.lua"
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(SRC.."?v="..fresh) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(packed),0)
end
if not packed:find("local _limit=427495",1,true) then
    error("["..BUILD.."] Cached/invalid source",0)
end
local run,err=(loadstring or load)(packed)
if type(run)~="function" then error("["..BUILD.."] Decode compile: "..tostring(err),0) end
return run()
