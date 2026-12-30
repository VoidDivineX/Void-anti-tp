-- VDX R7 MULTI-HIT STABLE R4 | no automatic sky or classroom TP
local BUILD="VDX_R7_MULTI_HIT_STABLE_R4_20261230"
local SOURCE="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/80a64a04560b15ede9ab243fcfb707c25097f4ec/VDXPrime_R7_MULTI_HIT_STABLE_R4_20261230.lua"
local nonce=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Loading multi-attacker stable build...")
local ok,code=pcall(function()return game:HttpGet(SOURCE.."?stable="..nonce)end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(code),0)
end
if not code:find("local _limit=393134",1,true) then
    error("["..BUILD.."] Unexpected or cached source",0)
end
local run,reason=(loadstring or load)(code)
if type(run)~="function" then
    error("["..BUILD.."] Outer Luau compile failed: "..tostring(reason),0)
end
local success,value=pcall(run)
if not success then
    warn("["..BUILD.."] Decode/runtime failed: "..tostring(value))
    error("["..BUILD.."] "..tostring(value),0)
end
print("["..BUILD.."] Script startup returned")
return value
