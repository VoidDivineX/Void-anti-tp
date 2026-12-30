-- VDX PRIME R7 | current default loader | Freeze self-defense + faster target coverage
local BUILD="VDX_R7_FREEZE_MOVE_FAST_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_FREEZE_MOVE_FAST_20261230.lua"
print("["..BUILD.."] Starting newest build")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function() return game:HttpGet(URL.."?v="..stamp) end)
if not ok or type(code)~="string" then error("["..BUILD.."] Fetch failed: "..tostring(code),0) end
if not code:find('local BUILD="VDX_R7_FREEZE_MOVE_FAST_20261230"',1,true) then
    error("["..BUILD.."] Old loader cached; use unique direct loader",0)
end
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then error("["..BUILD.."] Loader parse failed: "..tostring(err),0) end
return fn()
