-- MINI TOOLS R5 / Movable floating launcher + resizable rounded UI + V3 Anti Ragdoll
-- Standalone compact UI with explicit 3-user access gate and protected-player Safe List.
-- Uses the same announcement and block remotes as the full hub.
-- Remote responses are server-controlled and not guaranteed.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
if not player then return end
-- MINI TOOLS R3 / 3-USER ACCESS: real Roblox usernames only.
-- Print the detected username so an old auto-executed script is easy to spot.
local ACCESS={tmkmakerloui=true,suley596=true,kaximbojorge=true}
local actualName=tostring(player.Name or ""):lower()
print("[MINI TOOLS R3] Checking @"..tostring(player.Name)
    .." | Allowed users: TMKMakerloui, suley596, kaximbojorge")
if not ACCESS[actualName] then
    warn("[MINI TOOLS R3] ACCESS DENIED for real username @"
        ..tostring(player.Name)
        ..". Allowed: TMKMakerloui, suley596, kaximbojorge"
        ..". Display names do not count.")
    return
end
print("[MINI TOOLS R3] ACCESS GRANTED to @"..tostring(player.Name))

local shared = _G
pcall(function()
    if type(getgenv) == "function" then
        local env = getgenv()
        if type(env) == "table" then shared = env end
    end
end)

local KEY = "__MINI_TOOLS_ANNOUNCE_BLOCK_R5"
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
local defensePage=create("Frame",{
    Name="DefensePage",Position=UDim2.fromOffset(16,110),
    Size=UDim2.new(1,-32,1,-125),BackgroundTransparency=1,
    Visible=false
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
    Text="The counter uses real Humanoid HP drops, not just hit animations. Server rules may override recovery. Hiding Mini Tools keeps enabled features running. Unload stops everything.",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,
    TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
    TextYAlignment=Enum.TextYAlignment.Top
},defensePage)
local unloadMini=create("TextButton",{
    Name="MiniToolsUnloadButton",
    Position=UDim2.fromOffset(0,382),Size=UDim2.new(1,0,0,32),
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
local freezeOn=false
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
        if ok then success=true;requests+=1 end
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
print("[MINI TOOLS R5] Loaded for @"..player.Name
    .." / Round launcher + resize + V3 Anti Ragdoll ready")
