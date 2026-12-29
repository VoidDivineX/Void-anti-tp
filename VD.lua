-- VDX R7 | normal loader -> register-fixed release
local BUILD="VDX_R7_REGISTER_FIX_20261229_2108"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_REGISTER_FIX_20261229.lua"
print("["..BUILD.."] VD.lua redirect started")
local cacheBust=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local success,scriptText=pcall(function()
    return game:HttpGet(URL.."?launch="..cacheBust)
end)
if not success or type(scriptText)~="string" then
    error("["..BUILD.."] Loader fetch failed: "..tostring(scriptText),0)
end
if not scriptText:find("VDX_R7_REGISTER_FIX_20261229_2108",1,true) then
    error("["..BUILD.."] Wrong loader returned from cache",0)
end
local fn,err=(loadstring or load)(scriptText)
if not fn then error("["..BUILD.."] Redirect compile failed: "..tostring(err),0) end
return fn()
