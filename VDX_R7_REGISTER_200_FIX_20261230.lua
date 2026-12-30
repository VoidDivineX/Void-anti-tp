-- VDX PRIME R7 | Luau local register 200 compiler repair
-- Features: Anti Farm V2 counter, hit tracker, God Mode, busy hop/rejoin.
local BUILD="VDX_R7_REGISTER_200_FIX_20261230"
local SRC="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/368823a3d8176d83aaeb2553a7d7da616b22c894/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
print("["..BUILD.."] Fetching compiler-scoped version")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,text=pcall(function()return game:HttpGet(SRC.."?regfix="..stamp)end)
if not ok or type(text)~="string" then
    error("["..BUILD.."] Failed downloading main VDX source: "..tostring(text),0)
end
if not text:find("local _limit=403608",1,true) then
    error("["..BUILD.."] Cached or wrong main script (expected 403608 decoded bytes)",0)
end
local run,compileError=(loadstring or load)(text)
if type(run)~="function" then
    warn("["..BUILD.."] Lua compiler error: "..tostring(compileError))
    error("["..BUILD.."] Compile failed: "..tostring(compileError),0)
end
print("["..BUILD.."] Bootstrap compiled; compiling decoded VDX...")
local started,output=pcall(run)
if not started then
    warn("["..BUILD.."] Decoded source failed: "..tostring(output))
    error("["..BUILD.."] Decode/start failed: "..tostring(output),0)
end
print("["..BUILD.."] VDX decoded and executed without compiler error")
return output
