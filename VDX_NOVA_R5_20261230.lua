-- VDX NOVA R5 | Dark Workspace + Multi-Hit Stable Defensive Tools
-- Pinned source to avoid GitHub caching the wrong revision.
local BUILD="VDX_NOVA_R5_20261230"
local RAW="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/586f9b71575128c5c0ba8c9a4b8a42f6604aa955/VDXPrime_R7_NOVA_UI_R5_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Downloading pinned NOVA UI and defense build...")
local ok,source=pcall(function()
    return game:HttpGet(RAW.."?v5="..nonce)
end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] HTTP failed: "..tostring(source),0)
end
if not source:find("local _limit=400819",1,true) then
    error("["..BUILD.."] Incorrect or cached NOVA source",0)
end
local executable,syntaxError=(loadstring or load)(source)
if type(executable)~="function" then
    error("["..BUILD.."] Outer compile: "..tostring(syntaxError),0)
end
local success,value=pcall(executable)
if not success then
    warn("["..BUILD.."] Runtime/decode error: "..tostring(value))
    error("["..BUILD.."] "..tostring(value),0)
end
print("["..BUILD.."] Main execution returned normally")
return value
