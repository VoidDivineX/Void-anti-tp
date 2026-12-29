-- VDX R7 | normal loader redirects to NEW HOTFIX B 2116
local BUILD="VDX_R7_HOTFIX_B_2116"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_HOTFIX_B_20261229_2116.lua"
print("["..BUILD.."] Normal loader fetching fresh hotfix B")
local ok,text=pcall(function()
    return game:HttpGet(URL.."?v="..os.time().."-"..math.floor(os.clock()*100000))
end)
if not ok or type(text)~="string" then error("["..BUILD.."] Hotfix fetch failed: "..tostring(text),0) end
if not text:find("VDX_R7_HOTFIX_B_2116",1,true) then error("["..BUILD.."] Wrong cached hotfix loader",0) end
local fn,err=(loadstring or load)(text)
if not fn then error("["..BUILD.."] Hotfix parse failed: "..tostring(err),0) end
return fn()
