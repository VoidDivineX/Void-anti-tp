-- VDX PRIME R7 | DEFAULT ENTRY for Rejoin and populated Server Hop
-- Canonical owner is VoidDivineX (repository was renamed).
local BUILD="VDX_R7_HOP_REJOIN_DEFENSE_20261230"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDX_R7_POPULATED_HOP_AUTO_REJOIN_DEFENSE_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function()
    return game:HttpGet(SRC.."?autostart="..nonce)
end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Can't fetch queued default loader: "..tostring(code),0)
end
if not code:find('local BUILD="VDX_R7_HOP_REJOIN_DEFENSE_20261230"',1,true) then
    error("["..BUILD.."] Unexpected cached VDX default loader",0)
end
local fn,err=(loadstring or load)(code)
if type(fn)~="function" then error("["..BUILD.."] Syntax: "..tostring(err),0) end
return fn()
