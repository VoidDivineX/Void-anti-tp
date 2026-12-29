-- VDX R7 FREEZE TUNED / 20261229 / new path to avoid old loader cache
local BUILD="VDX_R7_FREEZE_TUNED_20261229"
local SOURCE_URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/85a03944e555059eb02aa25aef6677214ddff5f6/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Fetching updated Freeze build")
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,packed=pcall(function() return game:HttpGet(SOURCE_URL.."?freeze="..fresh) end)
if not ok or type(packed)~="string" then
    error("["..BUILD.."] Source fetch failed: "..tostring(packed),0)
end
if not packed:find("local _limit=354254",1,true) then
    error("["..BUILD.."] Unexpected source returned: check cache",0)
end
print("["..BUILD.."] Correct version fetched; compiling")
local compiler=loadstring or load
local fn,err=compiler(packed)
if type(fn)~="function" then error("["..BUILD.."] Wrapper syntax failed: "..tostring(err),0) end
return fn()
