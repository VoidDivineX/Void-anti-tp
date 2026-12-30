-- MINI TOOLS R4 / 3 USER ACCESS / V3 8-HIT ANTI RAGDOLL
local BUILD="MINI_TOOLS_V3_RAGDOLL_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/e42c8cd02159a374f4cc747a1174213fa8fe338f/MiniTools_V3_AntiRagdoll_3Users_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Loading updated Mini Tools R4")
local ok,source=pcall(function()
    return game:HttpGet(URL.."?ragdoll="..nonce)
end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(source),0)
end
if not source:find('local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true}',1,true)
    or not source:find('Name="AntiRagdollToggle"',1,true)
    or not source:find("local HIT_THRESHOLD=8",1,true) then
    error("["..BUILD.."] Invalid or cached old version. R4 signature missing.",0)
end
local fn,err=(loadstring or load)(source)
if not fn then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
