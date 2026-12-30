-- MINI TOOLS R5 / 3 USER ACCESS / V3 8-HIT ANTI RAGDOLL
local BUILD="MINI_TOOLS_V3_RAGDOLL_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/233ad27c6142358181685fabd7a63632dbed0982/MiniTools_R5_Resize_RoundToggle_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Loading updated Mini Tools R5")
local ok,source=pcall(function()
    return game:HttpGet(URL.."?ragdoll="..nonce)
end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(source),0)
end
if not source:find('local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true}',1,true)
    or not source:find('Name="AntiRagdollToggle"',1,true)
    or not source:find("local HIT_THRESHOLD=8",1,true) then
    error("["..BUILD.."] Invalid or cached old version. R5 signature missing.",0)
end
if not source:find('Name="MiniFloatingRoundToggle"',1,true)
    or not source:find('Name="MiniSizeBigger"',1,true) then
    error("Mini Tools R5: missing round launcher/resize controls",0)
end
local fn,err=(loadstring or load)(source)
if not fn then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
