-- VDX PRIME R7 | restored features / Luau register fix
local BUILD="VDX_R7_RESTORED_20261231"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDX_R7_RESTORED_REGISTER_FIX_20261231.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function()
    return game:HttpGet(SRC.."?fresh="..nonce)
end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(packed),0)
end
if not packed:find("local _limit=405923",1,true) then
    error("["..BUILD.."] Unexpected cached source",0)
end
local fn,err=(loadstring or load)(packed)
if type(fn)~="function" then error("["..BUILD.."] Compile failed: "..tostring(err),0) end
return fn()
