-- MINI TOOLS R5 / RESIZABLE ROUNDED UI + FLOATING OPEN/CLOSE BUTTON
local BUILD="MINI_TOOLS_R5_ROUND_LAUNCHER_20261230"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/233ad27c6142358181685fabd7a63632dbed0982/MiniTools_R5_Resize_RoundToggle_20261230.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Loading Mini Tools R5")
local ok,source=pcall(function()return game:HttpGet(URL.."?r5="..stamp)end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Could not download R5: "..tostring(source),0)
end
for _,signature in ipairs({
    'local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true}',
    'Name="MiniFloatingRoundToggle"',
    'Name="MiniSizeBigger"',
    'Name="MiniSizeSmaller"',
    'Name="AntiRagdollToggle"',
    'Name="MiniToolsUnloadButton"',
    'local KEY = "__MINI_TOOLS_ANNOUNCE_BLOCK_R5"',
}) do
    if not source:find(signature,1,true) then
        error("["..BUILD.."] Old/cached Mini Tools source ("..signature..")",0)
    end
end
local fn,err=(loadstring or load)(source)
if type(fn)~="function" then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
