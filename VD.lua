-- VDX PRIME R7 | normal loader -> one-loop Freeze Fusion (2026-12-29)
local BUILD="VDX_R7_FREEZE_FUSION_20261229"
local URL="https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VDX_R7_FREEZE_FUSION_20261229.lua"
print("["..BUILD.."] Default loader started")
local stamp=tostring(os.time()).."-"..tostring(math.floor(os.clock()*100000))
local ok,txt=pcall(function() return game:HttpGet(URL.."?release="..stamp) end)
if not ok or type(txt)~="string" then error("["..BUILD.."] Fetch failed: "..tostring(txt),0) end
if not txt:find('local BUILD="VDX_R7_FREEZE_FUSION_20261229"',1,true) then
    error("["..BUILD.."] Outdated loader cache; run the new direct Fusion loader",0)
end
local fn,err=(loadstring or load)(txt)
if type(fn)~="function" then error("["..BUILD.."] Loader parse: "..tostring(err),0) end
return fn()
