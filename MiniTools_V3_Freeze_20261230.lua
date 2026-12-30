-- MINI TOOLS R2 | V3-inspired Freeze + multi-player Safe List
local BUILD="MINI_TOOLS_R5_ANTIRAGDOLL_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/233ad27c6142358181685fabd7a63632dbed0982/MiniTools_R5_Resize_RoundToggle_20261230.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function()return game:HttpGet(URL.."?v="..stamp)end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(code),0)
end
if not code:find('local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true}',1,true) then
    error("["..BUILD.."] Cached/invalid source - authorized gate missing",0)
end
if not code:find('Name="AntiRagdollToggle"',1,true)
    or not code:find("local HIT_THRESHOLD=8",1,true) then
    error("Mini Tools R5 missing 8-hit Anti Ragdoll",0)
end
if not code:find('Name="MiniFloatingRoundToggle"',1,true)
    or not code:find('Name="MiniSizeBigger"',1,true) then
    error("Mini Tools R5: missing round launcher/resize controls",0)
end
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then
    error("["..BUILD.."] Compile failed: "..tostring(err),0)
end
return fn()
