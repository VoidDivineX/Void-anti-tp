-- VDX PRIME R7 / standard loader: player profile + live FPS Ping HP Players
local BUILD="VDX_R7_PROFILE_STATS_TOP_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_PROFILE_STATS_TOP_20261230.lua"
print("["..BUILD.."] Default loader")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(source)~="string" then error("["..BUILD.."] Fetch failed: "..tostring(source),0) end
if not source:find('local BUILD="VDX_R7_PROFILE_STATS_TOP_20261230"',1,true) then
    error("["..BUILD.."] Cached wrong loader; use new direct stats loader",0)
end
local fn,err=(loadstring or load)(source)
if not fn then error("["..BUILD.."] Parse failed: "..tostring(err),0) end
return fn()
