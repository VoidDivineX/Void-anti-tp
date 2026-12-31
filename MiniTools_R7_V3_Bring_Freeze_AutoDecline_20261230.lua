-- MiniTools R7 / protected maintained loader
local p=game:GetService("Players").LocalPlayer
if not p then return end
if tostring(p.Name or ""):lower()=="zoro_oplegend" then
    pcall(function() p:Kick("MiniTools access revoked.") end)
    return
end
local BUILD="MINITOOLS_OBF_R7_20261231"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/vdx-minitools-access-hardening-20261231/MiniTools_R7_Incoming_Bring_Freeze_Decline_20261230.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function() return game:HttpGet(SRC.."?r7="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Could not fetch source: "..tostring(source),0)
end
if not source:find("MINITOOLS_OBF_R7_20261231",1,true) or not source:find("local _data={",1,true) then
    error("["..BUILD.."] Source integrity check failed",0)
end
local fn,why=(loadstring or load)(source)
if type(fn)~="function" then error("["..BUILD.."] Compile error: "..tostring(why),0) end
return fn()
