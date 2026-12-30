-- VDX PRIME R7 | 200 local-register fix | previous UI retained
local BUILD="VDX_R7_REGISTER_SAFE_V2_20261231"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDX_R7_REGISTER_SAFE_BUILD_20261231_V2.lua"
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function()
    return game:HttpGet(SRC.."?v="..fresh)
end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(packed),0)
end
if not packed:find("local _limit=427419",1,true) then
    error("["..BUILD.."] Old cached source; retry with fresh loader URL",0)
end
local run,err=(loadstring or load)(packed)
if type(run)~="function" then
    error("["..BUILD.."] Decoder syntax failed: "..tostring(err),0)
end
return run()
