-- MINI TOOLS / Announcements + Auto Block
-- Standalone compact UI, no whitelist and no clan or other hub access gate.
-- Uses the same announcement and block remotes as the full hub.
-- Remote responses are server-controlled and not guaranteed.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
if not player then return end

local shared = _G
pcall(function()
    if type(getgenv) == "function" then
        local env = getgenv()
        if type(env) == "table" then shared = env end
    end
end)

local KEY = "__MINI_TOOLS_ANNOUNCE_BLOCK_R1"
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
    Size=UDim2.fromOffset(400,365),
    Position=UDim2.new(0.5,-200,0.5,-182),
    BackgroundColor3=palette.backdrop,
    BorderSizePixel=0,
    Active=true
},gui)
rounded(window,17)
create("UIStroke",{Color=palette.border,Thickness=1,Transparency=0.25},window)

local header = create("Frame",{
    Name="DragHeader",Size=UDim2.new(1,0,0,60),
    Position=UDim2.fromOffset(0,0),
    BackgroundTransparency=1,Active=true
},window)
create("TextLabel",{
    Size=UDim2.fromOffset(292,25),Position=UDim2.fromOffset(17,10),
    BackgroundTransparency=1,Text="MINI TOOLS",
    TextColor3=palette.text,Font=Enum.Font.GothamBold,
    TextSize=19,TextXAlignment=Enum.TextXAlignment.Left
},header)
create("TextLabel",{
    Size=UDim2.fromOffset(300,19),Position=UDim2.fromOffset(17,35),
    BackgroundTransparency=1,Text="Announcements  /  Auto Block",
    TextColor3=palette.muted,Font=Enum.Font.Gotham,
    TextSize=11,TextXAlignment=Enum.TextXAlignment.Left
},header)
local close = create("TextButton",{
    Size=UDim2.fromOffset(34,34),Position=UDim2.new(1,-50,0,12),
    BackgroundColor3=palette.panel,
    BorderSizePixel=0,Text="X",
    TextColor3=palette.text,Font=Enum.Font.GothamBold,TextSize=13
},header)
rounded(close,10)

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

function state.shutdown()
    if not state.alive then return end
    local wasOn=state.blockOn
    state.alive=false
    state.blockOn=false
    state.blockToken+=1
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
link(close.Activated,state.shutdown)
refreshToggle()
print("[MINI TOOLS] Loaded. Drag the header. Announcement + Auto Block ready.")
