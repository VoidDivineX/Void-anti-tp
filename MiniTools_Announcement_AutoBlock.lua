-- MINI TOOLS R7 / Incoming Bring + V3 Freeze defense, TP Walk 140, Anti TP/Grab, Anti Ragdoll
-- Standalone resizable mini UI with exact 6-user access gate and protected-player Safe List.
-- Uses the same announcement and block remotes as the full hub.
-- Remote responses are server-controlled and not guaranteed.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
if not player then return end
-- MINI TOOLS R7 / SIX authorized real Roblox usernames only.
-- Print the detected username so an old auto-executed script is easy to spot.
local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true,itzme_alex1214=true,jemyynew0=true,freepalistine7845=true}
local actualName=tostring(player.Name or ""):lower()
print("[MINI TOOLS R7] Checking @"..tostring(player.Name)
    .." | Allowed: TMKMakerloui, suley596, kaximbojorge, itzme_alex1214, Jemyynew0, freepalistine7845, freepalistine7845")
if not ACCESS[actualName] then
    warn("[MINI TOOLS R7] ACCESS DENIED for real username @"
        ..tostring(player.Name)
        ..". Allowed: TMKMakerloui, suley596, kaximbojorge, itzme_alex1214, Jemyynew0"
        ..". Display names do not count.")
    return
end

local HttpService=game:GetService("HttpService")
local OFFICIAL_BANS_URL="https://raw.githubusercontent.com/VoidDivineX/Void-anti-tp/main/VDX_Clan_Bans.json"
local function approvedNotRevoked()
    local ok,body=pcall(function()
        return game:HttpGet(OFFICIAL_BANS_URL.."?mini="..tostring(os.time())
            .."-"..tostring(math.random(10000,99999)))
    end)
    if not ok or type(body)~="string" then return false,"OFFICIAL_BAN_LIST_OFFLINE" end
    local valid,list=pcall(function()return HttpService:JSONDecode(body)end)
    if not valid or type(list)~="table"
        or type(list.bannedUsernames)~="table"
        or type(list.bannedUserIds)~="table" then
        return false,"OFFICIAL_BAN_LIST_INVALID"
    end
    for _,entry in ipairs(list.bannedUsernames) do
        if type(entry)=="string"
            and entry:lower():gsub("^@","")==actualName then
            return false,"USERNAME_REVOKED"
        end
    end
    for _,entry in ipairs(list.bannedUserIds) do
        if tostring(entry)==tostring(player.UserId) then
            return false,"USERID_REVOKED"
        end
    end
    return true,"APPROVED"
end
local permitted,reason=approvedNotRevoked()
if not permitted then
    warn("[MINI TOOLS R7] Access blocked for @"..actualName..": "..tostring(reason))
    return
end

print("[MINI TOOLS R7] ACCESS GRANTED to @"..tostring(player.Name))

local shared = _G
pcall(function()
    if type(getgenv) == "function" then
        local env = getgenv()
        if type(env) == "table" then shared = env end
    end
end)

local KEY = "__MINI_TOOLS_ANNOUNCE_BLOCK_R7"
local olderR6=shared["__MINI_TOOLS_ANNOUNCE_BLOCK_R6"]
if type(olderR6)=="table" and type(olderR6.shutdown)=="function" then
    pcall(olderR6.shutdown)
end
local olderR5=shared["__MINI_TOOLS_ANNOUNCE_BLOCK_R5"]
if type(olderR5)=="table" and type(olderR5.shutdown)=="function" then
    pcall(olderR5.shutdown)
end
local olderR4=shared["__MINI_TOOLS_ANNOUNCE_BLOCK_R4"]
if type(olderR4)=="table" and type(olderR4.shutdown)=="function" then
    pcall(olderR4.shutdown)
end
local olderR3=shared["__MINI_TOOLS_ANNOUNCE_BLOCK_R3"]
if type(olderR3)=="table" and type(olderR3.shutdown)=="function" then
    pcall(olderR3.shutdown)
end
local previous=shared["__MINI_TOOLS_ANNOUNCE_BLOCK_R1"]
if type(previous)=="table" and type(previous.shutdown)=="function" then
    pcall(previous.shutdown)
end
local previousR2=shared["__MINI_TOOLS_ANNOUNCE_BLOCK_R2"]
if type(previousR2)=="table" and type(previousR2.shutdown)=="function" then
    pcall(previousR2.shutdown)
end
if type(shared[KEY]) == "table" and type(shared[KEY].shutdown) == "function" then
    pcall(shared[KEY].shutdown)
end

local state = {
    alive = true, blockOn = false, inFlight = false,
    blockToken = 0, lastBlock = -math.huge,
    lastSend = -math.huge, connections = {}
}
shared[KEY] = state

local function link(signal, callback)
    local connection = signal:Connect(callback)
    state.connections[#state.connections+1] = connection
    return connection
end
local function create(kind, props, parent)
    local obj = Instance.new(kind)
    for k, v in pairs(props) do obj[k] = v end
    if parent then obj.Parent = parent end
    return obj
end
local function rounded(obj, radius)
    create("UICorner", {CornerRadius=UDim.new(0, radius)}, obj)
end

local palette = {
    backdrop = Color3.fromRGB(17,18,21),
    panel = Color3.fromRGB(28,29,34),
    field = Color3.fromRGB(38,39,45),
    text = Color3.fromRGB(247,247,250),
    muted = Color3.fromRGB(169,171,182),
    border = Color3.fromRGB(69,71,80),
    accent = Color3.fromRGB(241,243,248),
    green = Color3.fromRGB(77,196,139)
}
local gui = create("ScreenGui",{
    Name="MiniToolsAnnouncementAutoBlock",
    ResetOnSpawn=false,
    DisplayOrder=80,
    ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset=false
})
state.gui=gui
local parentOK = pcall(function() gui.Parent=game:GetService("CoreGui") end)
if not parentOK then gui.Parent=player:WaitForChild("PlayerGui") end

local window = create("Frame",{
    Name="MiniToolsWindow",
    Size=UDim2.fromOffset(400,545),
    Position=UDim2.fromScale(0.5,0.5),
    AnchorPoint=Vector2.new(0.5,0.5),
    BackgroundColor3=palette.backdrop,
    BorderSizePixel=0,
    Active=true
},gui)
rounded(window,21)
create("UIStroke",{Color=palette.border,Thickness=1.2,Transparency=0.12},window)
local windowUIScale=create("UIScale",{Scale=1},window)

local header = create("Frame",{
    Name="DragHeader",Size=UDim2.new(1,0,0,60),
    Position=UDim2.fromOffset(0,0),
    BackgroundTransparency=1,Active=true
},window)
create("TextLabel",{
    Size=UDim2.fromOffset(205,25),Position=UDim2.fromOffset(17,10),
    BackgroundTransparency=1,Text="MINI TOOLS",
    TextColor3=palette.text,Font=Enum.Font.GothamBold,
    TextSize=19,TextXAlignment=Enum.TextXAlignment.Left
},header)
create("TextLabel",{
    Size=UDim2.fromOffset(235,19),Position=UDim2.fromOffset(17,35),
    BackgroundTransparency=1,Text="Drag header  |  - / + to resize",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,
    TextSize=11,TextXAlignment=Enum.TextXAlignment.Left
},header)
local close = create("TextButton",{
    Name="HideMiniTools",Size=UDim2.fromOffset(33,33),
    Position=UDim2.new(1,-45,0,12),
    BackgroundColor3=palette.panel,BorderSizePixel=0,Text="X",
    TextColor3=palette.text,Font=Enum.Font.GothamBold,TextSize=13
},header)
rounded(close,12)
local smaller=create("TextButton",{
    Name="MiniSizeSmaller",Position=UDim2.new(1,-129,0,12),
    Size=UDim2.fromOffset(33,33),BackgroundColor3=palette.panel,
    BorderSizePixel=0,Text="-",TextColor3=palette.text,
    Font=Enum.Font.GothamBold,TextSize=17,AutoButtonColor=true
},header)
rounded(smaller,12)
local bigger=create("TextButton",{
    Name="MiniSizeBigger",Position=UDim2.new(1,-87,0,12),
    Size=UDim2.fromOffset(33,33),BackgroundColor3=palette.panel,
    BorderSizePixel=0,Text="+",TextColor3=palette.text,
    Font=Enum.Font.GothamBold,TextSize=17,AutoButtonColor=true
},header)
rounded(bigger,12)
local windowScale=type(shared.__MINI_TOOLS_UI_SCALE)=="number"
    and shared.__MINI_TOOLS_UI_SCALE or 1
local function resizeWindow(desired)
    local camera=workspace.CurrentCamera
    local viewport=camera and camera.ViewportSize or Vector2.new(1280,720)
    local maxFit=math.min(1.25,(viewport.X-20)/400,(viewport.Y-48)/545)
    local limit=math.max(0.58,maxFit)
    windowScale=math.clamp(tonumber(desired) or 1,0.58,limit)
    windowUIScale.Scale=windowScale
    shared.__MINI_TOOLS_UI_SCALE=windowScale
end
link(smaller.Activated,function()
    if state.alive then resizeWindow(windowScale-0.10) end
end)
link(bigger.Activated,function()
    if state.alive then resizeWindow(windowScale+0.10) end
end)
resizeWindow(windowScale)
-- Floating round button is outside the scaled window, so remains clickable
-- when the main panel is hidden, resized, or moved away.
local launcher=create("TextButton",{
    Name="MiniFloatingRoundToggle",
    Size=UDim2.fromOffset(59,59),
    Position=UDim2.new(0,18,0.55,0),
    AnchorPoint=Vector2.new(0,0.5),
    BackgroundColor3=palette.backdrop,BorderSizePixel=0,
    Text="MINI",TextColor3=palette.accent,
    Font=Enum.Font.GothamBlack,TextSize=13,
    AutoButtonColor=false,Active=true,ZIndex=25,
},gui)
create("UICorner",{CornerRadius=UDim.new(1,0)},launcher)
create("UIStroke",{Color=palette.accent,Thickness=1.8,Transparency=0.08},launcher)
local function showMiniPanel(on)
    if not state.alive then return end
    window.Visible=on and true or false
    launcher.Text=on and "-" or "MINI"
end
link(close.Activated,function()showMiniPanel(false)end)
link(launcher.Activated,function()
    if state.launcherMoved then
        state.launcherMoved=false
        return
    end
    showMiniPanel(not window.Visible)
end)
local launcherDragging=false
local launcherTouch,launcherOrigin,launcherStart
link(launcher.InputBegan,function(input)
    if input.UserInputType~=Enum.UserInputType.MouseButton1
        and input.UserInputType~=Enum.UserInputType.Touch then return end
    launcherDragging=true
    state.launcherMoved=false
    launcherTouch=input.UserInputType==Enum.UserInputType.Touch and input or nil
    launcherOrigin=Vector2.new(input.Position.X,input.Position.Y)
    launcherStart=launcher.Position
    link(input.Changed,function()
        if input.UserInputState==Enum.UserInputState.End then
            launcherDragging=false
        end
    end)
end)
link(UserInputService.InputChanged,function(input)
    if not launcherDragging or not state.alive or not launcherOrigin then return end
    if input.UserInputType~=Enum.UserInputType.MouseMovement
        and input~=launcherTouch then return end
    local point=Vector2.new(input.Position.X,input.Position.Y)
    local delta=point-launcherOrigin
    if delta.Magnitude>7 then state.launcherMoved=true end
    if not state.launcherMoved then return end
    local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
        or Vector2.new(1280,720)
    local old=launcherStart
    local x=old.X.Scale*viewport.X+old.X.Offset+delta.X
    local y=old.Y.Scale*viewport.Y+old.Y.Offset+delta.Y
    launcher.Position=UDim2.fromOffset(
        math.clamp(x,4,math.max(4,viewport.X-63)),
        math.clamp(y,33,math.max(33,viewport.Y-33)))
end)
showMiniPanel(true)

create("Frame",{
    Size=UDim2.new(1,-32,0,1),Position=UDim2.fromOffset(16,64),
    BorderSizePixel=0,BackgroundColor3=palette.border
},window)

create("TextLabel",{
    Position=UDim2.fromOffset(17,77),
    Size=UDim2.fromOffset(350,20),BackgroundTransparency=1,
    Text="ANNOUNCEMENT",TextColor3=palette.text,
    Font=Enum.Font.GothamBold,TextSize=12,
    TextXAlignment=Enum.TextXAlignment.Left
},window)
local input = create("TextBox",{
    Name="AnnouncementInput",
    Position=UDim2.fromOffset(16,101),
    Size=UDim2.new(1,-32,0,70),
    BackgroundColor3=palette.field,
    BorderSizePixel=0,
    Text="",PlaceholderText="Type your announcement here...",
    TextColor3=palette.text,PlaceholderColor3=palette.muted,
    Font=Enum.Font.Gotham,TextSize=13,
    ClearTextOnFocus=false,TextWrapped=true,MultiLine=true,
    TextXAlignment=Enum.TextXAlignment.Left,
    TextYAlignment=Enum.TextYAlignment.Top
},window)
rounded(input,10)
create("UIPadding",{
    PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,10),
    PaddingTop=UDim.new(0,11),PaddingBottom=UDim.new(0,6)
},input)
local send = create("TextButton",{
    Name="SendAnnouncement",
    Position=UDim2.fromOffset(16,180),
    Size=UDim2.new(1,-32,0,40),
    BackgroundColor3=palette.accent,BorderSizePixel=0,
    Text="SEND ANNOUNCEMENT",TextColor3=palette.backdrop,
    Font=Enum.Font.GothamBold,TextSize=12,
    AutoButtonColor=true
},window)
rounded(send,10)
local announcementStatus = create("TextLabel",{
    Position=UDim2.fromOffset(17,223),
    Size=UDim2.new(1,-34,0,20),
    BackgroundTransparency=1,Text="Ready - one message per click",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,
    TextSize=11,TextXAlignment=Enum.TextXAlignment.Left
},window)

create("Frame",{
    Size=UDim2.new(1,-32,0,1),Position=UDim2.fromOffset(16,252),
    BorderSizePixel=0,BackgroundColor3=palette.border
},window)
create("TextLabel",{
    Position=UDim2.fromOffset(17,265),
    Size=UDim2.fromOffset(240,23),BackgroundTransparency=1,
    Text="AUTO BLOCK",TextColor3=palette.text,
    Font=Enum.Font.GothamBold,TextSize=14,
    TextXAlignment=Enum.TextXAlignment.Left
},window)
create("TextLabel",{
    Position=UDim2.fromOffset(17,289),
    Size=UDim2.fromOffset(266,20),BackgroundTransparency=1,
    Text="Updates block once per second",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,TextSize=11,
    TextXAlignment=Enum.TextXAlignment.Left
},window)
local toggle = create("TextButton",{
    Name="AutoBlockToggle",Position=UDim2.new(1,-118,0,266),
    Size=UDim2.fromOffset(102,40),
    BackgroundColor3=palette.field,BorderSizePixel=0,
    Text="OFF",TextColor3=palette.text,
    Font=Enum.Font.GothamBold,TextSize=13
},window)
rounded(toggle,11)
local blockStatus = create("TextLabel",{
    Position=UDim2.fromOffset(17,321),
    Size=UDim2.new(1,-34,0,21),BackgroundTransparency=1,
    Text="Auto Block: OFF",TextColor3=palette.muted,
    Font=Enum.Font.Gotham,TextSize=11,
    TextXAlignment=Enum.TextXAlignment.Left
},window)

-- Two clear tabs; keep the old announcement and block controls intact.
local controls=create("Frame",{
    Name="ControlsPage",Position=UDim2.fromOffset(0,35),
    Size=UDim2.new(1,0,1,-35),BackgroundTransparency=1
},window)
for _,obj in ipairs(window:GetChildren()) do
    if obj~=header and obj~=controls and obj:IsA("GuiObject") then
        obj.Parent=controls
    end
end
local safePage=create("Frame",{
    Name="SafeListPage",Position=UDim2.fromOffset(16,110),
    Size=UDim2.new(1,-32,1,-125),BackgroundTransparency=1,Visible=false
},window)
local function tab(label,x)
    local b=create("TextButton",{
        Position=UDim2.fromOffset(x,68),Size=UDim2.fromOffset(117,34),
        BackgroundColor3=palette.field,BorderSizePixel=0,Text=label,
        Font=Enum.Font.GothamBold,TextSize=12,TextColor3=palette.text
    },window)
    rounded(b,9)
    return b
end
local defensePage=create("ScrollingFrame",{
    Name="DefensePage",Position=UDim2.fromOffset(16,110),
    Size=UDim2.new(1,-32,1,-125),BackgroundTransparency=1,
    BorderSizePixel=0,Active=true,Visible=false,
    ScrollingDirection=Enum.ScrollingDirection.Y,
    ScrollBarThickness=4,ScrollBarImageColor3=palette.muted,
    CanvasSize=UDim2.fromOffset(0,1130),
    AutomaticCanvasSize=Enum.AutomaticSize.None
},window)
local controlTab,safeTab,defenseTab=tab("CONTROLS",16),
    tab("SAFE LIST",141),tab("DEFENSE",266)
local function showTab(name)
    controls.Visible=name=="controls"
    safePage.Visible=name=="safe"
    defensePage.Visible=name=="defense"
    for _,entry in ipairs({
        {controlTab,controls.Visible},
        {safeTab,safePage.Visible},
        {defenseTab,defensePage.Visible}
    }) do
        local button,selected=entry[1],entry[2]
        button.BackgroundColor3=selected and palette.accent or palette.field
        button.TextColor3=selected and palette.backdrop or palette.text
    end
end
link(controlTab.Activated,function()showTab("controls")end)
link(safeTab.Activated,function()showTab("safe")end)
link(defenseTab.Activated,function()showTab("defense")end)
showTab("controls")
create("Frame",{
    Position=UDim2.fromOffset(16,355),
    Size=UDim2.new(1,-32,0,1),BorderSizePixel=0,
    BackgroundColor3=palette.border
},controls)
create("TextLabel",{
    Position=UDim2.fromOffset(17,367),Size=UDim2.fromOffset(255,24),
    BackgroundTransparency=1,Text="FREEZE / V3 STYLE",
    Font=Enum.Font.GothamBold,TextSize=14,TextColor3=palette.text,
    TextXAlignment=Enum.TextXAlignment.Left
},controls)
create("TextLabel",{
    Position=UDim2.fromOffset(17,390),Size=UDim2.fromOffset(255,25),
    BackgroundTransparency=1,
    Text="All eligible players; safe list excluded",
    Font=Enum.Font.Gotham,TextSize=10,TextColor3=palette.muted,
    TextXAlignment=Enum.TextXAlignment.Left
},controls)
local freezeButton=create("TextButton",{
    Name="FreezeToggle",Position=UDim2.new(1,-118,0,368),
    Size=UDim2.fromOffset(102,40),BackgroundColor3=palette.field,
    BorderSizePixel=0,Text="OFF",Font=Enum.Font.GothamBold,
    TextSize=13,TextColor3=palette.text
},controls)
rounded(freezeButton,11)
local freezeStatus=create("TextLabel",{
    Position=UDim2.fromOffset(17,425),Size=UDim2.new(1,-34,0,27),
    BackgroundTransparency=1,Text="Freeze: OFF",
    Font=Enum.Font.Gotham,TextSize=10,TextColor3=palette.muted,
    TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left
},controls)

-- Multi-player protection groups + individual exact-name / UserId exceptions.
local safeInput=type(shared.__MINI_TOOLS_SAFE_LIST)=="string"
    and shared.__MINI_TOOLS_SAFE_LIST or "TMK OG FOE"
local safeNames,safeIds,groups,deniedNames,deniedIds={},{},{},{},{}
local TAG={tmk=true,og=true,foe=true}
local function parseSafe(value)
    safeInput=tostring(value or ""):sub(1,1500)
    table.clear(safeNames);table.clear(safeIds);table.clear(groups)
    table.clear(deniedNames);table.clear(deniedIds)
    for raw in safeInput:gmatch("[^,%s;]+") do
        local t=raw:lower():gsub("^@","")
        local deny=t:sub(1,1)=="!"
        if deny then t=t:sub(2):gsub("^@","") end
        if t~="" then
            if t:match("^%d+$") then
                if deny then deniedIds[t]=true else safeIds[t]=true end
            elseif deny then deniedNames[t]=true
            elseif TAG[t] then groups[t]=true
            else safeNames[t]=true end
        end
    end
    shared.__MINI_TOOLS_SAFE_LIST=safeInput
end
local function protected(p)
    if not p or p==player then return true end
    local name,display=p.Name:lower(),p.DisplayName:lower()
    local id=tostring(p.UserId)
    if deniedIds[id] or deniedNames[name] then return false end
    if safeNames[name] or safeIds[id] then return true end
    for _,tag in ipairs({"tmk","og","foe"}) do
        if groups[tag] and (name:find(tag,1,true)
            or display:find(tag,1,true)) then return true end
    end
    return false
end
local function eligible(p)
    if not p or p==player or p.Parent~=Players or protected(p) then
        return false
    end
    local c=p.Character
    local hum=c and c:FindFirstChildOfClass("Humanoid")
    local root=c and c:FindFirstChild("HumanoidRootPart")
    return hum and root and hum.Health>0
end
local function label(content,y,height,bold)
    return create("TextLabel",{
        Position=UDim2.fromOffset(0,y),Size=UDim2.new(1,0,0,height),
        BackgroundTransparency=1,Text=content,TextWrapped=true,
        TextColor3=bold and palette.text or palette.muted,
        Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextSize=bold and 14 or 12,TextXAlignment=Enum.TextXAlignment.Left
    },safePage)
end
label("PROTECTED PLAYERS",2,27,true)
label("TMK / OG / FOE = ALL matching usernames or display names.",38,40,false)
label("ExactUsername / 123456 = one player. !UserId = exclude.",84,30,false)
local safeEditor=create("TextBox",{
    Position=UDim2.fromOffset(0,126),Size=UDim2.new(1,0,0,78),
    BackgroundColor3=palette.field,BorderSizePixel=0,
    Text=safeInput,PlaceholderText="TMK OG FOE, Name, 123, !456",
    TextColor3=palette.text,PlaceholderColor3=palette.muted,
    Font=Enum.Font.Gotham,TextSize=13,
    TextWrapped=true,MultiLine=true,ClearTextOnFocus=false,
    TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top
},safePage)
rounded(safeEditor,10)
create("UIPadding",{PaddingLeft=UDim.new(0,12),
    PaddingRight=UDim.new(0,10),PaddingTop=UDim.new(0,10)},safeEditor)
local apply=create("TextButton",{
    Position=UDim2.fromOffset(0,215),Size=UDim2.new(1,0,0,42),
    BackgroundColor3=palette.accent,BorderSizePixel=0,
    Text="APPLY SAFE LIST",TextColor3=palette.backdrop,
    Font=Enum.Font.GothamBold,TextSize=12
},safePage)
rounded(apply,10)
local safeCount=label("SAFE ONLINE: --",272,28,true)
local safePreview=label("",309,100,false)
safePreview.TextYAlignment=Enum.TextYAlignment.Top
local function refreshSafe()
    local results={}
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=player and protected(p) then
            results[#results+1]="@"..p.Name
        end
    end
    table.sort(results)
    local active={}
    for _,name in ipairs({"tmk","og","foe"}) do
        if groups[name] then active[#active+1]=name:upper() end
    end
    safeCount.Text="SAFE ONLINE: "..#results
        .."  |  GROUPS: "..(#active>0 and table.concat(active,", ") or "none")
    local short={}
    for i=1,math.min(#results,12) do short[#short+1]=results[i] end
    safePreview.Text=#results>0 and (table.concat(short,", ")
        ..(#results>#short and ("  +"..(#results-#short).." more") or ""))
        or "No protected players currently online."
end
local function applyList()
    parseSafe(safeEditor.Text)
    safeEditor.Text=safeInput
    refreshSafe()
end
link(apply.Activated,applyList)
link(safeEditor.FocusLost,applyList)
link(Players.PlayerAdded,function()task.defer(refreshSafe)end)
link(Players.PlayerRemoving,function()task.defer(refreshSafe)end)
parseSafe(safeInput)
refreshSafe()

-- Self-only VDX V3 eight-hit Anti Ragdoll.
-- Keep event counting and classroom-return logic distinct from the Freeze loop.
create("TextLabel",{
    Position=UDim2.fromOffset(0,6),Size=UDim2.new(1,0,0,30),
    BackgroundTransparency=1,Text="V3 ANTI RAGDOLL  /  8-HIT RETURN",
    TextColor3=palette.text,Font=Enum.Font.GothamBold,
    TextSize=14,TextXAlignment=Enum.TextXAlignment.Left
},defensePage)
local intro=create("TextLabel",{
    Position=UDim2.fromOffset(0,43),Size=UDim2.new(1,0,0,49),
    BackgroundTransparency=1,
    Text="After 8 HP-loss hits within 14 seconds, attempt a classroom trip and return to your previous spot.",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,
    TextSize=12,TextWrapped=true,
    TextXAlignment=Enum.TextXAlignment.Left,
    TextYAlignment=Enum.TextYAlignment.Top
},defensePage)
local ragdollToggle=create("TextButton",{
    Name="AntiRagdollToggle",
    Position=UDim2.fromOffset(0,103),Size=UDim2.new(1,0,0,49),
    BackgroundColor3=palette.field,BorderSizePixel=0,
    Text="ANTI RAGDOLL  /  OFF",TextColor3=palette.text,
    Font=Enum.Font.GothamBold,TextSize=13,AutoButtonColor=true
},defensePage)
rounded(ragdollToggle,11)
local ragdollStatus=create("TextLabel",{
    Name="AntiRagdollStatus",
    Position=UDim2.fromOffset(0,169),Size=UDim2.new(1,0,0,75),
    BackgroundColor3=palette.panel,BorderSizePixel=0,
    Text="8-HIT RETURN: 0/8  |  OFF",
    TextColor3=palette.text,Font=Enum.Font.GothamBold,
    TextSize=12,TextWrapped=true,
    TextXAlignment=Enum.TextXAlignment.Left
},defensePage)
rounded(ragdollStatus,12)
create("UIPadding",{PaddingLeft=UDim.new(0,13),
    PaddingRight=UDim.new(0,12)},ragdollStatus)
local ragdollHelp=create("TextLabel",{
    Position=UDim2.fromOffset(0,261),Size=UDim2.new(1,0,0,110),
    BackgroundTransparency=1,TextWrapped=true,
    Text="8 HP drops within 14s trigger a V3-style classroom return attempt. Hiding the UI keeps active features ON; Unload stops everything. Server rules still apply.",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,
    TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
    TextYAlignment=Enum.TextYAlignment.Top
},defensePage)
local unloadMini=create("TextButton",{
    Name="MiniToolsUnloadButton",
    Position=UDim2.fromOffset(0,1056),Size=UDim2.new(1,0,0,37),
    BackgroundColor3=palette.panel,BorderSizePixel=0,
    Text="UNLOAD MINI TOOLS",TextColor3=palette.text,
    Font=Enum.Font.GothamBold,TextSize=11,
    AutoButtonColor=true
},defensePage)
rounded(unloadMini,12)

local ragdollOn=false
local ragdollEpoch=0
local ragdollHealthLink,ragdollCharacterLink,ragdollCheckLink
local ragdollHits={}
local ragdollTrip=nil
local ragdollLastTrip=-math.huge
local ragdollLastSample=-math.huge
local ragdollSafe=nil
local ragdollSafeTime=-math.huge
local HIT_THRESHOLD=8
local HIT_WINDOW=14.0
local CLASSROOM_HOLD=0.02
local TP_TIMEOUT=1.25
local function ragdollState(message)
    if not state.alive or not ragdollStatus.Parent then return end
    ragdollStatus.Text="8-HIT RETURN: "..#ragdollHits
        .."/"..HIT_THRESHOLD.."  |  "..message
end
local function cleanupRagdollSignals()
    -- pairs with named keys also disconnects signals when HealthChanged
    -- was not bound yet (ipairs silently stops at its first nil entry).
    for _,connection in pairs({
        health=ragdollHealthLink,spawn=ragdollCharacterLink,
        sample=ragdollCheckLink
    }) do
        if connection then
            pcall(function()connection:Disconnect()end)
        end
    end
    ragdollHealthLink,ragdollCharacterLink,ragdollCheckLink=nil,nil,nil
end
local function ragdollRecovery(char,hum,root)
    return pcall(function()
        if not char or player.Character~=char or not root.Parent
            or hum.Health<=0 then return end
        root.Anchored=false
        hum.Sit=false
        hum.PlatformStand=false
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        root.AssemblyAngularVelocity=Vector3.zero
        local v=root.AssemblyLinearVelocity
        root.AssemblyLinearVelocity=Vector3.new(v.X,math.max(0,v.Y),v.Z)
    end)
end
local function findClassroom()
    for _,name in ipairs({
        "ClassroomSpawn","ClassroomTeleport",
        "ClassroomDestination","ClassroomSpawnLocation"
    }) do
        local obj=workspace:FindFirstChild(name,true)
        if obj and obj:IsA("BasePart") then
            return obj.CFrame*CFrame.new(0,3,0)
        end
    end
    return nil
end
local function teleportRemote()
    local service=ReplicatedStorage:FindFirstChild("EventInviteSystem")
    local obj=service and service:FindFirstChild("EventTeleportEvent")
    return obj and obj:IsA("RemoteEvent") and obj or nil
end
local function getOwnParts()
    local char=player.Character
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    local root=char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hum or not root or hum.Health<=0 then return nil end
    return char,hum,root
end
local function trimRagdollHits(now)
    while #ragdollHits>0 and now-ragdollHits[1]>HIT_WINDOW do
        table.remove(ragdollHits,1)
    end
end
local function startEightHitTrip(epoch)
    if not ragdollOn or not state.alive or ragdollTrip
        or os.clock()-ragdollLastTrip<1 then return end
    local char,hum,root=getOwnParts()
    if not char then ragdollState("NO LIVING CHARACTER");return end
    local now=os.clock()
    local checkpoint=char:GetPivot()
    if ragdollSafe and now-ragdollSafeTime<=1.0 then
        checkpoint=ragdollSafe
    end
    local classroom=findClassroom()
    local location=classroom and classroom.Position
        or Vector3.new(50.6816,3.7,117.8504)
    local remote=teleportRemote()
    if not remote and not classroom then
        ragdollRecovery(char,hum,root)
        ragdollState("NO CLASSROOM TARGET / SELF RECOVERY ONLY")
        return
    end
    ragdollLastTrip=now
    local trip={char=char,hum=hum,root=root,checkpoint=checkpoint,
        destination=location,server=false,arrived=false}
    ragdollTrip=trip
    local ok=false
    if remote then
        -- Preserve VDX V3's zero-argument game teleport protocol.
        -- If an explicitly tagged recovery controller exists, use its
        -- documented EightHitTrip operation instead.
        local protocol=remote:GetAttribute("VoidDivineRecoveryProtocol")
        if protocol=="VoidDivineRecoveryV1" then
            trip.server=true
            ok=pcall(function()remote:FireServer("EightHitTrip")end)
        else
            ok=pcall(function()remote:FireServer()end)
        end
    elseif classroom then
        ok=pcall(function() char:PivotTo(classroom) end)
    end
    if not ok then
        ragdollTrip=nil
        ragdollRecovery(char,hum,root)
        ragdollState("CLASSROOM TELEPORT FAILED")
        return
    end
    if trip.server then
        ragdollState("SERVER 8-HIT RETURN REQUESTED")
        task.delay(2.5,function()
            if not state.alive or not ragdollOn or ragdollEpoch~=epoch
                or ragdollTrip~=trip then return end
            ragdollTrip=nil
            ragdollState("SERVER CONTROLS RETURN")
        end)
        return
    end
    ragdollState("CLASSROOM / WAITING TO RETURN")
    task.spawn(function()
        local deadline=os.clock()+TP_TIMEOUT
        while state.alive and ragdollOn and ragdollEpoch==epoch
            and ragdollTrip==trip and player.Character==char
            and hum.Health>0 and os.clock()<deadline do
            local nearClassroom=(root.Position-location).Magnitude<65
            local leftHome=(root.Position-checkpoint.Position).Magnitude>20
            if nearClassroom and leftHome then
                trip.arrived=true
                break
            end
            task.wait(0.01)
        end
        if not state.alive or not ragdollOn or ragdollEpoch~=epoch
            or ragdollTrip~=trip then return end
        if not trip.arrived then
            ragdollTrip=nil
            ragdollRecovery(char,hum,root)
            ragdollState("CLASSROOM MOVE NOT CONFIRMED")
            return
        end
        ragdollState("RETURNING TO PREVIOUS SPOT")
        task.wait(CLASSROOM_HOLD)
        if not state.alive or not ragdollOn or ragdollEpoch~=epoch
            or ragdollTrip~=trip then return end
        local corrected=false
        for attempt=1,3 do
            if not state.alive or not ragdollOn or ragdollEpoch~=epoch
                or ragdollTrip~=trip or player.Character~=char
                or hum.Health<=0 then return end
            local stillClassroom=(root.Position-location).Magnitude<65
                and (root.Position-checkpoint.Position).Magnitude>16
            if attempt>1 and not stillClassroom then break end
            local success=pcall(function()
                char:PivotTo(checkpoint)
                root.AssemblyLinearVelocity=Vector3.zero
                root.AssemblyAngularVelocity=Vector3.zero
            end)
            corrected=success or corrected
            ragdollRecovery(char,hum,root)
            if attempt<3 then task.wait(0.07) end
        end
        if ragdollEpoch~=epoch or ragdollTrip~=trip then return end
        ragdollTrip=nil
        ragdollState(corrected and "RETURN ATTEMPTED / MOVE NORMALLY"
            or "RETURN FAILED")
    end)
end
local function bindRagdollCharacter(char,epoch)
    if ragdollHealthLink then ragdollHealthLink:Disconnect() end
    ragdollHealthLink=nil
    table.clear(ragdollHits)
    ragdollSafe=nil
    ragdollSafeTime=-math.huge
    if not state.alive or not ragdollOn or epoch~=ragdollEpoch
        or char~=player.Character then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
        or char:WaitForChild("Humanoid",8)
    if not state.alive or not ragdollOn or epoch~=ragdollEpoch
        or not hum or player.Character~=char then return end
    local previous=hum.Health
    ragdollHealthLink=hum.HealthChanged:Connect(function(health)
        if not state.alive or not ragdollOn or ragdollEpoch~=epoch
            or player.Character~=char then return end
        local value=tonumber(health) or hum.Health
        if value>0 and value<previous-0.01 then
            local now=os.clock()
            trimRagdollHits(now)
            if not ragdollTrip then
                ragdollHits[#ragdollHits+1]=now
                if #ragdollHits>=HIT_THRESHOLD then
                    table.clear(ragdollHits)
                    ragdollState("8 / 8 HITS / REQUESTING CLASSROOM")
                    startEightHitTrip(epoch)
                else
                    ragdollState("HIT "..#ragdollHits.."/8")
                end
            end
        end
        previous=value
    end)
end
local function setRagdoll(on)
    if not state.alive then return end
    -- Cancel all pending retries and previous-life callbacks on every toggle.
    ragdollEpoch+=1
    local epoch=ragdollEpoch
    ragdollOn=on
    cleanupRagdollSignals()
    table.clear(ragdollHits)
    ragdollSafe=nil
    ragdollSafeTime=-math.huge
    local oldTrip=ragdollTrip
    ragdollTrip=nil
    if oldTrip and oldTrip.arrived and not oldTrip.server
        and player.Character==oldTrip.char then
        pcall(function() oldTrip.char:PivotTo(oldTrip.checkpoint) end)
        ragdollRecovery(oldTrip.char,oldTrip.hum,oldTrip.root)
    elseif oldTrip and oldTrip.server then
        local remote=teleportRemote()
        if remote and remote:GetAttribute("VoidDivineRecoveryProtocol")
            =="VoidDivineRecoveryV1" then
            task.spawn(function()
                pcall(function()remote:FireServer("CancelEightHitTrip")end)
            end)
        end
    end
    ragdollToggle.Text=on and "ANTI RAGDOLL  /  ON"
        or "ANTI RAGDOLL  /  OFF"
    ragdollToggle.BackgroundColor3=on and palette.green or palette.field
    ragdollToggle.TextColor3=on and palette.backdrop or palette.text
    if not on then ragdollState("OFF");return end
    ragdollState("READY / WAITING FOR 8 HITS IN 14 SEC")
    ragdollCharacterLink=player.CharacterAdded:Connect(function(char)
        ragdollEpoch+=1
        local nextEpoch=ragdollEpoch
        ragdollTrip=nil
        task.spawn(bindRagdollCharacter,char,nextEpoch)
    end)
    if player.Character then
        task.spawn(bindRagdollCharacter,player.Character,epoch)
    end
    ragdollCheckLink=RunService.Heartbeat:Connect(function()
        if not state.alive or not ragdollOn then return end
        local now=os.clock()
        if now-ragdollLastSample<0.14 then return end
        ragdollLastSample=now
        local old=#ragdollHits
        trimRagdollHits(now)
        if #ragdollHits~=old and not ragdollTrip then
            ragdollState("CHAIN EXPIRED")
        end
        if ragdollTrip then return end
        local char,hum,root=getOwnParts()
        if not char or hum.Sit or hum.PlatformStand or root.Anchored
            or hum.FloorMaterial==Enum.Material.Air then return end
        if root.Position.Y<workspace.FallenPartsDestroyHeight+30 then return end
        ragdollSafe=char:GetPivot()
        ragdollSafeTime=now
    end)
end
link(ragdollToggle.Activated,function()
    setRagdoll(not ragdollOn)
end)

-- The Freeze sender is declared below; incoming defense also references it.
-- Forward-declare so the two systems share the same state, not a global.
local freezeOn=false
-- MINI TOOLS R6 | VDX self-defense and movement modules.
-- Each feature has its own ON/OFF switch, but one bounded heartbeat drives
-- monitoring. Nothing anchors the avatar on every frame. Responses from the
-- experience server determine actual game effects.
local r6Enabled={TPWalk=false,AutoDecline=false,AntiTP=false,AntiGrab=false}
local r6Buttons={}
local r6Statuses={}
local function rowToggle(y,key,title,description)
    create("TextLabel",{
        Position=UDim2.fromOffset(0,y),Size=UDim2.fromOffset(257,26),
        BackgroundTransparency=1,Text=title,
        TextColor3=palette.text,Font=Enum.Font.GothamBold,
        TextSize=13,TextXAlignment=Enum.TextXAlignment.Left
    },defensePage)
    local b=create("TextButton",{
        Name=key.."Toggle",Position=UDim2.fromOffset(267,y-3),
        Size=UDim2.fromOffset(96,40),BackgroundColor3=palette.field,
        BorderSizePixel=0,Text="OFF",TextColor3=palette.text,
        Font=Enum.Font.GothamBold,TextSize=12,AutoButtonColor=true
    },defensePage)
    rounded(b,12)
    local label=create("TextLabel",{
        Name=key.."Status",Position=UDim2.fromOffset(0,y+33),
        Size=UDim2.fromOffset(361,45),BackgroundTransparency=1,
        Text=description,TextColor3=palette.muted,
        Font=Enum.Font.Gotham,TextSize=11,TextWrapped=true,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Top
    },defensePage)
    r6Buttons[key]=b
    r6Statuses[key]=label
    create("Frame",{
        Position=UDim2.fromOffset(0,y+84),Size=UDim2.fromOffset(360,1),
        BackgroundColor3=palette.border,BorderSizePixel=0
    },defensePage)
end
create("TextLabel",{
    Position=UDim2.fromOffset(0,375),Size=UDim2.fromOffset(363,26),
    BackgroundTransparency=1,Text="MOVEMENT & SELF DEFENSE",
    TextColor3=palette.text,Font=Enum.Font.GothamBold,TextSize=14,
    TextXAlignment=Enum.TextXAlignment.Left
},defensePage)
rowToggle(412,"TPWalk","TP WALK  /  140",
    "Hold WASD to move toward 140 studs/s. Server corrections may apply.")
rowToggle(516,"AutoDecline","AUTO DECLINE  /  V3+",
    "Declines incoming Carry / Bring / Freeze requests; detects prompts and rescues movement.")
rowToggle(620,"AntiTP","ANTI TP  /  VDX",
    "Guards your pre-attack position against sudden Bring / classroom teleports.")
rowToggle(724,"AntiGrab","ANTI GRAB  /  VDX",
    "Detect incoming grabs, request release and restore position.")
local r6Summary=create("TextLabel",{
    Position=UDim2.fromOffset(0,831),Size=UDim2.fromOffset(360,74),
    BackgroundColor3=palette.panel,BorderSizePixel=0,
    Text="DEFENSE / READY",
    TextColor3=palette.text,Font=Enum.Font.Gotham,
    TextSize=11,TextWrapped=true,
    TextXAlignment=Enum.TextXAlignment.Left
},defensePage)
rounded(r6Summary,12)
create("UIPadding",{
    PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)
},r6Summary)
local r6Info=create("TextLabel",{
    Position=UDim2.fromOffset(0,918),Size=UDim2.fromOffset(361,107),
    BackgroundTransparency=1,
    Text="V3+: event-driven request / carry / prompt protection with bounded follow-ups. This cannot cancel unrelated emote animations or guaranteed server actions. Hide keeps defense running; Unload stops everything.",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,
    TextSize=11,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,
    TextYAlignment=Enum.TextYAlignment.Top
},defensePage)

-- Shared checkpoint is updated only while safely grounded and outside an
-- incoming freeze/grab or recovery window; prevents saving a classroom
-- teleport as the new safe location.
local r6={
    heartbeat=nil,watchers={},charWatchers={},knownRemotes={},
    safe=nil,safeChar=nil,safeAt=-math.huge,
    previous=nil,previousAt=0,
    incoming=-math.huge,activeUntil=-math.huge,overlapUntil=-math.huge,
    eventTimes={},incomingCount=0,requestCount=0,carryCount=0,
    promptCount=0,guiCount=0,bursts=0,declines=0,stops=0,grabCount=0,
    attackHome=nil,attackChar=nil,attackUntil=-math.huge,
    returnToken=0,returnRetries=0,tpReturns=0,
    remoteEscapes=0,lastDecline=-math.huge,
    lastStop=-math.huge,lastPrompt=-math.huge,
    lastRecovery=-math.huge,lastTP=-math.huge,lastSample=-math.huge,
    lastPaint=-math.huge,lastCheckpoint=-math.huge,
    grabHome=nil,grabChar=nil,grabUntil=0,
    grabRequestSent=false,grabEpoch=0,
    outgoingFreeze=setmetatable({},{__mode="k"}),
    knownGui=setmetatable({},{__mode="k"})
}
local function ownAvatar()
    local char=player.Character
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    local root=char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hum or not root or hum.Health<=0 then return nil end
    return char,hum,root
end
local function isHeldByOther(char,hum,root)
    if not char or not hum or not root then return false end
    for _,obj in ipairs({player,char,hum}) do
        for _,attr in ipairs({
            "GrabbedByUserId","CarriedByUserId","HeldByUserId","CarrierUserId"
        }) do
            local id=tonumber(obj:GetAttribute(attr))
            if id and id>0 and id~=player.UserId then return true end
        end
        for _,attr in ipairs({"Grabbed","IsGrabbed","BeingCarried","Held"}) do
            if obj:GetAttribute(attr)==true then return true end
        end
    end
    return false
end
local function carryingSomeone(char,hum)
    for _,obj in ipairs({char,hum}) do
        for _,attr in ipairs({"Carrying","IsCarrying","HoldingPlayer"}) do
            if obj:GetAttribute(attr)==true then return true end
        end
    end
    return false
end
local function recoverMovement(char,hum,root)
    if not char or char~=player.Character or hum.Health<=0 then return end
    pcall(function()
        root.Anchored=false
        hum.PlatformStand=false
        if not hum.SeatPart then hum.Sit=false end
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        if hum.WalkSpeed<1 then hum.WalkSpeed=16 end
    end)
end
local function remoteNamed(name)
    local r=ReplicatedStorage:FindFirstChild(name,true)
    return r and r:IsA("RemoteEvent") and r or nil
end
local function requestDecline(now)
    if not state.alive or now-r6.lastDecline<0.06 then return false end
    local r=remoteNamed("DeclineRequest")
    if not r then return false end
    r6.lastDecline=now
    local ok=pcall(function()r:FireServer()end)
    if ok then r6.declines+=1 end
    return ok
end
local function requestStop(now)
    if not state.alive or now-r6.lastStop<0.06 then return false end
    local r=remoteNamed("StopCarry")
    if not r then return false end
    r6.lastStop=now
    local ok=pcall(function()r:FireServer()end)
    if ok then r6.stops+=1 end
    return ok
end
local function cancelGrab()
    r6.grabHome,r6.grabChar=nil,nil
    r6.grabUntil=0
    r6.grabRequestSent=false
    r6.grabEpoch+=1
end
local function safeCheckpoint(char,hum,root,now)
    if not char or not hum or not root or hum.SeatPart or hum.Sit
        or hum.PlatformStand or root.Anchored or hum.WalkSpeed<4
        or hum.FloorMaterial==Enum.Material.Air
        or root.Position.Y<workspace.FallenPartsDestroyHeight+45
        or isHeldByOther(char,hum,root)
        or ragdollTrip or r6.grabHome
        or now<r6.activeUntil
        or (r6.attackHome and now<r6.attackUntil)
        or now-r6.lastRecovery<0.8 then return end
    local rayParams=RaycastParams.new()
    rayParams.FilterType=Enum.RaycastFilterType.Exclude
    rayParams.FilterDescendantsInstances={char}
    rayParams.IgnoreWater=true
    local hit=workspace:Raycast(root.Position+Vector3.new(0,1,0),
        Vector3.new(0,-8,0),rayParams)
    if not hit or not hit.Instance.CanCollide then return end
    r6.safe=char:GetPivot()
    r6.safeChar=char
    r6.safeAt=now
end
local function chooseSafe(char,now)
    -- First attack anchor wins throughout an ongoing Freeze/Bring barrage.
    if r6.attackHome and r6.attackChar==char and now<r6.attackUntil then
        return r6.attackHome
    end
    if r6.safe and r6.safeChar==char and now-r6.safeAt<4 then
        return r6.safe
    end
    return nil
end
local function captureIncomingHome(char,hum,root,now)
    if not char or not hum or not root or ragdollTrip then return nil end
    -- Never replace the actual preattack home with a classroom position.
    if r6.attackHome and r6.attackChar==char and now<r6.attackUntil then
        r6.attackUntil=math.max(r6.attackUntil,now+4.6)
        return r6.attackHome
    end
    local safe=r6.safe and r6.safeChar==char
        and now-r6.safeAt<=2.5 and r6.safe or nil
    local origin
    local recentSafe=now-r6.safeAt<=0.75
    local atClassroom=safe
        and (root.Position-Vector3.new(50.6816,3.7,117.8504)).Magnitude<46
        and (safe.Position-Vector3.new(50.6816,3.7,117.8504)).Magnitude>65
    -- Use a fresh checkpoint if the server already snapped us away.
    -- If the user merely ran with 140 TP Walk, use their CURRENT position,
    -- not a stale checkpoint several hundred studs behind them.
    if safe and (atClassroom or
        (recentSafe and (root.Position-safe.Position).Magnitude>=50)) then
        origin=safe
    elseif not hum.SeatPart and not hum.PlatformStand
        and not root.Anchored and not isHeldByOther(char,hum,root)
        and hum.FloorMaterial~=Enum.Material.Air then
        origin=char:GetPivot()
    else
        origin=safe
    end
    if origin then
        r6.attackHome=origin
        r6.attackChar=char
        r6.attackUntil=now+4.6
    end
    return origin
end
local function unexpectedClassroom(root,anchor)
    local center=Vector3.new(50.6816,3.7,117.8504)
    return (root.Position-center).Magnitude<46
        and (anchor.Position-center).Magnitude>65
end
local function tryReturn(char,hum,root,anchor,now,why)
    if not anchor or not char or char~=player.Character or hum.Health<=0
        or now-r6.lastRecovery<0.20 or ragdollTrip then return false end
    if (root.Position-anchor.Position).Magnitude<12 then return false end
    r6.lastRecovery=now
    local ok=pcall(function()
        recoverMovement(char,hum,root)
        char:PivotTo(anchor*CFrame.new(0,1.5,0))
        root.AssemblyAngularVelocity=Vector3.zero
    end)
    if ok then
        r6.tpReturns+=1
        r6Summary.Text=why.." / local return attempted"
        -- Two short, conditional checks handle a delayed game-server snap
        -- after the first local correction. NEVER pin normal walking.
        r6.returnToken+=1
        local token=r6.returnToken
        for _,delaySec in ipairs({0.26,0.62}) do
            task.delay(delaySec,function()
                if not state.alive or r6.returnToken~=token
                    or player.Character~=char or not hum.Parent or hum.Health<=0
                    or not (r6Enabled.AntiTP or r6Enabled.AutoDecline or r6Enabled.AntiGrab)
                    or ragdollTrip then return end
                local classroom=unexpectedClassroom(root,anchor)
                local recent= os.clock()-r6.incoming<2.2
                local locked=hum.PlatformStand or root.Anchored or hum.WalkSpeed<1
                local pulled=(root.Position-anchor.Position).Magnitude>80
                if not classroom and not (recent and locked and pulled) then return end
                if os.clock()-r6.lastRecovery<0.20 then return end
                r6.lastRecovery=os.clock()
                pcall(function()
                    recoverMovement(char,hum,root)
                    char:PivotTo(anchor*CFrame.new(0,1.5,0))
                    root.AssemblyAngularVelocity=Vector3.zero
                end)
                r6.tpReturns+=1
            end)
        end
    end
    return ok
end

-- Incoming request monitor mirrors the V3 event-driven Auto Decline M3,
-- including the updated repeated-burst window. The shared watcher serves
-- Auto Decline and Anti Grab without duplicate RemoteEvent listeners.
local r6RemoteKinds={
    SendRequestGui="request",GrabRequestGui="request",GrabbedGui="request",
    CarryStarted="carry",Grabbed="carry",BeingCarried="carry",
    TogglePrompts="prompt",
    -- Some game revisions use these distinct names for the same requests.
    CarryRequestGui="request",RequestGui="request",RequestPrompt="request",
    GrabRequestPrompt="request",CarryRequestPrompt="request"
}
local function incoming(kind,...)
    if not state.alive or not (r6Enabled.AutoDecline
        or r6Enabled.AntiGrab or r6Enabled.AntiTP) then return end
    local now=os.clock()
    local argsCount=select("#",...)
    if kind=="request" and freezeOn and argsCount==1 then
        local other=select(1,...)
        local char,hum,root=ownAvatar()
        local locked=hum and (hum.PlatformStand or hum.WalkSpeed<1)
            or root and root.Anchored
        if not locked and typeof(other)=="Instance" and other:IsA("Player")
            and now-(r6.outgoingFreeze[other] or -math.huge)<0.06 then
            return
        end
    end
    local char,hum,root=ownAvatar()
    if char and carryingSomeone(char,hum) then return end
    -- Snapshot before any local recovery or subsequent incoming burst.
    local anchor=captureIncomingHome(char,hum,root,now)
    r6.incoming=now
    r6.incomingCount+=1
    if kind=="request" then r6.requestCount+=1
    elseif kind=="carry" then r6.carryCount+=1
    elseif kind=="prompt" then r6.promptCount+=1
    elseif kind=="gui" then r6.guiCount+=1 end
    if char and hum and root and anchor and not r6.grabHome then
        -- Only a real carry/lock begins Anti Grab. Request GUIs alone do not
        -- lock TP Walk or start teleporting our own character.
        local grabbed=isHeldByOther(char,hum,root)
            or hum.PlatformStand or root.Anchored or kind=="carry"
        if r6Enabled.AntiGrab and grabbed then
            r6.grabHome=anchor
            r6.grabChar=char
            r6.grabUntil=now+2.7
        end
    end
    r6.eventTimes[#r6.eventTimes+1]=now
    while #r6.eventTimes>0 and now-r6.eventTimes[1]>1.5 do
        table.remove(r6.eventTimes,1)
    end
    if #r6.eventTimes>=2 then
        if now>=r6.overlapUntil then r6.bursts+=1 end
        r6.overlapUntil=math.max(r6.overlapUntil,now+4.5)
    end
    r6.activeUntil=math.max(r6.activeUntil,
        now+(#r6.eventTimes>=2 and 4.5 or 2.0))
    if r6.attackHome then
        r6.attackUntil=math.max(r6.attackUntil,r6.activeUntil)
    end
    if r6Enabled.AutoDecline then
        requestDecline(now)
        if kind=="carry" or (char and hum and root
            and (isHeldByOther(char,hum,root)
            or hum.PlatformStand or root.Anchored)) then
            requestStop(now)
        end
        if kind=="prompt" and now-r6.lastPrompt>=0.2 then
            r6.lastPrompt=now
            local r=remoteNamed("TogglePrompts")
            if r then pcall(function()r:FireServer(false)end) end
        end
    end
    if r6Enabled.AntiGrab then
        -- An incoming GUI by itself never means another player grabbed us.
        if kind=="carry" and not r6Enabled.AutoDecline then
            requestDecline(now)
        end
    end
end
local function forgetConnectionList(conns)
    for _,c in pairs(conns) do
        if c then pcall(function()c:Disconnect()end) end
    end
    table.clear(conns)
end
local function attachCharWatchers(char)
    forgetConnectionList(r6.charWatchers)
    if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    local root=char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    local attrNames={
        Grabbed=true,IsGrabbed=true,BeingCarried=true,Held=true,
        GrabbedByUserId=true,CarriedByUserId=true,
        HeldByUserId=true,CarrierUserId=true
    }
    local function attrChanged(obj,name)
        if not attrNames[name] or not state.alive then return end
        local value=obj:GetAttribute(name)
        if value==true or (tonumber(value) and tonumber(value)>0
            and tonumber(value)~=player.UserId) then
            incoming("carry")
        end
    end
    for _,obj in ipairs({char,hum}) do
        r6.charWatchers[#r6.charWatchers+1]=obj.AttributeChanged:Connect(function(name)
            attrChanged(obj,name)
        end)
    end
    -- Recheck direct physics changes when the game omits carry remotes.
    for _,name in ipairs({"PlatformStand","WalkSpeed","Sit"}) do
        r6.charWatchers[#r6.charWatchers+1]=
            hum:GetPropertyChangedSignal(name):Connect(function()
                if not state.alive then return end
                if isHeldByOther(char,hum,root) then incoming("carry") end
            end)
    end
end
local function refreshWatchers()
    forgetConnectionList(r6.watchers)
    forgetConnectionList(r6.charWatchers)
    table.clear(r6.knownRemotes)
    table.clear(r6.knownGui)
    if not state.alive or not (r6Enabled.AutoDecline
        or r6Enabled.AntiGrab or r6Enabled.AntiTP) then
        return
    end
    local function watch(inst)
        if not inst:IsA("RemoteEvent") or r6.knownRemotes[inst] then return end
        local kind=r6RemoteKinds[inst.Name]
        if not kind then return end
        r6.knownRemotes[inst]=true
        r6.watchers[#r6.watchers+1]=inst.OnClientEvent:Connect(function(...)
            incoming(kind,...)
        end)
    end
    for _,v in ipairs(ReplicatedStorage:GetDescendants()) do watch(v) end
    r6.watchers[#r6.watchers+1]=ReplicatedStorage.DescendantAdded:Connect(watch)
    -- A real invite GUI can appear without a direct OnClientEvent.
    -- Never watch arbitrary emotes or accept any player automatically.
    local promptNames={
        sendrequestgui=true,grabrequestgui=true,grabbedgui=true,
        carryrequestgui=true,requestprompt=true,
        grabrequestprompt=true,carryrequestprompt=true,inviteprompt=true
    }
    local playerGui=player:FindFirstChildOfClass("PlayerGui")
    if playerGui then
        local function watchGui(obj)
            if not state.alive or r6.knownGui[obj] then return end
            if not (obj:IsA("ScreenGui") or obj:IsA("Frame")) then return end
            if not promptNames[obj.Name:lower()] then return end
            r6.knownGui[obj]=true
            incoming("gui")
        end
        r6.watchers[#r6.watchers+1]=playerGui.DescendantAdded:Connect(watchGui)
        for _,obj in ipairs(playerGui:GetDescendants()) do watchGui(obj) end
    end
    r6.watchers[#r6.watchers+1]=player.CharacterAdded:Connect(function(char)
        r6.safe,r6.safeChar=nil,nil
        r6.attackHome,r6.attackChar=nil,nil
        r6.attackUntil=-math.huge
        r6.returnToken+=1
        r6.incoming=-math.huge
        r6.activeUntil=-math.huge
        r6.previous=nil
        table.clear(r6.eventTimes)
        cancelGrab()
        task.defer(function()
            if state.alive then
                char:WaitForChild("Humanoid",6)
                attachCharWatchers(char)
            end
        end)
    end)
    r6.watchers[#r6.watchers+1]=player.AttributeChanged:Connect(function(name)
        local value=player:GetAttribute(name)
        if (name=="Grabbed" or name=="IsGrabbed" or name=="BeingCarried"
            or name=="Held" or name=="GrabbedByUserId"
            or name=="CarriedByUserId" or name=="CarrierUserId")
            and (value==true or (tonumber(value)
            and tonumber(value)>0 and tonumber(value)~=player.UserId)) then
            incoming("carry")
        end
    end)
    if player.Character then attachCharWatchers(player.Character) end
end

local function antiGrabTick(now,char,hum,root)
    if not r6Enabled.AntiGrab or not char then return end
    local physicalLock=hum.PlatformStand or root.Anchored
        or hum:GetState()==Enum.HumanoidStateType.Physics
    local held=isHeldByOther(char,hum,root)
        or (physicalLock and now-r6.incoming<1.1
        and not hum.SeatPart)
    local home=r6.grabHome
    if held and not home then
        home=chooseSafe(char,now)
        if home then
            r6.grabHome=home
            r6.grabChar=char
            r6.grabUntil=now+3.0
        end
    end
    if held then
        r6.grabUntil=math.max(r6.grabUntil,now+1.8)
        if now-r6.lastStop>=0.12 then
            requestStop(now)
            requestDecline(now)
        end
        if home and r6.grabChar==char and not r6.grabRequestSent then
            -- VDX's single event-teleport escape. Unknown remotes are not
            -- invoked: this is the exact EventInviteSystem path used in VDX.
            local system=ReplicatedStorage:FindFirstChild("EventInviteSystem")
            local evt=system and system:FindFirstChild("EventTeleportEvent")
            if evt and evt:IsA("RemoteEvent") then
                r6.grabRequestSent=true
                r6.grabCount+=1
                local epoch=r6.grabEpoch
                local marked=evt:GetAttribute("VoidDivineRecoveryProtocol")
                    =="VoidDivineRecoveryV1"
                pcall(function()
                    if marked then evt:FireServer("AntiGrabEscape")
                    else evt:FireServer() end
                end)
                local origin=home
                for _,delay in ipairs({0.18,0.34}) do
                    task.delay(delay,function()
                        if not state.alive or not r6Enabled.AntiGrab
                            or r6.grabEpoch~=epoch or r6.grabHome~=origin
                            or player.Character~=char then return end
                        local _,h,r=ownAvatar()
                        if not h or not r then return end
                        local distant=(r.Position-origin.Position).Magnitude>95
                        local classroom=unexpectedClassroom(r,origin)
                        if classroom or (distant and h.MoveDirection.Magnitude<0.05) then
                            tryReturn(char,h,r,origin,os.clock(),"ANTI GRAB")
                        end
                    end)
                end
            end
        end
        if physicalLock and not hum.SeatPart then
            recoverMovement(char,hum,root)
        end
    end
    if home and r6.grabChar==char and now<r6.grabUntil then
        if unexpectedClassroom(root,home) then
            tryReturn(char,hum,root,home,now,"ANTI GRAB")
        end
    elseif home and now>=r6.grabUntil then
        cancelGrab()
    end
end
local function antiTPandDeclineTick(now,char,hum,root)
    if not char or not (r6Enabled.AntiTP or r6Enabled.AutoDecline) then return end
    local locked=hum.PlatformStand or root.Anchored
        or hum.WalkSpeed<1
        or hum:GetState()==Enum.HumanoidStateType.Physics
    local incomingRecent=now-r6.incoming<4.8
        and now<=r6.activeUntil
    if r6Enabled.AutoDecline and incomingRecent then
        -- Event-driven V3 request response, not per-frame remote spam.
        local interval=now<r6.overlapUntil and 0.06 or 0.10
        if now-r6.lastDecline>=interval then requestDecline(now) end
        local held=isHeldByOther(char,hum,root)
        if (held or locked) and now-r6.lastStop>=interval then
            requestStop(now)
        end
        if locked and not hum.SeatPart then
            recoverMovement(char,hum,root)
        end
    end
    local prior=r6.previous
    if r6Enabled.AntiTP or (r6Enabled.AutoDecline and incomingRecent) then
        local anchor=chooseSafe(char,now)
        local dt=now-r6.previousAt
        local displacement=prior and (root.Position-prior).Magnitude or 0
        local speed=r6Enabled.TPWalk and 140 or math.max(16,hum.WalkSpeed)
        local abrupt=prior and dt>0.005 and dt<0.30
            and displacement>math.max(37,speed*dt+26)
        local classroom=anchor and unexpectedClassroom(root,anchor)
        -- Distinguish Bring/Freeze snaps from normal WASD / TP Walk.
        local forced=anchor and abrupt
            and (classroom or (locked and displacement>55)
                or (incomingRecent and displacement>70)
                or (r6Enabled.AntiTP and locked and displacement>100))
        if forced and not ragdollTrip
            and not (r6.grabHome and r6.grabChar==char and now<r6.grabUntil) then
            tryReturn(char,hum,root,anchor,now,
                r6Enabled.AntiTP and "ANTI TP" or "AUTO DECLINE")
        end
    end
    r6.previous=root.Position
    r6.previousAt=now
end
local function refreshR6Status()
    if not state.alive then return end
    r6Statuses.TPWalk.Text=r6Enabled.TPWalk
        and "TP Walk: 140 / movement enabled" or "TP Walk: OFF"
    r6Statuses.AutoDecline.Text=r6Enabled.AutoDecline
        and ("ON | Req "..r6.requestCount.." | Carry "..r6.carryCount
            .." | GUI "..r6.guiCount.." | Decline "..r6.declines)
        or "Auto Decline: OFF"
    r6Statuses.AntiTP.Text=r6Enabled.AntiTP
        and ("ON | return attempts "..r6.tpReturns)
        or "Anti TP: OFF"
    r6Statuses.AntiGrab.Text=r6Enabled.AntiGrab
        and ("ON | grab escapes "..r6.grabCount)
        or "Anti Grab: OFF"
    r6Summary.Text=("V3+ | incoming %d | request %d | carry %d\n"
        .."GUI %d | prompt %d | bursts %d\n"
        .."Decline %d | stop %d | returns %d"):format(
        r6.incomingCount,r6.requestCount,r6.carryCount,
        r6.guiCount,r6.promptCount,r6.bursts,
        r6.declines,r6.stops,r6.tpReturns)
end
local function r6Heartbeat(dt)
    if not state.alive then return end
    local now=os.clock()
    local char,hum,root=ownAvatar()
    if not char then
        r6.previous=nil
        return
    end
    if now-r6.lastSample>=0.025 then
        r6.lastSample=now
        if r6Enabled.AutoDecline or r6Enabled.AntiTP then
            antiTPandDeclineTick(now,char,hum,root)
        end
        if r6Enabled.AntiGrab then antiGrabTick(now,char,hum,root) end
    end
    if (r6Enabled.AntiTP or r6Enabled.AutoDecline or r6Enabled.AntiGrab)
        and now-r6.lastCheckpoint>=0.14 then
        r6.lastCheckpoint=now
        safeCheckpoint(char,hum,root,now)
    end
    if r6Enabled.TPWalk and not ragdollTrip
        and not (r6.grabHome and r6.grabChar==char and os.clock()<r6.grabUntil)
        and (not r6Enabled.AntiGrab or not isHeldByOther(char,hum,root))
        and not hum.Sit and not hum.SeatPart and not hum.PlatformStand
        and not root.Anchored then
        local direction=hum.MoveDirection
        local horizontal=Vector3.new(direction.X,0,direction.Z)
        if horizontal.Magnitude>0.05 then
            local boost=math.max(0,140-math.max(0,hum.WalkSpeed))
            local distance=boost*math.clamp(dt,0,0.05)
            if distance>0 then
                pcall(function()
                    root.CFrame=root.CFrame+horizontal.Unit*distance
                end)
            end
        end
    end
    if now-r6.lastPaint>=0.6 then
        r6.lastPaint=now
        refreshR6Status()
    end
end
local function updateR6Heartbeat()
    local any=false
    for _,enabled in pairs(r6Enabled) do if enabled then any=true;break end end
    if any and state.alive and not r6.heartbeat then
        r6.heartbeat=RunService.Heartbeat:Connect(r6Heartbeat)
    elseif (not any or not state.alive) and r6.heartbeat then
        r6.heartbeat:Disconnect()
        r6.heartbeat=nil
    end
end
local function r6SetFlag(name,on)
    if not state.alive or r6Enabled[name]==nil then return end
    r6Enabled[name]=on==true
    local b=r6Buttons[name]
    b.Text=r6Enabled[name] and "ON" or "OFF"
    b.BackgroundColor3=r6Enabled[name] and palette.green or palette.field
    b.TextColor3=r6Enabled[name] and palette.backdrop or palette.text
    if name=="AntiGrab" and not on then cancelGrab() end
    if name=="AntiTP" and not on then r6.previous=nil end
    if name=="AutoDecline" or name=="AntiGrab" or name=="AntiTP" then
        refreshWatchers()
        if not r6Enabled.AutoDecline
            and not r6Enabled.AntiGrab and not r6Enabled.AntiTP then
            r6.incoming=-math.huge
            r6.activeUntil=-math.huge
            r6.attackHome,r6.attackChar=nil,nil
            r6.attackUntil=-math.huge
            r6.returnToken+=1
            table.clear(r6.eventTimes)
        end
    end
    updateR6Heartbeat()
    refreshR6Status()
end
for _,name in ipairs({"TPWalk","AutoDecline","AntiTP","AntiGrab"}) do
    local key=name
    link(r6Buttons[key].Activated,function()
        r6SetFlag(key,not r6Enabled[key])
    end)
end
local function r6Shutdown()
    for name in pairs(r6Enabled) do r6Enabled[name]=false end
    updateR6Heartbeat()
    forgetConnectionList(r6.watchers)
    forgetConnectionList(r6.charWatchers)
    r6.returnToken+=1
    r6.attackHome,r6.attackChar=nil,nil
    r6.attackUntil=-math.huge
    cancelGrab()
end
refreshR6Status()

-- Drags only from the title bar so clicking the field/button never jumps the UI.
local dragging = false
local dragStart, originalPosition, dragInput
link(header.InputBegan,function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
        or inputObject.UserInputType == Enum.UserInputType.Touch then
        dragging=true
        dragStart=inputObject.Position
        originalPosition=window.Position
        dragInput=inputObject.UserInputType == Enum.UserInputType.Touch and inputObject or nil
        link(inputObject.Changed,function()
            if inputObject.UserInputState==Enum.UserInputState.End then dragging=false end
        end)
    end
end)
link(header.InputChanged,function(inputObject)
    if inputObject.UserInputType==Enum.UserInputType.MouseMovement then
        dragInput=inputObject
    end
end)
link(UserInputService.InputChanged,function(inputObject)
    if not state.alive or not dragging then return end
    if inputObject.UserInputType==Enum.UserInputType.MouseMovement
        or inputObject==dragInput then
        local delta=inputObject.Position-dragStart
        window.Position=UDim2.new(originalPosition.X.Scale,originalPosition.X.Offset+delta.X,
            originalPosition.Y.Scale,originalPosition.Y.Offset+delta.Y)
    end
end)

-- Reuse the announcement endpoint used in the full hub.
link(send.Activated,function()
    if not state.alive then return end
    local msg=input.Text:sub(1,180):match("^%s*(.-)%s*$")
    if msg=="" then
        announcementStatus.Text="Enter a message first."
        return
    end
    local remote=ReplicatedStorage:FindFirstChild("AnnouncementRequest")
    if not remote or not remote:IsA("RemoteEvent") then
        announcementStatus.Text="AnnouncementRequest not available in this game."
        return
    end
    local now=os.clock()
    if now-state.lastSend<5 then
        announcementStatus.Text="Cooldown - wait before sending again."
        return
    end
    state.lastSend=now
    local ok=pcall(function() remote:FireServer(msg) end)
    announcementStatus.Text=ok and "Request sent - server delivery unconfirmed."
        or "Request failed - check F9."
end)

-- Reuse the CombatService.RF.y block endpoint from the full hub.
local function findBlockRemote()
    local packages=ReplicatedStorage:FindFirstChild("Packages")
    local knit=packages and packages:FindFirstChild("Knit")
    local services=knit and knit:FindFirstChild("Services")
    local combat=services and services:FindFirstChild("CombatService")
    local rf=combat and combat:FindFirstChild("RF")
    local remote=rf and rf:FindFirstChild("y")
    return remote and remote:IsA("RemoteFunction") and remote or nil
end

local blockConnection
local function refreshToggle()
    toggle.Text=state.blockOn and "ON" or "OFF"
    toggle.BackgroundColor3=state.blockOn and palette.green or palette.field
    toggle.TextColor3=state.blockOn and palette.backdrop or palette.text
end
local function requestBlock(enabled,token)
    local remote=findBlockRemote()
    if not remote then
        if state.alive and token==state.blockToken then
            state.inFlight=false
            blockStatus.Text="Block remote unavailable in this game."
        end
        return
    end
    task.spawn(function()
        local ok=pcall(function() remote:InvokeServer(enabled) end)
        if enabled and (not state.alive or not state.blockOn
            or token~=state.blockToken) then
            -- A delayed ON completion must not leave block active after OFF.
            pcall(function() remote:InvokeServer(false) end)
        end
        if state.alive and token==state.blockToken then
            state.inFlight=false
            if state.blockOn then
                blockStatus.Text=ok and "Auto Block: ON (server result unconfirmed)"
                    or "Block request failed - check F9."
            end
        end
    end)
end
local function setBlock(on)
    if not state.alive then return end
    state.blockOn=on
    state.blockToken+=1
    local token=state.blockToken
    if blockConnection then blockConnection:Disconnect();blockConnection=nil end
    state.inFlight=false
    refreshToggle()
    if on then
        state.lastBlock=-math.huge
        blockStatus.Text="Auto Block: ON - starting..."
        blockConnection=link(RunService.Heartbeat,function()
            if not state.alive or not state.blockOn or state.inFlight then return end
            local now=os.clock()
            if now-state.lastBlock<1 then return end
            state.lastBlock=now
            state.inFlight=true
            requestBlock(true,token)
        end)
    else
        blockStatus.Text="Auto Block: OFF"
        requestBlock(false,token)
    end
end
link(toggle.Activated,function() setBlock(not state.blockOn) end)

-- V3-style all-player freeze using the main hub CarryRequest protocol.
-- One bounded scheduler: first-contact all eligible; then retry. No extra spam.
freezeOn=false
local freezeLink=nil
local credits,rate,cap=30,30,30
local lastBudget=os.clock()
local batch,gap=6,0.35
local lastScan=-math.huge
local contacted=setmetatable({},{__mode="k"})
local lastFor=setmetatable({},{__mode="k"})
local lastChar=setmetatable({},{__mode="k"})
local requests=0
local cursor=0
local function carryRemote()
    local r=ReplicatedStorage:FindFirstChild("CarryRequest",true)
    return r and r:IsA("RemoteEvent") and r or nil
end
local function paintFreeze()
    freezeButton.Text=freezeOn and "ON" or "OFF"
    freezeButton.BackgroundColor3=freezeOn and palette.green or palette.field
    freezeButton.TextColor3=freezeOn and palette.backdrop or palette.text
end
local function sendFreeze(p,now,remote)
    if not freezeOn or not state.alive or not eligible(p) or credits<1
        or now-(lastFor[p] or -math.huge)<gap then return false end
    lastFor[p]=now
    local success=false
    for _=1,(contacted[p] and 2 or 1) do
        if credits<1 or not eligible(p) then break end
        credits-=1
        local ok=pcall(function()
            remote:FireServer(p,1,0,1,0,180,0)
        end)
        if ok then
            success=true
            requests+=1
            r6.outgoingFreeze[p]=now
        end
    end
    if success then contacted[p]=true end
    return success
end
local function updateFreezeStatus()
    if not freezeOn then freezeStatus.Text="Freeze: OFF";return end
    local ready,seen,safe=0,0,0
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=player then
            if protected(p) then safe+=1
            elseif eligible(p) then
                ready+=1
                if contacted[p] then seen+=1 end
            end
        end
    end
    freezeStatus.Text="ON  |  "..seen.."/"..ready.." contacted"
        .."  |  "..safe.." safe  |  "..requests.." requests"
end
local function freezeTick()
    if not state.alive or not freezeOn then return end
    local now=os.clock()
    if now-lastScan<0.025 then return end
    lastScan=now
    credits=math.min(cap,credits+math.max(0,now-lastBudget)*rate)
    lastBudget=now
    local remote=carryRemote()
    if not remote then freezeStatus.Text="CarryRequest not found";return end
    local available={}
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=player then
            if lastChar[p]~=p.Character then
                lastChar[p]=p.Character
                contacted[p]=nil
                lastFor[p]=nil
            end
            if eligible(p) then available[#available+1]=p end
        end
    end
    local n=#available
    if n>0 then
        cursor=(cursor%n)+1
        local pending={}
        local sent=0
        -- Nearby players first for initial contact (50 studs).
        local own=player.Character
        local origin=own and own:FindFirstChild("HumanoidRootPart")
        if origin and credits>=1 then
            for _,p in ipairs(available) do
                if sent>=1 then break end
                local c=p.Character
                local root=c and c:FindFirstChild("HumanoidRootPart")
                if root and (root.Position-origin.Position).Magnitude<=50
                    and not contacted[p] and sendFreeze(p,now,remote) then
                    sent+=1
                end
            end
        end
        for k=0,n-1 do
            local p=available[(cursor+k-1)%n+1]
            if contacted[p] then pending[#pending+1]=p
            elseif credits>=1 and sent<batch then
                if sendFreeze(p,now,remote) then sent+=1 end
            end
        end
        local missing=false
        for _,p in ipairs(available) do
            if not contacted[p] then missing=true;break end
        end
        if not missing then
            for _,p in ipairs(pending) do
                if credits<1 or sent>=batch then break end
                if sendFreeze(p,now,remote) then sent+=1 end
            end
        end
    end
    if now-(state.lastFreezeInfo or -math.huge)>0.55 then
        state.lastFreezeInfo=now
        updateFreezeStatus()
    end
end
local function setFreeze(on)
    if not state.alive then return end
    if freezeLink then freezeLink:Disconnect();freezeLink=nil end
    freezeOn=on
    credits=cap
    lastBudget=os.clock()
    lastScan=-math.huge
    cursor=0
    requests=0
    table.clear(contacted);table.clear(lastFor);table.clear(lastChar)
    paintFreeze()
    if on then
        if not carryRemote() then
            freezeOn=false;paintFreeze()
            freezeStatus.Text="CarryRequest missing in this game"
            return
        end
        freezeLink=link(RunService.Heartbeat,freezeTick)
        freezeTick()
    else updateFreezeStatus() end
end
link(freezeButton.Activated,function()setFreeze(not freezeOn)end)

function state.shutdown()
    if not state.alive then return end
    -- Shut down Anti Ragdoll synchronously before removing UI.
    setRagdoll(false)
    local wasOn=state.blockOn
    state.alive=false
    state.blockOn=false
    state.blockToken+=1
    freezeOn=false
    if freezeLink then freezeLink:Disconnect();freezeLink=nil end
    r6Shutdown()
    for _,conn in ipairs(state.connections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(state.connections)
    if wasOn then
        local remote=findBlockRemote()
        if remote then task.spawn(function()
            pcall(function() remote:InvokeServer(false) end)
        end) end
    end
    if state.gui then pcall(function() state.gui:Destroy() end) end
    if shared[KEY]==state then shared[KEY]=nil end
end
local unloadConfirmUntil=-math.huge
link(unloadMini.Activated,function()
    if not state.alive then return end
    local now=os.clock()
    if now>unloadConfirmUntil then
        unloadConfirmUntil=now+3
        unloadMini.Text="PRESS AGAIN TO UNLOAD"
        task.delay(3.1,function()
            if state.alive and unloadMini.Parent and os.clock()>unloadConfirmUntil then
                unloadMini.Text="UNLOAD MINI TOOLS"
            end
        end)
        return
    end
    state.shutdown()
end)
refreshToggle()
print("[MINI TOOLS R7] Loaded for @"..player.Name
    .." / V3+ request GUI decline + Bring/Freeze Anti TP / 140 TP Walk")
