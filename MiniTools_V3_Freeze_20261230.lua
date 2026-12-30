-- MINI TOOLS R2 | V3-inspired Freeze + multi-player Safe List
local BUILD="MINI_TOOLS_V3_20261230_3_USERS"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/b2e947e384a282467d779435867212595b8ac15c/MiniTools_Announcement_AutoBlock.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function()return game:HttpGet(URL.."?v="..stamp)end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(code),0)
end
if not code:find('local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true}',1,true) then
    error("["..BUILD.."] Cached/invalid source - authorized gate missing",0)
end
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then
    error("["..BUILD.."] Compile failed: "..tostring(err),0)
end
return fn()
