-- VDX PRIME R7 | standard loader / TMK OG FOE multiple group whitelist
local BUILD="VDX_R7_MULTI_GROUP_WHITELIST_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_MULTI_GROUP_WHITELIST_20261230.lua"
print("["..BUILD.."] Default loader started")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(code)~="string" then error("["..BUILD.."] Fetch failed: "..tostring(code),0) end
if not code:find('local BUILD="VDX_R7_MULTI_GROUP_WHITELIST_20261230"',1,true) then
    error("["..BUILD.."] Wrong cached loader. Run the new direct group loader",0)
end
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then error("["..BUILD.."] Compile error: "..tostring(err),0) end
return fn()
