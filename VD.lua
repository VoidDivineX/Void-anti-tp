-- VDX PRIME R7 | Freeze Fusion + Favorite Item prompt guard
local BUILD="VDX_R7_NO_FAVORITE_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_NO_FAVORITE_20261229.lua"
print("["..BUILD.."] Default loader started")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,txt=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(txt)~="string" then error("["..BUILD.."] Loader fetch failed: "..tostring(txt),0) end
if not txt:find('local BUILD="VDX_R7_NO_FAVORITE_20261229"',1,true) then
    error("["..BUILD.."] Outdated loader cached; run the unique No Favorite loader",0)
end
local fn,err=(loadstring or load)(txt)
if type(fn)~="function" then error("["..BUILD.."] Loader syntax failed: "..tostring(err),0) end
return fn()
