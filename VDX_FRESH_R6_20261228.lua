-- VDX_FRESH_R6_20261228 | fresh VDX standalone loader
local BUILD="VDX_FRESH_R6_20261228"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VoidDivineV1_VDX_FRESH_R6_20261228.lua"
print("["..BUILD.."] Fresh loader started")
local cacheBust=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local success,scriptText=pcall(function()
    return game:HttpGet(URL.."?r6="..cacheBust)
end)
if not success or type(scriptText)~="string" then
    error("["..BUILD.."] Fetch failed: "..tostring(scriptText),0)
end
if not scriptText:find("-- "..BUILD,1,true) then
    error("["..BUILD.."] Wrong file returned - check loader cache.",0)
end
local func,compileError=(loadstring or load)(scriptText)
if type(func)~="function" then
    error("["..BUILD.."] Wrapper parse failed: "..tostring(compileError),0)
end
return func()
