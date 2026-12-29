-- VDX R7 REGISTER FIX | build 20261229-2108 | fresh pinned source
-- Loads the specific GitHub commit where Player Actions UI is isolated,
-- bypassing a stale branch/cache copy that still errors at line 5368.
local BUILD = "VDX_R7_REGISTER_FIX_20261229_2108"
local URL = "https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/bfe12aa4ce8b74d844fb8cfb485f4af560585621/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Starting fixed loader (new URL, no old cached VD.lua)")
local cacheBust = tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok, scriptText = pcall(function()
    return game:HttpGet(URL.."?fix="..cacheBust)
end)
if not ok or type(scriptText) ~= "string" then
    error("["..BUILD.."] GitHub fetch failed: "..tostring(scriptText),0)
end
if not scriptText:find("local _limit=359581",1,true) then
    error("["..BUILD.."] Wrong/old source returned by network cache",0)
end
print("["..BUILD.."] Fixed packed source verified; compiling...")
local compiler=loadstring or load
local fn,err=compiler(scriptText)
if type(fn)~="function" then
    error("["..BUILD.."] Wrapper parse failed: "..tostring(err),0)
end
return fn()
