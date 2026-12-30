-- Backward compatible Mini Tools R6 URL: loads the latest R7 build.
-- The repository owner has been renamed to VoidDivineX.
local BUILD="MINI_TOOLS_R7_INCOMING_V3_BURST_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/MiniTools_R7_V3_Bring_Freeze_AutoDecline_20261230.lua"
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function()return game:HttpGet(URL.."?compat="..fresh)end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Could not fetch R7 loader: "..tostring(code),0)
end
if not code:find('local BUILD="MINI_TOOLS_R7_INCOMING_V3_BURST_20261230"',1,true) then
    error("["..BUILD.."] Cached old Mini Tools loader; use the new R7 link",0)
end
local fn,why=(loadstring or load)(code)
if type(fn)~="function" then error("["..BUILD.."] Loader failed: "..tostring(why),0) end
return fn()
