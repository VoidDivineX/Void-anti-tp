-- VDX PRIME R7 | updated standard loader -> first-hit Anti Farm fix
local BUILD="VDX_R7_ANTIFARM_FIX_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_ANTIFARM_FIX_20261229.lua"
print("["..BUILD.."] Default loader started")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,txt=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(txt)~="string" then error("["..BUILD.."] Loader fetch failed: "..tostring(txt),0) end
if not txt:find('local BUILD="VDX_R7_ANTIFARM_FIX_20261229"',1,true) then
    error("["..BUILD.."] Wrong loader cache; use the new unique Anti Farm loader",0)
end
local fn,err=(loadstring or load)(txt)
if type(fn)~="function" then error("["..BUILD.."] Loader syntax failed: "..tostring(err),0) end
return fn()
