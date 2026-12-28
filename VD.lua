-- VoidDivine V1 | compact link loader
-- Hiding a URL in a loader does NOT make the public raw file private.
local _n = {77,81,81,85,86,31,10,10,87,68,82,11,66,76,81,77,80,71,80,86,64,87,70,74,75,81,64,75,81,11,70,74,72,10,115,74,76,65,118,73,68,92,64,87,125,125,10,115,74,76,65,8,68,75,81,76,8,81,85,10,72,68,76,75,10,115,74,76,65,97,76,83,76,75,64,115,20,122,117,87,64,72,76,80,72,11,73,80,68}
local _u = {}
for _i=1,#_n do _u[_i]=string.char(bit32.bxor(_n[_i],37)) end
local _url = table.concat(_u)
-- Force a fresh raw response after each published fix. Some executors
-- cache HttpGet by URL and keep running the previous broken source.
local _cacheBuster = "?v=VDX-register-scope-b34b4a6-" .. tostring(math.floor(os.clock()*1000000))
local _ok,_source = pcall(function() return game:HttpGet(_url .. _cacheBuster) end)
if not _ok or type(_source)~='string' or #_source<100 then
    error('[VoidDivine V1] Could not fetch source from GitHub: '..tostring(_source),0)
end
local _f,_why=loadstring(_source)
if not _f then error('[VoidDivine V1] Loader compile failed: '..tostring(_why),0) end
return _f()
