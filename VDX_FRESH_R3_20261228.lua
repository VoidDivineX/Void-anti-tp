-- VDX_FRESH_R3_20261228.lua redirects to VDX_FRESH_R4_20261228 (latest stable source).
local BUILD = "VDX_FRESH_R4_20261228"
print("[" .. BUILD .. "] Loader started")
local url = "https://raw.githubusercontent.com/VoidSlayerXX/Void-anti-tp/main/VoidDivineV1_VDX_FRESH_R4_20261228.lua"
local ok, src = pcall(function()
    return game:HttpGet(url .. "?build=" .. BUILD .. "-" .. tostring(math.floor(os.clock()*100000)))
end)
if not ok or type(src) ~= "string" then
    error("[" .. BUILD .. "] Download failed: " .. tostring(src), 0)
end
if not src:find("-- " .. BUILD, 1, true) then
    error("[" .. BUILD .. "] Unexpected version received; HTTP cache may be stale", 0)
end
print("[" .. BUILD .. "] Correct premium build fetched")
local fn, err = (loadstring or load)(src)
if not fn then error("[" .. BUILD .. "] Wrapper failed: " .. tostring(err), 0) end
return fn()
