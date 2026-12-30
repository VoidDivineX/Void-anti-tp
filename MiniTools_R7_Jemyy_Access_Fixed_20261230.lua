-- MINI TOOLS R7 | Jemyynew0 access | fresh, pinned main source
-- The old VoidSlayerXX repo URL was renamed to VoidDivineX.
local BUILD="MINI_TOOLS_R7_JEMYY_ACCESS_FIXED_20261230"
local Players=game:GetService("Players")
local player=Players.LocalPlayer
if not player then error("["..BUILD.."] Run this from a Roblox client",0) end
local username=tostring(player.Name or "")
local display=tostring(player.DisplayName or "")
local allowed={
    tmkmakerloui=true,
    suley596=true,
    kaximbojorge=true,
    itzme_alex1214=true,
    jemyynew0=true
}
print("["..BUILD.."] Detected account @"..username.." | display "..display)
if not allowed[username:lower()] then
    warn("["..BUILD.."] ACCESS DENIED: actual Roblox username is @"..username
        ..". You must log in to one of the five authorized accounts."
        .." A DISPLAY name alone is not a username.")
    return
end
print("["..BUILD.."] ACCESS GRANTED to @"..username)
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/ff858889a9b330f3ac8133608c6b837926e70d84/MiniTools_R7_Incoming_Bring_Freeze_Decline_20261230.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,source=pcall(function()return game:HttpGet(URL.."?fresh="..stamp)end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(source),0)
end
for _,needed in ipairs({
    'local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true,itzme_alex1214=true,jemyynew0=true}',
    'local KEY = "__MINI_TOOLS_ANNOUNCE_BLOCK_R7"',
    'Name="MiniFloatingRoundToggle"',
    'local function freezeTick()'
}) do
    if not source:find(needed,1,true) then
        error("["..BUILD.."] Outdated script returned: "..needed,0)
    end
end
local run,err=(loadstring or load)(source)
if type(run)~="function" then
    error("["..BUILD.."] Script compile failed: "..tostring(err),0)
end
return run()
