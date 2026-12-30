-- VDX PRIME R7 | default loader / fixed nonblocking Unload
local BUILD="VDX_R7_UNLOAD_FIX_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_UNLOAD_FIX_20261230.lua"
print("["..BUILD.."] Default loader running")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(source)~="string" then error("["..BUILD.."] Fetch failed: "..tostring(source),0) end
if not source:find('local BUILD="VDX_R7_UNLOAD_FIX_20261230"',1,true) then
    error("["..BUILD.."] Old cache; use direct responsive Unload loader",0)
end
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then error("["..BUILD.."] Parse error: "..tostring(err),0) end
return fn()
