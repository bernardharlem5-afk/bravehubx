-- Recovered Luau source by ZeroVector
if _G.Loaded then
    return task.wait(9000000000)
end

local ok, result = pcall(function()
    return game:HttpGet("https://raw.githubusercontent.com/timothytuffknuckles/Blessed/refs/heads/main/safeword.txt")
end)

if not ok then
    warn("xpcall failed")
    return task.wait(9000000000)
end

if not result:find("digital") then
    warn(result)
    return task.wait(9000000000)
end

warn("loaded")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local localPlayer = game:GetService("Players").LocalPlayer

while task.wait() do
    if localPlayer and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local CoreGui = game:GetService("CoreGui")
        local TweenService2 = game:GetService("TweenService")
        local screenGui = Instance.new("ScreenGui")
        screenGui.Parent = CoreGui
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        local frame = Instance.new("Frame")
        frame.Parent = screenGui
        frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        frame.Size = UDim2.new(1, 0, 1, 0)
        frame.Position = UDim2.new(0, 0, 0, 0)
        frame.ZIndex = 0
        local imageLabel = Instance.new("ImageLabel")
        imageLabel.Parent = screenGui
        imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        imageLabel.Size = UDim2.new(0, 0, 0, 0)
        imageLabel.BackgroundTransparency = 1
        imageLabel.Image = "http://www.roblox.com/asset/?id=130354021852199"
        imageLabel.ImageTransparency = 1
        imageLabel.ZIndex = 2
        frame.BackgroundTransparency = 1
        TweenService2:Create(frame, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {BackgroundTransparency = 0}):Play()
        task.wait(0.3)
        imageLabel.Size = UDim2.new(0, 0, 0, 0)
        TweenService2:Create(imageLabel, TweenInfo.new(1.2, Enum.EasingStyle.Quint), {Size = UDim2.new(0, 220, 0, 220), ImageTransparency = 0}):Play()
        task.wait(1.2)

        for i = 1, 3 do
            TweenService2:Create(imageLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {Size = UDim2.new(0, 260, 0, 260)}):Play()
            task.wait(0.25)
            TweenService2:Create(imageLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {Size = UDim2.new(0, 220, 0, 220)}):Play()
            task.wait(0.25)
        end

        task.wait(0.7)

        TweenService2:Create(imageLabel, TweenInfo.new(1.1, Enum.EasingStyle.Quint), {
            ImageTransparency = 1,
            Size = UDim2.new(0, 0, 0, 0),
            Rotation = 720,
        }):Play()

        TweenService2:Create(frame, TweenInfo.new(1.1, Enum.EasingStyle.Quint), {BackgroundTransparency = 1}):Play()
        task.wait(1.1)
        screenGui:Destroy()
        break
    end
end

task.wait(1)
_G.Loaded = true
local str = ""

if game.Players.LocalPlayer.Character:GetAttribute("Action") then
    str = "hoop_heroes"
elseif game.Players.LocalPlayer:GetAttribute("Power") then
    str = "hoopz"
end

local v = gethui
local hui = v and gethui() or game:FindFirstChild("CoreGui") or localPlayer.PlayerGui

local v2 = (function()
    local RunService = game:GetService("RunService")
    local currentCamera = workspace.CurrentCamera

    local tbl = {
        Hash = function(arg)
            return string.reverse(string.gsub(game:GetService("HttpService"):GenerateGUID(false), "..", function(arg2)
                return string.reverse(arg2)
            end))
        end,
    }

    local function fn(arg, arg2, arg3, arg4)
        local n = arg3 - arg
        local n2 = -(arg2.x * n.x + arg2.y * n.y + arg2.z * n.z) / (arg2.x * arg4.x + arg2.y * arg4.y + arg2.z * arg4.z)
        return arg3 + n2 * arg4, n2
    end

    tbl.new = function(arg)
        local part = Instance.new("Part", workspace)
        local depthOfFieldEffect = Instance.new("DepthOfFieldEffect", game:GetService("Lighting"))
        local surfaceGui = Instance.new("SurfaceGui", part)
        local blockMesh = Instance.new("BlockMesh")
        blockMesh.Parent = part
        part.Material = Enum.Material.Glass
        part.Transparency = 1
        part.Reflectance = 1
        part.CastShadow = false
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CollisionGroup = tbl:Hash()
        part.Size = Vector3.new(1, 1, 1) * 0.01
        part.Color = Color3.fromRGB(0, 0, 0)
        TweenService:Create(part, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Transparency = 0.8}):Play()
        depthOfFieldEffect.Enabled = true
        depthOfFieldEffect.FarIntensity = 1
        depthOfFieldEffect.FocusDistance = 0
        depthOfFieldEffect.InFocusRadius = 500
        depthOfFieldEffect.NearIntensity = 1
        surfaceGui.AlwaysOnTop = true
        surfaceGui.Adornee = part
        surfaceGui.Active = true
        surfaceGui.Face = Enum.NormalId.Front
        surfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        depthOfFieldEffect.Name = tbl:Hash()
        part.Name = tbl:Hash()
        surfaceGui.Name = tbl:Hash()

        local tbl2 = {
            Update = nil,
            Collection = surfaceGui,
            Enabled = true,
            Instances = {
                BlockMesh = blockMesh,
                Part = part,
                DepthOfField = depthOfFieldEffect,
                SurfaceGui = surfaceGui,
            },
            Signal = nil,
        }

        local function update()
            if not tbl2.Enabled then
                TweenService:Create(part, TweenInfo.new(1, Enum.EasingStyle.Quint), {Transparency = 1}):Play()
            end

            TweenService:Create(part, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0.8}):Play()
            local absolutePosition = arg.AbsolutePosition
            local n = absolutePosition + arg.AbsoluteSize
            local v2 = currentCamera:ScreenPointToRay(absolutePosition.X, absolutePosition.Y, 1)
            local v3 = currentCamera:ScreenPointToRay(n.X, n.Y, 1)
            local n2 = currentCamera.CFrame.Position + currentCamera.CFrame.LookVector * (0.05 - currentCamera.NearPlaneZ)
            local lookVector = currentCamera.CFrame.LookVector
            local v4 = fn(n2, lookVector, v2.Origin, v2.Direction)
            local v5 = fn(n2, lookVector, v3.Origin, v3.Direction)
            local v6 = currentCamera.CFrame:PointToObjectSpace(v4)
            local v7 = currentCamera.CFrame:PointToObjectSpace(v5)
            blockMesh.Offset = (v6 + v7) / 2
            blockMesh.Scale = (v7 - v6) / 0.0101
            part.CFrame = currentCamera.CFrame
        end

        tbl2.Update = update
        tbl2.Signal = RunService.RenderStepped:Connect(update)

        pcall(function()
            tbl2.Signal2 = currentCamera:GetPropertyChangedSignal("CFrame"):Connect(function()
                part.CFrame = currentCamera.CFrame
            end)
        end)

        return tbl2
    end

    return tbl
end)()

local function fn(arg, arg2)
    local v3 = nil
    local tbl = arg or {}
    local v4 = tbl
    local v5 = next

    while true do
        local v6, v7 = v5(arg2, v3)
        if v6 == nil then
            break
        end
        v3 = v6
        local v8 = v4[v6]
        local v9 = v8 or v7
        v4[v6] = v9
    end

    return v4
end

local tbl = {
    ["."] = "1",
    FetchIcon = "https://raw.githubusercontent.com/evoincorp/lucideblox/master/src/modules/util/icons.json",
}

pcall(function()
    tbl.Icons = game:GetService("HttpService"):JSONDecode(game:HttpGetAsync(tbl.FetchIcon)).icons
end)

tbl.new = function(arg)
    local v3 = fn(arg, {
        Title = "UI Library",
        Description = "discord.gg/BH6pE7jesa",
        Keybind = Enum.KeyCode.LeftControl,
        Logo = "http://www.roblox.com/asset/?id=18810965406",
        Size = UDim2.new(0.100000001, 445, 0.100000001, 315),
    })

    local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
    local tweenInfo2 = TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
    local screenGui = Instance.new("ScreenGui")
    local frame = Instance.new("Frame")
    local uiCorner = Instance.new("UICorner")
    local imageLabel = Instance.new("ImageLabel")
    local frame2 = Instance.new("Frame")
    local imageLabel2 = Instance.new("ImageLabel")
    local uiCorner2 = Instance.new("UICorner")
    local textLabel = Instance.new("TextLabel")
    local uiGradient = Instance.new("UIGradient")
    local textLabel2 = Instance.new("TextLabel")
    local uiGradient2 = Instance.new("UIGradient")
    local frame3 = Instance.new("Frame")
    local uiCorner3 = Instance.new("UICorner")
    local uiGradient3 = Instance.new("UIGradient")
    local frame4 = Instance.new("Frame")
    local uiCorner4 = Instance.new("UICorner")
    local uiGradient4 = Instance.new("UIGradient")
    local frame5 = Instance.new("Frame")
    local uiCorner5 = Instance.new("UICorner")
    local uiGradient5 = Instance.new("UIGradient")
    local frame6 = Instance.new("Frame")
    local uiCorner6 = Instance.new("UICorner")
    local scrollingFrame = Instance.new("ScrollingFrame")
    local uiListLayout = Instance.new("UIListLayout")
    local frame7 = Instance.new("Frame")
    local uiCorner7 = Instance.new("UICorner")
    local frame8 = Instance.new("Frame")

    local tbl2 = {
        Tabs = {},
        Dropdown = {},
        WindowToggle = true,
        Keybind = v3.Keybind,
        ToggleButton = nil,
    }

    local function fn2()
        if tbl2.WindowToggle then
            TweenService:Create(frame, tweenInfo, {BackgroundTransparency = 0.4, Size = v3.Size}):Play()
            TweenService:Create(imageLabel, tweenInfo, {ImageTransparency = 0.6}):Play()
            TweenService:Create(frame2, tweenInfo, {BackgroundTransparency = 0.5}):Play()
            TweenService:Create(imageLabel2, tweenInfo, {ImageTransparency = 0}):Play()
            TweenService:Create(frame, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.fromScale(0.5, 0.5)}):Play()
            tbl2.ElBlurUI.Enabled = true
        else
            TweenService:Create(frame, tweenInfo, {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.100000001, 0, 0.0500000007, 0),
            }):Play()

            TweenService:Create(frame, tweenInfo2, {Position = UDim2.fromScale(0.5, -0.0)}):Play()
            TweenService:Create(imageLabel, tweenInfo, {ImageTransparency = 1}):Play()
            TweenService:Create(frame2, tweenInfo, {BackgroundTransparency = 1}):Play()
            TweenService:Create(imageLabel2, tweenInfo, {ImageTransparency = 1}):Play()
            tbl2.ElBlurUI.Enabled = false

            task.delay(0.6, function()
                if not tbl2.WindowToggle then
                    TweenService:Create(frame, tweenInfo2, {Position = UDim2.fromScale(0.5, -0.15)}):Play()
                end
            end)
        end

        tbl2.Dropdown:Close()

        if tbl2.ToggleButton then
            tbl2.ToggleButton()
        end

        task.delay(1, tbl2.ElBlurUI.Update)
    end

    task.spawn(function()
        local frame9 = Instance.new("Frame")
        frame9.Size = UDim2.new(0, 40, 0, 40)
        frame9.Position = UDim2.new(0.5, -25, 0, 10)
        frame9.AnchorPoint = Vector2.new(0.5, 0)
        frame9.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
        frame9.BorderSizePixel = 0
        frame9.Parent = Instance.new("ScreenGui", hui)
        Instance.new("UICorner", frame9).CornerRadius = UDim.new(0, 6)
        local imageLabel3 = Instance.new("ImageLabel")
        imageLabel3.Size = UDim2.new(1, 0, 1, 0)
        imageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
        imageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel3.BackgroundTransparency = 1
        imageLabel3.Image = "rbxassetid://130354021852199"
        imageLabel3.Parent = frame9
        local flag = false
        local position = nil
        local position2 = nil
        local flag2 = false
        local UserInputService2 = game:GetService("UserInputService")

        frame9.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                flag = true
                position = input.Position
                position2 = frame9.Position
                flag2 = false
            end
        end)

        frame9.InputChanged:Connect(function(input)
            if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and flag then
                local n = input.Position - position

                if math.abs(n.X) > 3 or math.abs(n.Y) > 3 then
                    flag2 = true
                end

                if flag2 then
                    frame9.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n.X, position2.Y.Scale, position2.Y.Offset + n.Y)
                end
            end
        end)

        UserInputService2.InputEnded:Connect(function(input)
            if flag and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                if not flag2 then
                    local windowToggle

                    if tbl2.WindowToggle then
                        windowToggle = false
                    else
                        windowToggle = true
                    end

                    tbl2.WindowToggle = windowToggle
                    fn2()
                end

                flag = false
            end
        end)
    end)

    local imageButton = Instance.new("ImageButton")
    imageButton.Parent = frame
    imageButton.AnchorPoint = Vector2.new(0.5, 0.5)
    imageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    imageButton.BackgroundTransparency = 1
    imageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    imageButton.BorderSizePixel = 0
    imageButton.Position = UDim2.new(0.95, 0, 0.061, 0)
    imageButton.Size = UDim2.new(0.05, 0, 0.05, 0)
    imageButton.SizeConstraint = Enum.SizeConstraint.RelativeYY
    imageButton.ZIndex = 50
    imageButton.Image = "rbxassetid://10002398990"
    imageButton.ImageTransparency = 1
    TweenService:Create(imageButton, tweenInfo, {ImageTransparency = 0.5}):Play()

    imageButton.MouseButton1Click:Connect(function()
        local windowToggle

        if tbl2.WindowToggle then
            windowToggle = false
        else
            windowToggle = true
        end

        tbl2.WindowToggle = windowToggle
        fn2()
    end)

    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == tbl2.Keybind then
            local windowToggle

            if tbl2.WindowToggle then
                windowToggle = false
            else
                windowToggle = true
            end

            tbl2.WindowToggle = windowToggle
            fn2()
        end
    end)

    screenGui.Parent = hui
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.Name = "RobloxGameGui"
    frame.Name = "MainFrame"
    frame.Parent = screenGui
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
    frame.BackgroundTransparency = 1
    frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame.BorderSizePixel = 0
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.Size = UDim2.fromOffset(v3.Size.X.Offset, v3.Size.Y.Offset)
    frame.Active = true
    TweenService:Create(frame, tweenInfo, {BackgroundTransparency = 0.4, Size = v3.Size}):Play()
    tbl2.ElBlurUI = v2.new(frame)
    uiCorner.CornerRadius = UDim.new(0, 7)
    uiCorner.Parent = frame
    imageLabel.Name = "MainDropShadow"
    imageLabel.Parent = frame
    imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel.BackgroundTransparency = 1
    imageLabel.BorderSizePixel = 0
    imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    imageLabel.Size = UDim2.new(1, 47, 1, 47)
    imageLabel.ZIndex = 0
    imageLabel.Image = "rbxassetid://6015897843"
    imageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
    imageLabel.ImageTransparency = 1
    imageLabel.ScaleType = Enum.ScaleType.Slice
    imageLabel.SliceCenter = Rect.new(49, 49, 450, 450)
    TweenService:Create(imageLabel, tweenInfo2, {ImageTransparency = 0.6}):Play()
    frame2.Name = "Headers"
    frame2.Parent = frame
    frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame2.BackgroundTransparency = 1
    frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame2.BorderSizePixel = 0
    frame2.ClipsDescendants = true
    frame2.Position = UDim2.new(0.0100000743, 0, 0.015, 0)
    frame2.Size = UDim2.new(0.300000012, 0, 0.178419471, 0)
    frame2.ZIndex = 3
    TweenService:Create(frame2, tweenInfo2, {BackgroundTransparency = 0.5}):Play()
    imageLabel2.Name = "Logo"
    imageLabel2.Parent = frame2
    imageLabel2.Active = true
    imageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel2.BackgroundColor3 = Color3.fromRGB(255, 0, 4)
    imageLabel2.BackgroundTransparency = 1
    imageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    imageLabel2.BorderSizePixel = 0
    imageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
    imageLabel2.Size = UDim2.new(0, 100, 0, 100)
    imageLabel2.ZIndex = 4
    imageLabel2.Image = v3.Logo
    imageLabel2.ScaleType = Enum.ScaleType.Fit
    imageLabel2.ImageTransparency = 1
    TweenService:Create(imageLabel2, tweenInfo2, {ImageTransparency = 0}):Play()
    uiCorner2.CornerRadius = UDim.new(0, 15)
    uiCorner2.Parent = frame2
    TweenService:Create(uiCorner2, tweenInfo2, {CornerRadius = UDim.new(0, 4)}):Play()
    textLabel.Name = "Title"
    textLabel.Parent = frame
    textLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.BackgroundTransparency = 1
    textLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    textLabel.BorderSizePixel = 0
    textLabel.Position = UDim2.new(0.327570528, 0, 0.0126646794, 0)
    textLabel.Size = UDim2.new(0.671064615, 0, 0.0518743545, 0)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.Text = v3.Title
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextScaled = true
    textLabel.TextSize = 14
    textLabel.TextWrapped = true
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.TextTransparency = 1
    TweenService:Create(textLabel, tweenInfo2, {TextTransparency = 0}):Play()
    uiGradient.Rotation = 90

    uiGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.75, 0.27),
        NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient.Parent = textLabel
    textLabel2.Name = "Description"
    textLabel2.Parent = frame
    textLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    textLabel2.BackgroundTransparency = 1
    textLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    textLabel2.BorderSizePixel = 0
    textLabel2.Position = UDim2.new(0.327570528, 0, 0.0709220618, 0)
    textLabel2.Size = UDim2.new(0.671064615, 0, 0.0290780049, 0)
    textLabel2.Font = Enum.Font.GothamBold
    textLabel2.Text = v3.Description
    textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel2.TextScaled = true
    textLabel2.TextSize = 14
    textLabel2.TextTransparency = 1
    textLabel2.TextWrapped = true
    textLabel2.TextXAlignment = Enum.TextXAlignment.Left
    TweenService:Create(textLabel2, tweenInfo2, {TextTransparency = 0.5}):Play()
    uiGradient2.Rotation = 90

    uiGradient2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.75, 0.27),
        NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient2.Parent = textLabel2
    frame3.Name = "BlockFrame1"
    frame3.Parent = frame
    frame3.AnchorPoint = Vector2.new(0, 0.5)
    frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    frame3.BackgroundTransparency = 1
    frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame3.BorderSizePixel = 0
    frame3.Position = UDim2.new(0.317000002, 0, 0.5, 0)
    frame3.Size = UDim2.new(0, 1, 1, 0)
    frame3.ZIndex = 3
    TweenService:Create(frame3, tweenInfo2, {BackgroundTransparency = 0.8}):Play()
    uiCorner3.CornerRadius = UDim.new(0.5, 0)
    uiCorner3.Parent = frame3
    uiGradient3.Rotation = 90

    uiGradient3.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.05, 0),
        NumberSequenceKeypoint.new(0.96, 0),
        NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient3.Parent = frame3
    frame4.Name = "BlockFrame3"
    frame4.Parent = frame
    frame4.AnchorPoint = Vector2.new(0, 0.5)
    frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    frame4.BackgroundTransparency = 1
    frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame4.BorderSizePixel = 0
    frame4.Position = UDim2.new(0.317000061, 0, 0.120060779, 0)
    frame4.Size = UDim2.new(0.682999969, 0, 0, 1)
    frame4.ZIndex = 3
    TweenService:Create(frame4, tweenInfo2, {BackgroundTransparency = 0.8}):Play()
    uiCorner4.CornerRadius = UDim.new(0.5, 0)
    uiCorner4.Parent = frame4

    uiGradient4.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.98, 0),
        NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient4.Parent = frame4
    frame5.Name = "BlockFrame2"
    frame5.Parent = frame
    frame5.AnchorPoint = Vector2.new(0, 0.5)
    frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    frame5.BackgroundTransparency = 1
    frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame5.BorderSizePixel = 0
    frame5.Position = UDim2.new(-0.00100000005, 0, 0.204999998, 0)
    frame5.Size = UDim2.new(0.318471342, 0, 0, 1)
    frame5.ZIndex = 3
    TweenService:Create(frame5, tweenInfo2, {BackgroundTransparency = 0.8}):Play()
    uiCorner5.CornerRadius = UDim.new(0.5, 0)
    uiCorner5.Parent = frame5
    uiGradient5.Rotation = -180

    uiGradient5.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.98, 0),
        NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient5.Parent = frame5
    frame6.Name = "TabButtonFrame"
    frame6.Parent = frame
    frame6.AnchorPoint = Vector2.new(0.5, 0)
    frame6.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame6.BackgroundTransparency = 1
    frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame6.BorderSizePixel = 0
    frame6.ClipsDescendants = true
    frame6.Position = UDim2.new(0.159999996, 0, 0.215000004, 0)
    frame6.Size = UDim2.new(0.300000012, 0, 0.774999976, 0)
    TweenService:Create(frame6, tweenInfo2, {BackgroundTransparency = 0.5}):Play()
    uiCorner6.CornerRadius = UDim.new(0, 3)
    uiCorner6.Parent = frame6
    scrollingFrame.Name = "TabButtons"
    scrollingFrame.Parent = frame6
    scrollingFrame.Active = true
    scrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    scrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    scrollingFrame.BorderSizePixel = 0
    scrollingFrame.ClipsDescendants = false
    scrollingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    scrollingFrame.Size = UDim2.new(0.970000029, 0, 0.970000029, 0)
    scrollingFrame.ScrollBarThickness = 0

    uiListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        scrollingFrame.CanvasSize = UDim2.fromOffset(0, uiListLayout.AbsoluteContentSize.Y)
    end)

    uiListLayout.Parent = scrollingFrame
    uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout.Padding = UDim.new(0, 3)
    frame7.Name = "MainTabFrame"
    frame7.Parent = frame
    frame7.AnchorPoint = Vector2.new(0.5, 0)
    frame7.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame7.BackgroundTransparency = 1
    frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame7.BorderSizePixel = 0
    frame7.ClipsDescendants = true
    frame7.Position = UDim2.new(0.657999992, 0, 0.130999997, 0)
    frame7.Size = UDim2.new(0.670000017, 0, 0.860000014, 0)
    TweenService:Create(frame7, tweenInfo2, {BackgroundTransparency = 0.5}):Play()
    uiCorner7.CornerRadius = UDim.new(0, 3)
    uiCorner7.Parent = frame7
    frame8.Name = "InputFrame"
    frame8.Parent = frame
    frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    frame8.BackgroundTransparency = 1
    frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame8.BorderSizePixel = 0
    frame8.Position = UDim2.new(0, 0, 3.86494179e-08, 0)
    frame8.Size = UDim2.new(1, 0, 0.121327251, 0)
    frame8.ZIndex = 15

    task.spawn(function()
        local v4 = nil
        local value = false
        local frame9 = Instance.new("Frame")
        local uiCorner8 = Instance.new("UICorner")
        local imageLabel3 = Instance.new("ImageLabel")
        local uiStroke = Instance.new("UIStroke")
        local textLabel3 = Instance.new("TextLabel")
        local uiAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
        local scrollingFrame2 = Instance.new("ScrollingFrame")
        local uiListLayout2 = Instance.new("UIListLayout")
        local frame10 = Instance.new("Frame")
        local frame11 = Instance.new("Frame")
        local uiCorner9 = Instance.new("UICorner")
        local uiGradient6 = Instance.new("UIGradient")
        frame9.Name = "DropdownFrame"
        frame9.Parent = screenGui
        frame9.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
        frame9.BackgroundTransparency = 0.5
        frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
        frame9.BorderSizePixel = 0
        frame9.Position = UDim2.new(0, 289, 0, 213)
        frame9.Size = UDim2.new(0, 150, 0, 145)
        frame9.ZIndex = 100
        frame9.Visible = false
        uiCorner8.CornerRadius = UDim.new(0, 4)
        uiCorner8.Parent = frame9
        imageLabel3.Name = "MiniDropShadow"
        imageLabel3.Parent = frame9
        imageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel3.BackgroundTransparency = 1
        imageLabel3.BorderSizePixel = 0
        imageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
        imageLabel3.Size = UDim2.new(1, 47, 1, 47)
        imageLabel3.ZIndex = 99
        imageLabel3.Image = "rbxassetid://6015897843"
        imageLabel3.ImageColor3 = Color3.fromRGB(0, 0, 0)
        imageLabel3.ImageTransparency = 0.6
        imageLabel3.ScaleType = Enum.ScaleType.Slice
        imageLabel3.SliceCenter = Rect.new(49, 49, 450, 450)
        uiStroke.Transparency = 0.9
        uiStroke.Color = Color3.fromRGB(255, 255, 255)
        uiStroke.Parent = frame9
        textLabel3.Name = "ValueId"
        textLabel3.Parent = frame9
        textLabel3.AnchorPoint = Vector2.new(0.5, 0)
        textLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        textLabel3.BackgroundTransparency = 1
        textLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        textLabel3.BorderSizePixel = 0
        textLabel3.Position = UDim2.new(0.5, 0, 0, 0)
        textLabel3.Size = UDim2.new(0.970000029, 0, 0.5, 0)
        textLabel3.ZIndex = 101
        textLabel3.Font = Enum.Font.GothamBold
        textLabel3.Text = "NONE"
        textLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        textLabel3.TextScaled = true
        textLabel3.TextSize = 14
        textLabel3.TextTransparency = 0.8
        textLabel3.TextWrapped = true
        textLabel3.TextXAlignment = Enum.TextXAlignment.Right
        uiAspectRatioConstraint.Parent = textLabel3
        uiAspectRatioConstraint.AspectRatio = 15
        uiAspectRatioConstraint.AspectType = Enum.AspectType.ScaleWithParentSize
        scrollingFrame2.Parent = frame9
        scrollingFrame2.Active = true
        scrollingFrame2.AnchorPoint = Vector2.new(0.5, 0.5)
        scrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        scrollingFrame2.BackgroundTransparency = 1
        scrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        scrollingFrame2.BorderSizePixel = 0
        scrollingFrame2.Position = UDim2.new(0.5, 0, 0.555985212, 0)
        scrollingFrame2.Size = UDim2.new(0.949999988, 0, 0.888029099, 0)
        scrollingFrame2.ZIndex = 102
        scrollingFrame2.BottomImage = ""
        scrollingFrame2.ScrollBarThickness = 1
        scrollingFrame2.TopImage = ""

        uiListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scrollingFrame2.CanvasSize = UDim2.fromOffset(0, uiListLayout2.AbsoluteContentSize.Y)
        end)

        uiListLayout2.Parent = scrollingFrame2
        uiListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
        uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout2.Padding = UDim.new(0, 4)
        frame10.Name = "Block"
        frame10.Parent = scrollingFrame2
        frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        frame10.BackgroundTransparency = 1
        frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
        frame10.BorderSizePixel = 0
        frame11.Name = "BlockFrame3"
        frame11.Parent = frame9
        frame11.AnchorPoint = Vector2.new(0, 0.5)
        frame11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        frame11.BackgroundTransparency = 0.8
        frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
        frame11.BorderSizePixel = 0
        frame11.Position = UDim2.new(0, 0, 0.0799999982, 0)
        frame11.Size = UDim2.new(1, 0, 0, 1)
        frame11.ZIndex = 102
        uiCorner9.CornerRadius = UDim.new(0.5, 0)
        uiCorner9.Parent = frame11

        uiGradient6.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.03, 0),
            NumberSequenceKeypoint.new(0.98, 0),
            NumberSequenceKeypoint.new(1, 1),
        })

        uiGradient6.Parent = frame11

        local function fn3(text, arg2)
            local frame12 = Instance.new("Frame")
            local uiAspectRatioConstraint2 = Instance.new("UIAspectRatioConstraint")
            local uiCorner10 = Instance.new("UICorner")
            local textLabel4 = Instance.new("TextLabel")
            local uiGradient7 = Instance.new("UIGradient")
            local frame13 = Instance.new("Frame")
            local uiCorner11 = Instance.new("UICorner")
            local uiGradient8 = Instance.new("UIGradient")
            local textButton = Instance.new("TextButton")
            local uiStroke2 = Instance.new("UIStroke")
            frame12.Name = "Selector"
            frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            frame12.BackgroundTransparency = 0.75
            frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
            frame12.BorderSizePixel = 0
            frame12.ClipsDescendants = true
            frame12.Size = UDim2.new(0.970000029, 0, 0.5, 0)
            frame12.ZIndex = 103
            frame12.Parent = scrollingFrame2
            uiAspectRatioConstraint2.Parent = frame12
            uiAspectRatioConstraint2.AspectRatio = 6.25
            uiAspectRatioConstraint2.AspectType = Enum.AspectType.ScaleWithParentSize
            uiCorner10.CornerRadius = UDim.new(0, 3)
            uiCorner10.Parent = frame12
            textLabel4.Name = "Title"
            textLabel4.Parent = frame12
            textLabel4.AnchorPoint = Vector2.new(0, 0.5)
            textLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            textLabel4.BackgroundTransparency = 1
            textLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
            textLabel4.BorderSizePixel = 0
            textLabel4.Position = UDim2.new(0.0250000004, 0, 0.5, 0)
            textLabel4.Size = UDim2.new(1, 0, 0.5, 0)
            textLabel4.ZIndex = 104
            textLabel4.Font = Enum.Font.GothamBold
            textLabel4.Text = text
            textLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel4.TextScaled = true
            textLabel4.TextSize = 14
            textLabel4.TextWrapped = true
            textLabel4.TextXAlignment = Enum.TextXAlignment.Left
            uiGradient7.Rotation = 90

            uiGradient7.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.84, 0.25),
                NumberSequenceKeypoint.new(1, 1),
            })

            uiGradient7.Parent = textLabel4
            frame13.Parent = frame12
            frame13.AnchorPoint = Vector2.new(1, 0.5)
            frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            frame13.BackgroundTransparency = 0.6
            frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
            frame13.BorderSizePixel = 0
            frame13.Position = UDim2.new(1.02499998, 0, 0.5, 0)
            frame13.Size = UDim2.new(0.0549999997, 0, 0.699999988, 0)
            frame13.ZIndex = 104
            uiCorner11.CornerRadius = UDim.new(0, 3)
            uiCorner11.Parent = frame13

            uiGradient8.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.84, 0.25),
                NumberSequenceKeypoint.new(1, 1),
            })

            uiGradient8.Parent = frame13
            textButton.Name = "Button"
            textButton.Parent = frame12
            textButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            textButton.BackgroundTransparency = 1
            textButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
            textButton.BorderSizePixel = 0
            textButton.Size = UDim2.new(1, 0, 1, 0)
            textButton.ZIndex = 105
            textButton.Font = Enum.Font.SourceSans
            textButton.Text = ""
            textButton.TextColor3 = Color3.fromRGB(0, 0, 0)
            textButton.TextSize = 14
            textButton.TextTransparency = 1
            uiStroke2.Transparency = 0.9
            uiStroke2.Color = Color3.fromRGB(255, 255, 255)
            uiStroke2.Parent = frame12

            local function fn4(arg3)
                if arg3 then
                    TweenService:Create(frame13, TweenInfo.new(0.1), {Position = UDim2.new(1.02499998, 0, 0.5, 0)}):Play()
                    TweenService:Create(textLabel4, TweenInfo.new(0.1), {TextTransparency = 0}):Play()
                else
                    TweenService:Create(frame13, TweenInfo.new(0.1), {Position = UDim2.new(1.12499998, 0, 0.5, 0)}):Play()
                    TweenService:Create(textLabel4, TweenInfo.new(0.1), {TextTransparency = 0.25}):Play()
                end
            end

            fn4(arg2)

            return {
                effect = fn4,
                button = textButton,
                delete = function()
                    frame12:Destroy()
                end,
            }
        end

        local flag = false
        local flag2 = false

        tbl2.Dropdown.Setup = function(arg2, arg3)
            v4 = arg3
        end

        tbl2.Dropdown.Open = function(arg2, arg3, arg4, arg5)
            value = true
            textLabel3.Text = tostring(arg4)
            TweenService:Create(frame9, TweenInfo.new(0.3), {BackgroundTransparency = 0.1}):Play()
            TweenService:Create(imageLabel3, TweenInfo.new(0.3), {ImageTransparency = 0.6}):Play()
            TweenService:Create(textLabel3, TweenInfo.new(0.3), {TextTransparency = 0.8}):Play()
            TweenService:Create(scrollingFrame2, TweenInfo.new(0.3), {ScrollBarImageTransparency = 0.5}):Play()
            TweenService:Create(frame11, TweenInfo.new(0.3), {BackgroundTransparency = 0.8}):Play()
            TweenService:Create(uiStroke, TweenInfo.new(0.3), {Transparency = 0.9}):Play()

            for k, child in pairs(scrollingFrame2:GetChildren()) do
                if child ~= frame10 and child:IsA("Frame") then
                    child:Destroy()
                end
            end

            local tbl3 = {}

            for k, v5 in pairs(arg3) do
                local str2 = tostring(v5)
                local flag3 = v5 == arg4
                local v6 = fn3(str2, flag3)

                v6.button.MouseButton1Click:Connect(function()
                    for i, v7 in ipairs(tbl3) do
                        if v7[1] == v5 then
                            v7[2].effect(true)
                        else
                            v7[2].effect(false)
                        end
                    end

                    textLabel3.Text = tostring(v5)
                    arg5(v5)
                end)

                table.insert(tbl3, {v5, v6})
            end
        end

        tbl2.Dropdown.Close = function(arg2)
            value = false
            TweenService:Create(uiStroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
            TweenService:Create(frame9, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            TweenService:Create(imageLabel3, TweenInfo.new(0.3), {ImageTransparency = 1}):Play()
            TweenService:Create(textLabel3, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
            TweenService:Create(scrollingFrame2, TweenInfo.new(0.3), {ScrollBarImageTransparency = 1}):Play()
            TweenService:Create(frame11, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()

            for k, child in pairs(scrollingFrame2:GetChildren()) do
                if child ~= frame10 and child:IsA("Frame") then
                    child:Destroy()
                end
            end
        end

        frame.MouseEnter:Connect(function()
            flag = true
        end)

        frame.MouseLeave:Connect(function()
            flag = false
        end)

        frame9.MouseEnter:Connect(function()
            flag2 = true
        end)

        frame9.MouseLeave:Connect(function()
            flag2 = false
        end)

        UserInputService.InputBegan:Connect(function(input)
            if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and not flag and not flag2 then
                tbl2.Dropdown:Close()
            end
        end)

        game:GetService("RunService"):BindToRenderStep("__LIBRARY__", 20, function()
            tbl2.Dropdown.Value = value

            if value then
                frame9.Visible = true

                TweenService:Create(frame9, TweenInfo.new(0.15), {
                    Position = UDim2.fromOffset(v4.AbsolutePosition.X + 5, v4.AbsolutePosition.Y + frame9.AbsoluteSize.Y / 1.5),
                    Size = UDim2.fromOffset(v4.AbsoluteSize.X, 150),
                }):Play()
            else
                if v4 then
                    frame9.Size = frame9.Size:Lerp(UDim2.fromOffset(v4.AbsoluteSize.X, 0), 0.2)
                    frame9.Position = frame9.Position:Lerp(UDim2.fromOffset(v4.AbsolutePosition.X, v4.AbsolutePosition.Y + frame9.AbsoluteSize.Y), 0.1)
                else
                    frame9.Size = frame9.Size:Lerp(UDim2.fromOffset(0, 0), 0.1)
                    frame9.Position = frame9.Position:Lerp(UDim2.fromOffset(0, 0), 0.1)
                end

                if frame9.Size.Y.Offset == 0 then
                    frame9.Visible = false
                end
            end
        end)
    end)

    tbl2.NewTab = function(arg2, arg3)
        local v4 = fn(arg3, {
            Title = "Example",
            Description = "Tab: " .. tostring(#tbl2.Tabs + 1),
            Icon = "rbxassetid://7733964640",
        })

        local tbl3 = {}
        local frame9 = Instance.new("Frame")
        local uiAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
        local uiCorner8 = Instance.new("UICorner")
        local imageLabel3 = Instance.new("ImageLabel")
        local uiCorner9 = Instance.new("UICorner")
        local uiGradient6 = Instance.new("UIGradient")
        local textLabel3 = Instance.new("TextLabel")
        local uiGradient7 = Instance.new("UIGradient")
        local textLabel4 = Instance.new("TextLabel")
        Instance.new("UIGradient")
        local frame10 = Instance.new("Frame")
        local uiCorner10 = Instance.new("UICorner")
        local uiGradient8 = Instance.new("UIGradient")
        local textButton = Instance.new("TextButton")
        frame9.Name = "TabButton"
        frame9.Parent = scrollingFrame
        frame9.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        frame9.BackgroundTransparency = 1
        frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
        frame9.BorderSizePixel = 0
        frame9.ClipsDescendants = true
        frame9.Size = UDim2.new(0.970000029, 0, 0.5, 0)
        frame9.ZIndex = 5
        TweenService:Create(frame9, tweenInfo2, {BackgroundTransparency = 0.75}):Play()
        uiAspectRatioConstraint.Parent = frame9
        uiAspectRatioConstraint.AspectRatio = 4.25
        uiAspectRatioConstraint.AspectType = Enum.AspectType.ScaleWithParentSize
        uiCorner8.CornerRadius = UDim.new(0, 3)
        uiCorner8.Parent = frame9
        imageLabel3.Name = "Icon"
        imageLabel3.Parent = frame9
        imageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        imageLabel3.BackgroundTransparency = 1
        imageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        imageLabel3.BorderSizePixel = 0
        imageLabel3.Position = UDim2.new(0.100000001, 0, 0.5, 0)
        imageLabel3.Size = UDim2.new(0.600000024, 0, 0.600000024, 0)
        imageLabel3.SizeConstraint = Enum.SizeConstraint.RelativeYY
        imageLabel3.ZIndex = 6
        imageLabel3.Image = v4.Icon
        imageLabel3.ImageTransparency = 1
        TweenService:Create(imageLabel3, tweenInfo2, {ImageTransparency = 0.1}):Play()
        uiCorner9.CornerRadius = UDim.new(0, 3)
        uiCorner9.Parent = imageLabel3
        uiGradient6.Rotation = 90

        uiGradient6.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.75, 0.27),
            NumberSequenceKeypoint.new(1, 1),
        })

        uiGradient6.Parent = imageLabel3
        textLabel3.Name = "Title"
        textLabel3.Parent = frame9
        textLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
        textLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        textLabel3.BackgroundTransparency = 1
        textLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        textLabel3.BorderSizePixel = 0
        textLabel3.Position = UDim2.new(0.6, 0, 0.5, 0)
        textLabel3.Size = UDim2.new(1, 0, 0.400000006, 0)
        textLabel3.Font = Enum.Font.GothamBold
        textLabel3.Text = v4.Title
        textLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        textLabel3.TextScaled = true
        textLabel3.TextSize = 14
        textLabel3.TextWrapped = true
        textLabel3.TextXAlignment = Enum.TextXAlignment.Left
        textLabel3.TextTransparency = 1
        uiGradient7.Rotation = 90

        uiGradient7.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.84, 0.25),
            NumberSequenceKeypoint.new(1, 1),
        })

        uiGradient7.Parent = textLabel3
        frame10.Parent = frame9
        frame10.AnchorPoint = Vector2.new(1, 0.5)
        frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        frame10.BackgroundTransparency = 1
        frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
        frame10.BorderSizePixel = 0
        frame10.Position = UDim2.new(1.02499998, 0, 0.5, 0)
        frame10.Size = UDim2.new(0.0549999997, 0, 0.699999988, 0)
        frame10.ZIndex = 6
        TweenService:Create(frame10, tweenInfo2, {BackgroundTransparency = 0.1}):Play()
        uiCorner10.CornerRadius = UDim.new(0, 3)
        uiCorner10.Parent = frame10

        uiGradient8.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.84, 0.25),
            NumberSequenceKeypoint.new(1, 1),
        })

        uiGradient8.Parent = frame10
        textButton.Name = "Button"
        textButton.Parent = frame9
        textButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        textButton.BackgroundTransparency = 1
        textButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
        textButton.BorderSizePixel = 0
        textButton.Size = UDim2.new(1, 0, 1, 0)
        textButton.ZIndex = 15
        textButton.Font = Enum.Font.SourceSans
        textButton.Text = ""
        textButton.TextColor3 = Color3.fromRGB(0, 0, 0)
        textButton.TextSize = 14
        textButton.TextTransparency = 1
        local frame11 = Instance.new("Frame")
        local scrollingFrame2 = Instance.new("ScrollingFrame")
        local uiListLayout2 = Instance.new("UIListLayout")
        local scrollingFrame3 = Instance.new("ScrollingFrame")
        local uiListLayout3 = Instance.new("UIListLayout")
        frame11.Name = "Init"
        frame11.Parent = frame7
        frame11.AnchorPoint = Vector2.new(0.5, 0.5)
        frame11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        frame11.BackgroundTransparency = 1
        frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
        frame11.BorderSizePixel = 0
        frame11.Position = UDim2.new(0.5, 0, 0.5, 0)
        frame11.Size = UDim2.new(0.980000019, 0, 0.980000019, 0)
        frame11.ZIndex = 4
        scrollingFrame2.Name = "LeftFrame"
        scrollingFrame2.Parent = frame11
        scrollingFrame2.Active = true
        scrollingFrame2.AnchorPoint = Vector2.new(0.5, 0.5)
        scrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        scrollingFrame2.BackgroundTransparency = 1
        scrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        scrollingFrame2.BorderSizePixel = 0
        scrollingFrame2.ClipsDescendants = false
        scrollingFrame2.Position = UDim2.new(0.25, 0, 0.5, 0)
        scrollingFrame2.Size = UDim2.new(0.5, 0, 1, 0)
        scrollingFrame2.ScrollBarThickness = 0

        uiListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scrollingFrame2.CanvasSize = UDim2.fromOffset(0, uiListLayout2.AbsoluteContentSize.Y)
        end)

        uiListLayout2.Parent = scrollingFrame2
        uiListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
        uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout2.Padding = UDim.new(0, 3)
        scrollingFrame3.Name = "RightFrame"
        scrollingFrame3.Parent = frame11
        scrollingFrame3.Active = true
        scrollingFrame3.AnchorPoint = Vector2.new(0.5, 0.5)
        scrollingFrame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        scrollingFrame3.BackgroundTransparency = 1
        scrollingFrame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        scrollingFrame3.BorderSizePixel = 0
        scrollingFrame3.ClipsDescendants = false
        scrollingFrame3.Position = UDim2.new(0.75, 0, 0.5, 0)
        scrollingFrame3.Size = UDim2.new(0.5, 0, 1, 0)
        scrollingFrame3.ScrollBarThickness = 0

        uiListLayout3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scrollingFrame3.CanvasSize = UDim2.fromOffset(0, uiListLayout3.AbsoluteContentSize.Y)
        end)

        uiListLayout3.Parent = scrollingFrame3
        uiListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
        uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout3.Padding = UDim.new(0, 3)

        local function fn3(arg4)
            if arg4 then
                frame11.Visible = true
                TweenService:Create(imageLabel3, TweenInfo.new(0.55, Enum.EasingStyle.Quint), {ImageTransparency = 0.1}):Play()
                TweenService:Create(textLabel3, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {TextTransparency = 0}):Play()
                TweenService:Create(textLabel4, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {TextTransparency = 0.5}):Play()
                TweenService:Create(frame10, TweenInfo.new(0.55, Enum.EasingStyle.Quint), {Position = UDim2.new(1.02499998, 0, 0.5, 0)}):Play()
            else
                frame11.Visible = false
                TweenService:Create(imageLabel3, TweenInfo.new(0.55, Enum.EasingStyle.Quint), {ImageTransparency = 0.25}):Play()
                TweenService:Create(textLabel3, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {TextTransparency = 0.25}):Play()
                TweenService:Create(textLabel4, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {TextTransparency = 0.65}):Play()
                TweenService:Create(frame10, TweenInfo.new(0.55, Enum.EasingStyle.Quint), {Position = UDim2.new(1.1, 0, 0.4, 0)}):Play()
            end
        end

        if tbl2.Tabs[1] then
            fn3(false)
        else
            fn3(true)
        end

        table.insert(tbl2.Tabs, {Id = frame11, onFunction = fn3})

        textButton.MouseButton1Click:Connect(function()
            for i, tab in ipairs(tbl2.Tabs) do
                if tab.Id == frame11 then
                    tab.onFunction(true)
                else
                    tab.onFunction(false)
                end
            end
        end)

        tbl3.NewSection = function(arg4, arg5)
            local v5 = fn(arg5, {
                Position = "Left",
                Title = "Section",
                Icon = "rbxassetid://7733964640",
            })

            local tbl4 = {}
            local frame12 = Instance.new("Frame")
            local uiCorner11 = Instance.new("UICorner")
            local frame13 = Instance.new("Frame")
            local uiAspectRatioConstraint2 = Instance.new("UIAspectRatioConstraint")
            local uiCorner12 = Instance.new("UICorner")
            local imageLabel4 = Instance.new("ImageLabel")
            local uiCorner13 = Instance.new("UICorner")
            local uiGradient9 = Instance.new("UIGradient")
            local frame14 = Instance.new("Frame")
            local uiCorner14 = Instance.new("UICorner")
            local uiGradient10 = Instance.new("UIGradient")
            local textLabel5 = Instance.new("TextLabel")
            local uiGradient11 = Instance.new("UIGradient")
            local uiListLayout4 = Instance.new("UIListLayout")
            local uiStroke = Instance.new("UIStroke")
            local uiGradient12 = Instance.new("UIGradient")
            frame12.Name = "Section"
            local parent = v5.Position == "Left" and scrollingFrame2 or scrollingFrame3
            frame12.Parent = parent
            frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            frame12.BackgroundTransparency = 1
            frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
            frame12.BorderSizePixel = 0
            frame12.Size = UDim2.new(0.980000019, 0, 0, 200)
            frame12.ClipsDescendants = true
            TweenService:Create(frame12, tweenInfo, {BackgroundTransparency = 0.75}):Play()
            uiCorner11.CornerRadius = UDim.new(0, 3)
            uiCorner11.Parent = frame12
            frame13.Name = "Header"
            frame13.Parent = frame12
            frame13.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            frame13.BackgroundTransparency = 0.9
            frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
            frame13.BorderSizePixel = 0
            frame13.Size = UDim2.new(1, 0, 0.5, 0)
            TweenService:Create(frame13, tweenInfo2, {BackgroundTransparency = 0.9}):Play()
            uiAspectRatioConstraint2.Parent = frame13
            uiAspectRatioConstraint2.AspectRatio = 8
            uiAspectRatioConstraint2.AspectType = Enum.AspectType.ScaleWithParentSize
            uiCorner12.CornerRadius = UDim.new(0, 3)
            uiCorner12.Parent = frame13
            imageLabel4.Name = "Icon"
            imageLabel4.Parent = frame13
            imageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
            imageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            imageLabel4.BackgroundTransparency = 1
            imageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
            imageLabel4.BorderSizePixel = 0
            imageLabel4.Position = UDim2.new(0.0649999976, 0, 0.5, 0)
            imageLabel4.Size = UDim2.new(0.600000024, 0, 0.600000024, 0)
            imageLabel4.SizeConstraint = Enum.SizeConstraint.RelativeYY
            imageLabel4.ZIndex = 6
            imageLabel4.Image = v5.Icon
            imageLabel4.ImageTransparency = 1
            TweenService:Create(imageLabel4, tweenInfo2, {ImageTransparency = 0.1}):Play()
            uiCorner13.CornerRadius = UDim.new(0, 3)
            uiCorner13.Parent = imageLabel4
            uiGradient9.Rotation = 90

            uiGradient9.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.75, 0.27),
                NumberSequenceKeypoint.new(1, 1),
            })

            uiGradient9.Parent = imageLabel4
            frame14.Name = "BlockFrame"
            frame14.Parent = frame13
            frame14.AnchorPoint = Vector2.new(0.5, 1)
            frame14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            frame14.BackgroundTransparency = 1
            frame14.BorderColor3 = Color3.fromRGB(0, 0, 0)
            frame14.BorderSizePixel = 0
            frame14.Position = UDim2.new(0.5, 0, 1, 0)
            frame14.Size = UDim2.new(1, 0, 0, 1)
            frame14.ZIndex = 3
            TweenService:Create(frame14, tweenInfo2, {BackgroundTransparency = 0.8}):Play()
            uiCorner14.CornerRadius = UDim.new(0.5, 0)
            uiCorner14.Parent = frame14

            uiGradient10.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                NumberSequenceKeypoint.new(0.9, 0),
                NumberSequenceKeypoint.new(1, 1),
            })

            uiGradient10.Parent = frame14
            textLabel5.Name = "Title"
            textLabel5.Parent = frame13
            textLabel5.AnchorPoint = Vector2.new(0, 0.5)
            textLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            textLabel5.BackgroundTransparency = 1
            textLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
            textLabel5.BorderSizePixel = 0
            textLabel5.Position = UDim2.new(0.125, 0, 0.449999988, 0)
            textLabel5.Size = UDim2.new(1, 0, 0.5, 0)
            textLabel5.Font = Enum.Font.GothamBold
            textLabel5.Text = v5.Title
            textLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel5.TextScaled = true
            textLabel5.TextSize = 14
            textLabel5.TextWrapped = true
            textLabel5.TextXAlignment = Enum.TextXAlignment.Left
            textLabel5.TextTransparency = 1
            TweenService:Create(textLabel5, tweenInfo2, {TextTransparency = 0}):Play()
            uiGradient11.Rotation = 90

            uiGradient11.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.84, 0.25),
                NumberSequenceKeypoint.new(1, 1),
            })

            uiGradient11.Parent = textLabel5
            uiListLayout4.Name = "SectionAutoUI"
            uiListLayout4.Parent = frame12
            uiListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
            uiListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
            uiListLayout4.Padding = UDim.new(0, 5)

            uiListLayout4:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                TweenService:Create(frame12, TweenInfo.new(0.1), {
                    Size = UDim2.new(0.98, 0, 0, math.max(uiListLayout4.AbsoluteContentSize.Y, 50) + uiListLayout4.Padding.Offset * 1.12),
                }):Play()
            end)

            uiStroke.Transparency = 1
            uiStroke.Color = Color3.fromRGB(255, 255, 255)
            uiStroke.Parent = frame12
            TweenService:Create(uiStroke, tweenInfo, {Transparency = 0.9}):Play()
            uiGradient12.Rotation = 90

            uiGradient12.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.17, 1),
                NumberSequenceKeypoint.new(0.82, 1),
                NumberSequenceKeypoint.new(1, 0),
            })

            uiGradient12.Parent = uiStroke

            tbl4.NewToggle = function(arg6, arg7)
                local v6 = fn(arg7, {
                    Title = "Toggle",
                    Default = false,
                    Callback = function() end,
                })

                local frame15 = Instance.new("Frame")
                local uiAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
                local textLabel6 = Instance.new("TextLabel")
                local uiGradient13 = Instance.new("UIGradient")
                local textButton2 = Instance.new("TextButton")
                local uiStroke2 = Instance.new("UIStroke")
                local frame16 = Instance.new("Frame")
                local uiCorner15 = Instance.new("UICorner")
                local uiStroke3 = Instance.new("UIStroke")
                local frame17 = Instance.new("Frame")
                local uiCorner16 = Instance.new("UICorner")
                local uiCorner17 = Instance.new("UICorner")
                frame15.Name = "FunctionToggle"
                frame15.Parent = frame12
                frame15.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
                frame15.BackgroundTransparency = 1
                frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame15.BorderSizePixel = 0
                frame15.Size = UDim2.new(0.949999988, 0, 0.5, 0)
                frame15.ZIndex = 17
                TweenService:Create(frame15, tweenInfo, {BackgroundTransparency = 0.8}):Play()
                uiAspectRatioConstraint3.Parent = frame15
                uiAspectRatioConstraint3.AspectRatio = 8
                uiAspectRatioConstraint3.AspectType = Enum.AspectType.ScaleWithParentSize
                textLabel6.Name = "TextInt"
                textLabel6.Parent = frame15
                textLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.BackgroundTransparency = 1
                textLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel6.BorderSizePixel = 0
                textLabel6.Position = UDim2.new(0.5, 0, 0.5, 0)
                textLabel6.Size = UDim2.new(0.949999988, 0, 0.479999989, 0)
                textLabel6.ZIndex = 18
                textLabel6.Font = Enum.Font.GothamBold
                textLabel6.Text = v6.Title
                textLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.TextScaled = true
                textLabel6.TextSize = 14
                textLabel6.TextTransparency = 0.25
                textLabel6.TextWrapped = true
                textLabel6.TextXAlignment = Enum.TextXAlignment.Left
                uiGradient13.Rotation = 90

                uiGradient13.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient13.Parent = textLabel6
                textButton2.Name = "Button"
                textButton2.Parent = frame15
                textButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textButton2.BackgroundTransparency = 1
                textButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.BorderSizePixel = 0
                textButton2.Size = UDim2.new(1, 0, 1, 0)
                textButton2.ZIndex = 15
                textButton2.Font = Enum.Font.SourceSans
                textButton2.Text = ""
                textButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.TextSize = 14
                textButton2.TextTransparency = 1
                uiStroke2.Transparency = 0.95
                uiStroke2.Color = Color3.fromRGB(255, 255, 255)
                uiStroke2.Parent = frame15
                frame16.Name = "System"
                frame16.Parent = frame15
                frame16.AnchorPoint = Vector2.new(1, 0.5)
                frame16.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BackgroundTransparency = 1
                frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BorderSizePixel = 0
                frame16.Position = UDim2.new(0.975000024, 0, 0.5, 0)
                frame16.Size = UDim2.new(0.155000001, 0, 0.600000024, 0)
                frame16.ZIndex = 18
                uiCorner15.CornerRadius = UDim.new(0.5, 0)
                uiCorner15.Parent = frame16
                uiStroke3.Transparency = 0.85
                uiStroke3.Color = Color3.fromRGB(255, 255, 255)
                uiStroke3.Parent = frame16
                frame17.Name = "Icon"
                frame17.Parent = frame16
                frame17.AnchorPoint = Vector2.new(0.5, 0.5)
                frame17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                frame17.BackgroundTransparency = 0.5
                frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame17.BorderSizePixel = 0
                frame17.Position = UDim2.new(0.25, 0, 0.5, 0)
                frame17.Size = UDim2.new(1, 0, 1, 0)
                frame17.SizeConstraint = Enum.SizeConstraint.RelativeYY
                frame17.ZIndex = 17
                uiCorner16.CornerRadius = UDim.new(1, 0)
                uiCorner16.Parent = frame17
                uiCorner17.CornerRadius = UDim.new(0, 2)
                uiCorner17.Parent = frame15

                local function fn4(arg8)
                    if arg8 then
                        TweenService:Create(textLabel6, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {TextTransparency = 0.02}):Play()

                        TweenService:Create(frame17, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {
                            Position = UDim2.new(0.75, 0, 0.5, 0),
                            BackgroundTransparency = 0.4,
                        }):Play()
                    else
                        TweenService:Create(frame17, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {
                            Position = UDim2.new(0.25, 0, 0.5, 0),
                            BackgroundTransparency = 0.5,
                        }):Play()

                        TweenService:Create(textLabel6, TweenInfo.new(0.15, Enum.EasingStyle.Quint), {TextTransparency = 0.25}):Play()
                    end
                end

                fn4(v6.Default)

                textButton2.MouseButton1Click:Connect(function()
                    local default

                    if v6.Default then
                        default = false
                    else
                        default = true
                    end

                    v6.Default = default
                    fn4(v6.Default)
                    task.spawn(v6.Callback, v6.Default)
                end)

                return {
                    Value = function(default)
                        v6.Default = default
                        fn4(v6.Default)
                        task.spawn(v6.Callback, v6.Default)
                    end,
                    Visible = function(visible)
                        frame15.Visible = visible
                    end,
                    SetValue = function(default)
                        v6.Default = default
                        fn4(default)
                        task.spawn(v6.Callback, default)
                    end,
                }
            end

            tbl4.NewTitle = function(arg6, text)
                local frame15 = Instance.new("Frame")
                local uiAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
                local textLabel6 = Instance.new("TextLabel")
                local uiGradient13 = Instance.new("UIGradient")
                local uiCorner15 = Instance.new("UICorner")
                frame15.Name = "FunctionTitle"
                frame15.Parent = frame12
                frame15.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
                frame15.BackgroundTransparency = 0.8
                frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame15.BorderSizePixel = 0
                frame15.Size = UDim2.new(0.949999988, 0, 0.5, 0)
                frame15.ZIndex = 17
                uiAspectRatioConstraint3.Parent = frame15
                uiAspectRatioConstraint3.AspectRatio = 8
                uiAspectRatioConstraint3.AspectType = Enum.AspectType.ScaleWithParentSize
                textLabel6.Name = "TextInt"
                textLabel6.Parent = frame15
                textLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.BackgroundTransparency = 1
                textLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel6.BorderSizePixel = 0
                textLabel6.Position = UDim2.new(0.5, 0, 0.5, 0)
                textLabel6.Size = UDim2.new(0.949999988, 0, 0.600000024, 0)
                textLabel6.ZIndex = 18
                textLabel6.Font = Enum.Font.GothamBold
                textLabel6.Text = text
                textLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.TextScaled = true
                textLabel6.TextSize = 14
                textLabel6.TextTransparency = 1
                textLabel6.TextWrapped = true
                textLabel6.TextXAlignment = Enum.TextXAlignment.Left
                TweenService:Create(textLabel6, tweenInfo, {TextTransparency = 0.25}):Play()
                uiGradient13.Rotation = 90

                uiGradient13.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient13.Parent = textLabel6
                uiCorner15.CornerRadius = UDim.new(0, 2)
                uiCorner15.Parent = frame15

                return {
                    Visible = function(visible)
                        frame15.Visible = visible
                    end,
                }
            end

            tbl4.NewButton = function(arg6, arg7)
                local v6 = fn(arg7, {Title = "Button", Callback = function() end})
                local frame15 = Instance.new("Frame")
                local uiAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
                local uiCorner15 = Instance.new("UICorner")
                local imageLabel5 = Instance.new("ImageLabel")
                local textLabel6 = Instance.new("TextLabel")
                local uiGradient13 = Instance.new("UIGradient")
                local textButton2 = Instance.new("TextButton")
                local uiStroke2 = Instance.new("UIStroke")
                frame15.Name = "FunctionButton"
                frame15.Parent = frame12
                frame15.BackgroundColor3 = Color3.fromRGB(71, 71, 71)
                frame15.BackgroundTransparency = 1
                frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame15.BorderSizePixel = 0
                frame15.Size = UDim2.new(0.949999988, 0, 0.5, 0)
                frame15.ZIndex = 17

                TweenService:Create(frame15, tweenInfo, {
                    BackgroundTransparency = 0.75,
                    Size = UDim2.new(0.949999988, 0, 0.5, 0),
                }):Play()

                uiAspectRatioConstraint3.Parent = frame15
                uiAspectRatioConstraint3.AspectRatio = 7
                uiAspectRatioConstraint3.AspectType = Enum.AspectType.ScaleWithParentSize
                TweenService:Create(uiAspectRatioConstraint3, tweenInfo, {AspectRatio = 7.65}):Play()
                uiCorner15.CornerRadius = UDim.new(0, 2)
                uiCorner15.Parent = frame15
                imageLabel5.Name = "DropShadow"
                imageLabel5.Parent = frame15
                imageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
                imageLabel5.BackgroundTransparency = 1
                imageLabel5.BorderSizePixel = 0
                imageLabel5.Position = UDim2.new(0.5, 0, 0.5, 0)
                imageLabel5.Size = UDim2.new(1, 20, 1, 20)
                imageLabel5.ZIndex = 16
                imageLabel5.Image = "rbxassetid://6015897843"
                imageLabel5.ImageColor3 = Color3.fromRGB(0, 0, 0)
                imageLabel5.ImageTransparency = 0.6
                imageLabel5.ScaleType = Enum.ScaleType.Slice
                imageLabel5.SliceCenter = Rect.new(49, 49, 450, 450)
                textLabel6.Name = "TextInt"
                textLabel6.Parent = frame15
                textLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.BackgroundTransparency = 1
                textLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel6.BorderSizePixel = 0
                textLabel6.Position = UDim2.new(0.5, 0, 0.5, 0)
                textLabel6.Size = UDim2.new(1, 0, 0.479999989, 0)
                textLabel6.ZIndex = 18
                textLabel6.Font = Enum.Font.GothamBold
                textLabel6.Text = v6.Title
                textLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.TextScaled = true
                textLabel6.TextSize = 14
                textLabel6.TextWrapped = true
                textLabel6.TextTransparency = 0.25
                uiGradient13.Rotation = 90

                uiGradient13.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient13.Parent = textLabel6
                textButton2.Name = "Button"
                textButton2.Parent = frame15
                textButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textButton2.BackgroundTransparency = 1
                textButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.BorderSizePixel = 0
                textButton2.Size = UDim2.new(1, 0, 1, 0)
                textButton2.ZIndex = 15
                textButton2.Font = Enum.Font.SourceSans
                textButton2.Text = ""
                textButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.TextSize = 14
                textButton2.TextTransparency = 1
                uiStroke2.Transparency = 0.92
                uiStroke2.Color = Color3.fromRGB(255, 255, 255)
                uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                uiStroke2.Parent = frame15

                textButton2.MouseEnter:Connect(function()
                    TweenService:Create(imageLabel5, TweenInfo.new(0.2), {ImageTransparency = 0.35}):Play()
                    TweenService:Create(textLabel6, TweenInfo.new(0.2), {TextTransparency = 0}):Play()
                end)

                textButton2.MouseLeave:Connect(function()
                    TweenService:Create(imageLabel5, TweenInfo.new(0.2), {ImageTransparency = 0.6}):Play()
                    TweenService:Create(textLabel6, TweenInfo.new(0.2), {TextTransparency = 0.25}):Play()
                end)

                textButton2.MouseButton1Click:Connect(function()
                    task.spawn(v6.Callback)
                end)

                return {
                    Visible = function(visible)
                        frame15.Visible = visible
                    end,
                    Fire = v6.Callback,
                }
            end

            tbl4.NewKeybind = function(arg6, arg7)
                local v6 = fn(arg7, {
                    Title = "Keybind",
                    Callback = function() end,
                    Default = Enum.KeyCode.E,
                })

                local bindableEvent = Instance.new("BindableEvent", frame12)
                local frame15 = Instance.new("Frame")
                local uiAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
                local textLabel6 = Instance.new("TextLabel")
                local uiGradient13 = Instance.new("UIGradient")
                local textButton2 = Instance.new("TextButton")
                local uiStroke2 = Instance.new("UIStroke")
                local frame16 = Instance.new("Frame")
                local uiCorner15 = Instance.new("UICorner")
                local uiStroke3 = Instance.new("UIStroke")
                local textLabel7 = Instance.new("TextLabel")
                local uiCorner16 = Instance.new("UICorner")
                bindableEvent.Name = tostring(v6.Title)
                frame15.Name = "FunctionKeybind"
                frame15.Parent = frame12
                frame15.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
                frame15.BackgroundTransparency = 0.8
                frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame15.BorderSizePixel = 0
                frame15.Size = UDim2.new(0.949999988, 0, 0.5, 0)
                frame15.ZIndex = 17
                uiAspectRatioConstraint3.Parent = frame15
                uiAspectRatioConstraint3.AspectRatio = 8
                uiAspectRatioConstraint3.AspectType = Enum.AspectType.ScaleWithParentSize
                textLabel6.Name = "TextInt"
                textLabel6.Parent = frame15
                textLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.BackgroundTransparency = 1
                textLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel6.BorderSizePixel = 0
                textLabel6.Position = UDim2.new(0.5, 0, 0.5, 0)
                textLabel6.Size = UDim2.new(0.949999988, 0, 0.479999989, 0)
                textLabel6.ZIndex = 18
                textLabel6.Font = Enum.Font.GothamBold
                textLabel6.Text = v6.Title
                textLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.TextScaled = true
                textLabel6.TextSize = 14
                textLabel6.TextTransparency = 0.25
                textLabel6.TextWrapped = true
                textLabel6.TextXAlignment = Enum.TextXAlignment.Left
                uiGradient13.Rotation = 90

                uiGradient13.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient13.Parent = textLabel6
                textButton2.Name = "Button"
                textButton2.Parent = frame15
                textButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textButton2.BackgroundTransparency = 1
                textButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.BorderSizePixel = 0
                textButton2.Size = UDim2.new(1, 0, 1, 0)
                textButton2.ZIndex = 15
                textButton2.Font = Enum.Font.SourceSans
                textButton2.Text = ""
                textButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.TextSize = 14
                textButton2.TextTransparency = 1
                uiStroke2.Transparency = 0.95
                uiStroke2.Color = Color3.fromRGB(255, 255, 255)
                uiStroke2.Parent = frame15
                frame16.Name = "System"
                frame16.Parent = frame15
                frame16.AnchorPoint = Vector2.new(1, 0.5)
                frame16.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BackgroundTransparency = 1
                frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BorderSizePixel = 0
                frame16.Position = UDim2.new(0.975000024, 0, 0.5, 0)
                frame16.Size = UDim2.new(0, 50, 0.600000024, 0)
                frame16.ZIndex = 18
                uiCorner15.CornerRadius = UDim.new(0.349999994, 0)
                uiCorner15.Parent = frame16
                uiStroke3.Transparency = 0.95
                uiStroke3.Color = Color3.fromRGB(255, 255, 255)
                uiStroke3.Parent = frame16
                textLabel7.Name = "Bindkey"
                textLabel7.Parent = frame16
                textLabel7.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel7.BackgroundTransparency = 1
                textLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel7.BorderSizePixel = 0
                textLabel7.Position = UDim2.new(0.5, 0, 0.5, 0)
                textLabel7.Size = UDim2.new(1, 0, 0.649999976, 0)
                textLabel7.Font = Enum.Font.GothamBold
                local stringForKeyCode = UserInputService:GetStringForKeyCode(v6.Default)
                local name = stringForKeyCode or v6.Default.Name
                textLabel7.Text = name
                textLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel7.TextScaled = true
                textLabel7.TextSize = 14
                textLabel7.TextTransparency = 0.5
                textLabel7.TextWrapped = true
                uiCorner16.CornerRadius = UDim.new(0, 2)
                uiCorner16.Parent = frame15
                local flag = false

                local function fn4(arg8)
                    local name2 = typeof(arg8) == "string" and arg8 or arg8.Name
                    textLabel7.Text = name2
                    local textSize = TextService:GetTextSize(textLabel7.Text, textLabel7.TextSize, textLabel7.Font, Vector2.new(math.huge, math.huge))
                    TweenService:Create(frame16, TweenInfo.new(0.2), {Size = UDim2.new(0, textSize.X + 2, 0.600000024, 0)}):Play()
                end

                fn4(v6.Default)

                textButton2.MouseButton1Click:Connect(function()
                    if flag then
                        return
                    end
                    flag = true
                    TweenService:Create(textLabel6, TweenInfo.new(0.1), {TextTransparency = 0}):Play()

                    local connection = UserInputService.InputBegan:Connect(function(input)
                        if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
                            bindableEvent:Fire(input.KeyCode)
                        end
                    end)

                    fn4("...")
                    local result2 = bindableEvent.Event:Wait()
                    TweenService:Create(textLabel6, TweenInfo.new(0.1), {TextTransparency = 0.25}):Play()
                    connection:Disconnect()
                    fn4(result2)
                    flag = false
                    v6.Callback(result2)
                end)

                return {
                    Visible = function(visible)
                        frame15.Visible = visible
                    end,
                    Value = function(arg8)
                        fn4(arg8)
                        v6.Callback(arg8)
                    end,
                }
            end

            tbl4.NewSlider = function(arg6, arg7)
                local v6 = fn(arg7, {
                    Title = "Slider",
                    Min = 0,
                    Max = 100,
                    Default = 50,
                    Step = 1,
                    Suffix = "value",
                    Callback = function() end,
                })

                local function fn4(arg8, arg9, arg10)
                    if arg10 == "value" then
                        return tostring(arg8)
                    end

                    if arg10 == "percent" then
                        return tostring(arg8) .. "%"
                    end

                    if type(arg10) == "string" and arg10 ~= "" then
                        return tostring(arg8) .. " " .. arg10
                    end
                    return tostring(arg8)
                end

                local frame15 = Instance.new("Frame")
                local uiAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
                local textLabel6 = Instance.new("TextLabel")
                local uiGradient13 = Instance.new("UIGradient")
                local uiStroke2 = Instance.new("UIStroke")
                local uiCorner15 = Instance.new("UICorner")
                local textBox = Instance.new("TextBox")
                local uiGradient14 = Instance.new("UIGradient")
                local frame16 = Instance.new("Frame")
                local uiCorner16 = Instance.new("UICorner")
                local frame17 = Instance.new("Frame")
                local uiCorner17 = Instance.new("UICorner")
                local uiStroke3 = Instance.new("UIStroke")
                frame15.Name = "FunctionSlider"
                frame15.Parent = frame12
                frame15.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
                frame15.BackgroundTransparency = 0.8
                frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame15.BorderSizePixel = 0
                frame15.Size = UDim2.new(0.949999988, 0, 0.5, 0)
                frame15.ZIndex = 17
                uiAspectRatioConstraint3.Parent = frame15
                uiAspectRatioConstraint3.AspectRatio = 6
                uiAspectRatioConstraint3.AspectType = Enum.AspectType.ScaleWithParentSize
                textLabel6.Name = "TextInt"
                textLabel6.Parent = frame15
                textLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.BackgroundTransparency = 1
                textLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel6.BorderSizePixel = 0
                textLabel6.Position = UDim2.new(0.5, 0, 0.25999999, 0)
                textLabel6.Size = UDim2.new(0.949999988, 0, 0.379999995, 0)
                textLabel6.ZIndex = 18
                textLabel6.Font = Enum.Font.GothamBold
                textLabel6.Text = v6.Title
                textLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.TextScaled = true
                textLabel6.TextSize = 14
                textLabel6.TextTransparency = 0.25
                textLabel6.TextWrapped = true
                textLabel6.TextXAlignment = Enum.TextXAlignment.Left
                uiGradient13.Rotation = 90

                uiGradient13.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient13.Parent = textLabel6
                uiStroke2.Transparency = 0.95
                uiStroke2.Color = Color3.fromRGB(255, 255, 255)
                uiStroke2.Parent = frame15
                uiCorner15.CornerRadius = UDim.new(0, 2)
                uiCorner15.Parent = frame15
                textBox.Name = "ValueText"
                textBox.Parent = frame15
                textBox.AnchorPoint = Vector2.new(0.5, 0.5)
                textBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textBox.BackgroundTransparency = 1
                textBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textBox.BorderSizePixel = 0
                textBox.Position = UDim2.new(0.5, 0, 0.25999999, 0)
                textBox.Size = UDim2.new(0.949999988, 0, 0.349999994, 0)
                textBox.ZIndex = 18
                textBox.Font = Enum.Font.GothamBold
                textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                textBox.TextScaled = true
                textBox.TextSize = 14
                textBox.TextTransparency = 0.5
                textBox.TextWrapped = true
                textBox.TextXAlignment = Enum.TextXAlignment.Right
                textBox.ClearTextOnFocus = false
                local match = tostring(v6.Step):match("%.(%d+)")
                local n = match and #match or 0
                local v7 = n

                local function fn5(arg8)
                    if math.abs(arg8 - v6.Max) < 1e-06 then
                        return fn4(tostring(v6.Max), v6.Max, v6.Suffix)
                    end
                    return fn4(string.format("%." .. v7 .. "f", arg8), v6.Max, v6.Suffix)
                end

                textBox.Text = fn5(fn4(string.format("%." .. v7 .. "f", v6.Default), v6.Max, v6.Suffix))
                uiGradient14.Rotation = 90

                uiGradient14.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient14.Parent = textBox
                frame16.Name = "MFrame"
                frame16.Parent = frame15
                frame16.AnchorPoint = Vector2.new(0.5, 0.5)
                frame16.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BackgroundTransparency = 0.8
                frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BorderSizePixel = 0
                frame16.ClipsDescendants = true
                frame16.Position = UDim2.new(0.5, 0, 0.75, 0)
                frame16.Size = UDim2.new(0.949999988, 0, 0.289999992, 0)
                frame16.ZIndex = 18
                uiCorner16.CornerRadius = UDim.new(0, 2)
                uiCorner16.Parent = frame16
                frame17.Name = "TFrame"
                frame17.Parent = frame16
                frame17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                frame17.BackgroundTransparency = 0.5
                frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame17.BorderSizePixel = 0
                frame17.Size = UDim2.new(v6.Default / v6.Max, 0, 1, 0)
                frame17.ZIndex = 17
                uiCorner17.CornerRadius = UDim.new(0, 2)
                uiCorner17.Parent = frame17
                uiStroke3.Transparency = 0.975
                uiStroke3.Color = Color3.fromRGB(255, 255, 255)
                uiStroke3.Parent = frame16

                local function fn6(arg8, arg9)
                    return math.floor((arg8 - v6.Min) / arg9 + 0.5) * arg9 + v6.Min
                end

                local flag = false

                local function fn7(arg8)
                    local n2 = math.clamp((arg8.Position.X - frame16.AbsolutePosition.X) / frame16.AbsoluteSize.X, 0, 1)
                    local v8 = fn6((v6.Max - v6.Min) * n2 + v6.Min, v6.Step)
                    local n3 = math.clamp(v8, v6.Min, v6.Max)
                    local udim2 = UDim2.fromScale((n3 - v6.Min) / (v6.Max - v6.Min), 1)
                    textBox.Text = fn5(n3)
                    TweenService:Create(frame17, TweenInfo.new(0.1), {Size = udim2}):Play()
                    v6.Callback(n3)
                end

                textBox.Focused:Connect(function()
                    textBox.Text = ""
                end)

                textBox.FocusLost:Connect(function(enterPressed)
                    if enterPressed then
                        local num = tonumber(textBox.Text:match("[0-9%.]+"))

                        if num then
                            local v8 = fn6(num, v6.Step)
                            local n2 = math.clamp(v8, v6.Min, v6.Max)
                            textBox.Text = fn4(string.format("%." .. v7 .. "f", n2), v6.Max, v6.Suffix)
                            frame17.Size = UDim2.new(n2 / v6.Max, 0, 1, 0)
                            v6.Callback(n2)
                        else
                            local v8 = fn6(v6.Default, v6.Step)
                            textBox.Text = fn4(string.format("%." .. v7 .. "f", v8), v6.Max, v6.Suffix)
                        end
                    end
                end)

                frame16.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        flag = true
                        fn7(input)
                        TweenService:Create(textLabel6, TweenInfo.new(0.1), {TextTransparency = 0}):Play()
                    end
                end)

                frame16.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        flag = false
                        TweenService:Create(textLabel6, TweenInfo.new(0.1), {TextTransparency = 0.3}):Play()
                    end
                end)

                UserInputService.InputChanged:Connect(function(input)
                    if flag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        fn7(input)
                    end
                end)

                return {
                    Visible = function(visible)
                        frame15.Visible = visible
                    end,
                    Value = function(arg8)
                        local v8 = fn6(arg8, v6.Step)
                        local v9 = fn4(string.format("%." .. v7 .. "f", v8), v6.Max, v6.Suffix)
                        frame17.Size = UDim2.new(v8 / v6.Max, 0, 1, 0)
                        textBox.Text = v9
                        v6.Callback(v8)
                    end,
                }
            end

            tbl4.NewDropdown = function(arg6, arg7)
                local v6 = fn(arg7, {
                    Title = "Dropdown",
                    Data = {"One", "Two", "Three", "Four"},
                    Default = "Two",
                    Callback = function(arg8) end,
                })

                local frame15 = Instance.new("Frame")
                local uiAspectRatioConstraint3 = Instance.new("UIAspectRatioConstraint")
                local textLabel6 = Instance.new("TextLabel")
                local uiGradient13 = Instance.new("UIGradient")
                local uiStroke2 = Instance.new("UIStroke")
                local uiCorner15 = Instance.new("UICorner")
                local frame16 = Instance.new("Frame")
                local uiCorner16 = Instance.new("UICorner")
                local uiStroke3 = Instance.new("UIStroke")
                local textLabel7 = Instance.new("TextLabel")
                local uiGradient14 = Instance.new("UIGradient")
                local textButton2 = Instance.new("TextButton")
                frame15.Name = "FunctionDropdown"
                frame15.Parent = frame12
                frame15.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
                frame15.BackgroundTransparency = 0.8
                frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame15.BorderSizePixel = 0
                frame15.Size = UDim2.new(0.949999988, 0, 0.5, 0)
                frame15.ZIndex = 17
                uiAspectRatioConstraint3.Parent = frame15
                uiAspectRatioConstraint3.AspectRatio = 5
                uiAspectRatioConstraint3.AspectType = Enum.AspectType.ScaleWithParentSize
                textLabel6.Name = "TextInt"
                textLabel6.Parent = frame15
                textLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.BackgroundTransparency = 1
                textLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel6.BorderSizePixel = 0
                textLabel6.Position = UDim2.new(0.5, 0, 0.200000003, 0)
                textLabel6.Size = UDim2.new(0.949999988, 0, 0.319999993, 0)
                textLabel6.ZIndex = 18
                textLabel6.Font = Enum.Font.GothamBold
                textLabel6.Text = v6.Title
                textLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel6.TextScaled = true
                textLabel6.TextSize = 14
                textLabel6.TextTransparency = 0.25
                textLabel6.TextWrapped = true
                textLabel6.TextXAlignment = Enum.TextXAlignment.Left
                uiGradient13.Rotation = 90

                uiGradient13.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient13.Parent = textLabel6
                uiStroke2.Transparency = 0.95
                uiStroke2.Color = Color3.fromRGB(255, 255, 255)
                uiStroke2.Parent = frame15
                uiCorner15.CornerRadius = UDim.new(0, 2)
                uiCorner15.Parent = frame15
                frame16.Name = "MFrame"
                frame16.Parent = frame15
                frame16.AnchorPoint = Vector2.new(0.5, 0.5)
                frame16.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BackgroundTransparency = 0.8
                frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
                frame16.BorderSizePixel = 0
                frame16.ClipsDescendants = true
                frame16.Position = UDim2.new(0.5, 0, 0.699999988, 0)
                frame16.Size = UDim2.new(0.949999988, 0, 0.375, 0)
                frame16.ZIndex = 18
                uiCorner16.CornerRadius = UDim.new(0, 2)
                uiCorner16.Parent = frame16
                uiStroke3.Transparency = 0.975
                uiStroke3.Color = Color3.fromRGB(255, 255, 255)
                uiStroke3.Parent = frame16
                textLabel7.Name = "ValueText"
                textLabel7.Parent = frame16
                textLabel7.AnchorPoint = Vector2.new(0.5, 0.5)
                textLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textLabel7.BackgroundTransparency = 1
                textLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textLabel7.BorderSizePixel = 0
                textLabel7.Position = UDim2.new(0.5, 0, 0.5, 0)
                textLabel7.Size = UDim2.new(1, 0, 0.800000012, 0)
                textLabel7.ZIndex = 18
                textLabel7.Font = Enum.Font.GothamBold
                local default = v6.Default
                local text = default or "NONE"
                textLabel7.Text = text
                textLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
                textLabel7.TextScaled = true
                textLabel7.TextSize = 14
                textLabel7.TextTransparency = 0.5
                textLabel7.TextWrapped = true

                frame16.MouseEnter:Connect(function()
                    TweenService:Create(textLabel7, TweenInfo.new(0.3), {TextTransparency = 0.1}):Play()
                end)

                frame16.MouseLeave:Connect(function()
                    TweenService:Create(textLabel7, TweenInfo.new(0.3), {TextTransparency = 0.5}):Play()
                end)

                uiGradient14.Rotation = 90

                uiGradient14.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.84, 0.25),
                    NumberSequenceKeypoint.new(1, 1),
                })

                uiGradient14.Parent = textLabel7
                textButton2.Name = "Button"
                textButton2.Parent = frame15
                textButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                textButton2.BackgroundTransparency = 1
                textButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.BorderSizePixel = 0
                textButton2.Size = UDim2.new(1, 0, 1, 0)
                textButton2.ZIndex = 25
                textButton2.Font = Enum.Font.SourceSans
                textButton2.Text = ""
                textButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
                textButton2.TextSize = 14
                textButton2.TextTransparency = 1

                local function fn4(default2)
                    v6.Default = default2
                    textLabel7.Text = tostring(default2)
                    v6.Callback(default2)
                    tbl2.Dropdown:Close()
                end

                textButton2.MouseButton1Click:Connect(function()
                    tbl2.Dropdown:Setup(frame16)
                    tbl2.Dropdown:Open(v6.Data, v6.Default, fn4)
                end)

                return {
                    Visible = function(visible)
                        frame15.Visible = visible
                    end,
                    Value = function(arg8)
                        textLabel7.Text = tostring(arg8)
                        v6.Callback(arg8)
                    end,
                    Open = function(arg8)
                        tbl2.Dropdown:Setup(frame16)
                        tbl2.Dropdown:Open(v6.Data, v6.Default, fn4)
                    end,
                    Close = function(arg8)
                        tbl2.Dropdown:Close()
                    end,
                }
            end

            return tbl4
        end

        return tbl3
    end

    local flag = nil
    local position = nil
    local position2 = nil

    local function fn3(arg2)
        tbl2.ElBlurUI.Update()
        local n = arg2.Position - position
        local udim2 = UDim2.new(position2.X.Scale, position2.X.Offset + n.X, position2.Y.Scale, position2.Y.Offset + n.Y)
        game:GetService("TweenService"):Create(frame, TweenInfo.new(0.1), {Position = udim2}):Play()
    end

    frame8.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            flag = true
            position = input.Position
            position2 = frame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    flag = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and flag then
            fn3(input)
        end
    end)

    return tbl2
end

tbl.NewAuth = function(arg)
    local v3 = fn(arg, {
        Title = "Nothing $ KEY SYSTEM",
        GetKey = function()
            return "https://example.com"
        end,
        Auth = function(arg2)
            if arg2 == "1 or 1" then
                return arg2
            end
        end,
        Freeze = false,
    })

    if v3.Auth and debug.info(v3.Auth, "s") == "[C]" then
        if error then
            error("Error C")
        end

        return
    end

    if v3.GetKey and debug.info(v3.GetKey, "s") == "[C]" then
        if error then
            error("Error C")
        end

        return
    end

    local screenGui = Instance.new("ScreenGui")
    local bindableEvent = Instance.new("BindableEvent")
    local frame = Instance.new("Frame")
    local frame2 = Instance.new("Frame")
    local frame3 = Instance.new("Frame")
    local uiCorner = Instance.new("UICorner")
    local uiGradient = Instance.new("UIGradient")
    local uiCorner2 = Instance.new("UICorner")
    local textButton = Instance.new("TextButton")
    local uiCorner3 = Instance.new("UICorner")
    local imageLabel = Instance.new("ImageLabel")
    local uiStroke = Instance.new("UIStroke")
    local textBox = Instance.new("TextBox")
    local uiCorner4 = Instance.new("UICorner")
    local imageLabel2 = Instance.new("ImageLabel")
    local uiStroke2 = Instance.new("UIStroke")
    local textButton2 = Instance.new("TextButton")
    local uiCorner5 = Instance.new("UICorner")
    local imageLabel3 = Instance.new("ImageLabel")
    local uiStroke3 = Instance.new("UIStroke")
    local imageLabel4 = Instance.new("ImageLabel")
    local textLabel = Instance.new("TextLabel")
    local uiGradient2 = Instance.new("UIGradient")
    local uiCorner6 = Instance.new("UICorner")
    screenGui.Parent = hui
    screenGui.IgnoreGuiInset = true
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    screenGui.Name = game:GetService("HttpService"):GenerateGUID(false) .. tostring(tick())
    frame.Name = "Auth"
    frame.Parent = screenGui
    frame.Active = true
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
    frame.BackgroundTransparency = 1
    frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame.BorderSizePixel = 0
    frame.ClipsDescendants = true
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.Size = UDim2.new(0.100000001, 245, 0.100000001, 115)
    frame2.Name = "MainFrame"
    frame2.Parent = frame
    frame2.Active = true
    frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame2.BackgroundTransparency = 0.5
    frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame2.BorderSizePixel = 0
    frame2.Position = UDim2.new(0.5, 0, -1.5, 0)
    frame2.Size = UDim2.new(0.8, 0, 0.8, 0)

    TweenService:Create(frame2, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 1, 0),
    }):Play()

    frame3.Name = "BlockFrame"
    frame3.Parent = frame2
    frame3.AnchorPoint = Vector2.new(0.5, 0.5)
    frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    frame3.BackgroundTransparency = 0.8
    frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    frame3.BorderSizePixel = 0
    frame3.Position = UDim2.new(0.5, 0, 0.150000006, 0)
    frame3.Size = UDim2.new(1, 0, 0, 1)
    frame3.ZIndex = 3
    uiCorner.CornerRadius = UDim.new(0.5, 0)
    uiCorner.Parent = frame3

    uiGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.05, 0),
        NumberSequenceKeypoint.new(0.96, 0),
        NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient.Parent = frame3
    uiCorner2.CornerRadius = UDim.new(0, 7)
    uiCorner2.Parent = frame2
    textButton.Name = "Button2"
    textButton.Parent = frame2
    textButton.AnchorPoint = Vector2.new(0.5, 0.5)
    textButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    textButton.BackgroundTransparency = 0.5
    textButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    textButton.BorderSizePixel = 0
    textButton.Position = UDim2.new(0.75, 0, 0.649999976, 0)
    textButton.Size = UDim2.new(0.447547048, 0, 0.155089319, 0)
    textButton.ZIndex = 3
    textButton.Font = Enum.Font.GothamBold
    textButton.Text = "ACTIVATE"
    textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    textButton.TextSize = 14
    uiCorner3.CornerRadius = UDim.new(0, 2)
    uiCorner3.Parent = textButton
    imageLabel.Name = "DropShadow"
    imageLabel.Parent = textButton
    imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel.BackgroundTransparency = 1
    imageLabel.BorderSizePixel = 0
    imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    imageLabel.Size = UDim2.new(1, 37, 1, 37)
    imageLabel.Image = "rbxassetid://6015897843"
    imageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
    imageLabel.ImageTransparency = 0.6
    imageLabel.ScaleType = Enum.ScaleType.Slice
    imageLabel.SliceCenter = Rect.new(49, 49, 450, 450)
    uiStroke.Transparency = 1
    uiStroke.Color = Color3.fromRGB(255, 255, 255)
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Parent = textButton
    TweenService:Create(uiStroke, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Transparency = 0.9}):Play()
    textBox.Parent = frame2
    textBox.AnchorPoint = Vector2.new(0.5, 0.5)
    textBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    textBox.BackgroundTransparency = 0.5
    textBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
    textBox.BorderSizePixel = 0
    textBox.Position = UDim2.new(0.5, 0, 0.300000012, 0)
    textBox.Size = UDim2.new(0.800000012, 0, 0.115000002, 0)
    textBox.ZIndex = 2
    textBox.ClearTextOnFocus = false
    textBox.Font = Enum.Font.Unknown
    textBox.PlaceholderText = "ENTER KEY"
    textBox.Text = ""
    textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    textBox.TextSize = 10
    textBox.TextTransparency = 0.25
    textBox.TextWrapped = true
    uiCorner4.CornerRadius = UDim.new(0, 2)
    uiCorner4.Parent = textBox
    imageLabel2.Name = "DropShadow"
    imageLabel2.Parent = textBox
    imageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel2.BackgroundTransparency = 1
    imageLabel2.BorderSizePixel = 0
    imageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
    imageLabel2.Size = UDim2.new(1, 37, 1, 37)
    imageLabel2.Image = "rbxassetid://6015897843"
    imageLabel2.ImageColor3 = Color3.fromRGB(0, 0, 0)
    imageLabel2.ImageTransparency = 0.6
    imageLabel2.ScaleType = Enum.ScaleType.Slice
    imageLabel2.SliceCenter = Rect.new(49, 49, 450, 450)
    uiStroke2.Transparency = 1
    uiStroke2.Color = Color3.fromRGB(255, 255, 255)
    uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke2.Parent = textBox
    TweenService:Create(uiStroke2, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Transparency = 0.9}):Play()
    textButton2.Name = "Button1"
    textButton2.Parent = frame2
    textButton2.AnchorPoint = Vector2.new(0.5, 0.5)
    textButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    textButton2.BackgroundTransparency = 0.5
    textButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    textButton2.BorderSizePixel = 0
    textButton2.Position = UDim2.new(0.25, 0, 0.649999976, 0)
    textButton2.Size = UDim2.new(0.447547048, 0, 0.155089319, 0)
    textButton2.ZIndex = 3
    textButton2.Font = Enum.Font.GothamBold
    textButton2.Text = "GET KEY"
    textButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    textButton2.TextSize = 14
    uiCorner5.CornerRadius = UDim.new(0, 2)
    uiCorner5.Parent = textButton2
    imageLabel3.Name = "DropShadow"
    imageLabel3.Parent = textButton2
    imageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel3.BackgroundTransparency = 1
    imageLabel3.BorderSizePixel = 0
    imageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
    imageLabel3.Size = UDim2.new(1, 37, 1, 37)
    imageLabel3.Image = "rbxassetid://6015897843"
    imageLabel3.ImageColor3 = Color3.fromRGB(0, 0, 0)
    imageLabel3.ImageTransparency = 0.6
    imageLabel3.ScaleType = Enum.ScaleType.Slice
    imageLabel3.SliceCenter = Rect.new(49, 49, 450, 450)
    uiStroke3.Transparency = 1
    uiStroke3.Color = Color3.fromRGB(255, 255, 255)
    uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke3.Parent = textButton2
    TweenService:Create(uiStroke3, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Transparency = 0.9}):Play()
    imageLabel4.Name = "MainDropShadow"
    imageLabel4.Parent = frame2
    imageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel4.BackgroundTransparency = 1
    imageLabel4.BorderSizePixel = 0
    imageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
    imageLabel4.Rotation = 0.0001
    imageLabel4.Size = UDim2.new(1, 47, 1, 47)
    imageLabel4.ZIndex = 0
    imageLabel4.Image = "rbxassetid://6015897843"
    imageLabel4.ImageColor3 = Color3.fromRGB(0, 0, 0)
    imageLabel4.ImageTransparency = 1
    imageLabel4.ScaleType = Enum.ScaleType.Slice
    imageLabel4.SliceCenter = Rect.new(49, 49, 450, 450)
    TweenService:Create(imageLabel4, TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {ImageTransparency = 0.6}):Play()
    textLabel.Name = "Title"
    textLabel.Parent = frame2
    textLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.BackgroundTransparency = 1
    textLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    textLabel.BorderSizePixel = 0
    textLabel.Position = UDim2.new(0.0250000004, 0, 0.0350000001, 0)
    textLabel.Size = UDim2.new(0.899999976, 0, 0.075000003, 0)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.Text = v3.Title
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextScaled = true
    textLabel.TextSize = 14
    textLabel.TextWrapped = true
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    uiGradient2.Rotation = 90

    uiGradient2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.75, 0.27),
        NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient2.Parent = textLabel
    uiCorner6.CornerRadius = UDim.new(0, 7)
    uiCorner6.Parent = frame2
    local str2 = tostring(math.random(1, 100)) .. tostring(math.random(1, 100)) .. tostring(math.random(1, 100)) .. tostring(math.random(1, 100)) .. tostring(math.random(1, 100)) .. tostring(math.random(1, 100)) .. tostring(tick()):reverse()

    textButton2.MouseButton1Click:Connect(function()
        local v4 = v3.GetKey()

        if v4 and typeof(v4) == "string" then
            local toclipboard = getfenv().toclipboard
            local setclipboard = toclipboard or getfenv().setclipboard or getfenv().print
            setclipboard(v4)
        end
    end)

    textButton.MouseButton1Click:Connect(function()
        if v3.Auth(textBox.Text) then
            textBox.Text = "*/*/*/*/*/*/*/*/*/*/*/*/*/*"
            bindableEvent:Fire(str2)
        else
            textBox.Text = ""
        end
    end)

    if v3.Freeze then
        while screenGui do
            task.wait()
            if bindableEvent.Event:Wait() == str2 then
                break
            end
        end
    end

    return {
        Close = function()
            TweenService:Create(imageLabel4, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {ImageTransparency = 1}):Play()
            TweenService:Create(frame2, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Size = UDim2.new(0.8, 0, 0.8, 0)}):Play()

            task.delay(1, function()
                TweenService:Create(frame2, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
                    Position = UDim2.new(0.5, 0, 1.5, 0),
                    Size = UDim2.new(0.8, 0, 0.8, 0),
                }):Play()

                task.delay(1.2, function()
                    screenGui:Destroy()
                end)
            end)
        end,
    }
end

tbl.Notification = function()
    local notification = hui:FindFirstChild("Notification")
    local screenGui = notification or Instance.new("ScreenGui")
    screenGui.Name = "Notification"
    screenGui.Parent = hui
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    screenGui.IgnoreGuiInset = true
    local notificationFrame = screenGui:FindFirstChild("NotificationFrame")
    local frame = notificationFrame or Instance.new("Frame")
    frame.Name = "NotificationFrame"
    frame.Parent = screenGui
    frame.AnchorPoint = Vector2.new(1, 1)
    frame.BackgroundTransparency = 1
    frame.Position = UDim2.new(1, -20, 1, -20)
    frame.Size = UDim2.new(0, 320, 0, 400)
    frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
    local uiListLayout = frame:FindFirstChildOfClass("UIListLayout")
    local uiListLayout2 = uiListLayout or Instance.new("UIListLayout")
    uiListLayout2.Parent = frame
    uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout2.VerticalAlignment = Enum.VerticalAlignment.Bottom
    uiListLayout2.Padding = UDim.new(0, 8)

    return {
        new = function(arg)
            local v3 = fn(arg, {
                Title = "Notification",
                Description = "Description",
                Duration = 3,
                Icon = "rbxassetid://7733993369",
            })

            local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            local frame2 = Instance.new("Frame")
            local uiCorner = Instance.new("UICorner")
            local imageLabel = Instance.new("ImageLabel")
            local textLabel = Instance.new("TextLabel")
            local textLabel2 = Instance.new("TextLabel")
            frame2.Parent = frame
            frame2.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
            frame2.BackgroundTransparency = 0.2
            frame2.Size = UDim2.new(1, 0, 0, 60)
            frame2.AutomaticSize = Enum.AutomaticSize.Y
            frame2.ZIndex = 100
            frame2.LayoutOrder = os.time()
            uiCorner.CornerRadius = UDim.new(0, 6)
            uiCorner.Parent = frame2
            imageLabel.Parent = frame2
            imageLabel.BackgroundTransparency = 1
            imageLabel.Position = UDim2.new(0, 10, 0, 10)
            imageLabel.Size = UDim2.new(0, 40, 0, 40)
            imageLabel.Image = v3.Icon
            imageLabel.ZIndex = 101
            textLabel.Parent = frame2
            textLabel.BackgroundTransparency = 1
            textLabel.Position = UDim2.new(0, 60, 0, 8)
            textLabel.Size = UDim2.new(1, -70, 0, 20)
            textLabel.Font = Enum.Font.GothamBold
            textLabel.Text = v3.Title
            textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel.TextSize = 16
            textLabel.TextXAlignment = Enum.TextXAlignment.Left
            textLabel.ZIndex = 101
            textLabel2.Parent = frame2
            textLabel2.BackgroundTransparency = 1
            textLabel2.Position = UDim2.new(0, 60, 0, 28)
            textLabel2.Size = UDim2.new(1, -70, 0, 24)
            textLabel2.Font = Enum.Font.Gotham
            textLabel2.Text = v3.Description
            textLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
            textLabel2.TextSize = 13
            textLabel2.TextXAlignment = Enum.TextXAlignment.Left
            textLabel2.TextYAlignment = Enum.TextYAlignment.Top
            textLabel2.ZIndex = 101
            frame2.BackgroundTransparency = 1
            imageLabel.ImageTransparency = 1
            textLabel.TextTransparency = 1
            textLabel2.TextTransparency = 1
            TweenService:Create(frame2, tweenInfo, {BackgroundTransparency = 0.2}):Play()
            TweenService:Create(imageLabel, tweenInfo, {ImageTransparency = 0}):Play()
            TweenService:Create(textLabel, tweenInfo, {TextTransparency = 0}):Play()
            TweenService:Create(textLabel2, tweenInfo, {TextTransparency = 0.1}):Play()

            task.delay(v3.Duration, function()
                TweenService:Create(frame2, tweenInfo, {BackgroundTransparency = 1}):Play()
                TweenService:Create(imageLabel, tweenInfo, {ImageTransparency = 1}):Play()
                TweenService:Create(textLabel, tweenInfo, {TextTransparency = 1}):Play()
                TweenService:Create(textLabel2, tweenInfo, {TextTransparency = 1}):Play()
                task.wait(0.4)
                frame2:Destroy()
            end)
        end,
    }
end

if str == "hoop_heroes" then
    warn(str)
    local flag = false
    local flag2 = false
    local n = 1
    local localPlayer2 = game.Players.LocalPlayer
    local RunService = game:GetService("RunService")

    local function fn2(arg, arg2)
        local flag3

        if flag2 then
            flag3 = false
        else
            flag3 = true
        end

        flag2 = flag3

        if flag2 then
            local character = arg.Character
            local humanoid = character and character:FindFirstChildWhichIsA("Humanoid")

            while flag2 and character and humanoid and humanoid.Parent do
                local result2 = RunService.Heartbeat:Wait()

                if humanoid.MoveDirection.Magnitude > 0 then
                    local num = arg2 and tonumber(arg2) or n

                    if num > 0 then
                        character:TranslateBy(humanoid.MoveDirection * num * result2 * 32)
                    end
                end
            end
        end
    end

    local v3 = tbl.new({
        Title = "xens skid Hub",
        Description = "Welcome, " .. game.Players.LocalPlayer.Name,
        Logo = "http://www.roblox.com/asset/?id=130354021852199",
        Keybind = Enum.KeyCode.RightControl,
        Size = UDim2.new(0, 450, 0, 350),
    })

    v3:NewTab({Title = "Shooting", Icon = "target"}):NewSection({Title = "", Position = "Left"}):NewToggle({
        Title = "Auto Release",
        Default = false,
        Callback = function(arg)
            flag = arg
        end,
    })

    local v4 = v3:NewTab({Title = "Physics", Icon = ""}):NewSection({Title = "", Position = "Left"})

    v4:NewToggle({
        Title = "Walkspeed",
        Default = false,
        Callback = function(arg)
            fn2(localPlayer2, n)
        end,
    })

    v4:NewSlider({
        Title = "Value",
        Min = 0,
        Max = 5,
        Default = 1,
        Step = 0.01,
        Suffix = "value",
        Callback = function(arg)
            n = arg
        end,
    })

    local bar = game.Players.LocalPlayer.Character:WaitForChild("ShotMeterUI"):WaitForChild("Meter"):WaitForChild("Bar")

    RunService.Heartbeat:Connect(function()
        if not localPlayer2.Character or not flag then
            return
        end
        local attribute = localPlayer2.Character:GetAttribute("Action")

        if attribute == "Shooting" and bar.Position.Y.Scale >= 1e-05 and bar.Position.Y.Scale <= 0.2 then
            game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Server"):WaitForChild("Action"):FireServer(unpack({"Shoot", {Shoot = false}}))
            localPlayer2.Character:SetAttribute("Action", "")
        elseif attribute == "Dunking" and bar.Position.Y.Scale >= 1e-05 and bar.Position.Y.Scale <= 0.2 then
            game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Server"):WaitForChild("Action"):FireServer(unpack({"Dunk", {Release = true}}))
            localPlayer2.Character:SetAttribute("Action", "")
        end
    end)
elseif str == "hoopz" then
    localPlayer:SetAttribute("MobileCursor", true)
    localPlayer.PlayerGui.NotificationUI:Destroy()
    local v3 = next
    local children, v4 = game.Players.LocalPlayer.PlayerGui.PowerUI:GetChildren()

    for k, v5 in v3, children, v4 do
        if v5.Name:lower():find("cursor") then
            v5:Destroy()
        end
    end

    local attribute = localPlayer:GetAttribute("Device")
    localPlayer:GetAttribute("GamepadConnected")

    local tbl2 = {
        Aimbot = false,
        AimbotKeybind = Enum.KeyCode.X,
        AimbotType = "Low",
        AimbotMethod = "Controller",
        ShotDelay = 0.32,
        WalkSpeed = 0,
        AutoGuard = false,
        AutoGuardBallCheck = false,
        AutoGuardOffset = 3,
        AutoGuardPrediction = 1.5,
        AutoGuardKeybind = Enum.KeyCode.Z,
        BallMagnet = false,
        BallMagnetStrength = 0,
        BallReach = false,
        BallReachStrength = 0,
        AntiDrop = false,
    }

    local v5 = tbl.new({
        Title = "xen skid Hub",
        Description = "Welcome, " .. game.Players.LocalPlayer.Name,
        Logo = "http://www.roblox.com/asset/?id=130354021852199",
        Keybind = Enum.KeyCode.RightControl,
        Size = UDim2.new(0, 450, 0, 350),
    })

    local v6 = v5:NewTab({Title = "Shooting", Icon = "target"}):NewSection({Title = "", Position = "Left"})
    local v7 = v5:NewTab({Title = "Physics", Icon = "target"})
    local v8 = v5:NewTab({Title = "Settings", Icon = "target"})

    if not identifyexecutor():lower():find("xeno") and not identifyexecutor():lower():find("solara") then
        local v9 = v7:NewSection({Title = "", Position = "Left"})

        v9:NewToggle({
            Title = "Ball Magnet",
            Default = tbl2.BallMagnet,
            Callback = function(ballMagnet)
                tbl2.BallMagnet = ballMagnet
            end,
        })

        v9:NewSlider({
            Title = "Magnet Strength",
            Min = 0,
            Max = 50,
            Default = tbl2.BallMagnetStrength,
            Step = 1,
            Suffix = "value",
            Callback = function(ballMagnetStrength)
                tbl2.BallMagnetStrength = ballMagnetStrength
            end,
        })

        v9:NewToggle({
            Title = "Ball Reach",
            Default = tbl2.BallReach,
            Callback = function(ballReach)
                tbl2.BallReach = ballReach
            end,
        })

        v9:NewSlider({
            Title = "Reach Strength",
            Min = 0,
            Max = 10,
            Default = tbl2.BallReachStrength,
            Step = 1,
            Suffix = "value",
            Callback = function(ballReachStrength)
                tbl2.BallReachStrength = ballReachStrength
            end,
        })
    end

    local v9 = v7:NewSection({Title = "", Position = "Left"})

    v7:NewSection({Title = "", Position = "Left"}):NewToggle({
        Title = "Anti Drop",
        Default = tbl2.AntiDrop,
        Callback = function(antiDrop)
            tbl2.AntiDrop = antiDrop
        end,
    })

    local v10 = v7:NewSection({Title = "", Position = "Right"})

    local v11 = v10:NewToggle({
        Title = "Auto Guard",
        Default = tbl2.AutoGuard,
        Callback = function(autoGuard)
            tbl2.AutoGuard = autoGuard
        end,
    })

    if attribute == "Mobile" then
        v10:NewToggle({
            Title = "Mobile Button",
            Default = tbl2.AutoGuardMobileButton,
            Callback = function(autoGuardMobileButton)
                tbl2.AutoGuardMobileButton = autoGuardMobileButton
            end,
        })
    end

    local v12 = v8:NewSection({Title = "", Position = "Left"})
    local v13 = v8:NewSection({Title = "", Position = "Right"})

    v12:NewToggle({
        Title = "Controller",
        Default = game.Players.LocalPlayer:GetAttribute("GamepadConnected"),
        Callback = function(arg)
            if arg then
                game:GetService("VirtualInputManager"):HandleGamepadConnect(1234)
            else
                game:GetService("VirtualInputManager"):HandleGamepadDisconnect(1234)
            end
        end,
    })

    game.Players.PlayerRemoving:Connect(function(player)
        if player == game.Players.LocalPlayer then
            game:GetService("VirtualInputManager"):HandleGamepadDisconnect(1234)
        end
    end)

    game.Players.PlayerDisconnecting:Connect(function(arg)
        if arg == game.Players.LocalPlayer then
            game:GetService("VirtualInputManager"):HandleGamepadDisconnect(1234)
        end
    end)

    local screenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
    local imageButton = Instance.new("ImageButton", screenGui)

    task.spawn(function()
        while task.wait() do
            imageButton.Visible = tbl2.AutoGuardMobileButton
        end
    end)

    imageButton.Name = "Roblox"
    imageButton.AnchorPoint = Vector2.new(1, 0.5)
    imageButton.Position = UDim2.new(0.9, -10, 0.5, 0)
    imageButton.Size = UDim2.new(0, 60, 0, 60)
    imageButton.Image = "rbxassetid://10791872163"
    imageButton.ImageColor3 = Color3.fromRGB(191, 69, 89)
    imageButton.ImageRectOffset = Vector2.new(922, 550)
    imageButton.ImageRectSize = Vector2.new(78, 78)
    imageButton.SliceCenter = Rect.new(39, 39, 39, 39)
    imageButton.SliceScale = 1
    imageButton.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    imageButton.BackgroundTransparency = 1
    imageButton.BorderSizePixel = 0
    local uiPadding = Instance.new("UIPadding", imageButton)
    uiPadding.PaddingBottom = UDim.new(0.2, 0)
    uiPadding.PaddingLeft = UDim.new(0.1, 0)
    uiPadding.PaddingRight = UDim.new(0.1, 0)
    uiPadding.PaddingTop = UDim.new(0.2, 0)
    local textLabel = Instance.new("TextLabel", imageButton)
    textLabel.Text = "Guard"
    textLabel.BackgroundTransparency = 1
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.FontFace = Font.fromName("BuilderSans", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    textLabel.TextColor3 = Color3.fromRGB(191, 69, 89)
    textLabel.TextSize = 20

    imageButton.MouseButton1Click:Connect(function()
        if game.Players.LocalPlayer.Character:FindFirstChild("Basketball") then
            return
        end
        local autoGuard

        if tbl2.AutoGuard then
            autoGuard = false
        else
            autoGuard = true
        end

        tbl2.AutoGuard = autoGuard
        v11.SetValue(tbl2.AutoGuard)
        local new = tbl.Notification().new
        local tbl3 = {Title = "Auto Guard"}
        local autoGuard2 = tbl2.AutoGuard
        local description = autoGuard2 and "Enabled" or "Disabled"
        tbl3.Description = description
        tbl3.Duration = 2
        tbl3.Icon = "rbxassetid://10723415903"
        new(tbl3)
    end)

    v10:NewToggle({
        Title = "Ball Check",
        Default = tbl2.AutoGuardBallCheck,
        Callback = function(autoGuardBallCheck)
            tbl2.AutoGuardBallCheck = autoGuardBallCheck
        end,
    })

    v10:NewSlider({
        Title = "Offset",
        Min = 0,
        Max = 10,
        Default = tbl2.AutoGuardOffset,
        Step = 0.1,
        Suffix = "value",
        Callback = function(autoGuardOffset)
            tbl2.AutoGuardOffset = autoGuardOffset
        end,
    })

    v10:NewSlider({
        Title = "Prediction",
        Min = 0.5,
        Max = 3,
        Default = tbl2.AutoGuardPrediction,
        Step = 0.1,
        Suffix = "value",
        Callback = function(autoGuardPrediction)
            tbl2.AutoGuardPrediction = autoGuardPrediction
        end,
    })

    v10:NewKeybind({
        Title = "Keybind",
        Default = tbl2.AutoGuardKeybind,
        Hold = false,
        Callback = function(autoGuardKeybind)
            tbl2.AutoGuardKeybind = autoGuardKeybind
        end,
    })

    v9:NewSlider({
        Title = "WalkSpeed",
        Min = 0,
        Max = 0.01,
        Default = tbl2.WalkSpeed,
        Step = 0.001,
        Suffix = "value",
        Callback = function(walkSpeed)
            tbl2.WalkSpeed = walkSpeed
        end,
    })

    local v14 = v6:NewToggle({
        Title = "Aimbot",
        Default = tbl2.Aimbot,
        Callback = function(aimbot)
            tbl2.Aimbot = aimbot
        end,
    })

    v6:NewSlider({
        Title = "Shot Delay",
        Min = 0.28,
        Max = 0.45,
        Default = tbl2.ShotDelay,
        Step = 0.01,
        Suffix = "value",
        Callback = function(shotDelay)
            tbl2.ShotDelay = shotDelay
        end,
    })

    v6:NewKeybind({
        Title = "Keybind",
        Default = tbl2.AimbotKeybind,
        Hold = false,
        Callback = function(aimbotKeybind)
            tbl2.AimbotKeybind = aimbotKeybind
        end,
    })

    if attribute == "Desktop" then
        v6:NewDropdown({
            Title = "Type",
            Data = {"Low", "High"},
            Default = tbl2.AimbotType,
            Callback = function(aimbotType)
                tbl2.AimbotType = aimbotType
            end,
        })
    else
        v6:NewDropdown({
            Title = "Type",
            Data = {"Low", "High"},
            Default = tbl2.AimbotType,
            Callback = function(aimbotType)
                tbl2.AimbotType = aimbotType
            end,
        })
    end

    if attribute == "Mobile" then
        v6:NewDropdown({
            Title = "Method",
            Data = {"Controller", "Camlock", "Mouse"},
            Default = tbl2.AimbotMethod,
            Callback = function(aimbotMethod)
                tbl2.AimbotMethod = aimbotMethod
            end,
        })
    else
        tbl2.AimbotMethod = "Mouse"

        v6:NewDropdown({
            Title = "Method",
            Data = {"Mouse", "Camlock", "Controller"},
            Default = "Mouse",
            Callback = function(aimbotMethod)
                tbl2.AimbotMethod = aimbotMethod
            end,
        })
    end

    local tbl3 = {
        goals = {},
        functions = {},
        team_shit = {},
        default_logos = {},
    }

    local v15 = next
    local descendants, v16 = workspace:GetDescendants()

    for k, v17 in v15, descendants, v16 do
        if v17:IsA("BasePart") and v17.Name:lower():find("goal") then
            table.insert(tbl3.goals, v17)
        end
    end

    local descendants2, v17 = workspace:GetDescendants()
    local v18 = v17
    local v19 = next
    local v20 = descendants2

    while true do
        local v21, v22 = v19(v20, v18)
        if v21 == nil then
            break
        end
        v18 = v21

        if v22:IsA("Folder") and v22.Name == "_CourtPlayers" then
            local v23 = next
            local children2, v24 = v22:GetChildren()

            for k, v25 in v23, children2, v24 do
                table.insert(tbl3.team_shit, v25)
            end

            v18 = v21
        end
    end

    local v21 = next
    local children2, v22 = game.Players.LocalPlayer.Character.HumanoidRootPart.CreatorTag:GetChildren()

    for k, v23 in v21, children2, v22 do
        if v23:IsA("ImageLabel") and v23.Visible == true then
            table.insert(tbl3.default_logos, v23.Name)
        end
    end

    local v23 = nil

    ApplyLogo = function(arg, visible)
        game.Players.LocalPlayer:SetAttribute(arg, true)
        local v24 = next
        local children3, v25 = game.Players.LocalPlayer.Character.HumanoidRootPart.CreatorTag:GetChildren()

        for k, v26 in v24, children3, v25 do
            if v26:IsA("ImageLabel") and v26.Name == arg then
                v26.Visible = visible
            end
        end
    end

    local tbl4 = {
        Booster = v13:NewToggle({
            Title = "Booster",
            Default = false,
            Callback = function(arg)
                ApplyLogo("Booster", arg)
            end,
        }),
        Staff = v13:NewToggle({
            Title = "Staff",
            Default = false,
            Callback = function(arg)
                ApplyLogo("Staff", arg)
            end,
        }),
        Tester = v13:NewToggle({
            Title = "Tester",
            Default = false,
            Callback = function(arg)
                ApplyLogo("Tester", arg)
            end,
        }),
        Twitch = v13:NewToggle({
            Title = "Twitch",
            Default = false,
            Callback = function(arg)
                ApplyLogo("Twitch", arg)
            end,
        }),
        VIP = v13:NewToggle({
            Title = "VIP",
            Default = false,
            Callback = function(arg)
                ApplyLogo("VIP", arg)
            end,
        }),
        Youtuber = v13:NewToggle({
            Title = "Youtuber",
            Default = false,
            Callback = function(arg)
                ApplyLogo("Youtuber", arg)
            end,
        }),
    }

    local v24 = next
    local defaultLogos = tbl3.default_logos

    while true do
        local v25, v26 = v24(defaultLogos, v23)
        if v25 == nil then
            break
        end
        v23 = v25

        if tbl4[v26] then
            tbl4[v26].SetValue(true)
        end
    end

    v12:NewDropdown({
        Title = "Device Spoofer",
        Data = {"Desktop", "Mobile"},
        Default = attribute,
        Callback = function(arg)
            if arg == "Desktop" then
                game:GetService("ReplicatedStorage").Remotes.deviceEvent:FireServer("Desktop")
            elseif arg == "Mobile" then
                game:GetService("ReplicatedStorage").Remotes.deviceEvent:FireServer("Mobile")
            end
        end,
    })

    tbl3.functions.InGame = function()
        if game.PlaceId ~= 6229116934 then
            return true
        end
        local flag = game.Players.LocalPlayer:GetAttribute("Ingame") == true
        return flag
    end

    tbl3.functions.HasBall = function()
        return game.Players.LocalPlayer.Character:FindFirstChild("Basketball")
    end

    tbl3.functions.Goal2Team = function(arg)
        local v25 = nil
        if arg and game.PlaceId == 6229116934 then
            return true
        end

        if not tbl3.functions.HasBall() then
            return "offball"
        end

        if not arg then
            return "out of range"
        end

        if not tbl3.functions.InGame() then
            return "practice"
        end

        if arg.Parent.Name == "Hitboxes" then
            return "1v1"
        end
        local str2

        if arg.Parent.Name:lower():find("away") then
            str2 = "away"
        else
            if not arg.Parent.Name:lower():find("home") then
                return warn(arg.Parent.Name)
            end
            str2 = "home"
        end

        local str3 = nil
        local v26 = next
        local teamShit = tbl3.team_shit

        while true do
            local v27, v28 = v26(teamShit, v25)
            if v27 == nil then
                break
            end
            v25 = v27

            if v28.Value == game.Players.LocalPlayer.Name then
                if not v28.Name:lower():find("away") then
                    if not v28.Name:lower():find("home") then
                        return warn(v28.Name)
                    end
                    str3 = "home"
                    continue
                end

                str3 = "away"
            end
        end

        warn(str2, str3)
        local flag = str2 == str3
        return flag
    end

    HighMobile = function(arg)
        game.Players.LocalPlayer:SetAttribute("Power", 85)
        if arg >= 55 and arg < 59 then
            return 30
        end

        if arg >= 59 and arg < 62 then
            return 28
        end

        if arg >= 62 and arg < 64 then
            return 26
        end

        if arg >= 64 and arg < 66 then
            return 24
        end

        if arg >= 66 and arg < 68 then
            return 22
        end

        if arg >= 68 and arg < 70 then
            return 18
        end

        if arg >= 70 and arg < 72 then
            return 14
        end

        if arg >= 72 and arg <= 73.4 then
            return 8
        end
    end

    LowMobile = function(arg)
        if arg >= 54 and arg < 55 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return -12
        end

        if arg >= 55 and arg < 56 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return -11
        end

        if arg >= 56 and arg < 57 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return -9.5
        end

        if arg >= 57 and arg < 58 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return -7.2
        end

        if arg >= 58 and arg < 59 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return -5
        end

        if arg >= 59 and arg < 60 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return -3
        end

        if arg >= 60 and arg < 61 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return 0
        end

        if arg >= 61 and arg < 62 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return -9
        end

        if arg >= 62 and arg < 63 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return -8
        end

        if arg >= 63 and arg < 64 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return -6
        end

        if arg >= 64 and arg < 65 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return -4
        end

        if arg >= 65 and arg < 66 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 0.5
        end

        if arg >= 66 and arg < 67 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 5
        end

        if arg >= 67 and arg < 68 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return -9.2
        end

        if arg >= 68 and arg < 69 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return -7.2
        end

        if arg >= 69 and arg < 70 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return -5
        end

        if arg >= 70 and arg < 71 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return -2.7
        end

        if arg >= 71 and arg < 72 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return 0
        end

        if arg >= 72 and arg < 73 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return 2
        end

        if arg < 73 or arg >= 73.4 then
            return
        end
        game.Players.LocalPlayer:SetAttribute("Power", 85)
        return 5.5
    end

    LowPC = function(arg)
        local n = nil

        if arg >= 58 and arg < 59 then
            n = 23
        end

        if arg >= 59 and arg < 60 then
            n = 27
        end

        if arg >= 60 and arg < 61 then
            n = 35
        end

        if arg >= 61 and arg < 62 then
            n = 37
        end

        if arg >= 62 and arg < 63 then
            n = 24
        end

        if arg >= 63 and arg < 64 then
            n = 26
        end

        if arg >= 64 and arg < 65 then
            n = 28
        end

        if arg >= 65 and arg < 66 then
            n = 32
        end

        if arg >= 66 and arg < 67 then
            n = 35
        end

        if arg >= 67 and arg < 67.6 then
            n = 24
        end

        if arg >= 67.6 and arg < 68 then
            n = 25
        end

        if arg >= 68 and arg < 68.6 then
            n = 26
        end

        if arg >= 68.6 and arg < 69 then
            n = 27
        end

        if arg >= 69 and arg < 70 then
            n = 30
        end

        if arg >= 70 and arg < 70.6 then
            n = 31
        end

        if arg >= 70.6 and arg < 71 then
            n = 32
        end

        if arg >= 71 and arg < 72 then
            n = 35
        end

        if arg >= 72 and arg < 72.6 then
            n = 38
        end

        if arg >= 72.6 and arg <= 73 then
            n = 39
        end

        if arg >= 57 and arg < 62 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return n
        end

        if arg >= 62 and arg < 67 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return n
        end

        if arg < 67 or arg >= 74 then
            return
        end
        game.Players.LocalPlayer:SetAttribute("Power", 85)
        return n
    end

    mediumPC = function(arg)
        if arg >= 57 and arg < 58 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return 52
        end

        if arg >= 58 and arg < 60 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return 50
        end

        if arg >= 60 and arg < 61 then
            game.Players.LocalPlayer:SetAttribute("Power", 75)
            return 44
        end

        if arg >= 61 and arg < 62 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 65
        end

        if arg >= 62 and arg < 63 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 62
        end

        if arg >= 63 and arg < 64 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 58
        end

        if arg >= 64 and arg < 65 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 34
        end

        if arg >= 65 and arg < 66 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 48
        end

        if arg >= 66 and arg < 67 then
            game.Players.LocalPlayer:SetAttribute("Power", 80)
            return 45
        end

        if arg >= 67 and arg < 68 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return 72
        end

        if arg >= 68 and arg < 69 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return 70
        end

        if arg >= 69 and arg < 70 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return 70
        end

        if arg >= 70 and arg < 71 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return 66
        end

        if arg >= 71 and arg < 72 then
            game.Players.LocalPlayer:SetAttribute("Power", 85)
            return 64
        end

        if arg < 72 or arg >= 73 then
            return
        end
        game.Players.LocalPlayer:SetAttribute("Power", 85)
        return 60
    end

    HighPC = function(arg)
        game.Players.LocalPlayer:SetAttribute("Power", 85)
        if arg >= 6 and arg < 7 then
            return 145
        end

        if arg >= 7 and arg < 8 then
            return 115
        end

        if arg >= 8 and arg < 27 then
            return 112
        end

        if arg >= 27 and arg < 36 then
            return 110
        end

        if arg >= 36 and arg < 43 then
            return 105
        end

        if arg >= 43 and arg < 48 then
            return 102
        end

        if arg >= 48 and arg < 50 then
            return 100
        end

        if arg >= 50 and arg < 53 then
            return 98
        end

        if arg >= 53 and arg < 57 then
            return 94
        end

        if arg >= 57 and arg < 60 then
            return 89
        end

        if arg >= 60 and arg < 62 then
            return 86
        end

        if arg >= 62 and arg < 64 then
            return 83
        end

        if arg >= 64 and arg < 66 then
            return 78
        end

        if arg >= 66 and arg < 69 then
            return 74
        end

        if arg >= 69 and arg < 71 then
            return 65
        end

        if arg >= 71 and arg < 72 then
            return 62
        end

        if arg >= 72 and arg < 73 then
            return 55.5
        end

        if arg >= 73 and arg <= 73.4 then
            return 49.5
        end
    end

    GetDeArc = function(arg)
        warn(tbl2.AimbotType, attribute, tbl2.AimbotMethod)
        if tbl2.AimbotType == "Low" and tbl2.AimbotMethod == "Mouse" then
            return LowPC(arg)
        end

        if tbl2.AimbotType == "Low" and tbl2.AimbotMethod == "Controller" then
            return LowMobile(arg)
        end

        if tbl2.AimbotType == "Low" and tbl2.AimbotMethod == "Camlock" then
            return LowPC(arg)
        end

        if tbl2.AimbotType == "High" and tbl2.AimbotMethod == "Mouse" then
            return HighPC(arg)
        end

        if tbl2.AimbotType == "High" and tbl2.AimbotMethod == "Controller" then
            return HighMobile(arg)
        end

        if tbl2.AimbotType == "High" and tbl2.AimbotMethod == "Camlock" then
            return HighPC(arg)
        end

        if tbl2.AimbotType == "Low" and tbl2.AimbotMethod == "Touch" then
            return LowPC(arg)
        end

        if tbl2.AimbotType == "High" and tbl2.AimbotMethod == "Touch" then
            return HighPC(arg)
        end
    end

    tbl3.functions.GetClosestGoal = function()
        local v25 = nil

        if tbl3.functions.HasBall() then
            local v26 = next
            local goals = tbl3.goals

            while true do
                local v27, v28 = v26(goals, v25)
                if v27 == nil then
                    break
                end
                v25 = v27
                if (v28.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 73.4 then
                    return v28, (v28.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                end
            end
        end
    end

    local screenGui2 = Instance.new("ScreenGui")
    screenGui2.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    screenGui2.ScreenInsets = Enum.ScreenInsets.None
    local absoluteSize = screenGui2.AbsoluteSize
    local n = absoluteSize.X / 2
    local n2 = absoluteSize.Y / 2
    screenGui2:Destroy()

    game:GetService("UserInputService").JumpRequest:Connect(function()
        if not tbl2.Aimbot then
            return
        end
        task.wait(tbl2.ShotDelay)
        local v25, v26 = tbl3.functions.GetClosestGoal()

        if v25 then
            warn(tbl3.functions.Goal2Team(v25))
            local n3 = v25.Position + game.Players.LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity * (v26 / 50) * 0.05 + Vector3.new(0, GetDeArc(v26), 0)
            local currentCamera = workspace.CurrentCamera
            local cFrame = currentCamera.CFrame
            currentCamera.CFrame = CFrame.lookAt(game.Players.LocalPlayer.Character.Head.Position, n3)

            if tbl2.AimbotMethod == "Controller" then
                game:GetService("VirtualInputManager"):HandleGamepadConnect(123)
                game:GetService("VirtualInputManager"):HandleGamepadButtonInput(123, Enum.KeyCode.ButtonR2, 1)
                game:GetService("VirtualInputManager"):HandleGamepadButtonInput(123, Enum.KeyCode.ButtonR2, 0)
                game:GetService("VirtualInputManager"):HandleGamepadDisconnect(123)
                task.wait()
                currentCamera.CFrame = cFrame
            elseif tbl2.AimbotMethod == "Camlock" and attribute == "Mobile" then
                game:GetService("VirtualInputManager"):SendTouchEvent(123456789, 0, n, n2)
                task.wait()
                game:GetService("VirtualInputManager"):SendTouchEvent(123456789, 2, n, n2)
            elseif tbl2.AimbotMethod == "Camlock" and attribute == "Desktop" then
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(n, n2, 0, true, game, 1)
                task.wait()
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(n, n2, 0, false, game, 1)
            elseif tbl2.AimbotMethod == "Mouse" and attribute == "Desktop" then
                local viewportSize = currentCamera.ViewportSize
                local vector2 = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(vector2.X, vector2.Y, 0, true, game, 1)
                task.wait()
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(vector2.X, vector2.Y, 0, false, game, 1)
                currentCamera.CFrame = cFrame
            elseif tbl2.AimbotMethod == "Mouse" and attribute == "Mobile" then
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(n, n2, 0, true, game, 1)
                task.wait()
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(n, n2.Y, 0, false, game, 1)
                currentCamera.CFrame = cFrame
            end
        end
    end)

    local vector = Vector3.zero
    local character = game.Players.LocalPlayer.Character
    local humanoid = character and character:FindFirstChild("Humanoid")
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if humanoid and humanoidRootPart then
        humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function()
            if tbl2.WalkSpeed > 0 and humanoid.WalkSpeed > 0 and humanoid.MoveDirection.Magnitude > 0 and (humanoid.MoveDirection - vector).Magnitude > 0.01 then
                vector = humanoid.MoveDirection
                humanoidRootPart.CFrame = humanoidRootPart.CFrame + humanoid.MoveDirection * tbl2.WalkSpeed
            end
        end)
    end

    game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if input.KeyCode == tbl2.AimbotKeybind then
            local aimbot

            if tbl2.Aimbot then
                aimbot = false
            else
                aimbot = true
            end

            tbl2.Aimbot = aimbot
            v14.SetValue(tbl2.Aimbot)
            local new = tbl.Notification().new
            local tbl5 = {Title = "Aimbot"}
            local aimbot2 = tbl2.Aimbot
            local description = aimbot2 and "Enabled" or "Disabled"
            tbl5.Description = description
            tbl5.Duration = 2
            tbl5.Icon = "rbxassetid://10723415903"
            new(tbl5)
        elseif input.KeyCode == tbl2.AutoGuardKeybind then
            if game.Players.LocalPlayer.Character:FindFirstChild("Basketball") then
                return
            end
            local autoGuard

            if tbl2.AutoGuard then
                autoGuard = false
            else
                autoGuard = true
            end

            tbl2.AutoGuard = autoGuard
            v11.SetValue(tbl2.AutoGuard)
            local new = tbl.Notification().new
            local tbl5 = {Title = "Auto Guard"}
            local autoGuard2 = tbl2.AutoGuard
            local description = autoGuard2 and "Enabled" or "Disabled"
            tbl5.Description = description
            tbl5.Duration = 2
            tbl5.Icon = "rbxassetid://10723415903"
            new(tbl5)
        end
    end)

    local function fn2(arg)
        if not tbl2.AutoGuardBallCheck then
            if not arg and not game.Players.LocalPlayer.Character:FindFirstChild("Basketball") then
                return
            end
            local character2 = arg.Character
            local ball = character2

            if character2 then
                local basketball = arg.Character:FindFirstChild("Basketball")
                ball = basketball and arg.Character.Basketball:FindFirstChild("Ball") or arg.Character:FindFirstChild("HumanoidRootPart")
            end

            local character3 = arg.Character
            local humanoidRootPart2 = character3 and arg.Character:FindFirstChild("HumanoidRootPart")
            local character4 = arg.Character
            local humanoid2 = character4 and arg.Character:FindFirstChild("Humanoid")
            local character5 = game.Players.LocalPlayer.Character
            local humanoidRootPart3 = character5 and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local character6 = game.Players.LocalPlayer.Character
            local humanoid3 = character6 and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
            if not ball or not humanoidRootPart2 or not humanoid2 or not humanoidRootPart3 or not humanoid3 then
                return nil
            end
            local position = ball.Position
            local moveDirection = humanoid2.MoveDirection
            local n3 = humanoidRootPart2.Position + (moveDirection * humanoid2.WalkSpeed * tbl2.AutoGuardPrediction + humanoidRootPart2.Velocity * 0.5) * ((position - humanoidRootPart3.Position).Magnitude / (humanoid3.WalkSpeed + 10))
            local unit = moveDirection.Magnitude > 0 and moveDirection.Unit or Vector3.new(0, 0, 1)
            local n4 = unit * 2
            return Vector3.new(n3.X + n4.X, position.Y, n3.Z + n4.Z)
        end

        if not arg and not game.Players.LocalPlayer.Character:FindFirstChild("Basketball") then
            return
        end
        local character2 = arg.Character
        local ball = character2 and arg.Character:FindFirstChild("Basketball") and arg.Character.Basketball:FindFirstChild("Ball")
        local character3 = arg.Character
        local humanoidRootPart2 = character3 and arg.Character:FindFirstChild("HumanoidRootPart")
        local character4 = arg.Character
        local humanoid2 = character4 and arg.Character:FindFirstChild("Humanoid")
        local character5 = game.Players.LocalPlayer.Character
        local humanoidRootPart3 = character5 and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local character6 = game.Players.LocalPlayer.Character
        local humanoid3 = character6 and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
        if not ball or not humanoidRootPart2 or not humanoid2 or not humanoidRootPart3 or not humanoid3 then
            return nil
        end
        local position = ball.Position
        local moveDirection = humanoid2.MoveDirection
        local n3 = humanoidRootPart2.Position + (moveDirection * humanoid2.WalkSpeed * tbl2.AutoGuardPrediction + humanoidRootPart2.Velocity * 0.5) * ((position - humanoidRootPart3.Position).Magnitude / (humanoid3.WalkSpeed + 10))
        local unit = moveDirection.Magnitude > 0 and moveDirection.Unit or Vector3.new(0, 0, 1)
        local n4 = unit * 2
        return Vector3.new(n3.X + n4.X, position.Y, n3.Z + n4.Z)
    end

    local function fn3()
        local character2 = game.Players.LocalPlayer.Character
        if not character2 or character2:FindFirstChild("Basketball") then
            return nil
        end
        local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart2 then
            return nil
        end
        local v25 = nil
        local huge = math.huge

        for i, player in ipairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer and player.Character then
                if tbl2.AutoGuardBallCheck then
                    local basketball = player.Character:FindFirstChild("Basketball")

                    if basketball and basketball:FindFirstChild("Ball") then
                        local humanoidRootPart3 = player.Character:FindFirstChild("HumanoidRootPart")

                        if humanoidRootPart3 then
                            local magnitude = (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude

                            if magnitude < huge and magnitude <= 50 then
                                huge = magnitude
                                v25 = player
                            end
                        end
                    end
                else
                    local humanoidRootPart3 = player.Character:FindFirstChild("HumanoidRootPart")

                    if humanoidRootPart3 then
                        local magnitude = (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude

                        if magnitude < huge and magnitude <= 50 then
                            huge = magnitude
                            v25 = player
                        end
                    end
                end
            end
        end

        return v25
    end

    local function fn4()
        local v25 = nil

        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and not game.Players.LocalPlayer.Character:FindFirstChild("Basketball") then
            local v26 = next
            local goals = tbl3.goals

            while true do
                local v27, v28 = v26(goals, v25)
                if v27 == nil then
                    break
                end
                v25 = v27
                if (v28.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 120 then
                    return v28, (v28.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                end
            end
        end
    end

    local localPlayer2 = game.Players.LocalPlayer
    local n3 = 0
    local character2 = nil
    local v25 = nil
    local v26 = nil

    local function fn5()
        character2 = localPlayer2.Character
        local v27 = character2
        local humanoid2 = v27 and character2:FindFirstChild("Humanoid")
        v25 = humanoid2
        local v28 = character2
        local humanoidRootPart2 = v28 and character2:FindFirstChild("HumanoidRootPart")
        v26 = humanoidRootPart2
    end

    fn5()
    localPlayer2.CharacterAdded:Connect(fn5)

    game:GetService("RunService").RenderStepped:Connect(function(deltaTime)
        n3 = n3 + deltaTime
        if n3 < 0.15 then
            return
        end
        n3 = 0
        if not tbl2.AutoGuard then
            return
        end
        fn5()
        if not character2 or character2:FindFirstChild("Basketball") then
            return
        end
        local v27 = fn3()

        if v27 then
            local v28 = fn2(v27)

            if v28 and v25 then
                local v29 = fn4()

                if v29 then
                    v25:MoveTo(v28 + (v29.Position - v28).Unit * tbl2.AutoGuardOffset)
                end
            end
        end
    end)

    if not identifyexecutor():lower():find("xeno") and not identifyexecutor():lower():find("solara") then
        local tbl5 = {}
        local localPlayer3 = game.Players.LocalPlayer;

        (function()
            tbl5 = {}
            local v27 = next
            local descendants3, v28 = workspace:GetDescendants()

            for k, v29 in v27, descendants3, v28 do
                if v29:IsA("BasePart") and v29.Name == "Ball" and v29.Parent:IsA("Folder") then
                    tbl5[#tbl5 + 1] = v29
                end
            end
        end)()

        workspace.DescendantAdded:Connect(function(descendant)
            if descendant:IsA("BasePart") and descendant.Name == "Ball" and descendant.Parent:IsA("Folder") then
                table.insert(tbl5, descendant)
            end
        end)

        workspace.DescendantRemoving:Connect(function(descendant)
            for i, v27 in ipairs(tbl5) do
                if v27 == descendant then
                    table.remove(tbl5, i)
                    break
                end
            end
        end)

        game:GetService("RunService").Heartbeat:Connect(function(deltaTime)
            local character3 = localPlayer3.Character
            if not character3 or character3:FindFirstChild("Basketball") then
                return
            end
            local humanoidRootPart2 = character3:FindFirstChild("HumanoidRootPart")
            if not humanoidRootPart2 then
                return
            end

            if not tbl2.BallMagnet and not tbl2.BallReach then
                return
            end

            for i, v27 in ipairs(tbl5) do
                if tbl2.BallMagnet then
                    if (v27.Position - humanoidRootPart2.Position).Magnitude <= tbl2.BallMagnetStrength then
                        firetouchinterest(humanoidRootPart2, v27, 1)
                        firetouchinterest(humanoidRootPart2, v27, 0)
                    end
                elseif tbl2.BallReach and v27.Parent.Parent:FindFirstChild("HumanoidRootPart") and (v27.Position - humanoidRootPart2.Position).Magnitude <= tbl2.BallReach then
                    firetouchinterest(humanoidRootPart2, v27, 1)
                    firetouchinterest(humanoidRootPart2, v27, 0)
                end
            end
        end)
    end

    game.Players.LocalPlayer.Character.Humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function()
        if tbl2.AntiDrop then
            game.Players.LocalPlayer.Character.Humanoid.PlatformStand = false
        end
    end)
end
