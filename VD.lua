-- VDX PRIME R7 | default loader / 2026-12-30 profile-first HOME UI
local BUILD="VDX_R7_PROFILE_TOP_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_PROFILE_TOP_20261230.lua"
print("["..BUILD.."] Loading current profile-first build")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(source)~="string" then error("["..BUILD.."] Fetch error: "..tostring(source),0) end
if not source:find('local BUILD="VDX_R7_PROFILE_TOP_20261230"',1,true) then
    error("["..BUILD.."] Stale loader cached; use direct profile-top loader",0)
end
local fn,err=(loadstring or load)(source)
if not fn then error("["..BUILD.."] Parse error: "..tostring(err),0) end
return fn()
