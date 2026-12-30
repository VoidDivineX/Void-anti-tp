-- VDX R7 REGISTER REBUILD R2 | pinned source, isolated Walk Speed UI
local BUILD="VDX_REGISTER_REBUILD_R2_20261230"
local RAW="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/950fe78dee0481177e763560e68dce4ee8a041b8/VDXPrime_R7_REGISTER_REBUILD_R2_20261230.lua"
print("["..BUILD.."] Fetching pinned fixed build...")
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,code=pcall(function()return game:HttpGet(RAW.."?r2="..nonce)end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Fetch error: "..tostring(code),0)
end
if not code:find("local _limit=408889",1,true) then
    error("["..BUILD.."] Wrong or cached source - expected R2 408889-byte build",0)
end
print("["..BUILD.."] Pinned source verified. Loading...")
local fn,why=(loadstring or load)(code)
if type(fn)~="function" then
    error("["..BUILD.."] Outer compile: "..tostring(why),0)
end
local ran,result=pcall(fn)
if not ran then
    warn("["..BUILD.."] Lua runtime/decode error: "..tostring(result))
    error("["..BUILD.."] "..tostring(result),0)
end
print("["..BUILD.."] Startup returned normally")
return result
