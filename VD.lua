-- VDX_R7_20261229 | VD.lua | redirect to R7
local BUILD="VDX_R7_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Fresh loader started")
local cacheBust=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local success,scriptText=pcall(function()
    return game:HttpGet(URL.."?r7="..cacheBust)
end)
if not success or type(scriptText)~="string" then
    error("["..BUILD.."] Fetch failed: "..tostring(scriptText),0)
end
if not scriptText:find("-- "..BUILD,1,true) then
    error("["..BUILD.."] Wrong file returned - check loader cache.",0)
end
local func,compileError=(loadstring or load)(scriptText)
if type(func)~="function" then
    error("["..BUILD.."] Wrapper parse failed: "..tostring(compileError),0)
end
return func()
