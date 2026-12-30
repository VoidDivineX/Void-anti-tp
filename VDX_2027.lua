-- ================================================================
-- VDX NOVA 2027 R6  /  OFFICIAL MATCHING LOADER
-- Includes matching access/whitelist splash and NOVA UI
-- This loader pins the verified build. Earlier VDX versions remain untouched.
-- ================================================================
local BUILD="VDX_NOVA_2027_R6"
local VERSION="2027 / NOVA R6"
local SOURCE="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/46de3f37b70bf65a68d6e406872b1bf1fe633025/VDX_2027_R6.lua"
local fresh=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("[VDX 2027] --------------------------------")
print("[VDX 2027] NOVA R6 | Checking matching build")
local ok,code=pcall(function()
    return game:HttpGet(SOURCE.."?nova2027="..fresh)
end)
if not ok or type(code)~="string" then
    error("["..BUILD.."] Download failed: "..tostring(code),0)
end
if not code:find("local _limit=406465",1,true) then
    error("["..BUILD.."] Unexpected source or stale cache; expected 2027 R6",0)
end
print("[VDX 2027] Source verified | Starting access screen...")
local run,why=(loadstring or load)(code)
if type(run)~="function" then
    error("["..BUILD.."] Outer compile failed: "..tostring(why),0)
end
local success,value=pcall(run)
if not success then
    warn("["..BUILD.."] Script startup error: "..tostring(value))
    error("["..BUILD.."] "..tostring(value),0)
end
print("[VDX 2027] Startup returned | NOVA workspace initializing")
return value
