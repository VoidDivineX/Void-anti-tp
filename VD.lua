-- VoidDivine V1 default loader | now redirects to verified VDX_FRESH_R2_20261228 premium source.
local BUILD = "VDX_FRESH_R2_20261228"
print("[" .. BUILD .. "] New loader launched.")
local url = "https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VoidDivineV1_VDX_FRESH_R2_20261228.lua"
local success, source = pcall(function()
    return game:HttpGet(url .. "?build=" .. BUILD)
end)
if not success or type(source) ~= "string" then
    error("[" .. BUILD .. "] Download failed: " .. tostring(source), 0)
end
if not source:find("-- " .. BUILD, 1, true) then
    error("[" .. BUILD .. "] Old or unexpected premium file returned. Check executor HTTP cache.", 0)
end
print("[" .. BUILD .. "] Correct premium file received. Compiling...")
local fn, why = (loadstring or load)(source)
if not fn then
    error("[" .. BUILD .. "] Wrapper compilation failed: " .. tostring(why), 0)
end
return fn()
