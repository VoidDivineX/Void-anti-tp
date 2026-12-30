-- VDX R7 R3 NO CLASSROOM | automatic teleports removed
local BUILD="VDX_R7_NO_CLASSROOM_R3_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/3a1295ca3ae990703c8dfd20268a68470a6e820b/VDXPrime_R7_NO_CLASSROOM_R3_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Fetching pinned build")
local ok,src=pcall(function()
    return game:HttpGet(URL.."?noclass="..nonce)
end)
if not ok or type(src)~="string" then
    error("["..BUILD.."] HTTP fetch failed: "..tostring(src),0)
end
if not src:find("local _limit=396039",1,true) then
    error("["..BUILD.."] Expected R3 source not received; cache/version issue",0)
end
local compile,reason=(loadstring or load)(src)
if type(compile)~="function" then
    error("["..BUILD.."] Outer compile error: "..tostring(reason),0)
end
local executed,result=pcall(compile)
if not executed then
    warn("["..BUILD.."] Runtime/decode error: "..tostring(result))
    error("["..BUILD.."] "..tostring(result),0)
end
print("["..BUILD.."] Script returned normally")
return result
