-- VDX PRIME R7 / standard loader / 2026-12-30 exact Safety List UI
local BUILD="VDX_R7_SAFELIST_UI_FIX_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_SAFELIST_UI_FIX_20261230.lua"
print("["..BUILD.."] Default loader starting")
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function() return game:HttpGet(URL.."?v="..fresh) end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Loader fetch failed: "..tostring(code),0)
end
if not code:find('local BUILD="VDX_R7_SAFELIST_UI_FIX_20261230"',1,true) then
    error("["..BUILD.."] Wrong cached loader, run unique Safety UI loader",0)
end
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then error("["..BUILD.."] Loader parse: "..tostring(err),0) end
return fn()
