-- VDX R7 | default loader uses Freeze Tuned build
local BUILD="VDX_R7_FREEZE_TUNED_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_FREEZE_TUNED_20261229.lua"
print("["..BUILD.."] Default loader")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,txt=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(txt)~="string" then error("["..BUILD.."] Fetch failed: "..tostring(txt),0) end
if not txt:find("VDX_R7_FREEZE_TUNED_20261229",1,true) then error("["..BUILD.."] Stale or wrong loader cached",0) end
local fn,err=(loadstring or load)(txt)
if not fn then error("["..BUILD.."] Loader syntax failed: "..tostring(err),0) end
return fn()
