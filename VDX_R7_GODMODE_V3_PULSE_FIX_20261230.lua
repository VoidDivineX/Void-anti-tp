-- VDX PRIME R7 | Restore original VoidHub V3G27 God Mode pulses
-- Automatic pulses on confirmed hits, continuous FORCE, camera/ground return.
local BUILD="VDX_R7_GODMODE_V3_PULSE_FIX_20261230"
local URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/368823a3d8176d83aaeb2553a7d7da616b22c894/VDXPrime_R7_Godmode_Hitbox_Home_UI_20261229.lua"
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
print("["..BUILD.."] Downloading V3 God Mode build...")
local ok,source=pcall(function() return game:HttpGet(URL.."?fresh="..stamp) end)
if not ok or type(source)~="string" then
    error("["..BUILD.."] Fetch failed: "..tostring(source),0)
end
if not source:find("local _limit=403608",1,true) then
    error("["..BUILD.."] Cached/wrong source - expected 403608 bytes",0)
end
local chunk,why=(loadstring or load)(source)
if type(chunk)~="function" then
    error("["..BUILD.."] Outer compile error: "..tostring(why),0)
end
local ran,result=pcall(chunk)
if not ran then
    warn("["..BUILD.."] Decoded Luau error: "..tostring(result))
    error("["..BUILD.."] Runtime/decode failed: "..tostring(result),0)
end
print("["..BUILD.."] Decoded source started successfully")
return result
