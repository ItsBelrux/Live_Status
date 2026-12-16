if _G.ChaosHubCleanup then
	_G.__ChaosReloading = true
	pcall(_G.ChaosHubCleanup)
	_G.__ChaosReloading = nil
end

do
	local ok, text = pcall(function()
		return identifyexecutor()
	end)

	ok = ok and type(text) == "string"
	local str = ""

	if not ok then
		text = str
	end

	if text == "" then
		local ok2, result = pcall(function()
			return getexecutorname()
		end)

		if ok2 and type(result) == "string" then
			text = result
		end
	end

	text = text:match("^%s*(%a+)") or text
	local str2 = text:lower()
	local flag = false

	for _, v in ipairs({ "solara", "xeno" }) do
		if str2:find(v, 1, true) then
			flag = true
		end
	end

	if flag then
		local color = Color3.fromRGB(255, 240, 244)
		local color2 = Color3.fromRGB(205, 186, 195)
		local color3 = Color3.fromRGB(36, 14, 25)
		local color4 = Color3.fromRGB(196, 170, 182)
		local color5 = Color3.fromRGB(255, 45, 85)
		local color6 = Color3.fromRGB(255, 255, 255)
		local color7 = Color3.fromRGB(255, 45, 85)
		local hui = gethui and gethui() or game:GetService("CoreGui")
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "ChaosExecutorWarning"
		screenGui.IgnoreGuiInset = true
		screenGui.ResetOnSpawn = false
		screenGui.DisplayOrder = 2000000
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.Parent = hui
		local frame = Instance.new("Frame")
		frame.Size = UDim2.fromScale(1, 1)
		frame.BackgroundColor3 = Color3.new(0, 0, 0)
		frame.BackgroundTransparency = 0.4
		frame.BorderSizePixel = 0
		frame.ZIndex = 1
		frame.Parent = screenGui
		local x = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.X or 800
		local frame2 = Instance.new("Frame")
		frame2.AnchorPoint = Vector2.new(0.5, 0.5)
		frame2.Position = UDim2.fromScale(0.5, 0.5)
		frame2.Size = UDim2.fromOffset(math.min(440, math.max(300, x - 40)), 236)
		frame2.BackgroundColor3 = Color3.fromRGB(18, 10, 16)
		frame2.BorderSizePixel = 0
		frame2.ZIndex = 2
		frame2.Parent = screenGui
		Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 22)
		local uiGradient = Instance.new("UIGradient", frame2)
		uiGradient.Rotation = 90

		uiGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 14, 26)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(11, 8, 12)),
		})

		local uiStroke = Instance.new("UIStroke", frame2)
		uiStroke.Color = color7
		uiStroke.Thickness = 1
		uiStroke.Transparency = 0.7
		local textLabel = Instance.new("TextLabel")
		textLabel.BackgroundTransparency = 1
		textLabel.Position = UDim2.new(0, 26, 0, 24)
		textLabel.Size = UDim2.new(1, -52, 0, 24)
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextSize = 18
		textLabel.TextXAlignment = Enum.TextXAlignment.Left
		textLabel.TextColor3 = color
		textLabel.Text = "Executor Warning"
		textLabel.ZIndex = 3
		textLabel.Parent = frame2
		local textLabel2 = Instance.new("TextLabel")
		textLabel2.BackgroundTransparency = 1
		textLabel2.Position = UDim2.new(0, 26, 0, 48)
		textLabel2.Size = UDim2.new(1, -52, 0, 18)
		textLabel2.Font = Enum.Font.Gotham
		textLabel2.TextSize = 12
		textLabel2.TextXAlignment = Enum.TextXAlignment.Left
		textLabel2.TextColor3 = color4
		textLabel2.Text = text
		textLabel2.ZIndex = 3
		textLabel2.Parent = frame2
		local textLabel3 = Instance.new("TextLabel")
		textLabel3.BackgroundTransparency = 1
		textLabel3.Position = UDim2.new(0, 26, 0, 78)
		textLabel3.Size = UDim2.new(1, -52, 0, 96)
		textLabel3.Font = Enum.Font.Gotham
		textLabel3.TextSize = 14
		textLabel3.TextWrapped = true
		textLabel3.LineHeight = 1.15
		textLabel3.TextXAlignment = Enum.TextXAlignment.Left
		textLabel3.TextYAlignment = Enum.TextYAlignment.Top
		textLabel3.TextColor3 = color2

		textLabel3.Text = "Seems like you are using " .. text .. [[. This executor might not support all features of the script, and may result in bigger glitches or bugs.

Please use a better executor next time.]]

		textLabel3.ZIndex = 3
		textLabel3.Parent = frame2
		local textButton = Instance.new("TextButton")
		textButton.AnchorPoint = Vector2.new(0.5, 1)
		textButton.Position = UDim2.new(0.5, 0, 1, -22)
		textButton.Size = UDim2.new(1, -52, 0, 38)
		textButton.BackgroundColor3 = color3
		textButton.BorderSizePixel = 0
		textButton.AutoButtonColor = false
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 13
		textButton.TextColor3 = color4
		textButton.Text = "Understood  (5)"
		textButton.ZIndex = 3
		textButton.Parent = frame2
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 12)
		local flag2 = false
		local flag3 = false

		task.spawn(function()
			for i = 5, 1, -1 do
				textButton.Text = "Understood  (" .. i .. ")"
				task.wait(1)
			end

			flag2 = true
			textButton.Text = "Understood"
			textButton.BackgroundColor3 = color5
			textButton.TextColor3 = color6
		end)

		local function fn()
			if not flag2 or flag3 then
				return
			end
			flag3 = true

			pcall(function()
				screenGui:Destroy()
			end)
		end

		textButton.MouseButton1Click:Connect(fn)
		textButton.TouchTap:Connect(fn)
		local n = 0

		while not flag3 and n < 120 do
			task.wait(0.2)
			n += 0.2
		end

		pcall(function()
			screenGui:Destroy()
		end)
	end
end

local CHAOS = {
	Name = "Chaos",
	DiscordInvite = "",
	DiscordFetchCode = "",
	Background = "",
	TagTitles = {},
}

LOADUI = {}

do
	local hui = gethui and gethui() or game:GetService("CoreGui")
	local chaosLoading = hui:FindFirstChild("ChaosLoading")

	if chaosLoading then
		chaosLoading:Destroy()
	end

	local TweenService_ = game:GetService("TweenService")
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "ChaosLoading"
	screenGui.IgnoreGuiInset = true
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 99998
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = hui
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundColor3 = Color3.new(0, 0, 0)
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Parent = screenGui
	local frame2 = Instance.new("Frame")
	frame2.AnchorPoint = Vector2.new(0.5, 0.5)
	frame2.Position = UDim2.fromScale(0.5, 0.5)
	frame2.Size = UDim2.fromOffset(math.min(360, math.max(280, (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.X or 800) - 40)), 102)
	frame2.BackgroundColor3 = Color3.fromRGB(18, 10, 16)
	frame2.BackgroundTransparency = 1
	frame2.BorderSizePixel = 0
	frame2.Parent = screenGui
	Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 18)
	local uiGradient = Instance.new("UIGradient", frame2)
	uiGradient.Rotation = 90
	local new = ColorSequenceKeypoint.new
	local color = Color3.fromRGB
	uiGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 14, 26)), new(1, color(11, 8, 12)) })
	local uiStroke = Instance.new("UIStroke", frame2)
	uiStroke.Color = Color3.fromRGB(255, 45, 85)
	uiStroke.Thickness = 1
	uiStroke.Transparency = 1
	local frame3 = Instance.new("Frame")
	frame3.Position = UDim2.fromOffset(22, 18)
	frame3.Size = UDim2.fromOffset(44, 44)
	frame3.BackgroundColor3 = Color3.fromRGB(46, 16, 30)
	frame3.BackgroundTransparency = 1
	frame3.BorderSizePixel = 0
	frame3.Parent = frame2
	Instance.new("UICorner", frame3).CornerRadius = UDim.new(1, 0)
	local uiStroke2 = Instance.new("UIStroke", frame3)
	uiStroke2.Color = Color3.fromRGB(255, 45, 85)
	uiStroke2.Thickness = 1
	uiStroke2.Transparency = 1
	local imageLabel = Instance.new("ImageLabel")
	imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	imageLabel.Position = UDim2.fromScale(0.5, 0.5)
	imageLabel.Size = UDim2.fromOffset(23, 23)
	imageLabel.BackgroundTransparency = 1
	imageLabel.Image = "rbxassetid://135755743158580"
	imageLabel.ImageColor3 = Color3.fromRGB(255, 107, 134)
	imageLabel.ImageTransparency = 1
	imageLabel.Parent = frame3
	local textLabel = Instance.new("TextLabel")
	textLabel.Position = UDim2.fromOffset(81, 20)
	textLabel.Size = UDim2.new(1, -103, 0, 22)
	textLabel.BackgroundTransparency = 1
	textLabel.Font = Enum.Font.GothamBold
	textLabel.TextSize = 19
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.TextColor3 = Color3.fromRGB(255, 240, 244)
	textLabel.TextTransparency = 1
	textLabel.Text = "Loading Chaos"
	Instance.new("UIGradient", textLabel).Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 92, 122))
	textLabel.Parent = frame2
	local textLabel2 = Instance.new("TextLabel")
	textLabel2.Position = UDim2.fromOffset(81, 43)
	textLabel2.Size = UDim2.new(1, -103, 0, 19)
	textLabel2.BackgroundTransparency = 1
	textLabel2.Font = Enum.Font.Gotham
	textLabel2.TextSize = 16
	textLabel2.TextXAlignment = Enum.TextXAlignment.Left
	textLabel2.TextColor3 = Color3.fromRGB(185, 160, 172)
	textLabel2.TextTransparency = 1
	textLabel2.Text = "Starting up"
	textLabel2.Parent = frame2
	local frame4 = Instance.new("Frame")
	frame4.Position = UDim2.fromOffset(22, 79)
	frame4.Size = UDim2.new(1, -44, 0, 5)
	frame4.BackgroundColor3 = Color3.fromRGB(46, 16, 30)
	frame4.BackgroundTransparency = 1
	frame4.BorderSizePixel = 0
	frame4.Parent = frame2
	Instance.new("UICorner", frame4).CornerRadius = UDim.new(1, 0)
	local frame5 = Instance.new("Frame")
	frame5.Size = UDim2.new(0, 0, 1, 0)
	frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	frame5.BackgroundTransparency = 1
	frame5.BorderSizePixel = 0
	frame5.Parent = frame4
	Instance.new("UICorner", frame5).CornerRadius = UDim.new(1, 0)
	local colorSequence = ColorSequence.new
	local new2 = ColorSequenceKeypoint.new
	local color2 = Color3.fromRGB
	Instance.new("UIGradient", frame5).Color = colorSequence({ ColorSequenceKeypoint.new(0, Color3.fromRGB(194, 24, 63)), new2(1, color2(255, 122, 69)) })
	local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService_:Create(frame, tweenInfo, { BackgroundTransparency = 0.5 }):Play()
	TweenService_:Create(frame2, tweenInfo, { BackgroundTransparency = 0 }):Play()
	TweenService_:Create(uiStroke, tweenInfo, { Transparency = 0.58 }):Play()
	TweenService_:Create(frame3, tweenInfo, { BackgroundTransparency = 0 }):Play()
	TweenService_:Create(uiStroke2, tweenInfo, { Transparency = 0.5 }):Play()
	TweenService_:Create(imageLabel, tweenInfo, { ImageTransparency = 0 }):Play()
	TweenService_:Create(textLabel, tweenInfo, { TextTransparency = 0 }):Play()
	TweenService_:Create(textLabel2, tweenInfo, { TextTransparency = 0 }):Play()
	TweenService_:Create(frame4, tweenInfo, { BackgroundTransparency = 0 }):Play()
	TweenService_:Create(frame5, tweenInfo, { BackgroundTransparency = 0 }):Play()
	local flag = true
	local tbl = {}

	local function fn()
		for _, child in ipairs(hui:GetChildren()) do
			local flag2 = child:IsA("ScreenGui") and child.Enabled and child ~= screenGui

			if flag2 then
				flag2 = child.Name == "WindUI" or child.Name:match("^WindUI/") or child.Name:match("^Chaos.+Button$")
			end

			if flag2 then
				child.Enabled = false
				tbl[#tbl + 1] = child
			end
		end
	end

	LOADUI.reveal = function()
		for _, v in ipairs(tbl) do
			pcall(function()
				v.Enabled = true
			end)
		end

		tbl = {}
	end

	task.spawn(function()
		while flag do
			pcall(fn)
			task.wait(0.05)
		end
	end)

	local n = 0

	LOADUI.step = function(arg, arg2)
		if not flag then
			return
		end

		pcall(function()
			if type(arg) == "number" and arg > n then
				n = math.clamp(arg, 0, 1)
				TweenService_:Create(frame5, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.new(n, 0, 1, 0) }):Play()
			end

			if arg2 then
				textLabel2.Text = tostring(arg2)
			end
		end)
	end

	LOADUI.done = function()
		if not flag then
			return
		end
		flag = false

		pcall(function()
			textLabel2.Text = "Ready"
			TweenService_:Create(frame5, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.new(1, 0, 1, 0) }):Play()

			task.delay(0.34, function()
				LOADUI.reveal()
				local tweenInfo2 = TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				TweenService_:Create(frame, tweenInfo2, { BackgroundTransparency = 1 }):Play()
				TweenService_:Create(frame2, tweenInfo2, { BackgroundTransparency = 1 }):Play()
				TweenService_:Create(uiStroke, tweenInfo2, { Transparency = 1 }):Play()
				TweenService_:Create(frame3, tweenInfo2, { BackgroundTransparency = 1 }):Play()
				TweenService_:Create(uiStroke2, tweenInfo2, { Transparency = 1 }):Play()
				TweenService_:Create(imageLabel, tweenInfo2, { ImageTransparency = 1 }):Play()
				TweenService_:Create(textLabel, tweenInfo2, { TextTransparency = 1 }):Play()
				TweenService_:Create(textLabel2, tweenInfo2, { TextTransparency = 1 }):Play()
				TweenService_:Create(frame4, tweenInfo2, { BackgroundTransparency = 1 }):Play()
				TweenService_:Create(frame5, tweenInfo2, { BackgroundTransparency = 1 }):Play()

				task.delay(0.3, function()
					pcall(function()
						screenGui:Destroy()
					end)
				end)
			end)
		end)
	end
end

task.delay(30, function()
	LOADUI.done()
end)

task.spawn(function()
	print("-- LOADING CHAOS --")

	for _, v in ipairs({ 0, 5, 11, 22 }) do
		local n = math.floor(v / 22 * 100 + 0.5)
		print("[" .. string.rep("#", v) .. string.rep(" ", 22 - v) .. "] " .. string.format("%02d%%", n))
		task.wait(0.25)
	end

	print("Loaded. Chaos Hub" .. (CHAOS.DiscordInvite ~= "" and (" - discord.gg/" .. CHAOS.DiscordInvite) or ""))
end)

if _G.ChaosHub then
	local chaosHub = _G.ChaosHub
	local flag = false

	pcall(function()
		flag = not chaosHub.Destroyed and chaosHub.UIElements and chaosHub.UIElements.Main and chaosHub.UIElements.Main.Parent ~= nil
	end)

	if flag then
		pcall(function()
			chaosHub:Destroy()
		end)

		local now = os.clock()

		while true do
			task.wait(0.1)
			if not (chaosHub.Destroyed or os.clock() - now > 3) then
				continue
			end
			break
		end

		task.wait(0.7)
	end

	_G.ChaosHub = nil
end

_G.ChaosHubCleanup = nil

pcall(function()
	local v = ipairs
	local CoreGui_ = game:GetService("CoreGui")

	for _, child in v(CoreGui_:GetChildren()) do
		if child.Name == "ChaosESP" or child.Name:match("^Chaos.+Button$") then
			child:Destroy()
		end
	end
end)

pcall(function()
	local hui = gethui and gethui() or game:GetService("CoreGui")

	for _, child in ipairs(hui:GetChildren()) do
		if child.Name == "WindUI" or child.Name:match("^WindUI/") then
			child:Destroy()
		end
	end
end)

LOADUI.step(0.12, "Fetching library")
local WindUI

do
	local response = nil

	local function fn(arg)
		if makefolder and isfolder and not isfolder(arg) then
			pcall(makefolder, arg)
		end
	end

	if isfile and readfile and isfile("ChaosHub/windui.lua") then
		local ok, result = pcall(readfile, "ChaosHub/windui.lua")

		if ok and type(result) == "string" and #result > 100000 then
			response = result
		end
	end

	local flag = response ~= nil
	response = response or game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
	local chunk = loadstring(response)

	if not chunk and flag then
		response = game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
		chunk = loadstring(response)
		flag = false
	end

	if not flag and writefile then
		pcall(function()
			fn("ChaosHub")
			writefile("ChaosHub/windui.lua", response)
		end)
	end

	if writefile and isfile and not isfile("ChaosHub/icons-main.lua") then
		pcall(function()
			local str, v2 = game:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"):gsub("return game:HttpGet%(url%)", function()
				return [[do
    local _p = "ChaosHub/icons/" .. url:gsub("%W", "_") .. ".txt"
    if isfile and readfile and isfile(_p) then
        local _o, _d = pcall(readfile, _p)
        if _o and type(_d) == "string" and #_d > 0 then return _d end
    end
    local _d = game:HttpGet(url)
    pcall(function()
        if makefolder and isfolder and not isfolder("ChaosHub/icons") then makefolder("ChaosHub/icons") end
        writefile(_p, _d)
    end)
    return _d
end]]
			end)

			if v2 > 0 and loadstring(str) then
				fn("ChaosHub")
				writefile("ChaosHub/icons-main.lua", str)
			end
		end)
	end

	if isfile and isfile("ChaosHub/icons-main.lua") then
		local str, v2 = response:gsub("game%.HttpGet and game:HttpGet%(%w+%)or %w+:GetAsync%(%w+%)", "readfile(\"" .. "ChaosHub/icons-main.lua\")")

		if v2 > 0 then
			chunk = loadstring(str) or chunk
		end
	end

	WindUI = chunk()
end

WindUI:AddTheme({
	Name = "Chaos",
	Background = WindUI:Gradient({
		["0"] = { Color = Color3.fromHex("#170c14"), Transparency = 0.1 },
		["100"] = { Color = Color3.fromHex("#0b080c"), Transparency = 0.1 },
	}, { Rotation = 90 }),
	Accent = WindUI:Gradient({
		["0"] = { Color = Color3.fromHex("#ff2d55"), Transparency = 0 },
		["100"] = { Color = Color3.fromHex("#7a0e2c"), Transparency = 0 },
	}, { Rotation = 90 }),
	Dialog = Color3.fromHex("#150b12"),
	Outline = Color3.fromHex("#ff6b86"),
	Text = Color3.fromHex("#f7f1f3"),
	Placeholder = Color3.fromHex("#9e8a95"),
	Button = Color3.fromHex("#c2183f"),
	Icon = Color3.fromHex("#f4dce3"),
	Toggle = Color3.fromHex("#ff2d55"),
	Slider = Color3.fromHex("#ff2d55"),
	Checkbox = Color3.fromHex("#ff2d55"),
	SliderIcon = Color3.fromHex("#8e7c86"),
	Primary = Color3.fromHex("#ff2d55"),
	PanelBackground = Color3.fromHex("#ff2d55"),
	PanelBackgroundTransparency = 0.95,
	LabelBackground = Color3.fromHex("#000000"),
	LabelBackgroundTransparency = 0.75,
	ElementBackground = Color3.fromHex("#1c0f17"),
	ElementBackgroundTransparency = 0.3,
	TabBackgroundActive = Color3.fromHex("#ff2d55"),
	TabBackgroundActiveTransparency = 0.85,
	TabBorder = Color3.fromHex("#ff2d55"),
	TabBorderTransparencyActive = 0.55,
	WindowTopbarIcon = Color3.fromHex("#ff2d55"),
})

WindUI:SetTheme("Chaos")
LOADUI.step(0.4, "Building window")
local Window

do
	local v3 = WindUI
	local createWindow = v3.CreateWindow

	local tbl = {
		Title = "Chaos Hub",
		Icon = "solar:fire-bold",
		Author = "Murder Mystery 2",
		Folder = "ChaosHub",
		Background = CHAOS.Background ~= "" and CHAOS.Background or nil,
		Size = UDim2.fromOffset(math.max(560, math.min(850, (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)).X - 24)), math.max(350, math.min(560, (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)).Y - 24))),
	}

	tbl.MaxSize = Vector2.new(850, 560)
	tbl.HideSearchBar = false
	tbl.Transparent = true
	tbl.Theme = "Chaos"
	tbl.Resizable = true
	tbl.ToggleKey = nil
	tbl.BackgroundImageTransparency = 0.35
	tbl.Acrylic = false
	tbl.ShadowTransparency = 0.2
	tbl.Radius = 22
	tbl.IconRadius = 1
	tbl.IconSize = 27
	tbl.SideBarWidth = 170
	tbl.Topbar = { Height = 54, ButtonsType = "Default" }
	tbl.User = { Enabled = false, Anonymous = false }
	Window = createWindow(v3, tbl)
end

do
	local tags = {
		{ Title = "Chaos Hub", Icon = "flame" },
		{ Title = "Mobile & PC", Icon = "smartphone" },
	}

	if CHAOS.DiscordInvite ~= "" then
		table.insert(tags, 2, { Title = "discord.gg/" .. CHAOS.DiscordInvite, Icon = "message-square-more" })
	end

	for _, tag in ipairs(tags) do
		Window:Tag({ Title = tag.Title, Icon = tag.Icon, Color = Color3.fromHex("#ffffff"), Radius = 8 })
		CHAOS.TagTitles[tag.Title] = true
	end
end

task.spawn(function()
	local tbl = table.clone(CHAOS.TagTitles)
	local colorSequence = ColorSequence.new
	local tbl2 = {}
	local v3 = ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 12, 30))
	local v4 = ColorSequenceKeypoint.new(0.35, Color3.fromRGB(122, 14, 44))
	local v5 = ColorSequenceKeypoint.new(0.7, Color3.fromRGB(70, 12, 34))
	local new = ColorSequenceKeypoint.new
	local color = Color3.fromRGB
	tbl2[1] = v3
	tbl2[2] = v4
	tbl2[3] = v5

	do
		local values = table.pack(new(1, color(96, 16, 40)))
		table.move(values, 1, values.n, 4, tbl2)
	end

	local v6 = colorSequence(tbl2)
	local color2 = Color3.fromRGB(255, 227, 234)

	for i = 1, 120 do
		local n = 0

		pcall(function()
			for _, descendant in ipairs(Window.UIElements.Main:GetDescendants()) do
				if descendant:IsA("TextLabel") and tbl[descendant.Text] then
					local parent = descendant.Parent and descendant.Parent.Parent

					if parent and parent:IsA("ImageLabel") then
						if not parent:FindFirstChildWhichIsA("UIGradient") then
							local uiGradient = Instance.new("UIGradient")
							uiGradient.Rotation = 45
							uiGradient.Color = v6
							uiGradient.Parent = parent
						end

						for _, descendant2 in ipairs(parent:GetDescendants()) do
							if descendant2:IsA("TextLabel") then
								descendant2.TextColor3 = color2
							elseif descendant2:IsA("ImageLabel") and descendant2 ~= parent then
								descendant2.ImageColor3 = color2
							end
						end

						n += 1
					end
				end
			end
		end)

		local n2 = 0

		for k in pairs(tbl) do
			n2 += 1
		end

		if n >= n2 then
			local tbl3 = {}

			pcall(function()
				for _, descendant in ipairs(Window.UIElements.Main:GetDescendants()) do
					if descendant:IsA("TextLabel") and tbl[descendant.Text] and descendant.Parent then
						local v7 = nil

						for _, child in ipairs(descendant.Parent:GetChildren()) do
							if child ~= descendant and child:IsA("GuiObject") then
								v7 = child
							end
						end

						if v7 then
							tbl3[#tbl3 + 1] = { lbl = descendant, icon = v7 }
						end
					end
				end
			end)

			local function fn(arg, arg2)
				if arg2 then
					local uiListLayout = arg.lbl.Parent and arg.lbl.Parent:FindFirstChildOfClass("UIListLayout")

					if uiListLayout then
						local parent = uiListLayout.Parent
						uiListLayout.Parent = nil
						RunService.RenderStepped:Wait()

						if parent.Parent then
							uiListLayout.Parent = parent
						end
					end

					return
				end

				local size = arg.icon.Size
				arg.icon.Size = UDim2.new(size.X.Scale, size.X.Offset + 1, size.Y.Scale, size.Y.Offset)
				RunService.RenderStepped:Wait()

				if arg.icon.Parent then
					arg.icon.Size = size
				end
			end

			local now = os.clock()
			local n3 = 0

			while _G.ChaosHub == Window and n3 < 40 do
				for _, v7 in ipairs(tbl3) do
					if v7.lbl.Parent and v7.icon.Parent and v7.icon.AbsoluteSize.X > 0 and v7.lbl.AbsoluteSize.X > 0 and v7.lbl.AbsolutePosition.X < v7.icon.AbsolutePosition.X + v7.icon.AbsoluteSize.X then
						n3 += 1
						pcall(fn, v7, n3 > 6)
					end
				end

				task.wait(os.clock() - now < 25 and 0.3 or 3)
			end

			return
		end

		RunService.RenderStepped:Wait()
	end
end)

Window:SetBackgroundTransparency(0.4)

task.spawn(function()
	local RunService_ = game:GetService("RunService")

	for i = 1, 120 do
		local background = Window.UIElements and Window.UIElements.Main and Window.UIElements.Main:FindFirstChild("Background")

		if background then
			local flag = false

			for _, child in ipairs(background:GetChildren()) do
				if child:IsA("ImageLabel") and child.Size == UDim2.new(1, 0, 1, 0) then
					child.ScaleType = Enum.ScaleType.Stretch
					flag = true
				end
			end

			if flag then
				return
			end
		end

		RunService_.RenderStepped:Wait()
	end
end)

task.spawn(function()
	local TweenService_ = game:GetService("TweenService")
	local RunService_ = game:GetService("RunService")

	local function fn()
		local main = Window.UIElements and Window.UIElements.Main
		if not main then
			return nil
		end
		local topbar = main:FindFirstChild("Topbar", true)

		for _, v3 in ipairs({ "Left", "Title", "Title" }) do
			topbar = topbar and topbar:FindFirstChild(v3)
		end

		if topbar and topbar:IsA("TextLabel") then
			return topbar
		end

		for _, descendant in ipairs(main:GetDescendants()) do
			if descendant:IsA("TextLabel") and descendant.Text == Window.Title then
				return descendant
			end
		end

		return nil
	end

	local v3 = nil

	for i = 1, 120 do
		v3 = fn()
		if not v3 then
			RunService_.RenderStepped:Wait()
			continue
		end
		break
	end

	if not v3 or v3:FindFirstChild("ChaosTitleSheen") then
		return
	end
	local uiGradient = v3:FindFirstChildWhichIsA("UIGradient")

	if uiGradient then
		uiGradient:Destroy()
	end

	local uiGradient2 = Instance.new("UIGradient")
	uiGradient2.Name = "ChaosTitleSheen"
	uiGradient2.Rotation = 12
	local colorSequence = ColorSequence.new
	local tbl = {}
	local v4 = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 92, 122))
	local v5 = ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 255, 255))
	local v6 = ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 255, 255))
	local new = ColorSequenceKeypoint.new
	local color = Color3.fromRGB
	tbl[1] = v4
	tbl[2] = v5
	tbl[3] = v6

	do
		local values = table.pack(new(1, color(255, 92, 122)))
		table.move(values, 1, values.n, 4, tbl)
	end

	uiGradient2.Color = colorSequence(tbl)
	uiGradient2.Offset = Vector2.new(-0.55000001192092896, 0)
	uiGradient2.Parent = v3
	local uiStroke = Instance.new("UIStroke")
	uiStroke.Name = "ChaosTitleGlow"
	uiStroke.Color = Color3.fromRGB(255, 45, 85)
	uiStroke.Thickness = 1.4
	uiStroke.Transparency = 0.82
	uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	uiStroke.Parent = v3
	TweenService_:Create(uiGradient2, TweenInfo.new(2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Offset = Vector2.new(0.55000001192092896, 0) }):Play()
	TweenService_:Create(uiStroke, TweenInfo.new(1.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.42 }):Play()
end)

local fromHex = Color3.fromHex

Window:EditOpenButton({
	Title = "Chaos",
	Icon = "solar:fire-bold",
	CornerRadius = UDim.new(0, 16),
	StrokeThickness = 2,
	Color = ColorSequence.new(Color3.fromHex("#ff2d55"), fromHex("#7a0e2c")),
	OnlyMobile = false,
	Enabled = true,
	Draggable = true,
})

_G.ChaosHub = Window
local Hub

Hub = {
	farmTargetTime = 0,
	shellsOn = false,
	shellsRunning = false,
	flingAllRunning = false,
	hudScale = 1,
	flingWhenDone = false,
	flingDoneFired = false,
	sawCoins = false,
	lastMap = nil,
	killWhenFull = false,
	killFired = false,
	el = {},
	conns = {},
	revealed = {},
	clipWas = {},
	farmClipWas = {},
	config = nil,
	hudBtns = {},
	hudPos = {},
	cfgSnapshot = nil,
	cfgWiped = false,
	hudDir = "WindUI/ChaosHub/hud",
	hudFile = "WindUI/ChaosHub/hud/autosave.json",
}

pcall(function()
	if makefolder and isfolder and not isfolder(Hub.hudDir) then
		makefolder(Hub.hudDir)
	end
end)

Hub.sfxId = {
	error = 131039887376992,
	gun = 131390520971848,
	click = 139800881181209,
	toggle = 136108770017536,
}

Hub.sfxVol = { error = 0.55, gun = 0.75, click = 0.65, toggle = 0.6 }
Hub.sfxOn = { error = true, gun = true, click = true, toggle = true }
Hub.sfxReady = false
Hub.sfxQuiet = false
Hub.sfx = {}

Hub.playSfx = function(name)
	if not Hub.sfxOn[name] then
		return
	end
	local v3 = Hub.sfxId[name]
	if not v3 then
		return
	end

	pcall(function()
		local SoundService = game:GetService("SoundService")
		local chaosSFX = SoundService:FindFirstChild("ChaosSFX")

		if not chaosSFX then
			chaosSFX = Instance.new("Folder")
			chaosSFX.Name = "ChaosSFX"
			chaosSFX.Parent = SoundService
		end

		local sound = Hub.sfx[name]

		if not sound or not sound.Parent then
			sound = chaosSFX:FindFirstChild(name) or Instance.new("Sound")
			sound.Name = name
			sound.SoundId = "rbxassetid://" .. v3
			sound.Volume = Hub.sfxVol[name] or 0.5
			sound.Parent = chaosSFX
			Hub.sfx[name] = sound
		end

		sound.TimePosition = 0
		sound:Play()
	end)
end

local tab = Window.Tab

Window.Tab = function(arg, arg2)
	local v3 = tab(arg, arg2)

	if type(v3) == "table" and type(v3.Toggle) == "function" then
		local toggle = v3.Toggle

		v3.Toggle = function(arg3, arg4)
			if type(arg4) == "table" then
				local callback = arg4.Callback

				arg4.Callback = function(...)
					if Hub.sfxReady and not Hub.sfxQuiet then
						Hub.playSfx("toggle")
					end

					if callback then
						return callback(...)
					end
				end
			end

			return toggle(arg3, arg4)
		end
	end

	return v3
end

Hub.notifyReady = false
Hub.realNotify = WindUI.Notify

WindUI.Notify = function(arg, arg2)
	if not Hub.notifyReady then
		return
	end

	if type(arg2) == "table" and (arg2.Icon == "x" or arg2.Icon == "clock") then
		Hub.playSfx("error")
	end

	return Hub.realNotify(arg, arg2)
end

Hub.notifyNow = function(arg)
	return Hub.realNotify(WindUI, arg)
end

task.delay(4, function()
	Hub.notifyReady = true
end)

task.delay(20, function()
	Hub.sfxReady = true
end)

task.spawn(function()
	local CoreGui_ = game:GetService("CoreGui")

	local function fn(child)
		if not (child and child:IsA("GuiObject")) then
			return
		end

		task.spawn(function()
			local imageLabel = nil

			for i = 1, 60 do
				imageLabel = child:FindFirstChildWhichIsA("ImageLabel")
				if not (imageLabel or not child.Parent) then
					task.wait()
					continue
				end
				break
			end

			if not imageLabel or imageLabel:FindFirstChild("ChaosToastRamp") then
				return
			end
			local uiGradient = Instance.new("UIGradient")
			uiGradient.Name = "ChaosToastRamp"
			uiGradient.Rotation = 45

			uiGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 45, 85)),
			})

			uiGradient.Parent = imageLabel
		end)
	end

	local windUINotifications = nil

	for i = 1, 900 do
		windUINotifications = CoreGui_:FindFirstChild("WindUI/Notifications", true)
		if not windUINotifications then
			task.wait(0.2)
			continue
		end
		break
	end

	if not windUINotifications then
		return
	end
	local frame = nil

	for i = 1, 900 do
		frame = windUINotifications:FindFirstChildWhichIsA("Frame")
		if not frame then
			task.wait(0.2)
			continue
		end
		break
	end

	if not frame then
		return
	end

	for _, child in ipairs(frame:GetChildren()) do
		fn(child)
	end

	frame.ChildAdded:Connect(fn)
end)

Hub.findOpenPill = function()
	local windUI = (gethui and gethui() or game:GetService("CoreGui")):FindFirstChild("WindUI")
	windUI = windUI and windUI:FindFirstChild("Window")
	if not windUI then
		return nil, nil
	end
	local v3 = nil
	local v4 = nil

	for _, child in ipairs(windUI:GetChildren()) do
		if child:IsA("Frame") then
			if child:FindFirstChild("Main") then
				v3 = child
			elseif child:FindFirstChildWhichIsA("TextButton", true) then
				v4 = child
			end
		end
	end

	return v4, v3
end

Hub.pinOpenPill = function()
	task.spawn(function()
		local v3 = nil
		local v4 = nil

		for i = 1, 200 do
			v3, v4 = Hub.findOpenPill()
			if not (v3 and v4) then
				task.wait(0.05)
				continue
			end
			break
		end

		if not (v3 and v4) then
			return
		end

		local function fn()
			local visible = not v4.Visible

			if v3.Visible ~= visible then
				v3.Visible = visible
			end
		end

		fn()
		Hub.conns[#Hub.conns + 1] = v4:GetPropertyChangedSignal("Visible"):Connect(fn)
		Hub.conns[#Hub.conns + 1] = v3:GetPropertyChangedSignal("Visible"):Connect(fn)
	end)
end

Hub.mouseAimPoint = function()
	local currentCamera = Workspace.CurrentCamera
	if not currentCamera then
		return nil
	end

	local ok, result = pcall(function()
		local mouseLocation = UserInputService:GetMouseLocation()
		local v3 = currentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { LocalPlayer.Character }
		local hit = Workspace:Raycast(v3.Origin, v3.Direction * 300, raycastParams)
		return hit and hit.Position or v3.Origin + v3.Direction * 300
	end)

	return ok and result or nil
end

Hub.xrayWas = {}
Hub.xrayOn = false

Hub.setXray = function(xrayOn)
	Hub.xrayOn = xrayOn

	if xrayOn then
		for _, descendant in ipairs(Workspace:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant.Transparency < 0.5 then
				local model = descendant:FindFirstAncestorWhichIsA("Model")

				if not (model and Players:GetPlayerFromCharacter(model)) then
					if Hub.xrayWas[descendant] == nil then
						Hub.xrayWas[descendant] = descendant.Transparency
					end

					descendant.Transparency = 0.5
				end
			end
		end
	else
		for k, v3 in next, Hub.xrayWas, nil do
			pcall(function()
				if k.Parent then
					k.Transparency = v3
				end
			end)
		end

		Hub.xrayWas = {}
	end
end

Hub.dropConns = function(arg)
	if type(arg) ~= "table" then
		return
	end

	for _, v3 in ipairs(arg) do
		pcall(function()
			v3:Disconnect()
		end)
	end

	for i = #arg, 1, -1 do
		arg[i] = nil
	end
end

Hub.unreveal = function()
	for k, v3 in next, Hub.revealed, nil do
		pcall(function()
			if k.Parent then
				k.Transparency = v3
			end
		end)
	end

	Hub.revealed = {}
end

Hub.reclip = function(arg)
	for k in next, arg, nil do
		pcall(function()
			if k.Parent then
				k.CanCollide = true
			end
		end)
	end

	for k in next, arg, nil do
		arg[k] = nil
	end
end

Hub.DISCORD_INVITE = CHAOS.DiscordInvite
Hub.DISCORD_FETCH = CHAOS.DiscordFetchCode
Hub.discordInfo = nil
Hub.discordTried = false

Hub.discordFetch = function()
	if Hub.discordTried then
		return Hub.discordInfo
	end
	Hub.discordTried = true

	if Hub.DISCORD_FETCH == "" then
		return nil
	end

	local str = "https://discord.com/api/v10/invites/" .. Hub.DISCORD_FETCH .. "?with_counts=true&with_expiration=true"
	local body = nil
	local request_ = WindUI and WindUI.Creator and WindUI.Creator.Request or syn and syn.request or http_request or request
	local request_2

	if request_ then
		request_2 = request_
	else
		request_2 = http and http.request
	end

	if request_2 then
		local ok, result = pcall(function()
			return request_2({ Url = str, Method = "GET", Headers = { ["User-Agent"] = "Chaos/1", Accept = "application/json" } })
		end)

		ok = ok and result

		if ok then
			ok = tonumber(result.StatusCode or 200) == 200
		end

		if ok then
			body = result.Body
		end
	end

	if not body then
		local ok, result = pcall(function()
			return game:HttpGet(str)
		end)

		if ok then
			body = result
		end
	end

	if not body then
		return nil
	end

	local ok, result = pcall(function()
		return game:GetService("HttpService"):JSONDecode(body)
	end)

	if not ok or type(result) ~= "table" or not result.guild then
		return nil
	end
	local icon = result.guild.id and result.guild.icon
	local str2 = nil

	if icon then
		str2 = "https://cdn.discordapp.com/icons/" .. result.guild.id .. "/" .. result.guild.icon .. ".png?size=1024"
	end

	Hub.discordInfo = {
		name = result.guild.name or "Chaos Hub",
		members = result.approximate_member_count,
		online = result.approximate_presence_count,
		icon = str2,
	}

	return Hub.discordInfo
end

Hub.CLIPBOARD_FNS = {
	"setclipboard",
	"toclipboard",
	"tosetclipboard",
	"set_clipboard",
	"write_clipboard",
	"setClipboard",
}

Hub.copyText = function(arg)
	local genv = getgenv and getgenv() or _G

	for _, clipboardFn in ipairs(Hub.CLIPBOARD_FNS) do
		local value = rawget(genv, clipboardFn)
		local result

		if type(value) ~= "function" then
			local ok

			ok, result = pcall(function()
				return getfenv(0)[clipboardFn]
			end)

			if not (ok and type(result) == "function") then
				result = value
			end
		else
			result = value
		end

		if type(result) == "function" and pcall(result, arg) then
			return true
		end
	end

	local v3 = ipairs
	local tbl2 = {}
	local tbl3 = { syn, "write_clipboard" }
	local tbl4 = { syn, "set_clipboard" }
	local tbl5 = { rawget(genv, "Clipboard"), "set" }
	local tbl6 = { rawget(genv, "Clipboard"), "Set" }
	tbl2[1] = tbl3
	tbl2[2] = tbl4
	tbl2[3] = tbl5
	tbl2[4] = tbl6

	for _, v4 in v3(tbl2) do
		local v5 = v4[1]
		local v6 = v4[2]

		if type(v5) == "table" and type(rawget(v5, v6)) == "function" then
			if pcall(v5[v6], arg) then
				return true
			end
		end
	end

	return false
end

Hub.copyInvite = function()
	local str = "https://discord.gg/" .. Hub.DISCORD_INVITE
	return Hub.copyText(str), str
end

Hub.discordCard = function(arg)
	if Hub.DISCORD_INVITE == "" then
		return
	end

	local v3 = Hub.discordFetch()

	local tbl2 = {
		Title = "Join Server",
		Callback = function()
			local v4, v5 = Hub.copyInvite()

			WindUI:Notify({
				Title = v4 and "Copied!" or "Discord",
				Content = v4 and v5 .. " is on your clipboard." or v5,
				Duration = 5,
				Icon = v4 and "check" or "info",
			})
		end,
	}

	local paragraph = arg.Paragraph
	local tbl3 = { Title = v3 and v3.name or "Chaos Hub" }
	local str

	if v3 then
		str = "Member Count : " .. tostring(v3.members or "?")
	else
		str = v3
	end

	tbl3.Desc = (str or "discord.gg/" .. Hub.DISCORD_INVITE) .. [[

Join the Chaos server to report bugs, suggest features or ask a question!]]

	tbl3.Image = v3 and v3.icon or "message-square-more"
	tbl3.ImageSize = 48
	tbl3.Buttons = { tbl2 }
	paragraph(arg, tbl3)
end

task.spawn(function()
	local RunService_ = game:GetService("RunService")

	for i = 1, 300 do
		local main = Window.UIElements and Window.UIElements.Main

		if main then
			if not Hub.bgAsset then
				local background = main:FindFirstChild("Background")
				local v3 = ipairs
				local children = background and background:GetChildren() or {}

				for _, child in v3(children) do
					if child:IsA("ImageLabel") and child.Size == UDim2.new(1, 0, 1, 0) and tostring(child.Image) ~= "" then
						Hub.bgAsset = child.Image
					end
				end
			end

			if not Hub.markIcon then
				local topbar = main:FindFirstChild("Topbar", true)
				local v3 = ipairs
				topbar = topbar and topbar:GetDescendants() or {}

				for _, v4 in v3(topbar) do
					if v4:IsA("ImageLabel") and v4.Size == UDim2.new(1, 0, 1, 0) and tostring(v4.Image):find("rbxassetid", 1, true) then
						Hub.markIcon = v4:Clone()
						break
					end
				end
			end

			if Hub.bgAsset and Hub.markIcon then
				return
			end
		end

		RunService_.RenderStepped:Wait()
	end
end)

Hub.card = function(arg)
	local tbl2 = arg or {}

	local function fn()
	end

	pcall(function()
		local hui = gethui and gethui() or CoreGui
		local chaosCard = hui:FindFirstChild("ChaosCard")

		if chaosCard then
			chaosCard:Destroy()
		end

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "ChaosCard"
		screenGui.IgnoreGuiInset = true
		screenGui.ResetOnSpawn = false
		screenGui.DisplayOrder = 99999
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.Parent = hui
		local TweenService_ = game:GetService("TweenService")
		local color2 = Color3.fromRGB(255, 45, 85)
		local color3 = Color3.fromRGB(196, 170, 182)
		local color4 = Color3.fromRGB(205, 186, 195)
		local color5 = Color3.fromRGB(36, 14, 25)
		local color6 = Color3.fromRGB(255, 227, 234)
		local color7 = Color3.fromRGB(255, 45, 85)
		local color8 = Color3.fromRGB(255, 255, 255)
		local color9 = Color3.fromRGB(247, 241, 243)
		local actions = tbl2.actions
		local flag = type(actions) == "table" and #actions > 0
		local hasInvite = Hub.DISCORD_INVITE ~= ""
		local n = (flag and 254 or 204) - (hasInvite and 0 or 60)
		local textButton = Instance.new("TextButton")
		textButton.Size = UDim2.fromScale(1, 1)
		textButton.BackgroundColor3 = Color3.new(0, 0, 0)
		textButton.BackgroundTransparency = 1
		textButton.BorderSizePixel = 0
		textButton.AutoButtonColor = false
		textButton.Text = ""
		textButton.Parent = screenGui
		local frame = Instance.new("Frame")
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.Position = UDim2.fromScale(0.5, 0.5)
		frame.Size = UDim2.fromOffset(math.min(440, math.max(300, (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.X or 800) - 40)), n)
		frame.BackgroundColor3 = Color3.fromRGB(18, 10, 16)
		frame.BackgroundTransparency = 1
		frame.BorderSizePixel = 0
		frame.ClipsDescendants = true
		frame.Parent = screenGui
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 22)
		local uiScale = Instance.new("UIScale", frame)
		uiScale.Scale = 0.96
		local uiGradient = Instance.new("UIGradient", frame)
		uiGradient.Rotation = 90
		local new = ColorSequenceKeypoint.new
		local color10 = Color3.fromRGB
		uiGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 14, 26)), new(1, color10(11, 8, 12)) })
		local uiStroke = Instance.new("UIStroke", frame)
		uiStroke.Color = color2
		uiStroke.Thickness = 1
		uiStroke.Transparency = 1
		local flag2 = Hub.bgAsset and Hub.bgAsset ~= ""
		local imageLabel = nil

		if flag2 then
			imageLabel = Instance.new("ImageLabel")
			imageLabel.Size = UDim2.fromScale(1, 1)
			imageLabel.BackgroundTransparency = 1
			imageLabel.Image = Hub.bgAsset
			imageLabel.ScaleType = Enum.ScaleType.Crop
			imageLabel.ImageTransparency = 1
			imageLabel.ZIndex = 0
			imageLabel.Parent = frame
			Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(0, 22)
		end

		local frame2 = Instance.new("Frame")
		frame2.Position = UDim2.fromOffset(22, 20)
		frame2.Size = UDim2.fromOffset(48, 48)
		frame2.BackgroundColor3 = Color3.fromRGB(46, 16, 30)
		frame2.BackgroundTransparency = 1
		frame2.BorderSizePixel = 0
		frame2.ZIndex = 1
		frame2.Parent = frame
		Instance.new("UICorner", frame2).CornerRadius = UDim.new(1, 0)
		local uiStroke2 = Instance.new("UIStroke", frame2)
		uiStroke2.Color = color2
		uiStroke2.Thickness = 1
		uiStroke2.Transparency = 1
		local clone

		if Hub.markIcon then
			clone = Hub.markIcon:Clone()
		else
			clone = Instance.new("ImageLabel")
			clone.Image = "rbxassetid://135755743158580"
		end

		clone.Name = "Mark"
		clone.AnchorPoint = Vector2.new(0.5, 0.5)
		clone.Position = UDim2.fromScale(0.5, 0.5)
		clone.Size = UDim2.fromOffset(26, 26)
		clone.BackgroundTransparency = 1
		clone.ImageColor3 = color6
		clone.ImageTransparency = 1
		clone.Visible = true
		clone.Parent = frame2
		local textLabel = Instance.new("TextLabel")
		textLabel.Position = UDim2.fromOffset(86, 22)
		textLabel.Size = UDim2.new(1, -108, 0, 26)
		textLabel.BackgroundTransparency = 1
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextSize = 22
		textLabel.TextXAlignment = Enum.TextXAlignment.Left
		textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		textLabel.TextTransparency = 1
		textLabel.Text = tostring(tbl2.title or "Chaos")
		textLabel.ZIndex = 1
		textLabel.Parent = frame
		local uiGradient2 = Instance.new("UIGradient", textLabel)
		uiGradient2.Rotation = 10
		local colorSequence = ColorSequence.new
		local tbl3 = {}
		local v3 = ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 107, 134))
		local v4 = ColorSequenceKeypoint.new(0.42, Color3.fromRGB(255, 255, 255))
		local v5 = ColorSequenceKeypoint.new(0.58, Color3.fromRGB(255, 255, 255))
		local new2 = ColorSequenceKeypoint.new
		local color11 = Color3.fromRGB
		tbl3[1] = v3
		tbl3[2] = v4
		tbl3[3] = v5

		do
			local values = table.pack(new2(1, color11(255, 107, 134)))
			table.move(values, 1, values.n, 4, tbl3)
		end

		uiGradient2.Color = colorSequence(tbl3)
		local textLabel2 = Instance.new("TextLabel")
		textLabel2.Position = UDim2.fromOffset(86, 50)
		textLabel2.Size = UDim2.new(1, -108, 0, 18)
		textLabel2.BackgroundTransparency = 1
		textLabel2.Font = Enum.Font.Gotham
		textLabel2.TextSize = 14
		textLabel2.TextXAlignment = Enum.TextXAlignment.Left
		textLabel2.TextColor3 = color3
		textLabel2.TextTransparency = 1
		textLabel2.Text = tostring(tbl2.subtitle or "")
		textLabel2.ZIndex = 1
		textLabel2.Parent = frame
		local textLabel3 = Instance.new("TextLabel")
		textLabel3.Position = UDim2.fromOffset(22, 82)
		textLabel3.Size = UDim2.new(1, -44, 0, 42)
		textLabel3.BackgroundTransparency = 1
		textLabel3.Font = Enum.Font.Gotham
		textLabel3.TextSize = 15
		textLabel3.LineHeight = 1.25
		textLabel3.TextWrapped = true
		textLabel3.TextXAlignment = Enum.TextXAlignment.Left
		textLabel3.TextYAlignment = Enum.TextYAlignment.Top
		textLabel3.TextColor3 = color4
		textLabel3.TextTransparency = 1
		textLabel3.Text = tostring(tbl2.body or "")
		textLabel3.ZIndex = 1
		textLabel3.Parent = frame
		local frame3 = Instance.new("Frame")
		frame3.Position = UDim2.fromOffset(22, 136)
		frame3.Size = UDim2.new(1, -44, 0, 48)
		frame3.BackgroundColor3 = color5
		frame3.BackgroundTransparency = 1
		frame3.BorderSizePixel = 0
		frame3.ZIndex = 1
		frame3.Visible = hasInvite
		frame3.Parent = frame
		Instance.new("UICorner", frame3).CornerRadius = UDim.new(0, 14)
		local uiStroke3 = Instance.new("UIStroke", frame3)
		uiStroke3.Color = color2
		uiStroke3.Thickness = 1
		uiStroke3.Transparency = 1
		local textLabel4 = Instance.new("TextLabel")
		textLabel4.AnchorPoint = Vector2.new(0, 0.5)
		textLabel4.Position = UDim2.new(0, 15, 0.5, 0)
		textLabel4.Size = UDim2.new(1, -135, 0, 20)
		textLabel4.BackgroundTransparency = 1
		textLabel4.Font = Enum.Font.Gotham
		textLabel4.TextSize = 15
		textLabel4.TextXAlignment = Enum.TextXAlignment.Left
		textLabel4.TextColor3 = color6
		textLabel4.TextTransparency = 1
		textLabel4.Text = "discord.gg/" .. Hub.DISCORD_INVITE
		textLabel4.Parent = frame3
		local textButton2 = Instance.new("TextButton")
		textButton2.AnchorPoint = Vector2.new(1, 0.5)
		textButton2.Position = UDim2.new(1, -7, 0.5, 0)
		textButton2.Size = UDim2.fromOffset(100, 34)
		textButton2.BackgroundColor3 = color7
		textButton2.BackgroundTransparency = 1
		textButton2.BorderSizePixel = 0
		textButton2.AutoButtonColor = false
		textButton2.Font = Enum.Font.GothamMedium
		textButton2.TextSize = 15
		textButton2.TextColor3 = color8
		textButton2.TextTransparency = 1
		textButton2.Text = "Copy"
		textButton2.Parent = frame3
		Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 11)

		fn = function()
			pcall(function()
				screenGui:Destroy()
			end)
		end

		local function fn2(arg2, arg3)
			local n2 = 0

			local function fn3()
				local now = os.clock()
				if now - n2 < 0.25 then
					return
				end
				n2 = now
				arg3()
			end

			arg2.MouseButton1Click:Connect(fn3)
			arg2.TouchTap:Connect(fn3)
		end

		local tweenInfo = TweenInfo.new(0.12, Enum.EasingStyle.Quad)

		textButton2.MouseEnter:Connect(function()
			TweenService_:Create(textButton2, tweenInfo, { BackgroundColor3 = Color3.fromRGB(255, 92, 122) }):Play()
		end)

		textButton2.MouseLeave:Connect(function()
			TweenService_:Create(textButton2, tweenInfo, { BackgroundColor3 = color7 }):Play()
		end)

		local uiScale2 = Instance.new("UIScale", textButton2)

		textButton2.MouseButton1Down:Connect(function()
			TweenService_:Create(uiScale2, TweenInfo.new(0.07), { Scale = 0.96 }):Play()
		end)

		textButton2.MouseButton1Up:Connect(function()
			TweenService_:Create(uiScale2, TweenInfo.new(0.12), { Scale = 1 }):Play()
		end)

		fn2(textButton2, function()
			TweenService_:Create(uiScale2, TweenInfo.new(0.12), { Scale = 1 }):Play()
			Hub.copyInvite()
			textButton2.Text = "Copied"
			textLabel4.Text = "Copied to your clipboard"

			task.delay(1.8, function()
				if textButton2.Parent then
					textButton2.Text = "Copy"
				end

				if textLabel4.Parent then
					textLabel4.Text = "discord.gg/" .. Hub.DISCORD_INVITE
				end
			end)
		end)

		fn2(textButton, fn)
		local tbl4 = {}

		if flag then
			local frame4 = Instance.new("Frame")
			frame4.AnchorPoint = Vector2.new(1, 0)
			frame4.Position = UDim2.new(1, -22, 0, hasInvite and 196 or 136)
			frame4.Size = UDim2.new(1, -44, 0, 38)
			frame4.BackgroundTransparency = 1
			frame4.ZIndex = 1
			frame4.Parent = frame
			local uiListLayout = Instance.new("UIListLayout", frame4)
			uiListLayout.FillDirection = Enum.FillDirection.Horizontal
			uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
			uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			uiListLayout.Padding = UDim.new(0, 10)
			uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			local n2 = #actions
			local offset = uiListLayout.Padding.Offset
			local n3 = 0

			for _, action in ipairs(actions) do
				n3 += action.flex or 1
			end

			for i, action in ipairs(actions) do
				local tint = action.tint or action.primary and color7 or Color3.fromRGB(42, 18, 30)
				local primary = action.primary and color8 or color9
				local textButton3 = Instance.new("TextButton")
				textButton3.LayoutOrder = i
				local n4 = (action.flex or 1) / n3
				textButton3.Size = action.width and UDim2.fromOffset(action.width, 36) or UDim2.new(n4, -offset * (n2 - 1) * n4, 0, 36)
				textButton3.BackgroundColor3 = tint
				textButton3.BackgroundTransparency = 1
				textButton3.BorderSizePixel = 0
				textButton3.AutoButtonColor = false
				textButton3.Font = Enum.Font.GothamMedium
				textButton3.TextSize = 15
				textButton3.TextColor3 = primary
				textButton3.TextTransparency = 1
				textButton3.Text = tostring(action.label or "")
				textButton3.Parent = frame4
				Instance.new("UICorner", textButton3).CornerRadius = UDim.new(0, 11)

				if not action.primary and not action.tint then
					local uiStroke4 = Instance.new("UIStroke", textButton3)
					uiStroke4.Color = color2
					uiStroke4.Thickness = 1
					uiStroke4.Transparency = 1
					table.insert(tbl4, { obj = uiStroke4, prop = "Transparency", to = 0.5 })
				end

				table.insert(tbl4, { obj = textButton3, prop = "BackgroundTransparency", to = 0 })
				table.insert(tbl4, { obj = textButton3, prop = "TextTransparency", to = 0 })
				local uiScale3 = Instance.new("UIScale", textButton3)

				textButton3.MouseButton1Down:Connect(function()
					TweenService_:Create(uiScale3, TweenInfo.new(0.07), { Scale = 0.96 }):Play()
				end)

				textButton3.MouseButton1Up:Connect(function()
					TweenService_:Create(uiScale3, TweenInfo.new(0.12), { Scale = 1 }):Play()
				end)

				local callback = action.callback

				fn2(textButton3, function()
					TweenService_:Create(uiScale3, TweenInfo.new(0.12), { Scale = 1 }):Play()

					if action.closes ~= false then
						fn()
					end

					if callback then
						task.spawn(callback)
					end
				end)
			end
		end

		local tweenInfo2 = TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local tweenInfo3 = TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		frame.Position = UDim2.fromScale(0.5, 0.52)
		TweenService_:Create(frame, tweenInfo3, { Position = UDim2.fromScale(0.5, 0.5) }):Play()
		TweenService_:Create(uiScale, tweenInfo3, { Scale = 1 }):Play()
		TweenService_:Create(textButton, tweenInfo2, { BackgroundTransparency = 0.5 }):Play()
		TweenService_:Create(frame, tweenInfo2, { BackgroundTransparency = 0 }):Play()
		TweenService_:Create(uiStroke, tweenInfo2, { Transparency = 0.42 }):Play()
		TweenService_:Create(frame2, tweenInfo2, { BackgroundTransparency = 0 }):Play()
		TweenService_:Create(uiStroke2, tweenInfo2, { Transparency = 0.42 }):Play()
		TweenService_:Create(clone, tweenInfo2, { ImageTransparency = 0 }):Play()
		TweenService_:Create(textLabel, tweenInfo2, { TextTransparency = 0 }):Play()
		TweenService_:Create(textLabel2, tweenInfo2, { TextTransparency = 0 }):Play()
		TweenService_:Create(textLabel3, tweenInfo2, { TextTransparency = 0 }):Play()
		TweenService_:Create(frame3, tweenInfo2, { BackgroundTransparency = 0 }):Play()
		TweenService_:Create(uiStroke3, tweenInfo2, { Transparency = 0.42 }):Play()
		TweenService_:Create(textLabel4, tweenInfo2, { TextTransparency = 0 }):Play()
		TweenService_:Create(textButton2, tweenInfo2, { BackgroundTransparency = 0, TextTransparency = 0 }):Play()

		if imageLabel then
			TweenService_:Create(imageLabel, tweenInfo2, { ImageTransparency = 0.84 }):Play()
		end

		for _, v6 in ipairs(tbl4) do
			TweenService_:Create(v6.obj, tweenInfo2, { [v6.prop] = v6.to }):Play()
		end

		local timeout = tbl2.timeout or 25

		if timeout > 0 then
			task.delay(timeout, function()
				fn()
			end)
		end
	end)

	return fn
end

Hub.farewell = function()
	if _G.__ChaosReloading then
		return
	end

	if Hub.saidBye then
		return
	end
	Hub.saidBye = true

	Hub.card({
		title = "Bye bye!",
		subtitle = "Thanks for running Chaos",
		body = "Something let you down? Let us know.",
	})
end

Hub.inLobbyNow = function()
	local localPlayer = game:GetService("Players").LocalPlayer
	localPlayer = localPlayer and localPlayer:FindFirstChild("PlayerGui")
	localPlayer = localPlayer and localPlayer:FindFirstChild("MainGUI")
	localPlayer = localPlayer and localPlayer:FindFirstChild("Game")
	if not localPlayer then
		return true
	end
	return localPlayer:FindFirstChild("Inventory") == nil
end

Hub.coinFails = {}
Hub.coinSkips = {}

Hub.coinSkip = function(arg)
	local v3 = Hub.coinSkips[arg]
	if not v3 then
		return false
	end

	if v3 < tick() then
		Hub.coinSkips[arg] = nil
		Hub.coinFails[arg] = nil
		return false
	end

	return true
end

Hub.coinFailed = function(arg)
	local n = (Hub.coinFails[arg] or 0) + 1
	Hub.coinFails[arg] = n

	if n >= 2 then
		Hub.coinSkips[arg] = tick() + 20
	end
end

Hub.coinReset = function()
	local v3 = Hub
	Hub.coinFails = {}
	v3.coinSkips = {}
end

pcall(function()
	if not (isfile and delfile) then
		return
	end

	if isfile("WindUI/ChaosHub/config/chaos_hud.json") then
		if writefile and not isfile(Hub.hudFile) then
			writefile(Hub.hudFile, readfile("WindUI/ChaosHub/config/chaos_hud.json"))
		end

		delfile("WindUI/ChaosHub/config/chaos_hud.json")
	end

	if listfiles then
		for _, v3 in ipairs(listfiles("WindUI/ChaosHub/config")) do
			local match = tostring(v3):match("[^/\\]+$") or ""

			if match:match("^chaos_hud") then
				local match2 = match:match("^chaos_hud_(.+)%.json$")

				if match2 and writefile then
					pcall(function()
						writefile(Hub.hudDir .. "/" .. match2 .. ".json", readfile(v3))
					end)
				end

				pcall(function()
					delfile(v3)
				end)
			end
		end
	end
end)

pcall(function()
	if isfile and isfile(Hub.hudFile) then
		local data = game:GetService("HttpService"):JSONDecode(readfile(Hub.hudFile))

		if type(data) == "table" then
			Hub.hudPos = data
		end
	end
end)

pcall(function()
	Hub.config = Window.ConfigManager:CreateConfig("autosave")

	if Hub.config and Hub.config.SetAsCurrent then
		Hub.config:SetAsCurrent()
	end
end)

Players = game:GetService("Players")
RunService = game:GetService("RunService")
Workspace = game:GetService("Workspace")
ReplicatedStorage = game:GetService("ReplicatedStorage")
CoreGui = game:GetService("CoreGui")
HttpService = game:GetService("HttpService")
CollectionService = game:GetService("CollectionService")
local localPlayer, espOutlineOn, fullBodyEspOn, displayNameEspOn, gunEspOn, trapEspOn, espManager, getMurderer, getSheriff, anyPlayerEspOn
local refreshPlayerEsp, refreshGunEsp, refreshTrapEsp, startEspLoop, stopEspLoop

do
	local function fn9(arg)
		pcall(function()
			CollectionService:AddTag(arg, "WeaponPassthrough")
		end)
	end

	localPlayer = Players.LocalPlayer

	espColors = {
		murderer = Color3.fromRGB(255, 0, 4),
		sheriff = Color3.fromRGB(0, 153, 255),
		innocent = Color3.fromRGB(0, 255, 8),
		gun = Color3.fromRGB(0, 153, 255),
		trap = Color3.fromHex("#A855F7"),
	}

	espOutlineOn = false
	fullBodyEspOn = false
	displayNameEspOn = false
	gunEspOn = false
	trapEspOn = false
	local v4 = nil
	local index = {}
	index.__index = index

	index.new = function()
		local obj = setmetatable({}, index)
		obj.ScreenGui = Instance.new("ScreenGui")
		obj.ScreenGui.Name = "ChaosESP"
		obj.ScreenGui.IgnoreGuiInset = true
		obj.ScreenGui.ResetOnSpawn = false
		obj.ScreenGui.Parent = CoreGui
		obj.Groups = {}
		return obj
	end

	index.Add = function(arg, adornee, arg2)
		if not adornee then
			return
		end
		local highlight = Instance.new("Highlight")
		highlight.Name = "HL_" .. HttpService:GenerateGUID(false)
		highlight.Adornee = adornee
		highlight.FillColor = arg2.Color
		highlight.OutlineColor = arg2.Color
		highlight.FillTransparency = arg2.FillTransparency
		highlight.OutlineTransparency = arg2.OutlineTransparency
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Parent = arg.ScreenGui
		local tbl2 = arg.Groups[arg2.GroupName]

		if not tbl2 then
			tbl2 = {}
			arg.Groups[arg2.GroupName] = tbl2
		end

		table.insert(tbl2, highlight)

		if arg2.Label then
			local billboardGui = Instance.new("BillboardGui")
			billboardGui.Name = "LBL_" .. HttpService:GenerateGUID(false)
			billboardGui.Adornee = arg2.LabelAdornee or adornee
			billboardGui.AlwaysOnTop = true
			billboardGui.Size = UDim2.new(0, 140, 0, 16)
			billboardGui.StudsOffset = Vector3.new(0, arg2.LabelAdornee and 2.2 or 2, 0)

			if arg2.LabelMaxDistance then
				billboardGui.MaxDistance = arg2.LabelMaxDistance
			end

			billboardGui.Parent = arg.ScreenGui
			local textLabel = Instance.new("TextLabel")
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.FredokaOne
			textLabel.TextSize = 11
			textLabel.TextColor3 = arg2.Color
			textLabel.Text = arg2.Label
			textLabel.Parent = billboardGui
			local uiStroke = Instance.new("UIStroke")
			uiStroke.Thickness = 0.5
			uiStroke.Color = Color3.new(0, 0, 0)
			uiStroke.Parent = textLabel
			table.insert(tbl2, billboardGui)
		end
	end

	index.RemoveGroup = function(arg, arg2)
		local v5 = arg.Groups[arg2]
		if not v5 then
			return
		end

		for _, v6 in ipairs(v5) do
			v6.Adornee = nil
			v6:Destroy()
		end

		arg.Groups[arg2] = nil
	end

	index.Destroy = function(arg)
		for k in pairs(arg.Groups) do
			arg:RemoveGroup(k)
		end

		if arg.ScreenGui then
			arg.ScreenGui:Destroy()
		end
	end

	espManager = index.new()

	getMurderer = function()
		for _, player in ipairs(Players:GetPlayers()) do
			local backpack = player:FindFirstChildOfClass("Backpack")
			if backpack and backpack:FindFirstChild("Knife") then
				return player
			end
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character and player.Character:FindFirstChild("Knife") then
				return player
			end
		end

		if v4 then
			for k, v5 in pairs(v4) do
				if v5.Role == "Murderer" and Players:FindFirstChild(k) then
					return Players:FindFirstChild(k)
				end
			end
		end

		return nil
	end

	getSheriff = function()
		for _, player in ipairs(Players:GetPlayers()) do
			local backpack = player:FindFirstChildOfClass("Backpack")
			if backpack and backpack:FindFirstChild("Gun") then
				return player
			end
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character and player.Character:FindFirstChild("Gun") then
				return player
			end
		end

		if v4 then
			for k, v5 in pairs(v4) do
				if v5.Role == "Sheriff" and Players:FindFirstChild(k) then
					return Players:FindFirstChild(k)
				end
			end
		end

		return nil
	end

	local function fn10(arg)
		for _, descendant in ipairs(arg:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" and descendant.Transparency >= 1 then
				fn9(descendant)

				if Hub.revealed[descendant] == nil then
					Hub.revealed[descendant] = descendant.Transparency
				end

				descendant.Transparency = 0.9
			end
		end
	end

	ROLEBOX = { conns = {} }

	ROLEBOX.hide = function(instance)
		if not instance:IsA("BoxHandleAdornment") then
			return
		end
		instance.Visible = false

		table.insert(ROLEBOX.conns, instance:GetPropertyChangedSignal("Visible"):Connect(function()
			if instance.Visible then
				instance.Visible = false
			end
		end))
	end

	ROLEBOX.watch = function(arg)
		for _, descendant in ipairs(arg:GetDescendants()) do
			ROLEBOX.hide(descendant)
		end

		table.insert(ROLEBOX.conns, arg.DescendantAdded:Connect(ROLEBOX.hide))
	end

	ROLEBOX.start = function()
		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				ROLEBOX.watch(player.Character)
			end

			table.insert(ROLEBOX.conns, player.CharacterAdded:Connect(ROLEBOX.watch))
		end

		table.insert(ROLEBOX.conns, Players.PlayerAdded:Connect(function(player)
			table.insert(ROLEBOX.conns, player.CharacterAdded:Connect(ROLEBOX.watch))
		end))
	end

	ROLEBOX.stop = function()
		for _, conn in ipairs(ROLEBOX.conns) do
			pcall(function()
				conn:Disconnect()
			end)
		end

		ROLEBOX.conns = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				for _, descendant in ipairs(player.Character:GetDescendants()) do
					if descendant:IsA("BoxHandleAdornment") then
						descendant.Visible = true
					end
				end
			end
		end
	end

	ROLEBOX.start()

	anyPlayerEspOn = function()
		return espOutlineOn or fullBodyEspOn or displayNameEspOn
	end

	refreshPlayerEsp = function()
		espManager:RemoveGroup("players")
		if not anyPlayerEspOn() then
			return
		end
		local n = 1

		if fullBodyEspOn then
			n = 0.75
		end

		local n2 = 1

		if espOutlineOn then
			n2 = 0.1
		end

		local murderer = getMurderer()
		local sheriff = getSheriff()

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				fn10(player.Character)
				local innocent = espColors.innocent

				if player == murderer then
					innocent = espColors.murderer
				elseif player == sheriff then
					innocent = espColors.sheriff
				end

				espManager:Add(player.Character, {
					Color = innocent,
					GroupName = "players",
					FillTransparency = n,
					OutlineTransparency = n2,
					Label = displayNameEspOn and player.DisplayName or nil,
					LabelAdornee = player.Character:FindFirstChild("Head"),
					LabelMaxDistance = 300,
				})
			end
		end
	end

	local function fn11(arg)
		espManager:Add(arg, {
			Color = espColors.gun,
			GroupName = "gun",
			Label = "Gun",
			FillTransparency = 0.5,
			OutlineTransparency = 0,
		})
	end

	local function fn12(arg)
		fn9(arg)

		pcall(function()
			arg.Transparency = 0
		end)

		espManager:Add(arg, {
			Color = espColors.trap,
			GroupName = "trap",
			Label = "Trap",
			FillTransparency = 0.5,
			OutlineTransparency = 0,
		})
	end

	refreshGunEsp = function()
		espManager:RemoveGroup("gun")
		if not gunEspOn then
			return
		end

		for _, descendant in ipairs(Workspace:GetDescendants()) do
			if descendant.Name == "GunDrop" and (descendant:IsA("BasePart") or descendant:IsA("Model")) then
				fn11(descendant)
			end
		end
	end

	refreshTrapEsp = function()
		espManager:RemoveGroup("trap")
		if not trapEspOn then
			return
		end

		for _, descendant in ipairs(Workspace:GetDescendants()) do
			if descendant.Name == "Trap" and descendant.Parent and (descendant.Parent:IsA("Folder") or descendant.Parent:IsA("Model")) then
				fn12(descendant)
			end
		end
	end

	local n = 0

	Hub.espRecolourSoon = function()
		if not anyPlayerEspOn() then
			return
		end
		pcall(refreshPlayerEsp)

		for _, v5 in ipairs({ 0.1, 0.3, 0.6 }) do
			task.delay(v5, function()
				if anyPlayerEspOn() then
					pcall(refreshPlayerEsp)
				end
			end)
		end
	end

	pcall(function()
		Hub.conns[#Hub.conns + 1] = Workspace.DescendantAdded:Connect(function(descendant)
			if trapEspOn and descendant.Name == "Trap" and descendant.Parent and (descendant.Parent:IsA("Folder") or descendant.Parent:IsA("Model")) then
				fn12(descendant)
			end

			if descendant.Name == "Gun" and descendant:IsA("Tool") then
				if descendant.Parent and Players:GetPlayerFromCharacter(descendant.Parent) then
					Hub.espRecolourSoon()
				end
			end

			if descendant.Name == "GunDrop" and (descendant:IsA("BasePart") or descendant:IsA("Model")) then
				if gunEspOn then
					fn11(descendant)
				end

				if tick() - n > 3 then
					n = tick()
					Hub.playSfx("gun")

					WindUI:Notify({
						Title = "Gun Dropped!",
						Content = "The sheriff died — the gun is on the floor.",
						Duration = 5,
						Icon = "crosshair",
					})
				end
			end
		end)

		Hub.conns[#Hub.conns + 1] = Workspace.DescendantRemoving:Connect(function(descendant)
			if gunEspOn and descendant.Name == "GunDrop" then
				task.defer(refreshGunEsp)
			end

			if trapEspOn and descendant.Name == "Trap" then
				task.defer(refreshTrapEsp)
			end

			if descendant.Name == "GunDrop" then
				task.defer(Hub.espRecolourSoon)
			end
		end)
	end)

	local flag6 = false

	startEspLoop = function()
		if flag6 then
			return
		end
		flag6 = true

		task.spawn(function()
			while flag6 do
				task.wait(1)

				if anyPlayerEspOn() then
					pcall(refreshPlayerEsp)
				end
			end
		end)
	end

	stopEspLoop = function()
		flag6 = false
	end

	Hub.tr = {
		lines = false,
		dist = false,
		arrows = false,
		parts = {},
		murd = nil,
		sher = nil,
		roleAt = 0,
		conn = nil,
	}

	Hub.tr.any = function()
		return Hub.tr.lines or Hub.tr.dist or Hub.tr.arrows
	end

	Hub.tr.colorOf = function(arg)
		if arg == Hub.tr.murd then
			return espColors.murderer
		end

		if arg == Hub.tr.sher then
			return espColors.sheriff
		end
		return espColors.innocent
	end

	Hub.tr.slot = function(key)
		local v5 = Hub.tr.parts[key]
		if v5 and v5.line and v5.line.Parent then
			return v5
		end
		local screenGui = espManager and espManager.ScreenGui
		if not screenGui or not screenGui.Parent then
			return nil
		end
		local tbl2 = { line = Instance.new("Frame") }
		tbl2.line.Name = "ChaosTracer"
		tbl2.line.AnchorPoint = Vector2.new(0.5, 0.5)
		tbl2.line.BorderSizePixel = 0
		tbl2.line.Visible = false
		tbl2.line.ZIndex = 2
		tbl2.line.Parent = screenGui
		tbl2.lbl = Instance.new("TextLabel")
		tbl2.lbl.Name = "ChaosDist"
		tbl2.lbl.AnchorPoint = Vector2.new(0.5, 0)
		tbl2.lbl.BackgroundTransparency = 1
		tbl2.lbl.Size = UDim2.fromOffset(90, 14)
		tbl2.lbl.Font = Enum.Font.FredokaOne
		tbl2.lbl.TextSize = 11
		tbl2.lbl.Visible = false
		tbl2.lbl.ZIndex = 3
		tbl2.lbl.Parent = screenGui
		local uiStroke = Instance.new("UIStroke")
		uiStroke.Thickness = 0.5
		uiStroke.Color = Color3.new(0, 0, 0)
		uiStroke.Parent = tbl2.lbl
		tbl2.arw = Instance.new("TextLabel")
		tbl2.arw.Name = "ChaosArrow"
		tbl2.arw.AnchorPoint = Vector2.new(0.5, 0.5)
		tbl2.arw.BackgroundTransparency = 1
		tbl2.arw.Size = UDim2.fromOffset(28, 28)
		tbl2.arw.Font = Enum.Font.SourceSansBold
		tbl2.arw.TextSize = 24
		tbl2.arw.Text = utf8.char(9650)
		tbl2.arw.Visible = false
		tbl2.arw.ZIndex = 3
		tbl2.arw.Parent = screenGui
		local uiStroke2 = Instance.new("UIStroke")
		uiStroke2.Thickness = 1
		uiStroke2.Color = Color3.new(0, 0, 0)
		uiStroke2.Parent = tbl2.arw
		Hub.tr.parts[key] = tbl2
		return tbl2
	end

	Hub.tr.drop = function(key)
		local v5 = Hub.tr.parts[key]
		if not v5 then
			return
		end
		Hub.tr.parts[key] = nil

		for _, v6 in pairs(v5) do
			pcall(function()
				v6:Destroy()
			end)
		end
	end

	Hub.tr.step = function()
		local currentCamera = Workspace.CurrentCamera
		if not currentCamera then
			return
		end
		local viewportSize = currentCamera.ViewportSize
		if viewportSize.X < 1 or viewportSize.Y < 1 then
			return
		end
		local now = os.clock()

		if now - Hub.tr.roleAt > 0.5 then
			Hub.tr.roleAt = now
			Hub.tr.murd = getMurderer()
			Hub.tr.sher = getSheriff()

			for k in pairs(Hub.tr.parts) do
				if k.Parent == nil then
					Hub.tr.drop(k)
				end
			end
		end

		local character = localPlayer.Character
		character = character and character:FindFirstChild("HumanoidRootPart")
		local n2 = viewportSize.X * 0.5
		local y = viewportSize.Y
		local n3 = viewportSize.X * 0.5
		local n4 = viewportSize.Y * 0.5
		local n5 = math.min(viewportSize.X, viewportSize.Y) * 0.33
		local v5 = Hub.tr.any()

		for _, player in ipairs(Players:GetPlayers()) do
			local v6 = Hub.tr.parts[player]
			local character2 = player ~= localPlayer and player.Character or nil
			local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")
			character2 = character2 and character2:FindFirstChildOfClass("Humanoid")

			if v5 and humanoidRootPart and character2 and character2.Health > 0 then
				v6 = v6 or Hub.tr.slot(player)
			elseif v6 then
				local lbl = v6.lbl
				local arw = v6.arw
				v6.line.Visible = false
				lbl.Visible = false
				arw.Visible = false
				v6 = nil
			end

			if v6 then
				local v7 = Hub.tr.colorOf(player)
				local v8, flag7 = currentCamera:WorldToViewportPoint(humanoidRootPart.Position)
				local flag8 = v8.Z <= 0
				flag7 = flag7 and not flag8

				if Hub.tr.lines and flag7 then
					local n6 = v8.X - n2
					local n7 = v8.Y - y
					v6.line.BackgroundColor3 = v7
					v6.line.Size = UDim2.fromOffset(2, math.sqrt(n6 * n6 + n7 * n7))
					v6.line.Position = UDim2.fromOffset(n2 + n6 * 0.5, y + n7 * 0.5)
					v6.line.Rotation = math.deg(math.atan2(n7, n6)) - 90
					v6.line.Visible = true
				else
					v6.line.Visible = false
				end

				if Hub.tr.dist and flag7 then
					local magnitude = character and (humanoidRootPart.Position - character.Position).Magnitude or (humanoidRootPart.Position - currentCamera.CFrame.Position).Magnitude
					local v9 = currentCamera:WorldToViewportPoint(humanoidRootPart.Position - Vector3.new(0, 3.2, 0))
					v6.lbl.TextColor3 = v7
					v6.lbl.Text = math.floor(magnitude + 0.5) .. "m"
					v6.lbl.Position = UDim2.fromOffset(v9.X, v9.Y)
					v6.lbl.Visible = true
				else
					v6.lbl.Visible = false
				end

				if Hub.tr.arrows and not flag7 then
					local n6 = v8.X - n3
					local n7 = v8.Y - n4

					if flag8 then
						n6 = -n6
						n7 = -n7
					end

					local n8 = math.sqrt(n6 * n6 + n7 * n7)

					if n8 < 1 then
						n6 = 0
						n7 = -1
						n8 = 1
					end

					v6.arw.TextColor3 = v7
					v6.arw.Position = UDim2.fromOffset(n3 + n6 / n8 * n5, n4 + n7 / n8 * n5)
					v6.arw.Rotation = math.deg(math.atan2(n7, n6)) + 90
					v6.arw.Visible = true
				else
					v6.arw.Visible = false
				end
			end
		end
	end

	Hub.tr.start = function()
		if Hub.tr.conn then
			return
		end

		Hub.tr.conn = RunService.RenderStepped:Connect(function()
			pcall(Hub.tr.step)
		end)
	end

	Hub.tr.stop = function()
		if Hub.tr.conn then
			pcall(function()
				Hub.tr.conn:Disconnect()
			end)

			Hub.tr.conn = nil
		end

		for k in pairs(Hub.tr.parts) do
			Hub.tr.drop(k)
		end
	end

	Hub.tr.sync = function()
		if Hub.tr.any() then
			Hub.tr.start()
		else
			Hub.tr.stop()
		end
	end

	pcall(function()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		remotes = remotes and remotes:FindFirstChild("Gameplay")
		local playerDataChanged = remotes and remotes:FindFirstChild("PlayerDataChanged")

		if playerDataChanged and playerDataChanged:IsA("RemoteEvent") then
			Hub.conns[#Hub.conns + 1] = playerDataChanged.OnClientEvent:Connect(function(arg)
				v4 = arg

				if anyPlayerEspOn() then
					refreshPlayerEsp()
				end
			end)
		end
	end)
end

TeleportService = game:GetService("TeleportService")
local flingActive, flingPlayer, spamFlingOn, getSpamFlingTarget, startSpamFling, stopSpamFling, teleportToPlayer, serverHop, hopToSmallestServer

do
	local placeId = game.PlaceId
	local jobId = game.JobId
	flingActive = false

	flingPlayer = function(player)
		if flingActive then
			WindUI:Notify({
				Title = "Fling Active!",
				Content = "Wait for the current fling to finish!",
				Duration = 1.5,
				Icon = "clock",
			})

			return
		end

		if not player or not player.Character then
			WindUI:Notify({ Title = "Error!", Content = "Could not find that player!", Duration = 1.5, Icon = "x" })
			return
		end

		if not player.Character:FindFirstChildOfClass("Humanoid") then
			return
		end
		local character = localPlayer.Character
		if not character then
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return
		end
		local rootPart = humanoid.RootPart
		if not rootPart then
			return
		end
		flingActive = true
		local cFrame = rootPart.CFrame
		local fallenPartsDestroyHeight = Workspace.FallenPartsDestroyHeight
		local health = humanoid.Health
		local character2 = player.Character
		local humanoid2 = character2:FindFirstChildOfClass("Humanoid")
		local rootPart2 = humanoid2 and humanoid2.RootPart
		local head = character2:FindFirstChild("Head")
		local accessory = character2:FindFirstChildOfClass("Accessory")
		accessory = accessory and accessory:FindFirstChild("Handle")
		if humanoid2 and humanoid2.Sit then
			flingActive = false
			return
		end

		if head then
			Workspace.CurrentCamera.CameraSubject = head
		elseif accessory then
			Workspace.CurrentCamera.CameraSubject = accessory
		elseif humanoid2 then
			Workspace.CurrentCamera.CameraSubject = humanoid2
		end

		local function fn16(arg2, arg3, arg4)
			rootPart.CFrame = CFrame.new(arg2.Position) * arg3 * arg4

			pcall(function()
				character:SetPrimaryPartCFrame(CFrame.new(arg2.Position) * arg3 * arg4)
			end)

			rootPart.Velocity = Vector3.new(90000000, 900000000, 90000000)
			rootPart.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
		end

		local function fn17(arg2)
			local now = tick()
			local n = 0

			while true do
				if not (not rootPart or not humanoid2 or not flingActive) then
					if arg2.Velocity.Magnitude < 50 then
						n += 100
						local n2 = humanoid2.MoveDirection * arg2.Velocity.Magnitude / 1.25
						local cframe = CFrame.Angles
						fn16(arg2, CFrame.new(0, 1.5, 0) + n2, cframe(math.rad(n), 0, 0))
						task.wait()
						local n3 = humanoid2.MoveDirection * arg2.Velocity.Magnitude / 1.25
						local cframe2 = CFrame.Angles
						fn16(arg2, CFrame.new(0, -1.5, 0) + n3, cframe2(math.rad(n), 0, 0))
						task.wait()
						local n4 = humanoid2.MoveDirection * arg2.Velocity.Magnitude / 1.25
						local cframe3 = CFrame.Angles
						fn16(arg2, CFrame.new(2.25, 1.5, -2.25) + n4, cframe3(math.rad(n), 0, 0))
						task.wait()
						local n5 = humanoid2.MoveDirection * arg2.Velocity.Magnitude / 1.25
						local cframe4 = CFrame.Angles
						fn16(arg2, CFrame.new(-2.25, -1.5, 2.25) + n5, cframe4(math.rad(n), 0, 0))
						task.wait()
						local moveDirection = humanoid2.MoveDirection
						local cframe5 = CFrame.Angles
						fn16(arg2, CFrame.new(0, 1.5, 0) + moveDirection, cframe5(math.rad(n), 0, 0))
						task.wait()
						local moveDirection2 = humanoid2.MoveDirection
						local cframe6 = CFrame.Angles
						fn16(arg2, CFrame.new(0, -1.5, 0) + moveDirection2, cframe6(math.rad(n), 0, 0))
						task.wait()
					else
						local cframe = CFrame.Angles
						fn16(arg2, CFrame.new(0, 1.5, humanoid2.WalkSpeed), cframe(1.5707963267948966, 0, 0))
						task.wait()
						local cframe2 = CFrame.Angles
						fn16(arg2, CFrame.new(0, -1.5, -humanoid2.WalkSpeed), cframe2(0, 0, 0))
						task.wait()
						local cframe3 = CFrame.Angles
						fn16(arg2, CFrame.new(0, 1.5, humanoid2.WalkSpeed), cframe3(1.5707963267948966, 0, 0))
						task.wait()
						local cframe4 = CFrame.Angles
						fn16(arg2, CFrame.new(0, -1.5, 0), cframe4(1.5707963267948966, 0, 0))
						task.wait()
						local cframe5 = CFrame.Angles
						fn16(arg2, CFrame.new(0, -1.5, 0), cframe5(0, 0, 0))
						task.wait()
						local cframe6 = CFrame.Angles
						fn16(arg2, CFrame.new(0, -1.5, 0), cframe6(-1.5707963267948966, 0, 0))
						task.wait()
						local cframe7 = CFrame.Angles
						fn16(arg2, CFrame.new(0, -1.5, 0), cframe7(0, 0, 0))
						task.wait()
					end

					if not (arg2.Velocity.Magnitude > 500 or arg2.Parent ~= player.Character or player.Parent ~= Players or humanoid.Health <= 0 or humanoid.Health < health or humanoid2 and humanoid2.Sit or tick() > now + 2 or not flingActive) then
						continue
					end
				end

				break
			end
		end

		Workspace.FallenPartsDestroyHeight = (0/0)
		local bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.Name = "SkidFlingBV"
		bodyVelocity.Parent = rootPart
		bodyVelocity.Velocity = Vector3.zero
		bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

		pcall(function()
			if rootPart2 and head then
				if (rootPart2.CFrame.p - head.CFrame.p).Magnitude <= 5 then
					fn17(rootPart2)
				else
					fn17(head)
				end
			elseif rootPart2 then
				fn17(rootPart2)
			elseif head then
				fn17(head)
			elseif accessory then
				fn17(accessory)
			end
		end)

		bodyVelocity:Destroy()
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
		Workspace.CurrentCamera.CameraSubject = humanoid

		if cFrame then
			pcall(function()
				for i = 1, 50 do
					rootPart.CFrame = cFrame * CFrame.new(0, 0.5, 0)

					pcall(function()
						character:SetPrimaryPartCFrame(cFrame * CFrame.new(0, 0.5, 0))
					end)

					humanoid:ChangeState("GettingUp")

					for _, child in ipairs(character:GetChildren()) do
						if child:IsA("BasePart") then
							child.Velocity = Vector3.zero
							child.RotVelocity = Vector3.zero
						end
					end

					task.wait()
					if not ((rootPart.Position - cFrame.p).Magnitude < 25) then
						continue
					end
					break
				end
			end)
		end

		Workspace.FallenPartsDestroyHeight = fallenPartsDestroyHeight
		flingActive = false

		if humanoid.Health <= 0 then
			WindUI:Notify({
				Title = "Fling Backfired",
				Content = player.Name .. " killed you mid-fling.",
				Duration = 3,
				Icon = "x",
			})
		elseif humanoid.Health < health then
			WindUI:Notify({
				Title = "Flinged!",
				Content = "Flinged " .. player.Name .. " - took a hit, bailed early.",
				Duration = 2,
				Icon = "flame",
			})
		else
			WindUI:Notify({ Title = "Flinged!", Content = "Flinged " .. player.Name .. "!", Duration = 1.5, Icon = "flame" })
		end
	end

	spamFlingOn = false
	local flag8 = false

	getSpamFlingTarget = function()
		return nil
	end

	startSpamFling = function()
		if flag8 then
			return
		end
		flag8 = true

		task.spawn(function()
			while spamFlingOn do
				task.wait(0.5)

				pcall(function()
					if not spamFlingOn then
						return
					end

					if flingActive then
						return
					end
					local spamFlingTarget = getSpamFlingTarget()
					if not spamFlingTarget then
						return
					end
					local v5 = Players:FindFirstChild(spamFlingTarget)

					if v5 and v5 ~= localPlayer and v5.Character then
						flingPlayer(v5)
					end
				end)

				if flingActive then
					while flingActive and spamFlingOn do
						task.wait(0.2)
					end

					task.wait(1)
				end
			end

			flag8 = false
		end)
	end

	stopSpamFling = function()
		spamFlingOn = false
	end

	teleportToPlayer = function(arg, arg2)
		arg = arg and arg.Character
		if not arg or not arg:FindFirstChild("HumanoidRootPart") then
			WindUI:Notify({ Title = "Error!", Content = "No " .. arg2 .. " found!", Duration = 1.5, Icon = "x" })
			return
		end
		local character = localPlayer.Character
		if not character or not character:FindFirstChild("HumanoidRootPart") then
			return
		end
		character.HumanoidRootPart.Velocity = Vector3.zero
		character.HumanoidRootPart.CFrame = arg.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
		WindUI:Notify({ Title = "Teleported!", Content = "Teleported to " .. arg2, Duration = 1.5, Icon = "check" })
	end

	local function fn16(arg)
		local ok, result = pcall(function()
			if syn and syn.request then
				return HttpService:JSONDecode(syn.request({ Url = arg, Method = "GET" }).Body)
			end

			if http and http.request then
				return HttpService:JSONDecode(http.request({ Url = arg, Method = "GET" }).Body)
			end

			if request then
				return HttpService:JSONDecode(request({ Url = arg, Method = "GET" }).Body)
			end

			if httpget then
				return HttpService:JSONDecode(httpget(arg))
			end
			return HttpService:JSONDecode(game:HttpGet(arg))
		end)

		if ok then
			return result
		end
		return nil
	end

	serverHop = function()
		WindUI:Notify({ Title = "Server Hop", Content = "Teleporting to a new server...", Duration = 3, Icon = "loader" })
		task.wait(0.5)

		local ok, result = pcall(function()
			TeleportService:Teleport(placeId)
		end)

		if not ok then
			WindUI:Notify({ Title = "Error!", Content = "Failed to hop: " .. tostring(result), Duration = 3, Icon = "x" })
		end
	end

	hopToSmallestServer = function()
		WindUI:Notify({
			Title = "Smallest Server",
			Content = "Finding the emptiest server...",
			Duration = 3,
			Icon = "loader",
		})

		local tbl2 = {}
		local n = 0
		local str = ""

		while n < 5 do
			n += 1
			local str2 = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"

			if str and str ~= "" then
				str2 ..= "&cursor=" .. str
			end

			local v4 = fn16(str2)
			if not v4 or not v4.data then
				break
			end

			for _, v5 in ipairs(v4.data) do
				if v5.id ~= jobId and v5.playing and v5.maxPlayers and v5.playing < v5.maxPlayers then
					table.insert(tbl2, v5)
				end
			end

			str = v4.nextPageCursor
			if not str or str == "" then
				break
			end
		end

		if #tbl2 == 0 then
			WindUI:Notify({
				Title = "No Servers!",
				Content = "No joinable servers found. Trying random hop...",
				Duration = 2,
				Icon = "x",
			})

			task.wait(1)

			pcall(function()
				TeleportService:Teleport(placeId)
			end)

			return
		end

		table.sort(tbl2, function(arg, arg2)
			return arg.playing < arg2.playing
		end)

		local v4 = tbl2[1]

		WindUI:Notify({
			Title = "Joining!",
			Content = "Joining server with " .. v4.playing .. " players...",
			Duration = 2,
			Icon = "check",
		})

		task.wait(0.5)

		pcall(function()
			TeleportService:TeleportToPlaceInstance(placeId, v4.id)
		end)
	end

	Hub.HOP_MIN_PLAYERS = 2
	Hub.HOP_GRACE = 15
	Hub.HOP_RETRY = 60
	Hub.HOP_CONFIRM = 6
	Hub.hopThread = nil
	Hub.hopping = false

	Hub.hopAttempt = function()
		WindUI:Notify({
			Title = "Server Empty",
			Content = "Under " .. Hub.HOP_MIN_PLAYERS .. " players here - hopping...",
			Duration = 4,
			Icon = "loader",
		})

		task.wait(0.5)

		if pcall(function()
			TeleportService:Teleport(placeId)
		end) then
			task.wait(Hub.HOP_CONFIRM)
		end

		WindUI:Notify({
			Title = "Matchmaking Refused",
			Content = "Picking from the server list...",
			Duration = 3,
			Icon = "x",
		})

		local v4 = nil
		local n = 0
		local str = ""

		while n < 4 do
			n += 1
			local str2 = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Desc&limit=100"

			if str ~= "" then
				str2 ..= "&cursor=" .. str
			end

			local v5 = fn16(str2)

			if not (not v5 or not v5.data) then
				for _, v6 in ipairs(v5.data) do
					if v6.id ~= jobId and v6.playing and v6.maxPlayers and v6.playing < v6.maxPlayers then
						if not v4 or v6.playing > v4.playing then
							v4 = v6
						end
					end
				end

				str = v5.nextPageCursor or ""
				if str ~= "" then
					continue
				end
			end

			break
		end

		if v4 then
			WindUI:Notify({
				Title = "Hopping",
				Content = "Joining a server with " .. v4.playing .. " players...",
				Duration = 3,
				Icon = "check",
			})

			task.wait(0.5)

			if pcall(function()
				TeleportService:TeleportToPlaceInstance(placeId, v4.id)
			end) then
				task.wait(Hub.HOP_CONFIRM)
			end
		end

		return false
	end
end

Hub.populatedHop = function()
	if Hub.hopping then
		return false
	end
	Hub.hopping = true
	local ok, result = pcall(Hub.hopAttempt)
	if ok and result then
		return true
	end
	Hub.hopping = false

	WindUI:Notify({
		Title = "Hop Failed",
		Content = ok and "The server would not let go. Trying again in a minute." or "Hop errored - trying again in a minute.",
		Duration = 4,
		Icon = "x",
	})

	return false
end

Hub.stopFarmHopWatch = function()
	if Hub.hopThread then
		pcall(task.cancel, Hub.hopThread)
		Hub.hopThread = nil
	end
end

Hub.startFarmHopWatch = function()
	Hub.stopFarmHopWatch()

	Hub.hopThread = task.spawn(function()
		local n = 0

		while true do
			task.wait(3)
			if not Hub.farmHopOn then
				n = 0
				continue
			end

			if not (#Players:GetPlayers() < Hub.HOP_MIN_PLAYERS) then
				n = 0
				continue
			end
			n += 3
			if not (Hub.HOP_GRACE <= n) then
				continue
			end
			local ok, result = pcall(Hub.populatedHop)
			local flag8 = false

			if ok then
				flag8 = result and true or false
			end

			if not flag8 then
				task.wait(Hub.HOP_RETRY)
				n = 0
				continue
			end

			break
		end
	end)
end

UserInputService = game:GetService("UserInputService")
Hub.touches = {}

pcall(function()
	Hub.conns[#Hub.conns + 1] = UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			Hub.touches[input] = true
		end
	end)
end)

Hub.pointerHeld = function()
	for k in pairs(Hub.touches) do
		if k.UserInputState == Enum.UserInputState.End or k.UserInputState == Enum.UserInputState.Cancel then
			Hub.touches[k] = nil
		end
	end

	if next(Hub.touches) then
		return true
	end
	local flag8 = false

	pcall(function()
		for _, v4 in ipairs(UserInputService:GetMouseButtonsPressed()) do
			if v4.UserInputType == Enum.UserInputType.MouseButton1 then
				flag8 = true
			end
		end
	end)

	return flag8
end

task.spawn(function()
	while _G.ChaosHub == Window do
		task.wait(0.25)

		if WindUI.CurrentInput ~= nil and not Hub.pointerHeld() then
			WindUI.CurrentInput = nil
		end
	end
end)

local noclipOn
noclipOn = false
local flyOn, flySpeed, infJumpOn, antiFlingOn, walkSpeed, jumpPower, setWalkSpeed, setJumpPower, startNoclip, stopNoclip
local startFly, stopFly, startInfJump, stopInfJump, startAntiFling, stopAntiFling

do
	local connection = nil
	flyOn = false
	local connection2 = nil
	local bodyVelocity = nil
	local bodyGyro = nil
	flySpeed = 50
	infJumpOn = false
	local connection3 = nil
	local n2 = 0
	antiFlingOn = false
	local connection4 = nil
	walkSpeed = 16
	jumpPower = 50

	setWalkSpeed = function(walkSpeed2)
		walkSpeed = walkSpeed2

		pcall(function()
			local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.WalkSpeed = walkSpeed2
			end
		end)
	end

	setJumpPower = function(jumpPower2)
		jumpPower = jumpPower2

		pcall(function()
			local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.JumpPower = jumpPower2
				humanoid.UseJumpPower = true
			end
		end)
	end

	startNoclip = function()
		if connection then
			return
		end

		connection = RunService.Stepped:Connect(function()
			if not noclipOn then
				return
			end

			pcall(function()
				local character = localPlayer.Character

				if character then
					for _, descendant in ipairs(character:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.CanCollide then
							if Hub.clipWas[descendant] == nil then
								Hub.clipWas[descendant] = true
							end

							descendant.CanCollide = false
						end
					end
				end
			end)
		end)
	end

	stopNoclip = function()
		if connection then
			connection:Disconnect()
			connection = nil
		end

		Hub.reclip(Hub.clipWas)
	end

	startFly = function()
		if connection2 then
			return
		end
		local character = localPlayer.Character
		if not character then
			return
		end
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return
		end
		bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.Name = "FlyVelocity"
		bodyVelocity.Velocity = Vector3.zero
		bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bodyVelocity.Parent = humanoidRootPart
		bodyGyro = Instance.new("BodyGyro")
		bodyGyro.Name = "FlyGyro"
		bodyGyro.P = 90000
		bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
		bodyGyro.CFrame = humanoidRootPart.CFrame
		bodyGyro.Parent = humanoidRootPart
		humanoid.PlatformStand = true

		connection2 = RunService.Heartbeat:Connect(function()
			pcall(function()
				if not flyOn then
					return
				end
				local currentCamera = Workspace.CurrentCamera
				bodyGyro.CFrame = currentCamera.CFrame
				local v4 = UserInputService
				local vector = Vector3.zero

				if v4:IsKeyDown(Enum.KeyCode.W) then
					vector = Vector3.zero + currentCamera.CFrame.LookVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.S) then
					vector -= currentCamera.CFrame.LookVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.A) then
					vector -= currentCamera.CFrame.RightVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.D) then
					vector += currentCamera.CFrame.RightVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
					vector += Vector3.new(0, 1, 0)
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
					vector -= Vector3.new(0, 1, 0)
				end

				if vector.Magnitude > 0 then
					bodyVelocity.Velocity = vector.Unit * flySpeed
				else
					bodyVelocity.Velocity = Vector3.zero
				end
			end)
		end)
	end

	stopFly = function()
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end

		if bodyVelocity then
			bodyVelocity:Destroy()
			bodyVelocity = nil
		end

		if bodyGyro then
			bodyGyro:Destroy()
			bodyGyro = nil
		end

		pcall(function()
			local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.PlatformStand = false
			end
		end)
	end

	startInfJump = function()
		if connection3 then
			return
		end

		connection3 = UserInputService.JumpRequest:Connect(function()
			if not infJumpOn then
				return
			end
			local now = tick()
			if now - n2 < 0.15 then
				return
			end
			n2 = now

			pcall(function()
				local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
				local flag12

				if humanoid then
					local jumping = Enum.HumanoidStateType.Jumping
					flag12 = humanoid:GetState() ~= jumping
				else
					flag12 = humanoid
				end

				if flag12 then
					humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end)
		end)
	end

	stopInfJump = function()
		if connection3 then
			connection3:Disconnect()
			connection3 = nil
		end
	end

	startAntiFling = function()
		if connection4 then
			return
		end

		connection4 = RunService.Heartbeat:Connect(function()
			if not antiFlingOn then
				return
			end

			pcall(function()
				local character = localPlayer.Character
				if not character then
					return
				end
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart then
					return
				end

				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= localPlayer and player.Character then
						for _, descendant in ipairs(player.Character:GetDescendants()) do
							if descendant:IsA("BasePart") and not descendant.Anchored and descendant.Velocity.Magnitude > 200 then
								if (descendant.Position - humanoidRootPart.Position).Magnitude < 30 then
									descendant.Velocity = Vector3.zero
									descendant.RotVelocity = Vector3.zero
									descendant.Anchored = true

									task.delay(0.3, function()
										if descendant and descendant.Parent then
											descendant.Anchored = false
										end
									end)
								end
							end
						end
					end
				end
			end)
		end)
	end

	stopAntiFling = function()
		if connection4 then
			connection4:Disconnect()
			connection4 = nil
		end
	end
end

Hub.conns[#Hub.conns + 1] = localPlayer.CharacterAdded:Connect(function(character)
	character:WaitForChild("Humanoid")
	task.wait(0.5)

	pcall(function()
		local humanoid = character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			if walkSpeed ~= 16 then
				humanoid.WalkSpeed = walkSpeed
			end

			if jumpPower ~= 50 then
				humanoid.JumpPower = jumpPower
				humanoid.UseJumpPower = true
			end
		end
	end)

	if flyOn then
		pcall(stopFly)
		task.wait(0.2)
		pcall(startFly)
	end

	if noclipOn then
		pcall(stopNoclip)
		pcall(startNoclip)
	end
end)

TweenService = game:GetService("TweenService")
VirtualUser = game:GetService("VirtualUser")
local currentMap, farmSpeed, autoResetBagFullOn, antiAfkOn, getRootPart, startAutofarm, stopAutofarm, startAutoResetBagFull, stopAutoResetBagFull, startAntiAfk
local stopAntiAfk

do
	local flag14 = false
	local flag15 = false
	currentMap = nil
	local flag16 = nil
	local flag17 = false
	local tween = nil
	local v5 = nil
	local connection = nil
	farmSpeed = 23
	local n3 = 0
	local v6 = nil
	autoResetBagFullOn = false
	local flag18 = false
	antiAfkOn = false
	local connection2 = nil

	local function fn33(arg, arg2, arg3)
		local v7 = next
		local children, v8 = arg:GetChildren()

		for _, v9 in v7, children, v8 do
			if v9.Name == arg2 and (not arg3 or v9.ClassName == arg3) then
				return v9
			end
		end
	end

	getRootPart = function(player)
		if player and player.Character then
			return fn33(player.Character, "HumanoidRootPart") or fn33(player.Character, "PrimaryPart")
		end
	end

	local function fn34()
		local rootPart = getRootPart(localPlayer)
		if not rootPart or not currentMap then
			return nil
		end
		local coinContainer = fn33(currentMap, "CoinContainer")
		if not coinContainer then
			return nil
		end
		local v8 = next
		local children, v9 = coinContainer:GetChildren()
		local huge = math.huge
		local v10 = nil

		for _, v11 in v8, children, v9 do
			if v11.Name == "Coin_Server" and not v11:GetAttribute("Collected") and not Hub.coinSkip(v11) then
				local magnitude = (rootPart.Position - v11.Position).Magnitude

				if magnitude < huge then
					huge = magnitude
					v10 = v11
				end
			end
		end

		return v10
	end

	local function fn35()
		local roundTimerPart = Workspace:FindFirstChild("RoundTimerPart")
		if roundTimerPart then
			return tonumber(roundTimerPart:GetAttribute("Time")) or 0
		end
		return 0
	end

	local function fn36()
		local ok, result = pcall(function()
			local container

			if not Hub.inLobbyNow() then
				container = localPlayer.PlayerGui.MainGUI.Game.CoinBags.Container
			else
				container = localPlayer.PlayerGui.MainGUI.Lobby.Dock.CoinBags.Container
			end

			if not container then
				return 0
			end
			local v7 = next
			local children, v8 = container:GetChildren()
			local v9 = nil

			for _, v10 in v7, children, v8 do
				if v10:IsA("GuiObject") and v10:FindFirstChild("CurrencyFrame") then
					if v10.Visible then
						v9 = v10
						break
					elseif v10.Name == "Coin" and not v9 then
						v9 = v10
					end
				end
			end

			if not v9 then
				return 0
			end
			local full = v9:FindFirstChild("Full")
			if full and full.Visible then
				return 999
			end
			local currencyFrame = v9:FindFirstChild("CurrencyFrame")
			currencyFrame = currencyFrame and currencyFrame:FindFirstChild("Icon")
			currencyFrame = currencyFrame and currencyFrame:FindFirstChild("Coins")
			currencyFrame = currencyFrame and currencyFrame.Text
			if currencyFrame and (string.lower(currencyFrame):find("full") or string.lower(currencyFrame):find("max")) then
				return 999
			end
			return tonumber(currencyFrame) or 0
		end)

		if ok then
			return result
		end
		return 0
	end

	local function fn37(arg)
		if arg then
			if not connection then
				connection = RunService.Stepped:Connect(function()
					local character = localPlayer.Character

					if character then
						local v7 = next
						local descendants, v8 = character:GetDescendants()

						for _, v9 in v7, descendants, v8 do
							if v9:IsA("BasePart") and v9.CanCollide then
								if Hub.farmClipWas[v9] == nil then
									Hub.farmClipWas[v9] = true
								end

								v9.CanCollide = false
							end
						end
					end
				end)
			end
		else
			if connection then
				connection:Disconnect()
				connection = nil
			end

			Hub.reclip(Hub.farmClipWas)
		end
	end

	local function fn38(arg)
		local upperTorso = localPlayer.Character and localPlayer.Character:FindFirstChild("UpperTorso")
		if not upperTorso then
			return
		end
		local odhAutoFarmBodyGyro = upperTorso:FindFirstChild("ODH Auto Farm BodyGyro")
		local odhAutoFarmBodyVelocity = upperTorso:FindFirstChild("ODH Auto Farm BodyVelocity")

		if arg then
			odhAutoFarmBodyGyro = odhAutoFarmBodyGyro or odhAutoFarmBodyVelocity
			if odhAutoFarmBodyGyro then
				return
			end
			local rootPart = getRootPart(localPlayer)
			if not rootPart then
				return
			end
			local humanoid = localPlayer.Character:FindFirstChild("Humanoid")
			if not humanoid then
				return
			end
			local cFrame = rootPart.CFrame
			local cFrame2 = CFrame.new(cFrame.X, cFrame.Y, cFrame.Z) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966)
			fn37(true)
			local bodyGyro = Instance.new("BodyGyro")
			bodyGyro.Name = "ODH Auto Farm BodyGyro"
			bodyGyro.Parent = upperTorso
			bodyGyro.P = 90000
			bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
			bodyGyro.CFrame = cFrame2
			local bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.Name = "ODH Auto Farm BodyVelocity"
			bodyVelocity.Parent = upperTorso
			bodyVelocity.Velocity = Vector3.zero
			bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
			rootPart.CFrame = cFrame2
			humanoid.PlatformStand = true
		else
			local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid")

			if humanoid then
				if odhAutoFarmBodyGyro then
					odhAutoFarmBodyGyro:Destroy()
				end

				if odhAutoFarmBodyVelocity then
					odhAutoFarmBodyVelocity:Destroy()
				end

				humanoid.PlatformStand = false
				fn37(false)
			end
		end
	end

	local function fn39()
		if not currentMap then
			return
		end
		local v7 = next
		local children, v8 = currentMap.Spawns:GetChildren()
		local v9 = nil

		for _, v10 in v7, children, v8 do
			if v10.Name == "Spawn" or v10.Name == "PlayerSpawn" or v10.Name == "SpawnLocation" then
				v9 = v10
			end
		end

		if not v9 then
			return
		end
		local cFrame = v9.CFrame
		local rootPart = getRootPart(localPlayer)

		if rootPart then
			rootPart.Velocity = Vector3.zero
			rootPart.CFrame = CFrame.new(cFrame.X, cFrame.Y + 5, cFrame.Z)
		end
	end

	local function fn40()
		pcall(function()
			local playerGui = localPlayer:FindFirstChild("PlayerGui")
			playerGui = playerGui and playerGui:FindFirstChild("MainGUI")
			playerGui = playerGui and playerGui:FindFirstChild("Game")

			if playerGui then
				flag16 = not playerGui:FindFirstChild("Inventory")
			end
		end)

		local v7 = next
		local children, v8 = Workspace:GetChildren()

		for _, v9 in v7, children, v8 do
			if v9:FindFirstChild("CoinAreas") or v9:FindFirstChild("CoinContainer") then
				currentMap = v9
			end
		end

		flag17 = false
		tween = nil
		v5 = nil
	end

	local function fn41()
		if flag17 then
			flag17 = false
			v5 = nil

			if localPlayer.Character then
				if tween then
					tween:Cancel()
					tween = nil
				end

				fn38(false)

				if fn35() > 0 and currentMap then
					fn39()
				end
			end
		end
	end

	startAutofarm = function()
		if flag14 then
			return
		end
		flag14 = true
		fn40()

		task.spawn(function()
			while flag14 do
				task.wait(0.1)

				pcall(function()
					if not flag14 then
						return
					end

					if not localPlayer.Character then
						flag15 = false
					else
						local remotes = ReplicatedStorage:FindFirstChild("Remotes")
						local extras = remotes and remotes:FindFirstChild("Extras")
						local getPlayerData = extras and extras:FindFirstChild("GetPlayerData")

						if getPlayerData then
							local ok, result = pcall(function()
								return getPlayerData:InvokeServer()
							end)

							if ok and result then
								local flag19 = result[localPlayer.Name]

								if flag19 then
									flag19 = not flag19.Dead and not flag19.Killed
								end

								flag15 = flag19
							end
						end
					end

					local v7 = next
					local children, v8 = Workspace:GetChildren()

					for _, v9 in v7, children, v8 do
						if v9:FindFirstChild("CoinAreas") or v9:FindFirstChild("CoinContainer") then
							currentMap = v9
						end
					end

					if currentMap ~= Hub.lastMap then
						Hub.lastMap = currentMap
						Hub.sawCoins = false
						Hub.flingDoneFired = false
						Hub.killFired = false
						Hub.coinReset()
					end

					local rootPart = getRootPart(localPlayer)

					if flag15 and currentMap and rootPart and not Hub.sawCoins and not fn34() then
						if Hub.hideUnderMap(rootPart) then
							return
						end
					end

					if fn35() > 0 then
						local v10 = fn36()

						if (localPlayer:GetAttribute("Elite") and 50 or 40) <= v10 then
							fn41()
							Hub.finishFling()

							if Hub.killWhenFull and not Hub.killFired and getMurderer() == localPlayer then
								Hub.killFired = true

								task.spawn(function()
									pcall(killAll)
								end)
							end
						elseif flag15 and localPlayer.Character then
							local rootPart = getRootPart(localPlayer)
							local v12 = rootPart and fn34()

							if rootPart and v12 then
								Hub.sawCoins = true

								if v12 ~= v5 or v5 and v5:GetAttribute("Collected") then
									v5 = v12
									flag17 = true
									Hub.farmTargetTime = tick()

									if tween then
										tween:Cancel()
										tween = nil
									end

									fn38(true)
									local cFrame = v12.CFrame
									local n4 = (rootPart.Position - v12.Position).Magnitude / farmSpeed

									if n4 > 15 then
										n4 = 3
									end

									if n4 < 0.05 then
										n4 = 0.05
									end

									rootPart.Velocity = Vector3.zero

									tween = TweenService:Create(rootPart, TweenInfo.new(n4, Enum.EasingStyle.Linear), {
										CFrame = CFrame.new(cFrame.X, cFrame.Y - 3.5, cFrame.Z) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
									})

									tween:Play()
									rootPart.Velocity = Vector3.zero
								else
									local magnitude = (rootPart.Position - v12.Position).Magnitude

									if magnitude <= 6 and not v12:GetAttribute("Collected") then
										v12.CFrame = CFrame.new(rootPart.Position + Vector3.new(math.random(-80, 80) / 100, math.random(-50, 300) / 100, math.random(-80, 80) / 100))

										if (v12.Position - rootPart.Position).Magnitude > 0.1 then
											rootPart.CFrame = rootPart.CFrame * CFrame.new(0, math.random(-20, 20) / 100, math.random(-20, 20) / 100)
										end

										if v6 ~= v12 then
											v6 = v12
											n3 = tick()
										end

										if tick() - n3 > 2 then
											v6 = nil
											n3 = 0
											v5 = nil
										end
									elseif magnitude > 6 then
										local farmTargetTime = Hub.farmTargetTime

										if tick() - farmTargetTime > 4 then
											Hub.coinFailed(v12)
											v5 = nil
											v6 = nil
											n3 = 0
										end
									end
								end
							elseif rootPart then
								if Hub.sawCoins then
									fn41()
									Hub.finishFling()
								end
							end
						else
							fn41()
						end
					else
						fn41()
					end
				end)
			end
		end)
	end

	Hub.inActiveRound = function()
		if Hub.inLobbyNow() then
			return false
		end

		if not flag15 then
			return false
		end
		local v7 = next
		local children, v8 = Workspace:GetChildren()
		local v9 = nil

		for _, v10 in v7, children, v8 do
			if v10:FindFirstChild("CoinAreas") or v10:FindFirstChild("CoinContainer") then
				v9 = v10
			end
		end

		if not v9 then
			return false
		end
		local character = localPlayer.Character
		character = character and character:FindFirstChildOfClass("Humanoid")
		if not character or character.Health <= 0 then
			return false
		end
		currentMap = v9
		return true
	end

	Hub.teleportHome = function()
		if not currentMap then
			return
		end
		local spawns = currentMap:FindFirstChild("Spawns")
		if not spawns then
			return
		end
		local v7 = next
		local children, v8 = spawns:GetChildren()
		local v9 = nil
		local v10 = nil

		for _, v11 in v7, children, v8 do
			if v11:IsA("BasePart") then
				v9 = v9 or v11

				if v11.Name == "Spawn" or v11.Name == "PlayerSpawn" or v11.Name == "SpawnLocation" then
					v10 = v11
				end
			end
		end

		v10 = v10 or v9
		if not v10 then
			return
		end
		local rootPart = getRootPart(localPlayer)
		if not rootPart then
			return
		end
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			humanoid.PlatformStand = false
			humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
		end

		local cFrame = v10.CFrame
		rootPart.Velocity = Vector3.zero
		rootPart.RotVelocity = Vector3.zero
		rootPart.CFrame = CFrame.new(cFrame.X, cFrame.Y + v10.Size.Y / 2 + 4, cFrame.Z)
	end

	stopAutofarm = function()
		flag14 = false

		if tween then
			pcall(function()
				tween:Cancel()
			end)

			tween = nil
		end

		pcall(function()
			fn38(false)
		end)

		local flag19 = false

		pcall(function()
			if not (localPlayer.Character and getRootPart(localPlayer)) then
				return
			end
			flag19 = Hub.inActiveRound()

			if flag19 then
				Hub.teleportHome()
			end
		end)

		task.spawn(function()
			task.wait(0.35)

			pcall(function()
				if tween then
					tween:Cancel()
					tween = nil
				end
			end)

			pcall(function()
				fn38(false)
			end)

			local flag20 = false

			pcall(function()
				local character = localPlayer.Character
				if not character then
					return
				end
				local v7 = next
				local descendants, v8 = character:GetDescendants()

				for _, v9 in v7, descendants, v8 do
					if v9.Name == "ODH Auto Farm BodyGyro" or v9.Name == "ODH Auto Farm BodyVelocity" then
						v9:Destroy()
						flag20 = true
					end
				end

				local humanoid = character:FindFirstChildOfClass("Humanoid")

				if humanoid and humanoid.PlatformStand then
					humanoid.PlatformStand = false
					humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
					flag20 = true
				end
			end)

			if flag19 and flag20 then
				pcall(Hub.teleportHome)
			end
		end)
	end

	Hub.claimRewardPopup = function()
		local playerGui = localPlayer:FindFirstChild("PlayerGui")
		if not playerGui then
			return false
		end
		local claim = nil
		local crossPlatform = playerGui:FindFirstChild("CrossPlatform")
		local medium = crossPlatform and crossPlatform:FindFirstChild("NewItem") and crossPlatform.NewItem:FindFirstChild("Medium")

		if medium and medium.Visible then
			claim = medium:FindFirstChild("Container") and medium.Container:FindFirstChild("Claim")
		else
			medium = playerGui:FindFirstChild("MainGUI") and playerGui.MainGUI:FindFirstChild("Game")
			medium = medium and medium:FindFirstChild("NewItem")
			local visible = medium and medium.Visible
			local container = nil

			if visible then
				claim = medium:FindFirstChild("Container") and medium.Container:FindFirstChild("Claim")
			else
				medium = container
			end
		end

		if not medium or not claim then
			return false
		end
		local amount = medium:FindFirstChild("Amount", true)
		local label = medium:FindFirstChild("Label", true)
		local icon = medium:FindFirstChild("Icon", true)
		local text = amount and amount.Text or nil
		local text2 = label and label.Text or nil
		local match = icon and tostring(icon.Image):match("%d+") or nil

		task.spawn(function()
			pcall(Hub.whReward, text, text2, match)
		end)

		if getconnections then
			for _, v7 in ipairs({ "Activated", "MouseButton1Click" }) do
				local ok, result = pcall(getconnections, claim[v7])

				if ok and result and #result > 0 then
					for _, v8 in next, result, nil do
						pcall(function()
							v8:Fire()
						end)
					end

					return true
				end
			end
		end

		return (pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			local absolutePosition = claim.AbsolutePosition
			local absoluteSize = claim.AbsoluteSize
			local n4 = absolutePosition.X + absoluteSize.X / 2
			local n5 = absolutePosition.Y + absoluteSize.Y / 2 + 36
			VirtualInputManager:SendMouseButtonEvent(n4, n5, 0, true, game, 1)
			task.wait(0.05)
			VirtualInputManager:SendMouseButtonEvent(n4, n5, 0, false, game, 1)
		end))
	end

	Hub.startShells = function()
		if Hub.shellsRunning then
			return
		end
		Hub.shellsRunning = true

		task.spawn(function()
			while Hub.shellsOn do
				task.wait(0.5)
				pcall(Hub.claimRewardPopup)
			end

			Hub.shellsRunning = false
		end)
	end

	Hub.stopShells = function()
		Hub.shellsOn = false
	end

	Hub.SBOX_DELAY = 1
	Hub.CUR_NAME = { SummerKey2026 = "Shells" }

	Hub.curName = function(arg)
		return Hub.CUR_NAME[arg] or tostring(arg)
	end

	Hub.BOX_CURRENCY = { Summer2026Box = "SummerKey2026" }

	Hub.BOXES = {
		{ "Summer2026Box", "Summer Box '26" },
		{ "MysteryBox1", "Mystery Box #1" },
		{ "MysteryBox2", "Mystery Box #2" },
		{ "KnifeBox1", "Knife Box #1" },
		{ "KnifeBox2", "Knife Box #2" },
		{ "KnifeBox3", "Knife Box #3" },
		{ "KnifeBox4", "Knife Box #4" },
		{ "KnifeBox5", "Knife Box #5" },
		{ "GunBox1", "Gun Box #1" },
		{ "GunBox2", "Gun Box #2" },
		{ "GunBox3", "Gun Box #3" },
		{ "MLG Box", "Rainbow Box" },
	}

	Hub.boxOn = {}
	Hub.boxRunning = {}
	Hub.boxWaiting = {}

	Hub.boxPrice = function(arg)
		local str = Hub.BOX_CURRENCY[arg] or "Coins"
		local ok, result = pcall(require, game:GetService("ReplicatedStorage").Database.Sync.NewShop)
		if not ok or type(result) ~= "table" then
			return str, nil
		end
		local v7 = result[arg]
		local price = type(v7) == "table" and type(v7.Price) == "table" and v7.Price or nil
		return str, price and tonumber(price[str]) or nil
	end

	Hub.boxImage = function(arg)
		local ok, result = pcall(require, game:GetService("ReplicatedStorage").Database.Sync.MysteryBox)
		if not ok or type(result) ~= "table" then
			return nil
		end
		local v7 = result[arg]
		return type(v7) == "table" and v7.Image or nil
	end

	Hub.boxFunds = function(arg)
		local v7 = Hub.readOwned()
		if not v7 then
			return nil
		end
		return tonumber(v7[arg]) or 0
	end

	Hub.openBox = function(arg)
		local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
		remotes = remotes and remotes:FindFirstChild("Shop")
		remotes = remotes and remotes:FindFirstChild("OpenCrate")
		if not remotes then
			return nil, "the OpenCrate remote is gone"
		end
		local str = Hub.BOX_CURRENCY[arg] or "Coins"

		local ok, result = pcall(function()
			return remotes:InvokeServer(arg, "MysteryBox", str)
		end)

		if not ok then
			return nil, tostring(result)
		end
		return result
	end

	Hub.startBox = function(arg, arg2)
		if Hub.boxRunning[arg] then
			return
		end
		Hub.boxRunning[arg] = true

		task.spawn(function()
			local n4 = 0

			while Hub.boxOn[arg] do
				local v7, v8 = Hub.boxPrice(arg)
				local v9 = Hub.boxFunds(v7)

				if v8 and v9 and v9 < v8 then
					if not Hub.boxWaiting[arg] then
						Hub.boxWaiting[arg] = true

						WindUI:Notify({
							Title = arg2,
							Content = "Waiting for " .. Hub.comma(v8 - v9) .. " more " .. Hub.curName(v7) .. ". It opens on its own once you can afford one.",
							Duration = 5,
							Icon = "clock",
						})
					end

					task.wait(5)
				else
					Hub.boxWaiting[arg] = false
					local v10, v11 = Hub.openBox(arg)

					if not v10 then
						local v12 = Hub.boxFunds(v7)

						if v8 and v12 and v12 < v8 then
							task.wait(5)
						else
							Hub.boxOn[arg] = false

							if Hub.el.box and Hub.el.box[arg] then
								Hub.setToggle(Hub.el.box[arg], false)
							end

							WindUI:Notify({
								Title = arg2,
								Content = (n4 > 0 and "Opened " .. n4 .. ", then stopped: " or "Nothing opened: ") .. (v11 or "the server refused") .. ".",
								Duration = 6,
								Icon = "x",
							})

							break
						end
					else
						n4 += 1

						task.spawn(function()
							pcall(Hub.whBox, v10)
						end)

						task.wait(Hub.SBOX_DELAY)
					end
				end
			end

			Hub.boxRunning[arg] = false
			Hub.boxWaiting[arg] = false
		end)
	end

	Hub.stopBox = function(arg)
		Hub.boxOn[arg] = false
	end

	_G.__ChaosBuild = "gatestyle-38"
	_G.__ChaosGen = (_G.__ChaosGen or 0) + 1
	Hub.gen = _G.__ChaosGen

	Hub.current = function()
		return Hub.gen == _G.__ChaosGen
	end

	Hub.WH_URL = ""
	Hub.whOn = false

	Hub.whUrlNow = function()
		return (tostring(Hub.WH_URL or ""):gsub("^%s+", ""):gsub("%s+$", ""))
	end

	Hub.WH_HOSTS = { "discord.com", "discordapp.com", "canary.discord.com", "ptb.discord.com" }

	Hub.whReady = function()
		if not Hub.current() then
			return false
		end

		if not Hub.whOn then
			return false
		end

		if Hub.whBreak then
			return false
		end
		local v7 = Hub.whUrlNow()

		for _, whHost in ipairs(Hub.WH_HOSTS) do
			if v7:find("^https://" .. whHost:gsub("%.", "%%.") .. "/api/webhooks/") then
				return true
			end
		end

		return false
	end

	Hub.COIN_ICON = "197012173"
	Hub.CLR_LINE = 1
	Hub.BANNER = ""

	Hub.comma = function(arg)
		local num = tonumber(arg)
		if num == nil then
			return "?"
		end
		local str = num < 0 and "-" or ""
		local v7 = tostring
		local v8 = table.pack(math.floor(math.abs(num)))
		return str .. v7(table.unpack(v8, 1, v8.n)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	end

	Hub.fld = function(arg, arg2, arg3)
		return { name = arg, value = arg2, inline = arg3 ~= false }
	end

	Hub.avatarUrl = function()
		if Hub.avatarCache ~= nil then
			return Hub.avatarCache or nil
		end
		local localPlayer2 = game:GetService("Players").LocalPlayer

		local ok, result = pcall(function()
			return game:HttpGet("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=" .. tostring(localPlayer2.UserId) .. "&size=150x150&format=Png&isCircular=false")
		end)

		local match = ok and type(result) == "string" and result:match("\"imageUrl\"%s*:%s*\"([^\"]+)\"") or nil
		Hub.avatarCache = match or false
		return match
	end

	Hub.markUrl = function()
		if Hub.markCache then
			return Hub.markCache
		end
		local match = Hub.markIcon and tostring(Hub.markIcon.Image):match("(%d+)")
		if not match then
			return nil
		end
		Hub.markCache = Hub.itemThumb(match) or nil
		return Hub.markCache
	end

	Hub.FARM_FLAGS = {
		{ "Toggle_Coin_Autofarm", "Coin Autofarm" },
		{ "Slider_Farm_Speed", "Farm Speed" },
		{ "Toggle_Discord_Sender", "Discord Sender" },
		{ "Toggle_Farm_Perf_Master", "Performance Mode" },
		{ "Toggle_Farm_Dead_Hop", "Hop When Server Dies" },
		{ "Toggle_Anti_AFK", "Anti-AFK" },
		{ "Toggle_Auto_Reset_When_Bag_Full", "Auto-Reset When Bag Full" },
		{ "Toggle_Auto_Claim_Shells", "Auto Claim Shells" },
		{ "Toggle_Auto_Summer_Box", "Auto Open Summer Box" },
		{ "Toggle_Fling_Murderer_When_Done", "Fling Murderer When Done" },
		{ "Toggle_Kill_All_When_Bag_Full", "Kill All When Bag Full" },
	}

	Hub.flagText = function(arg, arg2)
		if arg == "Toggle_Discord_Sender" then
			return Hub.whOn and "on" or "off"
		end

		if arg2.__type == "Slider" then
			return type(arg2.Value) == "table" and tostring(arg2.Value.Default) or tostring(arg2.Value)
		end
		return arg2.Value == true and "on" or "off"
	end

	Hub.settingsBlob = function()
		local elements = Hub.config and Hub.config.Elements
		if type(elements) ~= "table" then
			return "_unavailable_"
		end
		local tbl2 = {}
		local n4 = 0

		for _, farmFlag in ipairs(Hub.FARM_FLAGS) do
			local v7 = elements[farmFlag[1]]

			if type(v7) == "table" then
				tbl2[#tbl2 + 1] = { farmFlag[2], Hub.flagText(farmFlag[1], v7) }

				if n4 < #farmFlag[2] then
					n4 = #farmFlag[2]
				end
			end
		end

		if #tbl2 == 0 then
			return "_unavailable_"
		end
		local tbl3 = {}

		for _, v7 in ipairs(tbl2) do
			local n5 = #tbl3 + 1
			local v8 = v7[2]
			tbl3[n5] = v7[1] .. string.rep(" ", n4 - #v7[1] + 2) .. v8
		end

		local str = "```\n" .. table.concat(tbl3, "\n") .. "\n```"

		if #str > 1000 then
			str = str:sub(1, 986) .. "\n...\n```"
		end

		return str
	end

	Hub.setState = function()
		local elements = Hub.config and Hub.config.Elements
		if type(elements) ~= "table" then
			return nil
		end
		local tbl2 = {}

		for _, farmFlag in ipairs(Hub.FARM_FLAGS) do
			local v7 = elements[farmFlag[1]]

			if type(v7) == "table" then
				tbl2[farmFlag[1]] = Hub.flagText(farmFlag[1], v7)
			end
		end

		return tbl2
	end

	Hub.setDiff = function(arg, arg2)
		if type(arg) ~= "table" or type(arg2) ~= "table" then
			return {}
		end
		local tbl2 = {}

		for _, farmFlag in ipairs(Hub.FARM_FLAGS) do
			tbl2[farmFlag[1]] = farmFlag[2]
		end

		local tbl3 = {}

		for k, v7 in pairs(arg2) do
			if arg[k] ~= nil and arg[k] ~= v7 then
				tbl3[#tbl3 + 1] = "**" .. tostring(tbl2[k] or k) .. "**  " .. tostring(arg[k]) .. "  ->  **" .. tostring(v7) .. "**"
			end
		end

		table.sort(tbl3)
		return tbl3
	end

	Hub.whSettings = function(arg)
		if not Hub.whReady() then
			return false, "not sending"
		end
		local flag19 = arg and #arg > 0
		local str = "Autofarm settings changed."

		if flag19 then
			str = table.concat(arg, "\n")

			if #str > 3500 then
				str = str:sub(1, 3480) .. "\n..."
			end
		end

		return Hub.whPost({
			title = "Settings Changed",
			body = str,
			thumb = Hub.avatarUrl(),
			fields = { { name = "Autofarm Settings", value = Hub.settingsBlob(), inline = false } },
		})
	end

	task.spawn(function()
		task.wait(15)
		Hub.setSnap = Hub.setState()

		while true do
			task.wait(3)

			if not Hub.current() then
				break
			else
				local v7 = Hub.setState()

				if v7 and Hub.setSnap then
					if #Hub.setDiff(Hub.setSnap, v7) > 0 then
						task.wait(3)
						local v8 = Hub.setState() or v7
						local v9 = Hub.setDiff(Hub.setSnap, v8)
						Hub.setSnap = v8

						if #v9 > 0 and Hub.whReady() then
							task.spawn(function()
								pcall(Hub.whSettings, v9)
							end)
						end
					end
				elseif v7 then
					Hub.setSnap = v7
				end
			end
		end
	end)

	Hub.whHello = function()
		if Hub.saidHello then
			return true, "already sent"
		end
		local localPlayer2 = game:GetService("Players").LocalPlayer
		Hub.readCoins()
		Hub.readShells()
		local whPost = Hub.whPost

		local tbl2 = {
			title = "Chaos logger started",
			body = "Logging as **" .. localPlayer2.DisplayName .. "** since <t:" .. tostring(os.time()) .. ":f>.",
			thumb = Hub.avatarUrl(),
			wait = true,
		}

		local pad3 = Hub.pad3
		local tbl3 = {}
		local v7 = Hub.fld("User ID", "`" .. tostring(localPlayer2.UserId) .. "`")
		local Coins = Hub.fld("Coins", "`" .. Hub.comma(Hub.coinsTotal) .. "`")
		local Shells = Hub.fld("Shells", "`" .. Hub.comma(Hub.shellsLeft) .. "`")
		local fld = Hub.fld
		local v8 = Hub.settingsBlob()
		tbl3[1] = v7
		tbl3[2] = Coins
		tbl3[3] = Shells

		do
			local values = table.pack(fld("Autofarm settings", v8, false))
			table.move(values, 1, values.n, 4, tbl3)
		end

		tbl2.fields = pad3(tbl3)
		local v9, v10 = whPost(tbl2)

		if v9 then
			Hub.saidHello = true
		end

		return v9, v10
	end

	Hub.whQ = {}
	Hub.whQBusy = false
	Hub.whSentN = 0
	Hub.whDropped = 0
	Hub.whLastErr = nil
	Hub.whBreak = false

	Hub.whSend = function(arg)
		local request_ = syn and syn.request or request or http_request or http and http.request
		if not request_ then
			return false, "no request function", nil
		end

		local ok, result = pcall(request_, {
			Url = Hub.whUrlNow(),
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = arg,
		})

		if not ok then
			return false, "request failed", 5
		end
		local n4 = tonumber(type(result) == "table" and (result.StatusCode or result.Status) or nil) or 0
		if n4 == 204 or n4 == 200 or n4 == 0 and type(result) == "table" and result.Success == true then
			return true, tostring(n4), nil
		end

		if n4 == 429 then
			local flag19 = type(result) == "table"

			if flag19 then
				flag19 = tostring(result.Body or "")
			end

			return false, "429", math.min(60, (tonumber((flag19 or ""):match("\"retry_after\"%s*:%s*([%d%.]+)")) or 1) + 0.25)
		end

		if n4 >= 500 then
			return false, tostring(n4), 5
		end
		return false, tostring(n4), nil
	end

	Hub.whPump = function()
		if Hub.whQBusy then
			return
		end
		Hub.whQBusy = true

		task.spawn(function()
			while #Hub.whQ > 0 and Hub.current() and not Hub.whBreak do
				local v7 = Hub.whQ[1]
				local v8, v9, v10 = Hub.whSend(v7.body)

				if v8 then
					table.remove(Hub.whQ, 1)
					Hub.whSentN = Hub.whSentN + 1
					Hub.whLastErr = nil
					v7.ok = true
					v7.code = v9
					v7.done = true
					task.wait(0.35)
				elseif v10 then
					task.wait(v10)
				else
					table.remove(Hub.whQ, 1)
					Hub.whDropped = Hub.whDropped + 1
					Hub.whLastErr = v9
					v7.ok = false
					v7.code = v9
					v7.done = true

					if v9 == "401" or v9 == "403" or v9 == "404" then
						Hub.whBreak = true

						WindUI:Notify({
							Title = "Webhook Rejected",
							Content = "Discord answered " .. v9 .. ". The webhook was deleted or revoked, so sending has stopped. Paste a new one.",
							Duration = 10,
							Icon = "x",
						})
					end
				end
			end

			if Hub.whBreak then
				for _, v7 in ipairs(Hub.whQ) do
					v7.done = true
					v7.ok = false
					v7.code = "stopped"
				end

				Hub.whDropped = Hub.whDropped + #Hub.whQ
				Hub.whQ = {}
			end

			Hub.whQBusy = false
		end)
	end

	Hub.whPost = function(arg)
		if not Hub.whReady() then
			return false, "no webhook set"
		end
		local localPlayer2 = game:GetService("Players").LocalPlayer

		local tbl2 = {
			title = arg.title,
			description = arg.body,
			color = Hub.CLR_LINE,
			timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			author = {
				name = localPlayer2.Name .. "  (" .. localPlayer2.DisplayName .. ")",
				url = "https://www.roblox.com/users/" .. tostring(localPlayer2.UserId) .. "/profile",
				icon_url = Hub.avatarUrl(),
			},
			footer = { text = tostring(game.JobId), icon_url = Hub.markUrl() },
		}

		if arg.thumb then
			tbl2.thumbnail = { url = arg.thumb }
		end

		if Hub.BANNER ~= "" then
			tbl2.image = { url = Hub.BANNER }
		end

		if arg.fields and #arg.fields > 0 then
			tbl2.fields = arg.fields
		end

		local tbl3 = {
			username = "Chaos",
			avatar_url = Hub.markUrl(),
			allowed_mentions = { parse = {} },
			embeds = { tbl2 },
		}

		if arg.ping then
			tbl3.content = "@everyone"
			tbl3.allowed_mentions = { parse = { "everyone" } }
		end

		local ok, result = pcall(function()
			return game:GetService("HttpService"):JSONEncode(tbl3)
		end)

		if not ok then
			return false, "could not encode the payload"
		end
		local tbl4 = { body = result, done = false }

		if #Hub.whQ >= 40 then
			local v7 = table.remove(Hub.whQ, 1)
			v7.done = true
			v7.ok = false
			v7.code = "dropped"
			Hub.whDropped = Hub.whDropped + 1
		end

		Hub.whQ[#Hub.whQ + 1] = tbl4
		Hub.whPump()
		if not arg.wait then
			return true, "queued"
		end
		local now = os.clock()

		while not tbl4.done and os.clock() - now < 25 do
			task.wait(0.1)
		end

		if not tbl4.done then
			return false, "no answer from Discord"
		end
		return tbl4.ok, tbl4.code
	end

	task.spawn(function()
		Hub.avatarUrl()
		task.wait(4)
		Hub.markUrl()
		Hub.itemThumb(Hub.COIN_ICON)
	end)

	Hub.thumbCache = {}

	Hub.itemThumb = function(arg)
		if not arg then
			return nil
		end
		local str = tostring(arg)
		if Hub.thumbCache[str] ~= nil then
			return Hub.thumbCache[str] or nil
		end
		local str2 = "https://thumbnails.roblox.com/v1/assets?assetIds=" .. str .. "&size=150x150&format=Png&isCircular=false"

		local ok, result = pcall(function()
			return game:HttpGet(str2)
		end)

		ok = ok and type(result) == "string" and result:match("\"imageUrl\"%s*:%s*\"([^\"]+)\"") or nil

		if ok and ok:find("PrivateImage", 1, true) then
			ok = nil
		end

		Hub.thumbCache[str] = ok or false
		return ok
	end

	Hub.SHELL_IMG = "https://static.wikia.nocookie.net/murder-mystery-2/images/e/e5/Shells.png/revision/latest?cb=20260724145424"
	Hub.ZWSP = utf8.char(8203)

	Hub.pad3 = function(arg)
		local tbl2 = {}
		local tbl3 = {}

		for _, v7 in ipairs(arg) do
			if v7.inline then
				tbl2[#tbl2 + 1] = v7
			else
				tbl3[#tbl3 + 1] = v7
			end
		end

		while #tbl2 % 3 ~= 0 do
			tbl2[#tbl2 + 1] = { name = Hub.ZWSP, value = Hub.ZWSP, inline = true }
		end

		for _, v7 in ipairs(tbl3) do
			tbl2[#tbl2 + 1] = v7
		end

		return tbl2
	end

	Hub.SHELL_KEY = "SummerKey2026"
	Hub.SBOX_COST = 120
	Hub.shellsLeft = nil
	Hub.coinsTotal = nil

	Hub.readOwned = function()
		local ok, result = pcall(require, game:GetService("ReplicatedStorage").Modules.ProfileData)
		if not ok or type(result) ~= "table" then
			return nil
		end
		local owned = result.Materials and result.Materials.Owned
		return type(owned) == "table" and owned or nil
	end

	Hub.readXP = function()
		local ok, result = pcall(require, game:GetService("ReplicatedStorage").Modules.ProfileData)
		if not ok or type(result) ~= "table" then
			return nil
		end
		return tonumber(result.NewXP)
	end

	Hub.readLevel = function()
		local v7 = Hub.readXP()
		if not v7 then
			return nil
		end
		local ok, result = pcall(require, game:GetService("ReplicatedStorage").Modules.LevelModule)
		if not ok or type(result) ~= "table" or type(result.GetLevel) ~= "function" then
			return nil
		end
		local ok2, result2 = pcall(result.GetLevel, v7)
		return ok2 and tonumber(result2) or nil
	end

	Hub.readShells = function()
		local v7 = Hub.readOwned()
		if not v7 then
			return nil
		end
		local shellsLeft = tonumber(v7[Hub.SHELL_KEY]) or 0
		Hub.shellsLeft = shellsLeft
		return shellsLeft
	end

	Hub.readCoins = function()
		local v7 = Hub.readOwned()
		if not v7 then
			return nil
		end
		local coinsTotal = tonumber(v7.Coins) or 0
		Hub.coinsTotal = coinsTotal
		return coinsTotal
	end

	Hub.whBox = function(arg)
		if not Hub.whReady() then
			return false, "no webhook set"
		end
		local ok, result = pcall(require, game:GetService("ReplicatedStorage").Database.Sync.Item)
		local flag19 = ok and type(result) == "table" and result[arg] or nil
		flag19 = type(flag19) == "table" and flag19 or {}
		Hub.readShells()
		local str = tostring(flag19.ItemName or arg)
		local str2 = tostring(flag19.Rarity or "Unknown")
		local whPost = Hub.whPost

		local tbl2 = {
			ping = str2:lower() == "godly",
			title = "Opened a Summer Box!",
			body = "Skin: **" .. str .. "**\n\n**Info:**",
			thumb = Hub.itemThumb(flag19.ItemID),
		}

		local fields = {}
		local Rarity = Hub.fld("Rarity", str2)
		local Cost = Hub.fld("Cost", Hub.comma(Hub.SBOX_COST))
		local fld = Hub.fld
		local comma = Hub.comma
		local shellsLeft = Hub.shellsLeft
		fields[1] = Rarity
		fields[2] = Cost

		do
			local values = table.pack(fld("Shells left", comma(shellsLeft)))
			table.move(values, 1, values.n, 3, fields)
		end

		tbl2.fields = fields
		return whPost(tbl2)
	end

	Hub.whReward = function(arg, arg2, arg3)
		if not Hub.whReady() then
			return false, "no webhook set"
		end
		local str = tostring(arg or ""):gsub("^%s*[xX]%s*", "")
		local v7 = tonumber
		local str2 = str:gsub("[^%d%.]", "")
		local str3 = v7(str2)

		if tostring(arg2 or "reward"):lower():find("shell", 1, true) then
			if not Hub.readShells() and str3 and type(Hub.shellsLeft) == "number" then
				Hub.shellsLeft = Hub.shellsLeft + str3
			end

			str3 = str3 and Hub.comma(str3) or str ~= "" and str or "?"
			local tbl2 = {}
			local Received = Hub.fld("Received", "+" .. str3 .. " Shells")
			local fld = Hub.fld
			local str4 = Hub.comma(Hub.shellsLeft) .. " Shells"
			tbl2[1] = Received

			do
				local values = table.pack(fld("Balance", str4))
				table.move(values, 1, values.n, 2, tbl2)
			end

			if type(Hub.shellsLeft) == "number" then
				local n4 = Hub.SBOX_COST - Hub.shellsLeft
				tbl2[#tbl2 + 1] = Hub.fld("Next box", n4 > 0 and Hub.comma(n4) .. " Shells left" or Hub.comma(math.floor(Hub.shellsLeft / Hub.SBOX_COST)) .. " boxes ready")
			end

			return Hub.whPost({
				title = utf8.char(128026) .. "  +" .. str3 .. " shells",
				thumb = Hub.SHELL_IMG,
				fields = Hub.pad3(tbl2),
			})
		end

		str3 = str3 and Hub.comma(str3) or str ~= "" and str or nil
		local v8

		return Hub.whPost({
			title = "Reward claimed",
			body = str3 and "Received **" .. str3 .. "** " .. v8 .. "." or "Received **" .. v8 .. "**.",
			thumb = Hub.itemThumb(arg3),
		})
	end

	Hub.roundCoins = 0
	Hub.roundBags = {}
	Hub.roundRole = nil
	Hub.roundEndRole = nil
	Hub.roundStart = nil
	Hub.roundLength = nil
	Hub.roundMode = nil
	Hub.roundWin = nil
	Hub.roundDead = nil
	Hub.roundId = nil
	Hub.roundLive = false
	Hub.roundLastT = nil

	Hub.roundRoster = function()
		local ok, result = pcall(require, game:GetService("ReplicatedStorage").Modules.CurrentRoundClient)
		if not ok or type(result) ~= "table" then
			return nil
		end
		return type(result.PlayerData) == "table" and result.PlayerData or nil
	end

	Hub.myRoundRec = function()
		local v7 = Hub.roundRoster()
		return v7 and v7[localPlayer.Name] or nil
	end

	Hub.ROLE_OK = {
		Innocent = true,
		Sheriff = true,
		Murderer = true,
		Hero = true,
		Survivor = true,
		Zombie = true,
		Freezer = true,
		Frozen = true,
		Assassin = true,
		Target = true,
	}

	Hub.roleText = function()
		local str = Hub.roundRole and tostring(Hub.roundRole) or nil
		local str2 = Hub.roundEndRole and tostring(Hub.roundEndRole) or nil

		if str and not Hub.ROLE_OK[str] then
			str ..= " (?)"
		end

		if str2 and not Hub.ROLE_OK[str2] then
			str2 ..= " (?)"
		end

		if str and str2 and str ~= str2 then
			return str .. " -> " .. str2
		end
		return str2 or str or "unknown"
	end

	Hub.WIN_TEXT = {
		MurdererWin = "Murderer won",
		MurdererDied = "Innocents won",
		SheriffWin = "Sheriff won",
		HeroWin = "Hero won",
		InnocentWin = "Innocents won",
		MurdererLeft = "Murderer left",
		Time = "Time ran out",
		TimeRanOut = "Time ran out",
		Survivors = "Survivors won",
		Zombies = "Zombies won",
		Freezers = "Freezers won",
		Frozen = "Everyone frozen",
	}

	Hub.roundSnapshot = function()
		local v7 = Hub.myRoundRec()
		if type(v7) ~= "table" then
			return
		end

		if type(v7.Coins) == "number" then
			Hub.roundCoinsAuth = v7.Coins
		end

		if v7.Role ~= nil then
			Hub.roundEndRole = tostring(v7.Role)

			if Hub.roundRole == nil then
				Hub.roundRole = Hub.roundEndRole
			end
		end

		if v7.Dead ~= nil then
			Hub.roundDead = v7.Dead == true
		end
	end

	Hub.whRound = function()
		if not Hub.whReady() then
			return false, "not sending"
		end
		Hub.readCoins()
		Hub.readShells()
		local roundCoinsAuth = Hub.roundCoinsAuth or Hub.roundCoins or 0
		local n4

		if Hub.roundLength and Hub.roundLastT then
			n4 = math.max(0, math.floor(Hub.roundLength - Hub.roundLastT))
		else
			n4 = nil

			if Hub.roundStart then
				local roundStart = Hub.roundStart
				n4 = math.max(0, math.floor(os.clock() - roundStart))
			end
		end

		n4 = n4 and string.format("%dm %02ds", math.floor(n4 / 60), n4 % 60) or "?"
		local v7 = Hub.readXP()
		local roundXP0 = v7 and Hub.roundXP0
		local n5 = nil

		if roundXP0 then
			n5 = math.max(0, math.floor(v7 - Hub.roundXP0))
		end

		local whPost = Hub.whPost

		local tbl2 = {
			title = "Round Over.",
			thumb = Hub.itemThumb(Hub.COIN_ICON),
			body = "Collected: **+" .. Hub.comma(roundCoinsAuth) .. "** Coins\n\n**Other Info:**",
		}

		local fields = {}
		local v8 = Hub.fld("Coins Balance", Hub.comma(Hub.coinsTotal))
		local v9 = Hub.fld("Played For", n4)
		local v10 = Hub.fld("XP Gained", n5 and "+" .. Hub.comma(n5) or "?")
		local v11 = Hub.fld("Shell Balance", Hub.comma(Hub.shellsLeft))
		local Role = Hub.fld("Role", Hub.roleText())
		local fld = Hub.fld
		local v12 = table.pack(Hub.comma(Hub.readLevel()))
		v12.n = 2 + v12.n - 1
		table.move(v12, 1, v12.n, 2, v12)
		v12[1] = "Current Level"
		local v13 = table.pack(fld(table.unpack(v12, 1, v12.n)))
		fields[1] = v8
		fields[2] = v9
		fields[3] = v10
		fields[4] = v11
		fields[5] = Role

		do
			local values = table.pack(table.unpack(v13, 1, v13.n))
			table.move(values, 1, values.n, 6, fields)
		end

		tbl2.fields = fields
		return whPost(tbl2)
	end

	Hub.roundBegin = function(roundLength)
		Hub.roundCoins = 0
		Hub.roundCoinsAuth = nil
		Hub.roundBags = {}
		Hub.roundRole = nil
		Hub.roundEndRole = nil
		Hub.roundWin = nil
		Hub.roundDead = nil
		Hub.roundLength = roundLength
		Hub.roundLastT = roundLength
		Hub.roundXP0 = Hub.readXP()
		Hub.roundStart = os.clock()
		Hub.roundLive = true
		Hub.roundMode = workspace:GetAttribute("GameMode")

		if getrenv then
			local ok, result = pcall(function()
				return getrenv()._G
			end)

			if ok and type(result) == "table" then
				Hub.roundId = result.LastRound
			end
		end

		Hub.roundSnapshot()
	end

	Hub.roundFinish = function()
		if not Hub.roundLive then
			return
		end
		Hub.roundLive = false
		Hub.roundSnapshot()

		task.spawn(function()
			local now = os.clock()

			while os.clock() - now < 30 do
				local flag19 = (Hub.readXP() or 0) ~= (Hub.roundXP0 or 0)
				if not (Hub.roundWin and flag19) then
					task.wait(0.25)
					continue
				end
				break
			end

			pcall(Hub.whRound)
		end)
	end

	task.spawn(function()
		local ReplicatedStorage_ = game:GetService("ReplicatedStorage")
		local roundTimerPart = workspace:WaitForChild("RoundTimerPart", 30)

		if roundTimerPart then
			local num = tonumber(roundTimerPart:GetAttribute("Time"))
			local num2 = tonumber(roundTimerPart:GetAttribute("RoundLength"))

			if num and num > 0 then
				Hub.roundBegin(num2)

				if num2 then
					Hub.roundStart = os.clock() - math.max(0, num2 - num)
				end
			end

			Hub.conns[#Hub.conns + 1] = roundTimerPart:GetAttributeChangedSignal("Time"):Connect(function()
				if not Hub.current() then
					return
				end
				local roundLastT = tonumber(roundTimerPart:GetAttribute("Time"))
				if roundLastT == nil then
					return
				end

				if roundLastT > 0 then
					Hub.roundLastT = roundLastT
				end

				if roundLastT > 0 and not Hub.roundLive then
					Hub.roundBegin(tonumber(roundTimerPart:GetAttribute("RoundLength")))
				elseif roundLastT <= 0 and Hub.roundLive then
					Hub.roundFinish()
				end
			end)
		end

		local remotes = ReplicatedStorage_:FindFirstChild("Remotes")
		remotes = remotes and remotes:FindFirstChild("Gameplay")
		if not remotes then
			return
		end
		local victoryScreen = remotes:FindFirstChild("VictoryScreen")

		if victoryScreen then
			Hub.conns[#Hub.conns + 1] = victoryScreen.OnClientEvent:Connect(function(arg, roundEndRole, roundWin)
				if not Hub.current() then
					return
				end

				if type(roundWin) == "string" then
					Hub.roundWin = roundWin
				end

				if type(roundEndRole) == "string" and roundEndRole ~= "" then
					Hub.roundEndRole = roundEndRole
				end
			end)
		end

		local coinCollected = remotes:FindFirstChild("CoinCollected")

		if coinCollected then
			Hub.conns[#Hub.conns + 1] = coinCollected.OnClientEvent:Connect(function(arg, arg2)
				if not Hub.current() then
					return
				end
				local num = tonumber(arg2)

				if num then
					Hub.roundBags[tostring(arg or "Coin")] = num
					local roundCoins = 0

					for _, roundBag in pairs(Hub.roundBags) do
						roundCoins += roundBag
					end

					Hub.roundCoins = roundCoins
				end

				Hub.roundSnapshot()
			end)
		end

		local playerDataChanged = remotes:FindFirstChild("PlayerDataChanged")

		if playerDataChanged then
			Hub.conns[#Hub.conns + 1] = playerDataChanged.OnClientEvent:Connect(function()
				if not Hub.current() then
					return
				end
				Hub.roundSnapshot()
			end)
		end
	end)

	Hub.setToggle = function(arg, arg2, arg3)
		Hub.sfxQuiet = true
		local flag19 = false

		pcall(function()
			if arg then
				for _, v7 in ipairs({ "SetValue", "Set", "UpdateValue" }) do
					if type(arg[v7]) ~= "function" then
						continue
					end

					if pcall(function()
						arg[v7](arg, arg2)
					end) then
						flag19 = true
						return
					end
				end
			end
		end)

		if not flag19 and arg3 then
			pcall(arg3, arg2)
		end

		Hub.sfxQuiet = false
		return flag19
	end

	Hub.underMapDepth = 15

	Hub.underMapCF = function()
		if not currentMap then
			return nil
		end
		local spawns = currentMap:FindFirstChild("Spawns")
		local position = nil

		if spawns then
			local v7 = next
			local children, v8 = spawns:GetChildren()
			position = nil

			for _, v9 in v7, children, v8 do
				if v9:IsA("BasePart") then
					position = v9.Position
					break
				else
					position = nil
				end
			end
		end

		if not position then
			local ok, result = pcall(function()
				return currentMap:GetPivot()
			end)

			if ok and result then
				position = result.Position
			end
		end

		if not position then
			return nil
		end
		return CFrame.new(position.X, position.Y - Hub.underMapDepth, position.Z)
	end

	Hub.hideUnderMap = function(arg)
		local v7 = Hub.underMapCF()
		if not v7 then
			return false
		end
		fn38(true)
		flag17 = true

		if (arg.Position - v7.Position).Magnitude > 5 then
			arg.Velocity = Vector3.zero
			arg.CFrame = v7
		end

		return true
	end

	Hub.finishFling = function()
		if not Hub.flingWhenDone then
			return
		end

		if Hub.flingDoneFired then
			return
		end

		if flingActive then
			return
		end
		local roundCoinsAuth = Hub.roundCoinsAuth or Hub.roundCoins or 0
		if roundCoinsAuth <= 0 and fn36() <= 0 then
			return
		end
		Hub.finishEarned = roundCoinsAuth > 0 and roundCoinsAuth or fn36()
		local murderer = getMurderer()
		if not murderer or murderer == localPlayer or not murderer.Character then
			return
		end
		Hub.flingDoneFired = true

		task.spawn(function()
			if autoResetBagFullOn then
				local str = " coins. Resetting, then flinging " .. murderer.Name .. "..."

				WindUI:Notify({
					Title = "Farm Done!",
					Content = "Collected " .. Hub.comma(Hub.finishEarned) .. str,
					Duration = 3,
					Icon = "flame",
				})

				local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

				if humanoid and humanoid.Health > 0 then
					humanoid.Health = 0
				end

				local now = tick()
				local flag19

				while true do
					task.wait(0.2)
					local character = localPlayer.Character
					local humanoid2 = character and character:FindFirstChildOfClass("Humanoid")
					flag19 = character ~= nil and humanoid2 ~= nil and humanoid2.Health > 0 and character:FindFirstChild("HumanoidRootPart") ~= nil
					if not (flag19 or tick() - now > 12) then
						continue
					end
					break
				end

				if not flag19 then
					return
				end
				task.wait(0.6)
				murderer = getMurderer()
				if not murderer or murderer == localPlayer or not murderer.Character then
					return
				end
			else
				local str = " coins. Flinging " .. murderer.Name .. "..."

				WindUI:Notify({
					Title = "Farm Done!",
					Content = "Collected " .. Hub.comma(Hub.finishEarned) .. str,
					Duration = 2,
					Icon = "flame",
				})
			end

			pcall(flingPlayer, murderer)
		end)
	end

	Hub.diedMidRound = false

	Hub.conns[#Hub.conns + 1] = localPlayer.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid", 5)

		if humanoid then
			Hub.conns[#Hub.conns + 1] = humanoid.Died:Connect(function()
				local murderer = getMurderer()
				Hub.diedMidRound = murderer ~= nil and murderer ~= localPlayer
			end)
		end

		if not Hub.diedMidRound then
			return
		end
		Hub.diedMidRound = false
		if not Hub.flingWhenDone then
			return
		end

		if Hub.flingDoneFired then
			return
		end

		task.spawn(function()
			task.wait(1.2)
			if not Hub.flingWhenDone or Hub.flingDoneFired or flingActive then
				return
			end
			local murderer = getMurderer()
			if not murderer or murderer == localPlayer or not murderer.Character then
				return
			end
			Hub.flingDoneFired = true

			WindUI:Notify({
				Title = "Out Of The Round",
				Content = "Flinging " .. murderer.Name .. "...",
				Duration = 3,
				Icon = "flame",
			})

			pcall(flingPlayer, murderer)
		end)
	end)

	Hub.flingAll = function()
		if Hub.flingAllRunning then
			Hub.flingAllRunning = false
			WindUI:Notify({ Title = "Fling All Stopped!", Content = "Cancelled.", Duration = 2, Icon = "power-off" })
			return
		end

		local tbl2 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				tbl2[#tbl2 + 1] = player
			end
		end

		if #tbl2 == 0 then
			WindUI:Notify({ Title = "Fling All", Content = "Nobody to fling!", Duration = 2, Icon = "x" })
			return
		end
		Hub.flingAllRunning = true

		task.spawn(function()
			WindUI:Notify({ Title = "Fling All", Content = "Flinging " .. #tbl2 .. " players...", Duration = 2, Icon = "flame" })
			local n4 = 0

			for _, v7 in ipairs(tbl2) do
				if Hub.flingAllRunning then
					if v7.Parent and v7.Character then
						pcall(flingPlayer, v7)
						local now = tick()

						while flingActive and Hub.flingAllRunning and tick() - now < 12 do
							task.wait(0.1)
						end

						n4 += 1
					end

					continue
				end

				break
			end

			if Hub.flingAllRunning then
				WindUI:Notify({
					Title = "Fling All Done!",
					Content = "Flung " .. n4 .. " players.",
					Duration = 2,
					Icon = "check",
				})
			end

			Hub.flingAllRunning = false
		end)
	end

	startAutoResetBagFull = function()
		if flag18 then
			return
		end
		flag18 = true

		task.spawn(function()
			while autoResetBagFullOn do
				task.wait(1)

				pcall(function()
					if fn36() >= 999 then
						local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

						if humanoid then
							humanoid.Health = 0
						end
					end
				end)
			end

			flag18 = false
		end)
	end

	stopAutoResetBagFull = function()
		autoResetBagFullOn = false
	end

	startAntiAfk = function()
		if connection2 then
			return
		end

		connection2 = localPlayer.Idled:Connect(function()
			if not antiAfkOn then
				return
			end

			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
		end)
	end

	stopAntiAfk = function()
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end
	end
end

local wallCheckOn
wallCheckOn = false
Hub.velTrack = {}
Hub.aimLead = 0.16

Hub.startVelTracker = function()
	if Hub.velConn then
		return
	end

	Hub.velConn = RunService.Heartbeat:Connect(function()
		local now = os.clock()

		for _, player in ipairs(Players:GetPlayers()) do
			local humanoidRootPart = player.Character and player.Character:FindFirstChild("HumanoidRootPart")

			if not humanoidRootPart then
				Hub.velTrack[player] = nil
			else
				local v5 = Hub.velTrack[player]

				if not v5 then
					Hub.velTrack[player] = { p = humanoidRootPart.Position, t = now, v = Vector3.zero }
				elseif now - v5.t >= 0.03 then
					v5.v = (humanoidRootPart.Position - v5.p) / (now - v5.t)
					v5.p = humanoidRootPart.Position
					v5.t = now
				end
			end
		end
	end)
end

Hub.stopVelTracker = function()
	if Hub.velConn then
		pcall(function()
			Hub.velConn:Disconnect()
		end)
	end

	Hub.velConn = nil
	Hub.velTrack = {}
end

Hub.leadTime = function()
	local aimLead = tonumber(_G.__CHAOS_AIMLEAD) or Hub.aimLead

	local ok, result = pcall(function()
		return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
	end)

	local flag15 = ok and type(result) == "number" and result > 0 and result < 1
	local n3 = 0.04

	if flag15 then
		n3 = result
	end

	return math.clamp(n3 + aimLead, 0, 0.3)
end

Hub.aimAt = function(player, arg2)
	local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	local n3

	if humanoid and humanoid.MoveDirection.Magnitude > 0.1 then
		n3 = humanoid.MoveDirection.Unit * humanoid.WalkSpeed
	else
		n3 = arg2.AssemblyLinearVelocity or Vector3.zero

		if n3.Magnitude < 0.5 then
			local v5 = Hub.velTrack[player]

			if v5 and v5.v.Magnitude >= 0.5 then
				n3 = v5.v
			end
		end
	end

	if n3.Magnitude < 0.5 then
		return arg2.Position
	end
	local v5 = Hub.leadTime()
	local position = arg2.Position + Vector3.new(n3.X, 0, n3.Z) * v5
	local n5 = position - arg2.Position

	if n5.Magnitude > 8 then
		position = arg2.Position + n5.Unit * 8
	end

	_G.__CHAOS_AIM = { aim = position, targetPos = arg2.Position, vel = n3, lead = v5, t = os.clock() }
	return position
end

Hub.startVelTracker()
local Hud
Hud = nil
COOLDOWN = { Shoot = 3.2, Throw = 2 }
local knifeAnimConn, gunFiredHook, knifeCharConn, hasLineOfSight, getClosestPlayer, shootMurderer, throwKnife, stopAutoGrabGun, startAutoGrabGun, lastBombTime
local bombDiedConn, fakeBombConns, bombJump, bombCharConn, wallHop, hudPositions, grabGun, Aimbot2, SilentAim, Triggerbot
local enableSilentAim, disableSilentAim, killPlayerByName, killAll, KnifeHitbox, SilentThrow

do
	local function fn46(arg)
		arg = arg and arg:GetAttribute("ThrowSpeed")
		if type(arg) == "number" and arg > 0 then
			return 2 * arg
		end
		return COOLDOWN.Throw
	end

	local flag15 = false
	local flag16 = false
	knifeAnimConn = nil

	local function fn47()
		local ok, result = pcall(function()
			return require(ReplicatedStorage:WaitForChild("ClientServices"):WaitForChild("WeaponService"))
		end)

		if not ok or type(result) ~= "table" or not result.GunFired then
			return nil
		end

		return result.GunFired.OnClientEvent:Connect(function(arg)
			local character = localPlayer.Character
			if not character or typeof(arg) ~= "Instance" then
				return
			end

			if not arg:IsDescendantOf(character) then
				return
			end
			local shoot = COOLDOWN.Shoot
			flag15 = true

			if Hud then
				Hud.startCooldown("Shoot", shoot, "SHOOT\nMURDERER")
			end

			task.spawn(function()
				task.wait(shoot)
				flag15 = false
			end)
		end)
	end

	gunFiredHook = fn47()

	local function fn48()
		local character = localPlayer.Character
		local backpack = localPlayer:FindFirstChild("Backpack")
		return character and character:FindFirstChild("Knife") or backpack and backpack:FindFirstChild("Knife")
	end

	local function fn49(arg)
		arg = arg and arg.Animation
		if not arg or arg.Name ~= "ThrowKnife" then
			return
		end

		if flag16 then
			return
		end
		local v6 = fn46(fn48())
		flag16 = true

		if Hud then
			Hud.startCooldown("Throw", v6, "THROW\nKNIFE")
		end

		task.spawn(function()
			task.wait(v6)
			flag16 = false
		end)
	end

	local function fn50()
		if knifeAnimConn then
			pcall(function()
				knifeAnimConn:Disconnect()
			end)
		end

		knifeAnimConn = nil
		local character = localPlayer.Character
		character = character and character:FindFirstChildOfClass("Humanoid")
		character = character and character:FindFirstChildOfClass("Animator")
		if not character then
			return
		end
		knifeAnimConn = character.AnimationPlayed:Connect(fn49)
	end

	fn50()

	knifeCharConn = localPlayer.CharacterAdded:Connect(function(character)
		character:WaitForChild("Humanoid")
		task.wait(0.3)
		fn50()
	end)

	hasLineOfSight = function(arg, arg2)
		if not arg or not arg2 then
			return false
		end
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { localPlayer.Character }
		raycastParams.RespectCanCollide = true
		local tbl10 = {}

		for _, v6 in ipairs({ "HumanoidRootPart", "Head", "UpperTorso", "Torso", "LeftFoot", "RightFoot" }) do
			local v7 = arg:FindFirstChild(v6)

			if v7 then
				table.insert(tbl10, v7.Position)
			end
		end

		if #tbl10 == 0 and arg.PrimaryPart then
			table.insert(tbl10, arg.PrimaryPart.Position)
		end

		for _, v6 in ipairs(tbl10) do
			local hit = workspace:Raycast(arg2.Position, v6 - arg2.Position, raycastParams)
			if not hit then
				return true
			end

			if hit.Instance and hit.Instance:IsDescendantOf(arg) then
				return true
			end

			if hit.Instance and hit.Instance.Transparency > 0.5 then
				return true
			end

			if hit.Instance and hit.Instance.CanCollide == false then
				return true
			end
		end

		return false
	end

	local function predictAimPosition(player, arg2, arg3)
		local character = player.Character
		if not character then
			return nil
		end
		local upperTorso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("HumanoidRootPart")
		if not upperTorso then
			return nil
		end
		local position = upperTorso.Position
		local assemblyLinearVelocity = upperTorso.AssemblyLinearVelocity or Vector3.new()
		local character2 = localPlayer.Character
		local upperTorso2

		if character2 then
			upperTorso2 = localPlayer.Character:FindFirstChild("UpperTorso") or localPlayer.Character:FindFirstChild("HumanoidRootPart")
		else
			upperTorso2 = character2
		end

		if not upperTorso2 then
			return position
		end
		local magnitude = (position - upperTorso2.Position).Magnitude
		if magnitude < 1 then
			return position
		end
		return position + assemblyLinearVelocity * math.min(magnitude / arg2 * (arg3 or 1), 0.5)
	end

	getClosestPlayer = function()
		local character = localPlayer.Character
		if not character then
			return nil
		end
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return nil
		end
		local huge = math.huge
		local v6 = nil

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart2 then
					local magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude

					if magnitude < huge then
						huge = magnitude
						v6 = player
					end
				end
			end
		end

		return v6
	end

	shootMurderer = function()
		if flag15 then
			return
		end
		flag15 = true

		local function fn52(arg)
			task.spawn(function()
				task.wait(arg)
				flag15 = false
			end)
		end

		if getSheriff() ~= localPlayer then
			fn52(0.5)
			WindUI:Notify({ Title = "Not Sheriff!", Content = "You don't have the gun.", Duration = 2, Icon = "x" })
			return
		end

		local murderer = getMurderer()

		if not murderer or not murderer.Character then
			WindUI:Notify({ Title = "Error!", Content = "No murderer this round!", Duration = 2, Icon = "x" })
			fn52(0.5)
			return
		end

		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			fn52(0.5)
			return
		end

		if wallCheckOn then
			if not hasLineOfSight(murderer.Character, localPlayer.Character:FindFirstChild("RightHand") or humanoidRootPart) then
				WindUI:Notify({
					Title = "Wall Detected!",
					Content = "Murderer is behind a wall. Turn off Wall Check to shoot through it.",
					Duration = 3,
					Icon = "shield",
				})

				fn52(0.5)
				return
			end
		end

		local gun = localPlayer.Character and localPlayer.Character:FindFirstChild("Gun")

		if not gun then
			local backpack = localPlayer:FindFirstChild("Backpack")
			backpack = backpack and backpack:FindFirstChild("Gun")

			if backpack and localPlayer.Character then
				localPlayer.Character.Humanoid:EquipTool(backpack)
				task.wait(0.1)
				gun = localPlayer.Character:FindFirstChild("Gun")
			end

			if not gun then
				fn52(0.5)
				return
			end
		end

		local shoot = gun:FindFirstChild("Shoot")
		if not shoot or not shoot:IsA("RemoteEvent") then
			fn52(0.5)
			return
		end
		local gunRaycastAttachment = humanoidRootPart:FindFirstChild("GunRaycastAttachment")
		gunRaycastAttachment = gunRaycastAttachment and gunRaycastAttachment.WorldCFrame or CFrame.new(humanoidRootPart.Position)
		local humanoidRootPart2 = murderer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart2 then
			fn52(0.5)
			return
		end

		if (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude > 300 then
			WindUI:Notify({ Title = "Too Far!", Content = "The gun only reaches 300 studs.", Duration = 2, Icon = "x" })
			fn52(0.5)
			return
		end

		shoot:FireServer(gunRaycastAttachment, CFrame.new(Hub.aimAt(murderer, humanoidRootPart2)))
		fn52(0.35)
	end

	throwKnife = function()
		if flag16 then
			return
		end
		flag16 = true

		local function fn52(arg)
			task.spawn(function()
				task.wait(arg)
				flag16 = false
			end)
		end

		if getMurderer() ~= localPlayer then
			WindUI:Notify({ Title = "Not Murderer!", Content = "You don't have the knife.", Duration = 2, Icon = "x" })
			fn52(0.5)
			return
		end

		local closestPlayer = getClosestPlayer()

		if not closestPlayer or not closestPlayer.Character then
			WindUI:Notify({ Title = "Error!", Content = "No one nearby to throw at.", Duration = 2, Icon = "x" })
			fn52(0.5)
			return
		end

		local rightHand = localPlayer.Character:FindFirstChild("RightHand") or localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not rightHand then
			fn52(0.5)
			return
		end

		if wallCheckOn and not hasLineOfSight(closestPlayer.Character, rightHand) then
			WindUI:Notify({
				Title = "Wall Detected!",
				Content = closestPlayer.Name .. " is behind a wall.",
				Duration = 2,
				Icon = "shield",
			})

			fn52(0.5)
			return
		end

		local knife = localPlayer.Character:FindFirstChild("Knife")

		if not knife then
			local backpack = localPlayer:FindFirstChild("Backpack")
			backpack = backpack and backpack:FindFirstChild("Knife")

			if backpack then
				localPlayer.Character.Humanoid:EquipTool(backpack)
				task.wait(0.1)
				knife = localPlayer.Character:FindFirstChild("Knife")
			end
		end

		if not knife then
			fn52(0.5)
			return
		end
		local v7 = predictAimPosition(closestPlayer, 600, 0.95)
		if not v7 then
			fn52(0.5)
			return
		end
		local throw = knife:FindFirstChild("Throw") or knife:FindFirstChild("Events") and knife.Events:FindFirstChild("KnifeThrown")

		if throw and throw:IsA("RemoteEvent") then
			throw:FireServer(CFrame.new(rightHand.Position), CFrame.new(v7))

			pcall(function()
				local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
				humanoid = humanoid and humanoid:FindFirstChildOfClass("Animator")
				local throwKnife = knife:FindFirstChild("ThrowKnife", true)

				if humanoid and throwKnife then
					humanoid:LoadAnimation(throwKnife):Play(0.1, 6, 1)
				end
			end)

			local v8 = fn46(knife)

			if Hud then
				Hud.startCooldown("Throw", v8, "THROW\nKNIFE")
			end

			fn52(v8)
		else
			fn52(0.5)
		end
	end

	local function fn52()
		for _, descendant in ipairs(Workspace:GetDescendants()) do
			if descendant.Name == "GunDrop" and descendant.Parent then
				return descendant
			end
		end

		return nil
	end

	local function fn53()
		local v6 = fn52()
		if not v6 then
			return false, "nodrop"
		end
		local character = localPlayer.Character
		if not character then
			return false, "nochar"
		end
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return false, "nochar"
		end
		local v7 = nil

		if v6:IsA("BasePart") and v6:FindFirstChild("TouchInterest") then
			v7 = v6
		end

		if not v7 then
			for _, descendant in ipairs(v6:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant:FindFirstChild("TouchInterest") then
					v7 = descendant
					break
				end
			end
		end

		if not v7 then
			if v6:IsA("BasePart") then
				v7 = v6
			else
				for _, descendant in ipairs(v6:GetDescendants()) do
					if descendant:IsA("BasePart") then
						v7 = descendant
						break
					end
				end
			end
		end

		if not v7 then
			return false, "notouch"
		end

		for i = 1, 5 do
			pcall(function()
				firetouchinterest(humanoidRootPart, v7, 0)
				firetouchinterest(humanoidRootPart, v7, 1)
			end)

			task.wait(0.05)
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			if character:FindFirstChild("Gun") or backpack and backpack:FindFirstChild("Gun") then
				return true
			end
		end

		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		if character:FindFirstChild("Gun") or backpack and backpack:FindFirstChild("Gun") then
			return true
		end
		return false, "refused"
	end

	local thread = nil

	stopAutoGrabGun = function()
		if thread then
			pcall(task.cancel, thread)
			thread = nil
		end
	end

	startAutoGrabGun = function()
		stopAutoGrabGun()

		thread = task.spawn(function()
			while true do
				task.wait(0.12)
				local character = localPlayer.Character
				local backpack = localPlayer:FindFirstChildOfClass("Backpack")

				if not (character and character:FindFirstChild("Gun") or backpack and backpack:FindFirstChild("Gun")) then
					pcall(fn53)
				end
			end
		end)
	end

	BOMB_COOLDOWN = 22
	lastBombTime = 0
	bombDiedConn = nil
	fakeBombConns = {}

	bombJump = function()
		local now = tick()

		if now - lastBombTime < BOMB_COOLDOWN then
			WindUI:Notify({
				Title = "Cooldown",
				Content = string.format("Bomb jump on cooldown for %.1fs", BOMB_COOLDOWN - now - lastBombTime),
				Duration = 2,
				Icon = "clock",
			})

			return
		end

		pcall(function()
			local character = localPlayer.Character
			if not character then
				return
			end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not humanoidRootPart then
				return
			end
			local tool = character:FindFirstChildOfClass("Tool")
			local fakeBomb = character:FindFirstChild("FakeBomb")

			if not fakeBomb then
				fakeBomb = localPlayer:FindFirstChild("Backpack")
				fakeBomb = fakeBomb and fakeBomb:FindFirstChild("FakeBomb")

				if fakeBomb then
					humanoid:EquipTool(fakeBomb)
					task.wait(0.1)
					fakeBomb = character:FindFirstChild("FakeBomb")
				end
			end

			if not fakeBomb then
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")
				local extras = remotes and remotes:FindFirstChild("Extras")
				extras = extras and extras:FindFirstChild("ReplicateToy")

				if extras then
					extras:InvokeServer("FakeBomb")
					task.wait(0.15)
					fakeBomb = character:FindFirstChild("FakeBomb")

					if not fakeBomb then
						local backpack = localPlayer:FindFirstChild("Backpack")

						if backpack and backpack:FindFirstChild("FakeBomb") then
							humanoid:EquipTool(backpack.FakeBomb)
							task.wait(0.1)
							fakeBomb = character:FindFirstChild("FakeBomb")
						end
					end
				end
			end

			if not fakeBomb then
				WindUI:Notify({ Title = "No Bomb", Content = "Couldn't get the FakeBomb toy.", Duration = 2, Icon = "x" })
				return
			end
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			task.wait(0.05)
			local remote = fakeBomb:FindFirstChild("Remote")

			if remote then
				local position = humanoidRootPart.Position
				remote:FireServer(CFrame.new(position.X, position.Y - 3, position.Z), 50)
				lastBombTime = tick()

				if Hud then
					Hud.startCooldown("Bomb", BOMB_COOLDOWN, "BOMB\nJUMP")
				end
			end

			task.wait(0.1)
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			task.wait(0.1)
			humanoid:UnequipTools()

			if tool and tool ~= fakeBomb and tool.Name ~= "FakeBomb" then
				task.wait(0.1)

				if tool.Parent then
					pcall(function()
						humanoid:EquipTool(tool)
					end)
				end
			end
		end)
	end

	local function fn54()
		lastBombTime = 0

		if Hud then
			Hud.clearCooldown("Bomb")
		end
	end

	local function fn55(arg)
		if bombDiedConn then
			pcall(function()
				bombDiedConn:Disconnect()
			end)
		end

		bombDiedConn = nil
		arg = arg and arg:FindFirstChildOfClass("Humanoid")

		if arg then
			bombDiedConn = arg.Died:Connect(fn54)
		end
	end

	fn55(localPlayer.Character)

	bombCharConn = localPlayer.CharacterAdded:Connect(function(character)
		character:WaitForChild("Humanoid")
		fn54()
		fn55(character)
	end)

	local n4 = 4
	local n5 = 14
	local n6 = 0.2
	local flag17 = false
	local n7 = 0

	local function fn56(arg, arg2, arg3, arg4)
		if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
			RunService:BindToRenderStep("ChaosWallFlick", Enum.RenderPriority.Camera.Value + 1, function()
				local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart then
					return
				end
				local cframe = CFrame.Angles
				humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + arg2) * cframe(0, math.rad(arg3), 0)
			end)

			task.wait(arg4)

			pcall(function()
				RunService:UnbindFromRenderStep("ChaosWallFlick")
			end)

			pcall(function()
				arg.CFrame = CFrame.lookAt(arg.Position, arg.Position + arg2)
			end)
		else
			local cframe = CFrame.lookAt(arg.Position, arg.Position + arg2)

			pcall(function()
				arg.CFrame = cframe * CFrame.Angles(0, math.rad(arg3), 0)
			end)

			task.wait(arg4)

			pcall(function()
				arg.CFrame = CFrame.lookAt(arg.Position, arg.Position + arg2)
			end)
		end
	end

	local function fn57(arg, arg2)
		local raycastParams = RaycastParams.new()

		if not pcall(function()
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		end) then
			raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
		end

		raycastParams.FilterDescendantsInstances = { arg }

		for _, v6 in ipairs({ arg2.CFrame.LookVector, arg2.CFrame.RightVector, -arg2.CFrame.RightVector }) do
			local hit = Workspace:Raycast(arg2.Position, v6 * n4, raycastParams)
			if hit and hit.Instance and hit.Instance.CanCollide then
				return hit
			end
		end

		return nil
	end

	wallHop = function()
		local v6 = flag17
		local flag18

		if flag17 then
			flag18 = v6
		else
			flag18 = os.clock() - n7 < n6
		end

		if flag18 then
			return
		end
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return
		end

		if not fn57(character, humanoidRootPart) then
			WindUI:Notify({ Title = "No wall", Content = "Stand next to a wall first.", Duration = 1.5, Icon = "x" })
			return
		end
		flag17 = true

		task.spawn(function()
			local function fn58()
				flag17 = false
				n7 = os.clock()
			end

			local character2 = localPlayer.Character
			local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
			local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")
			if not humanoidRootPart2 or not humanoid then
				fn58()
				return
			end
			local v7 = fn57(character2, humanoidRootPart2)
			if not v7 then
				fn58()
				return
			end
			local n8 = -v7.Normal
			local vector = Vector3.new(n8.X, 0, n8.Z)
			if vector.Magnitude < 0.05 then
				fn58()
				return
			end
			local unit = vector.Unit

			local function fn59()
				pcall(function()
					humanoidRootPart2.AssemblyLinearVelocity = Vector3.new(unit.X * n5, humanoidRootPart2.AssemblyLinearVelocity.Y, unit.Z * n5)
				end)

				humanoid.Jump = true

				pcall(function()
					humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				end)
			end

			fn59()
			task.wait(0.12)
			fn56(humanoidRootPart2, unit, 60, 0.08)
			task.wait(0.03)
			fn59()
			fn58()
		end)
	end

	Hud = { guis = {}, parts = {}, locked = false }

	ICONS = {
		crosshair = "rbxassetid://134242818164054",
		hand = "rbxassetid://130703864968637",
		sword = "rbxassetid://124448418211665",
		bomb = "http://www.roblox.com/Thumbs/Asset.ashx?format=png&width=250&height=250&assetId=342187115",
		target = "rbxassetid://87563802520297",
		climb = "rbxassetid://100467452364672",
		skull = "rbxassetid://137726256442333",
		plane = "rbxassetid://126985561580989",
		expand = "rbxassetid://137492887754537",
		ghost = "rbxassetid://113822048130017",
		badge = "rbxassetid://116620312917084",
		xray = "rbxassetid://340313896",
	}

	IS_MOBILE = UserInputService.TouchEnabled
	TILE_W = IS_MOBILE and 72 or 84
	TILE_H = TILE_W
	TILE_GAP = 10

	if IS_MOBILE then
		Hub.hudScale = 0.7
	end

	COOLDOWN_GREY = Color3.fromRGB(72, 72, 80)

	local function fn58(arg, arg2)
		return Color3.new(arg.R + (1 - arg.R) * arg2, arg.G + (1 - arg.G) * arg2, arg.B + (1 - arg.B) * arg2)
	end

	Hud.bgRest = function()
		return 0.18
	end

	Hud.bgHover = function()
		return 0.06
	end

	Hud.plateT = function(arg, arg2)
		if arg then
			arg2 = arg2 and 0.3 or 0.35
			return arg2
		end
		return arg2 and 0.7 or 0.82
	end

	Hud.iconC = function(arg, arg2)
		return fn58(arg, arg2 and 0.8 or 0.55)
	end

	Hud.glyphC = function(arg, arg2)
		if arg and arg.raw then
			return Color3.fromRGB(255, 255, 255)
		end
		return Hud.iconC(arg and arg.accent, arg2)
	end

	Hud.labelC = function(arg)
		if arg then
			return Color3.fromRGB(240, 240, 246)
		end
		return Color3.fromRGB(146, 146, 158)
	end

	Hud.labelStrokeT = function()
		return 1
	end

	Hud.iconPx = function(arg)
		local v6 = HUDIconSize and HUDIconSize[arg]
		if not v6 then
			return nil
		end
		return math.max(8, math.floor(v6 * TILE_H / 84 + 0.5))
	end

	Hud.SLOT_PLATED = IS_MOBILE and 30 or 34
	Hud.SLOT_PLAIN = IS_MOBILE and 22 or 25
	Hud.SLOT_GAP = 6
	Hud.GLYPH_MAX = Hud.SLOT_PLAIN + 2 * (Hud.SLOT_GAP - 1)

	Hud.layout = function(arg, footer)
		local offset = arg.btn.Size.Y.Offset
		arg.footer = footer
		local n8 = 3 * (IS_MOBILE and 8 or 9)
		local slotPlain = Hud.plateless() and Hud.SLOT_PLAIN or Hud.SLOT_PLATED
		local n9 = math.max(slotPlain, math.min(Hud.iconPx(arg.name) or 0, Hud.GLYPH_MAX))
		local n10 = slotPlain + Hud.SLOT_GAP + (n8 + math.ceil((arg.lines or 2) * arg.label.TextSize * arg.label.LineHeight)) / 2
		local n11 = math.floor((offset - n10) / 2)
		local n12 = n11 + n10 - offset - footer - 3

		if n12 > 0 then
			n11 -= math.ceil(n12)
		end

		local n13 = math.max(2, n11)
		arg.plate.Position = UDim2.new(0.5, 0, 0, n13 + math.floor(slotPlain / 2))
		arg.label.AnchorPoint = Vector2.new(0.5, 0)
		arg.label.TextYAlignment = Enum.TextYAlignment.Center
		arg.label.Size = UDim2.new(1, -6, 0, n8)
		arg.label.Position = UDim2.new(0.5, 0, 0, n13 + slotPlain + Hud.SLOT_GAP)

		if n9 < arg.icon.Size.Y.Offset then
			arg.icon.Size = UDim2.fromOffset(n9, n9)
		end
	end

	Hud.create = function(key, text, arg2, color2, arg3, arg4)
		if Hud.guis[key] then
			return
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "Chaos" .. key .. "Button"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.Parent = CoreGui
		local v6 = IS_MOBILE
		local v7 = TILE_W
		local v8 = TILE_H
		local textButton = Instance.new("TextButton")
		textButton.Size = UDim2.new(0, v7, 0, v8)
		local v9 = Hub.hudPos[key]
		textButton.Position = v9 and UDim2.new(v9[1], v9[2], v9[3], v9[4]) or arg2
		textButton.AnchorPoint = Vector2.new(0.5, 0.5)
		textButton.Text = ""
		textButton.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
		textButton.BackgroundTransparency = Hud.bgRest()
		textButton.BorderSizePixel = 0
		textButton.AutoButtonColor = false
		textButton.ZIndex = 2
		textButton.Name = key .. "Btn"
		textButton.Parent = screenGui
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 16)
		local uiScale = Instance.new("UIScale")
		uiScale.Scale = Hub.hudScale or 1
		uiScale.Parent = textButton
		local uiStroke = Instance.new("UIStroke")
		uiStroke.Thickness = 1.5
		uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStroke.Color = color2
		uiStroke.Transparency = 0.15
		uiStroke.Parent = textButton
		local frame = Instance.new("Frame")
		frame.Name = "Plate"
		frame.Size = UDim2.new(0, Hud.SLOT_PLATED, 0, Hud.SLOT_PLATED)
		frame.Position = UDim2.new(0.5, 0, 0, math.floor(v8 * 0.36))
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.BackgroundColor3 = color2
		frame.BackgroundTransparency = Hud.plateT(false, false)
		frame.BorderSizePixel = 0
		frame.ZIndex = 3
		frame.Parent = textButton
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 11)
		local uiStroke2 = Instance.new("UIStroke")
		uiStroke2.Thickness = 1
		uiStroke2.Color = color2
		uiStroke2.Transparency = 0.55
		uiStroke2.Parent = frame
		local imageLabel = Instance.new("ImageLabel")
		imageLabel.Name = "Icon"
		imageLabel.Size = UDim2.new(0, 23, 0, 23)
		imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		imageLabel.BackgroundTransparency = 1
		imageLabel.Image = ICONS[arg3] or ""
		imageLabel.ImageColor3 = Hud.iconC(color2, false)
		imageLabel.ZIndex = 5
		imageLabel.Parent = frame
		local textLabel = Instance.new("TextLabel")
		textLabel.Name = "Label"
		textLabel.Size = UDim2.new(1, -10, 0, 24)
		textLabel.Position = UDim2.new(0.5, 0, 1, -7)
		textLabel.AnchorPoint = Vector2.new(0.5, 1)
		textLabel.BackgroundTransparency = 1
		textLabel.Text = text
		textLabel.TextSize = v6 and 9 or 10
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextColor3 = Hud.labelC(false)
		textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		textLabel.TextStrokeTransparency = Hud.labelStrokeT()
		textLabel.TextWrapped = true
		textLabel.LineHeight = 1.1
		textLabel.ZIndex = 6
		textLabel.Parent = textButton
		local n8 = select(2, text:gsub("\n", "")) + 1

		if n8 >= 3 then
			frame.Size = UDim2.new(0, Hud.SLOT_PLATED - 6, 0, Hud.SLOT_PLATED - 6)
			imageLabel.Size = UDim2.new(0, 20, 0, 20)
			textLabel.TextSize = v6 and 8 or 9
			textLabel.LineHeight = 1
		end

		local v10 = HUDIconArt and HUDIconArt[key]

		if v10 then
			imageLabel.ImageRectOffset = Vector2.new(v10[1], v10[2])
			imageLabel.ImageRectSize = Vector2.new(v10[3], v10[3])
			imageLabel.ImageColor3 = Color3.fromRGB(255, 255, 255)
		end

		local v11 = Hud.iconPx(key)

		if v11 then
			imageLabel.Size = UDim2.new(0, v11, 0, v11)
			frame.ClipsDescendants = false
		end

		Hud.parts[key] = {
			btn = textButton,
			stroke = uiStroke,
			plate = frame,
			plateStroke = uiStroke2,
			icon = imageLabel,
			label = textLabel,
			accent = color2,
			active = false,
			scale = uiScale,
			lines = n8,
			raw = (HUDIconArt and HUDIconArt[key]) ~= nil,
			name = key,
		}

		Hud.layout(Hud.parts[key], 0)
		pcall(Hud.applyDesign, Hud.parts[key])

		local function fn59(arg5, arg6, arg7)
			TweenService:Create(arg5, TweenInfo.new(arg7 or 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), arg6):Play()
		end

		textButton.MouseEnter:Connect(function()
			local v12 = Hud.parts[key]
			fn59(textButton, { BackgroundTransparency = Hud.designHover() })
			if v12 and v12.cdUntil then
				return
			end

			if not Hud.plateless() then
				fn59(frame, { BackgroundTransparency = Hud.plateT(v12 and v12.active, true) })
			end

			fn59(textLabel, { TextColor3 = Color3.fromRGB(228, 228, 236) })
		end)

		textButton.MouseLeave:Connect(function()
			local v12 = Hud.parts[key]
			fn59(textButton, { BackgroundTransparency = Hud.designRest() })
			if v12 and v12.cdUntil then
				return
			end

			if not Hud.plateless() then
				fn59(frame, { BackgroundTransparency = Hud.plateT(v12 and v12.active, false) })
			end

			fn59(textLabel, { TextColor3 = Hud.labelC(v12 and v12.active) })
		end)

		local flag18 = nil
		local flag19 = nil
		local v12 = nil
		local position = nil
		local position2 = nil
		local n9 = 0

		local function fn60()
			if flag19 then
				return
			end
			local now = os.clock()
			if now - n9 < 0.2 then
				return
			end
			n9 = now
			Hub.playSfx("click")
			local hudScale = Hub.hudScale or 1
			fn59(uiScale, { Scale = hudScale * 0.93 }, 0.06)

			task.delay(0.08, function()
				if uiScale.Parent then
					fn59(uiScale, { Scale = hudScale }, 0.16)
				end
			end)

			task.spawn(arg4)
		end

		textButton.MouseButton1Click:Connect(fn60)
		textButton.TouchTap:Connect(fn60)

		textButton.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				flag18 = true
				flag19 = false
				v12 = input
				position = textButton.Position
				position2 = input.Position
			end
		end)

		Hud.parts[key].dragConn = UserInputService.InputChanged:Connect(function(input)
			if not flag18 or Hud.locked or not textButton.Parent then
				return
			end

			if input.UserInputType ~= Enum.UserInputType.MouseMovement and input ~= v12 then
				return
			end
			local position2 = input.Position - position2

			if not flag19 then
				if math.abs(position2.X) + math.abs(position2.Y) < 6 then
					return
				end
				flag19 = true
			end

			textButton.Position = UDim2.new(position.X.Scale, position.X.Offset + position2.X, position.Y.Scale, position.Y.Offset + position2.Y)
		end)

		Hud.parts[key].endConn = UserInputService.InputEnded:Connect(function(input)
			if not flag18 or input ~= v12 then
				return
			end
			flag18 = false
			v12 = nil

			if flag19 then
				local position3 = textButton.Position
				Hub.hudPos[key] = { position3.X.Scale, position3.X.Offset, position3.Y.Scale, position3.Y.Offset }
			end

			task.delay(0.05, function()
				flag19 = false
			end)
		end)

		Hud.guis[key] = screenGui
		Hub.hudBtns[key] = textButton
		return textButton, textLabel
	end

	HUDOrder = { "Shoot", "Grab", "Aimbot", "Bomb", "Throw", "WallHop" }
	HUDOrder2 = { "KillAll", "KillSheriff", "Fly", "Noclip", "Xray" }
	hudPositions = {}

	local function fn59(arg, arg2)
		for i, v6 in ipairs(arg) do
			hudPositions[v6] = UDim2.new(0.5, (i - (#arg + 1) / 2) * (TILE_W + TILE_GAP), 0.25, arg2)
		end
	end

	fn59(HUDOrder, 0)
	fn59(HUDOrder2, TILE_H + TILE_GAP)

	Hud.relayout = function()
		local hudScale = Hub.hudScale or 1

		local function fn60(arg, arg2)
			for i, v6 in ipairs(arg) do
				hudPositions[v6] = UDim2.new(0.5, (i - (#arg + 1) / 2) * (TILE_W + TILE_GAP) * hudScale, 0.25, arg2 * hudScale)

				if not Hub.hudPos[v6] then
					local v7 = Hud.parts[v6]

					if v7 and v7.btn then
						v7.btn.Position = hudPositions[v6]
					end
				end
			end
		end

		fn60(HUDOrder, 0)
		fn60(HUDOrder2, TILE_H + TILE_GAP)
	end

	HUDIcon = {
		Shoot = "crosshair",
		Grab = "hand",
		Throw = "sword",
		Bomb = "bomb",
		Aimbot = "target",
		WallHop = "climb",
		KillAll = "badge",
		Fly = "plane",
		Noclip = "ghost",
		KillSheriff = "skull",
		Xray = "xray",
	}

	HUDIconSize = { Xray = 34, Bomb = 48 }
	HUDIconArt = { Xray = { 165, 85, 250 }, Bomb = { 8, 24, 170 } }

	HUDAccent = {
		Shoot = Color3.fromHex("#257AF7"),
		Grab = Color3.fromHex("#10C550"),
		Throw = Color3.fromHex("#EF4444"),
		Bomb = Color3.fromHex("#F97316"),
		Aimbot = Color3.fromHex("#2DD4BF"),
		WallHop = Color3.fromHex("#A855F7"),
		KillAll = Color3.fromHex("#DC2626"),
		Fly = Color3.fromHex("#38BDF8"),
		Noclip = Color3.fromHex("#94A3B8"),
		KillSheriff = Color3.fromHex("#DC2626"),
		Xray = Color3.fromHex("#FACC15"),
	}

	grabGun = function()
		local v6, v7 = fn53()
		if v6 then
			WindUI:Notify({ Title = "Gun Grabbed!", Content = "Got the gun!", Duration = 1.5, Icon = "check" })
			return
		end
		local v8 = next
		local children, v9 = Workspace:GetChildren()
		local flag18 = false

		for _, v10 in v8, children, v9 do
			if v10:FindFirstChild("CoinAreas") or v10:FindFirstChild("CoinContainer") then
				flag18 = true
				break
			end
		end

		if v7 == "nochar" then
			WindUI:Notify({
				Title = "No Character",
				Content = "Nothing to grab with right now.",
				Duration = 2,
				Icon = "x",
			})
		elseif not flag18 then
			WindUI:Notify({
				Title = "Not In A Round",
				Content = "The round is over, so the gun can't be picked up. Wait for the next one.",
				Duration = 3,
				Icon = "clock",
			})
		elseif v7 == "nodrop" then
			WindUI:Notify({
				Title = "No Gun Found!",
				Content = "No gun on the ground right now.",
				Duration = 1.5,
				Icon = "x",
			})
		else
			WindUI:Notify({
				Title = "Couldn't Grab It",
				Content = "Found the gun but the pickup didn't land -- move closer and try again.",
				Duration = 2.5,
				Icon = "x",
			})
		end
	end

	Hud.setActive = function(arg, active)
		local v6 = Hud.parts[arg]
		if not v6 then
			return
		end
		v6.active = active
		local designNow = Hud.designNow and Hud.designNow()
		if designNow and designNow.active then
			pcall(designNow.active, v6, active)
			return
		end

		local function fn60(arg2, arg3)
			TweenService:Create(arg2, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), arg3):Play()
		end

		fn60(v6.stroke, { Transparency = active and 0 or 0.15 })
		fn60(v6.plate, { BackgroundTransparency = Hud.plateT(active, false) })
		fn60(v6.plateStroke, { Transparency = active and 0.15 or 0.55 })
		fn60(v6.icon, { ImageColor3 = Hud.glyphC(v6, active) })
		fn60(v6.label, { TextColor3 = Hud.labelC(active) })
	end

	Hud.DESIGN = "Default Design"
	Hud.DESIGN_LIST = { "Round Design", "Default Design" }
	Hud.DESIGN_RENAMED = { Ring = "Round Design", ["Base Bar"] = "Default Design", ["New Style"] = "Default Design" }

	Hud.snapDesign = function(arg)
		if arg.base then
			return
		end
		local uiCorner = arg.btn:FindFirstChildOfClass("UICorner")

		arg.base = {
			corner = uiCorner and uiCorner.CornerRadius or UDim.new(0, 16),
			body = arg.btn.BackgroundColor3,
			strokeThk = arg.stroke.Thickness,
			plateSize = arg.plate.Size,
			platePos = arg.plate.Position,
			iconSize = arg.icon.Size,
			labelPos = arg.label.Position,
			labelSize = arg.label.Size,
		}
	end

	Hud.stopGlide = function(arg)
		if arg.glideT then
			arg.glideT:Cancel()
			arg.glideT = nil
		end

		if arg.arcT then
			arg.arcT:Cancel()
			arg.arcT = nil
		end
	end

	Hud.setNow = function(arg, arg2)
		if not arg then
			return
		end
		TweenService:Create(arg, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), arg2):Play()
	end

	Hud.designNow = function()
		return Hud.DESIGNS and Hud.DESIGNS[Hud.DESIGN] or nil
	end

	Hud.designRest = function()
		local v6 = Hud.designNow()
		if v6 and v6.rest then
			return v6.rest
		end
		return Hud.bgRest()
	end

	Hud.designHover = function()
		local v6 = Hud.designNow()
		if v6 and v6.hover then
			return v6.hover
		end
		return Hud.bgHover()
	end

	Hud.plateless = function()
		local v6 = Hud.designNow()
		return v6 ~= nil and v6.plateless == true
	end

	Hud.BAR_H = 4
	Hud.BAR_DROP = 6
	Hud.BAR_INSET = 13

	Hud.buildBar = function(arg)
		if arg.track then
			return
		end
		local frame = Instance.new("Frame")
		frame.Name = "Track"
		frame.AnchorPoint = Vector2.new(0.5, 1)
		frame.Position = UDim2.new(0.5, 0, 1, -Hud.BAR_DROP)
		frame.Size = UDim2.new(1, -Hud.BAR_INSET * 2, 0, Hud.BAR_H)
		frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		frame.BackgroundTransparency = 0.86
		frame.BorderSizePixel = 0
		frame.ZIndex = 4
		frame.Parent = arg.btn
		Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
		local frame2 = Instance.new("Frame")
		frame2.Name = "Fill"
		frame2.AnchorPoint = Vector2.new(0, 0.5)
		frame2.Position = UDim2.new(0, 0, 0.5, 0)
		frame2.Size = UDim2.fromScale(0, 1)
		frame2.BackgroundColor3 = arg.accent
		frame2.BorderSizePixel = 0
		frame2.ZIndex = 5
		frame2.Parent = frame
		Instance.new("UICorner", frame2).CornerRadius = UDim.new(1, 0)
		arg.track = frame
		arg.fill = frame2
	end

	Hud.RING_INSET = 5
	Hud.RING_THICK = 3

	Hud.buildRing = function(arg)
		if arg.ring then
			return
		end
		local n8 = arg.btn.Size.Y.Offset - Hud.RING_INSET * 2 - Hud.RING_THICK
		local frame = Instance.new("Frame")
		frame.Name = "Ring"
		frame.BackgroundTransparency = 1
		frame.Size = UDim2.fromScale(1, 1)
		frame.ZIndex = 4
		frame.Parent = arg.btn
		local frame2 = Instance.new("Frame")
		frame2.Name = "Track"
		frame2.AnchorPoint = Vector2.new(0.5, 0.5)
		frame2.Position = UDim2.fromScale(0.5, 0.5)
		frame2.Size = UDim2.fromOffset(n8, n8)
		frame2.BackgroundTransparency = 1
		frame2.ZIndex = 4
		frame2.Parent = frame
		Instance.new("UICorner", frame2).CornerRadius = UDim.new(1, 0)
		local uiStroke = Instance.new("UIStroke")
		uiStroke.Thickness = Hud.RING_THICK
		uiStroke.Color = Color3.fromRGB(255, 255, 255)
		uiStroke.Transparency = 0.88
		uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStroke.Parent = frame2
		arg.arcs = {}

		for i, v6 in ipairs({ "Right", "Left" }) do
			local frame3 = Instance.new("Frame")
			frame3.Name = v6 .. "Mask"
			frame3.BackgroundTransparency = 1
			frame3.ClipsDescendants = true
			frame3.Size = UDim2.fromScale(0.5, 1)
			frame3.Position = UDim2.fromScale(v6 == "Right" and 0.5 or 0, 0)
			frame3.ZIndex = 5
			frame3.Parent = frame
			local frame4 = Instance.new("Frame")
			frame4.Name = "Arc"
			frame4.AnchorPoint = Vector2.new(0.5, 0.5)
			frame4.Position = UDim2.new(v6 == "Right" and 0 or 1, 0, 0.5, 0)
			frame4.Size = UDim2.fromOffset(n8, n8)
			frame4.BackgroundTransparency = 1
			frame4.ZIndex = 5
			frame4.Parent = frame3
			Instance.new("UICorner", frame4).CornerRadius = UDim.new(1, 0)
			local uiStroke2 = Instance.new("UIStroke")
			uiStroke2.Thickness = Hud.RING_THICK
			uiStroke2.Color = arg.accent
			uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStroke2.Parent = frame4
			local uiGradient = Instance.new("UIGradient")
			local numberSequence = NumberSequence.new
			local tbl10 = {}
			local v7 = NumberSequenceKeypoint.new(0, 0)
			local v8 = NumberSequenceKeypoint.new(0.499, 0)
			local v9 = NumberSequenceKeypoint.new(0.5, 1)
			local new = NumberSequenceKeypoint.new
			tbl10[1] = v7
			tbl10[2] = v8
			tbl10[3] = v9

			do
				local values = table.pack(new(1, 1))
				table.move(values, 1, values.n, 4, tbl10)
			end

			uiGradient.Transparency = numberSequence(tbl10)
			uiGradient.Parent = uiStroke2
			arg.arcs[i] = uiGradient
		end

		arg.ringTrack = frame2
		arg.ring = frame
	end

	Hud.setRing = function(arg, arg2)
		if not arg.arcs then
			return
		end
		Hud.stopGlide(arg)
		local n8 = math.clamp(arg2, 0, 1) * 360
		arg.arcs[1].Rotation = math.min(n8, 180)
		arg.arcs[2].Rotation = math.clamp(n8, 180, 360)
	end

	Hud.resetDesign = function(arg)
		Hud.snapDesign(arg)
		local base = arg.base
		local uiCorner = arg.btn:FindFirstChildOfClass("UICorner")

		if uiCorner then
			uiCorner.CornerRadius = base.corner
		end

		arg.btn.BackgroundColor3 = base.body
		arg.btn.ClipsDescendants = false
		arg.stroke.Thickness = base.strokeThk
		local plate = arg.plate
		local platePos = base.platePos
		arg.plate.Size = base.plateSize
		plate.Position = platePos
		arg.plate.BackgroundColor3 = arg.accent
		arg.icon.Size = base.iconSize
		arg.label.Visible = true
		local label = arg.label
		local labelPos = base.labelPos
		local labelSize = base.labelSize
		arg.label.Position = labelPos
		label.Size = labelSize
		arg.footer = 0
		Hud.setNow(arg.btn, { BackgroundTransparency = Hud.bgRest() })
		Hud.setNow(arg.stroke, { Color = arg.accent, Transparency = arg.active and 0 or 0.15 })
		Hud.setNow(arg.plate, { BackgroundTransparency = Hud.plateT(arg.active, false) })
		Hud.setNow(arg.plateStroke, { Transparency = arg.active and 0.15 or 0.55 })
		Hud.setNow(arg.icon, { ImageColor3 = Hud.glyphC(arg, arg.active) })
		Hud.setNow(arg.label, { TextColor3 = Hud.labelC(arg.active) })

		if arg.track then
			arg.track.Visible = false
		end

		if arg.fill then
			arg.fill.Visible = false
		end

		if arg.ring then
			arg.ring.Visible = false
		end

		if arg.arcs then
			Hud.setRing(arg, 0)
		end
	end

	Hud.applyDesign = function(arg)
		if not arg or not arg.btn or not arg.btn.Parent then
			return
		end
		Hud.resetDesign(arg)
		local v6 = Hud.designNow()

		if v6 and v6.apply then
			pcall(v6.apply, arg)
		end

		Hud.setActive(arg.name, arg.active)
	end

	Hud.setDesign = function(arg)
		local designRenamed = Hud.DESIGN_RENAMED and Hud.DESIGN_RENAMED[arg] or arg

		if not Hud.DESIGNS[designRenamed] then
			designRenamed = "Default Design"
		end

		Hud.DESIGN = designRenamed
		Hub.hudDesign = designRenamed

		for _, v6 in next, Hud.parts, nil do
			pcall(Hud.applyDesign, v6)
		end
	end

	Hud.designSet = function(arg, arg2)
		local v6 = Hud.designNow()

		if v6 and v6.set then
			pcall(v6.set, arg, arg2)
		end
	end

	Hud.designSlide = function(arg, arg2)
		local v6 = Hud.designNow()

		if v6 and v6.slide then
			pcall(v6.slide, arg, arg2)
		end
	end

	Hud.DESIGNS = {
		["Round Design"] = {
			plateless = true,
			rest = 0.12,
			hover = 0.04,
			apply = function(arg)
				local uiCorner = arg.btn:FindFirstChildOfClass("UICorner")

				if uiCorner then
					uiCorner.CornerRadius = UDim.new(1, 0)
				end

				arg.stroke.Thickness = 2
				arg.plate.Position = UDim2.new(0.5, 0, 0.5, 0)
				arg.plate.AnchorPoint = Vector2.new(0.5, 0.5)
				local n8 = Hud.iconPx(arg.name) or 26
				arg.icon.Size = UDim2.fromOffset(n8, n8)
				Hud.setNow(arg.btn, { BackgroundTransparency = 0.12 })
				Hud.setNow(arg.stroke, { Color = arg.accent, Transparency = 0 })
				Hud.setNow(arg.plate, { BackgroundTransparency = 1 })
				Hud.setNow(arg.plateStroke, { Transparency = 1 })
				Hud.setNow(arg.icon, { ImageColor3 = Hud.glyphC(arg, arg.active) })
				arg.label.Visible = false
				Hud.buildRing(arg)
				arg.ring.Visible = true
				Hud.setRing(arg, 0)
			end,
			active = function(arg, arg2)
				Hud.setNow(arg.stroke, { Transparency = 0 })
				Hud.setNow(arg.icon, { ImageColor3 = Hud.glyphC(arg, arg2) })

				if not arg.cdUntil then
					Hud.setRing(arg, arg2 and 1 or 0)
				end
			end,
			set = function(arg, arg2)
				Hud.setRing(arg, arg2)
			end,
			slide = function(arg, arg2)
				if not arg.arcs then
					return
				end
				Hud.stopGlide(arg)
				arg.arcs[1].Rotation = 180
				arg.arcs[2].Rotation = 360
				arg.arcT = TweenService:Create(arg.arcs[2], TweenInfo.new(arg2 / 2, Enum.EasingStyle.Linear), { Rotation = 180 })
				arg.arcT:Play()
				arg.glideT = TweenService:Create(arg.arcs[1], TweenInfo.new(arg2 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, arg2 / 2), { Rotation = 0 })
				arg.glideT:Play()
			end,
		},
		["Default Design"] = {
			plateless = true,
			rest = 0.1,
			hover = 0.03,
			apply = function(arg)
				local uiCorner = arg.btn:FindFirstChildOfClass("UICorner")

				if uiCorner then
					uiCorner.CornerRadius = UDim.new(0, 20)
				end

				arg.stroke.Thickness = 1
				local slotPlain = Hud.iconPx(arg.name) or Hud.SLOT_PLAIN
				arg.icon.Size = UDim2.fromOffset(slotPlain, slotPlain)
				Hud.setNow(arg.btn, { BackgroundTransparency = 0.1 })

				Hud.setNow(arg.stroke, {
					Color = arg.active and arg.accent or Color3.fromRGB(255, 255, 255),
					Transparency = arg.active and 0.35 or 0.88,
				})

				Hud.setNow(arg.plate, { BackgroundTransparency = 1 })
				Hud.setNow(arg.plateStroke, { Transparency = 1 })
				local setNow = Hud.setNow
				local icon = arg.icon
				local tbl10 = {}
				local color2 = arg.raw and Color3.fromRGB(255, 255, 255)

				if not color2 then
					color2 = fn58(arg.accent, arg.active and 0.6 or 0.25)
				end

				tbl10.ImageColor3 = color2
				setNow(icon, tbl10)
				Hud.buildBar(arg)
				Hud.layout(arg, Hud.BAR_H + Hud.BAR_DROP)
				arg.track.Visible = true
				arg.fill.Visible = true
				arg.fill.BackgroundColor3 = arg.accent
				Hud.stopGlide(arg)
				arg.fill.Size = UDim2.fromScale(arg.active and 1 or 0, 1)
			end,
			active = function(arg, arg2)
				Hud.setNow(arg.stroke, { Color = arg2 and arg.accent or Color3.fromRGB(255, 255, 255), Transparency = arg2 and 0.35 or 0.88 })
				local setNow = Hud.setNow
				local icon = arg.icon
				local tbl10 = {}
				local color2 = arg.raw and Color3.fromRGB(255, 255, 255)

				if not color2 then
					color2 = fn58(arg.accent, arg2 and 0.6 or 0.25)
				end

				tbl10.ImageColor3 = color2
				setNow(icon, tbl10)
				Hud.setNow(arg.label, { TextColor3 = Hud.labelC(arg2) })

				if arg.fill then
					Hud.stopGlide(arg)
					arg.fill.Size = UDim2.fromScale(arg2 and 1 or 0, 1)
				end
			end,
			set = function(arg, arg2)
				if not arg.fill then
					return
				end
				Hud.stopGlide(arg)
				arg.fill.Size = UDim2.fromScale(arg2, 1)
			end,
			slide = function(arg, arg2)
				if not arg.fill then
					return
				end
				Hud.stopGlide(arg)
				arg.fill.Size = UDim2.fromScale(1, 1)
				arg.glideT = TweenService:Create(arg.fill, TweenInfo.new(arg2, Enum.EasingStyle.Linear), { Size = UDim2.fromScale(0, 1) })
				arg.glideT:Play()
			end,
		},
	}

	Hud.startCooldown = function(key, cdTotal, text)
		local v6 = Hud.parts[key]
		if not v6 or not v6.label then
			return
		end
		v6.cdUntil = os.clock() + cdTotal
		v6.cdTotal = cdTotal
		Hud.designSlide(v6, cdTotal)
		if v6.cdThread then
			return
		end
		local match = text:match("^[^\n]+") or text

		local function fn60(arg2, arg3, arg4)
			if not arg2 then
				return
			end
			TweenService:Create(arg2, TweenInfo.new(arg4 or 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), arg3):Play()
		end

		fn60(v6.stroke, { Color = COOLDOWN_GREY })
		fn60(v6.plateStroke, { Color = COOLDOWN_GREY })
		fn60(v6.plate, { BackgroundColor3 = COOLDOWN_GREY })
		fn60(v6.icon, { ImageColor3 = Color3.fromRGB(124, 124, 134) })
		fn60(v6.label, { TextColor3 = Color3.fromRGB(112, 112, 124) })

		v6.cdThread = task.spawn(function()
			while true do
				local v7 = Hud.parts[key]

				if not (not v7 or not v7.cdUntil) then
					local n8 = v7.cdUntil - os.clock()

					if not (n8 <= 0) then
						v7.label.Text = match .. "\n" .. string.format("%.1fs", n8)
						task.wait(0.05)
						continue
					end
				end

				break
			end

			local v7 = Hud.parts[key]

			if v7 then
				v7.cdUntil = nil
				v7.cdThread = nil
				Hud.designSet(v7, 0)

				if v7.active then
					local designNow = Hud.designNow and Hud.designNow()

					if designNow and designNow.active then
						pcall(designNow.active, v7, true)
					end
				end

				if v7.label then
					v7.label.Text = text
				end

				fn60(v7.stroke, { Color = v7.accent })
				fn60(v7.plateStroke, { Color = v7.accent })
				fn60(v7.plate, { BackgroundColor3 = v7.accent })
				fn60(v7.icon, { ImageColor3 = Hud.glyphC(v7, v7.active) })
				fn60(v7.label, { TextColor3 = Hud.labelC(v7.active) })
				fn60(v7.plate, { BackgroundTransparency = Hud.plateT(v7.active, false) })
			end
		end)
	end

	Hud.clearCooldown = function(arg)
		local v6 = Hud.parts[arg]

		if v6 then
			v6.cdUntil = nil
		end
	end

	Hud.destroy = function(key)
		local v6 = Hud.parts[key]

		if v6 then
			if v6.dragConn then
				v6.dragConn:Disconnect()
			end

			if v6.endConn then
				v6.endConn:Disconnect()
			end
		end

		local v7 = Hud.guis[key]

		if v7 then
			v7:Destroy()
			Hud.guis[key] = nil
		end

		Hud.parts[key] = nil
	end

	Hud.destroyAll = function()
		for k in pairs(Hud.guis) do
			Hud.destroy(k)
		end
	end

	Aimbot2 = {
		enabled = false,
		conn = nil,
		smooth = 1,
		part = "UpperTorso",
		murdererOnly = true,
		wallCheck = false,
		fov = 500,
		leadFactor = 1,
		predictedPosition = function(arg)
			if not arg then
				return nil
			end
			local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return arg.Position
			end
			return arg.Position + (arg.AssemblyLinearVelocity or Vector3.zero) * math.clamp((humanoidRootPart.Position - arg.Position).Magnitude / 1200 * Aimbot2.leadFactor, 0.01, 0.3)
		end,
		getPart = function(character)
			if not character then
				return nil
			end
			return character:FindFirstChild(Aimbot2.part) or character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso") or character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
		end,
		alive = function(player)
			if not player or not player.Character then
				return false
			end
			local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
			return humanoid ~= nil and humanoid.Health > 0
		end,
		inFov = function(arg)
			if Aimbot2.fov >= 500 then
				return true
			end
			local currentCamera = workspace.CurrentCamera
			local v6, v7 = currentCamera:WorldToViewportPoint(arg)
			if not v7 then
				return false
			end
			local n8 = currentCamera.ViewportSize / 2
			return (Vector2.new(v6.X, v6.Y) - n8).Magnitude <= Aimbot2.fov
		end,
		getTarget = function()
			local murderer = getMurderer()

			if murderer and murderer ~= localPlayer and Aimbot2.alive(murderer) then
				local part = Aimbot2.getPart(murderer.Character)

				if part and Aimbot2.inFov(part.Position) then
					local flag18 = not Aimbot2.wallCheck

					if not flag18 then
						flag18 = hasLineOfSight(murderer.Character, localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart"))
					end

					if flag18 then
						return murderer, part
					end
				end
			end

			if Aimbot2.murdererOnly then
				return nil, nil
			end
			local currentCamera = workspace.CurrentCamera
			local n8 = currentCamera.ViewportSize / 2
			local huge = math.huge
			local v7 = nil
			local v8 = nil

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= localPlayer and Aimbot2.alive(player) then
					local part = Aimbot2.getPart(player.Character)

					if part then
						local v10, v11 = currentCamera:WorldToViewportPoint(part.Position)

						if v11 then
							local magnitude = (Vector2.new(v10.X, v10.Y) - n8).Magnitude

							if magnitude <= Aimbot2.fov and magnitude < huge then
								local flag18 = not Aimbot2.wallCheck
								local v12

								if flag18 then
									v12 = flag18
								else
									v12 = hasLineOfSight(player.Character, localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart"))
								end

								if v12 then
									huge = magnitude
									v7 = player
									v8 = part
								end
							end
						end
					end
				end
			end

			return v7, v8
		end,
	}

	Hub.hasGun = function()
		local character = localPlayer.Character
		return character ~= nil and character:FindFirstChild("Gun") ~= nil
	end

	Aimbot2.noGunWarned = false

	Aimbot2.warnNoGun = function()
		if Aimbot2.noGunWarned then
			return
		end
		Aimbot2.noGunWarned = true

		WindUI:Notify({
			Title = "No Gun",
			Content = "Aimbot is on but you are not holding a gun - it will start aiming the moment you pick one up.",
			Duration = 4,
			Icon = "clock",
		})
	end

	Aimbot2.start = function()
		if Aimbot2.conn then
			return
		end
		Aimbot2.conn = RunService.RenderStepped:Connect(function()
			if not Aimbot2.enabled then
				return
			end

			if not Hub.hasGun() then
				Aimbot2.warnNoGun()
				return
			end
			Aimbot2.noGunWarned = false

			pcall(function()
				local v6
				v6, v6 = Aimbot2.getTarget()
				if not v6 then
					return
				end
				local currentCamera = workspace.CurrentCamera
				if not currentCamera then
					return
				end
				currentCamera.CFrame = currentCamera.CFrame:Lerp(CFrame.new(currentCamera.CFrame.Position, Aimbot2.predictedPosition(v6) or v6.Position), math.clamp(Aimbot2.smooth, 0.01, 1))
			end)
		end)
	end

	Aimbot2.stop = function()
		if Aimbot2.conn then
			Aimbot2.conn:Disconnect()
			Aimbot2.conn = nil
		end
	end

	Aimbot2.refreshLabel = function()
		if Aimbot2.label then
			Aimbot2.label.Text = Aimbot2.enabled and "AIMBOT\nON" or "AIMBOT\nOFF"
		end

		Hud.setActive("Aimbot", Aimbot2.enabled)
	end

	Aimbot2.set = function(enabled)
		Aimbot2.enabled = enabled

		if enabled then
			Aimbot2.start()
		else
			Aimbot2.stop()
		end

		Aimbot2.refreshLabel()

		if Aimbot2.toggleRef then
			pcall(function()
				Aimbot2.toggleRef:Set(enabled)
			end)
		end

		enabled = enabled and Hub.enableSilentAim

		if enabled then
			Hub.enableSilentAim()
		end
	end

	SilentAim = { aimOn = false, aimConn = nil, aimDisabled = {}, conns = {} }
	Triggerbot = { enabled = false, conn = nil, delay = 0.18, fov = 60, last = 0 }

	local function fn60(player)
		if not player or not player.Character then
			return false
		end
		local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
		return humanoid ~= nil and humanoid.Health > 0
	end

	local function fn61(arg, arg2)
		for _, v6 in ipairs(arg2) do
			pcall(function()
				v6:Enable()
			end)
		end

		for i = #arg2, 1, -1 do
			arg2[i] = nil
		end

		if not getconnections then
			return false
		end

		return (pcall(function()
			local character = localPlayer.Character
			character = character and character:FindFirstChild(arg)
			if not character then
				return
			end

			for _, connection in ipairs(getconnections(character.Activated)) do
				connection:Disable()
				table.insert(arg2, connection)
			end
		end))
	end

	local function fn62(arg)
		for _, v6 in ipairs(arg) do
			pcall(function()
				v6:Enable()
			end)
		end

		for i = #arg, 1, -1 do
			arg[i] = nil
		end
	end

	local function fn63(arg, arg2, arg3, arg4)
		local function fn64(arg5)
			if not arg5 then
				return
			end

			table.insert(arg4, arg5.ChildAdded:Connect(function(child)
				if child.Name == arg and child:IsA("Tool") and arg3() then
					task.wait(0.1)
					fn61(arg, arg2)
				end
			end))
		end

		fn64(localPlayer.Character)

		table.insert(arg4, localPlayer.CharacterAdded:Connect(function(character)
			if not arg3() then
				return
			end
			task.wait(1)
			fn61(arg, arg2)
			fn64(character)
		end))
	end

	enableSilentAim = function()
		if SilentAim.aimConn then
			return
		end
		fn61("Gun", SilentAim.aimDisabled)

		if not getconnections then
			WindUI:Notify({
				Title = "Silent Aim",
				Content = "Your executor has no getconnections - the normal shot fires too.",
				Duration = 4,
				Icon = "x",
			})
		end

		fn63("Gun", SilentAim.aimDisabled, function()
			return SilentAim.aimOn
		end, SilentAim.conns)

		SilentAim.aimConn = localPlayer:GetMouse().Button1Down:Connect(function()
			if not SilentAim.aimOn then
				return
			end
			local character = localPlayer.Character
			local gun = character and character:FindFirstChild("Gun")
			gun = gun and gun:FindFirstChild("Shoot")
			character = character and character:FindFirstChild("HumanoidRootPart")
			if not gun or not character then
				return
			end
			local murderer = getMurderer()
			local flag18 = murderer and murderer ~= localPlayer and fn60(murderer)
			local v7 = nil

			if flag18 then
				local humanoidRootPart = murderer.Character:FindFirstChild("HumanoidRootPart")
				local flag19 = humanoidRootPart and (character.Position - humanoidRootPart.Position).Magnitude <= 300
				v7 = nil

				if flag19 then
					if wallCheckOn and not hasLineOfSight(murderer.Character, character) then
						WindUI:Notify({
							Title = "Wall Detected!",
							Content = "Murderer is behind a wall.",
							Duration = 2,
							Icon = "shield",
						})

						v7 = nil
					else
						v7 = Hub.aimAt(murderer, humanoidRootPart)
					end
				end
			end

			v7 = v7 or Hub.mouseAimPoint()
			if not v7 then
				return
			end
			local gunRaycastAttachment = character:FindFirstChild("GunRaycastAttachment")
			gun:FireServer(gunRaycastAttachment and gunRaycastAttachment.WorldCFrame or CFrame.new(character.Position), CFrame.new(v7))
		end)
	end

	disableSilentAim = function()
		if SilentAim.aimConn then
			pcall(function()
				SilentAim.aimConn:Disconnect()
			end)

			SilentAim.aimConn = nil
		end

		fn62(SilentAim.aimDisabled)
		Hub.dropConns(SilentAim.conns)
	end

	Hub.enableSilentAim = function()
		if SilentAim.aimOn then
			return
		end
		SilentAim.aimOn = true
		enableSilentAim()
		Hub.setToggle(Hub.el.silentaim, true)
	end

	Triggerbot.start = function()
		if Triggerbot.conn then
			return
		end

		Triggerbot.conn = RunService.Heartbeat:Connect(function()
			if not Triggerbot.enabled then
				return
			end
			local last = Triggerbot.last
			if tick() - last < Triggerbot.delay then
				return
			end

			pcall(function()
				if getSheriff() ~= localPlayer then
					return
				end
				local character = localPlayer.Character
				local gun = character and character:FindFirstChild("Gun")
				gun = gun and gun:FindFirstChild("Shoot")
				if not gun then
					return
				end
				local murderer = getMurderer()
				if not murderer or murderer == localPlayer or not fn60(murderer) then
					return
				end
				local humanoidRootPart = murderer.Character:FindFirstChild("HumanoidRootPart")
				local humanoidRootPart2 = character:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart or not humanoidRootPart2 then
					return
				end
				local currentCamera = Workspace.CurrentCamera
				local v7, v8 = currentCamera:WorldToViewportPoint(humanoidRootPart.Position)
				if not v8 then
					return
				end
				local n8 = currentCamera.ViewportSize / 2
				if Triggerbot.fov < (Vector2.new(v7.X, v7.Y) - n8).Magnitude then
					return
				end

				if wallCheckOn and not hasLineOfSight(murderer.Character, humanoidRootPart2) then
					return
				end

				if (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude > 300 then
					return
				end
				Triggerbot.last = tick()
				local gunRaycastAttachment = humanoidRootPart2:FindFirstChild("GunRaycastAttachment")
				gun:FireServer(gunRaycastAttachment and gunRaycastAttachment.WorldCFrame or CFrame.new(humanoidRootPart2.Position), CFrame.new(Hub.aimAt(murderer, humanoidRootPart)))
			end)
		end)
	end

	Triggerbot.stop = function()
		if Triggerbot.conn then
			pcall(function()
				Triggerbot.conn:Disconnect()
			end)

			Triggerbot.conn = nil
		end
	end

	local function getEquippedKnife()
		local character = localPlayer.Character
		if not character then
			return nil
		end
		local knife = character:FindFirstChild("Knife")
		if knife then
			return knife, character
		end
		local backpack = localPlayer:FindFirstChild("Backpack")
		backpack = backpack and backpack:FindFirstChild("Knife")
		local humanoid = character:FindFirstChildOfClass("Humanoid")

		if backpack and humanoid then
			humanoid:EquipTool(backpack)
			task.wait(0.1)
			local character2 = localPlayer.Character
			return character2 and character2:FindFirstChild("Knife"), character2
		end

		return nil
	end

	local function throwKnifeAtPlayer(player)
		if not player or not player.Character then
			return false
		end
		local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
		if not humanoid or humanoid.Health <= 0 then
			return false
		end
		local v6, v7 = getEquippedKnife()
		if not v6 or not v7 then
			return false
		end
		local rightHand = v7:FindFirstChild("RightHand") or v7:FindFirstChild("HumanoidRootPart")
		if not rightHand then
			return false
		end
		local v8 = predictAimPosition(player, 600, 0.95)
		if not v8 then
			return false
		end
		local throw = v6:FindFirstChild("Throw") or v6:FindFirstChild("Events") and v6.Events:FindFirstChild("KnifeThrown")
		if not (throw and throw:IsA("RemoteEvent")) then
			return false
		end
		local handle = v6:FindFirstChild("Handle")
		throw:FireServer(handle and handle.CFrame or CFrame.new(rightHand.Position), CFrame.new(v8))

		pcall(function()
			local humanoid2 = v7:FindFirstChildOfClass("Humanoid")
			humanoid2 = humanoid2 and humanoid2:FindFirstChildOfClass("Animator")
			local throwKnife = v6:FindFirstChild("ThrowKnife", true)

			if humanoid2 and throwKnife then
				humanoid2:LoadAnimation(throwKnife):Play(0.1, 6, 1)
			end
		end)

		return true
	end

	local function stabPlayers(arg, arg2)
		local character

		if arg2 then
			character = localPlayer.Character
			character = character and character:FindFirstChild("Knife")
		else
			character = getEquippedKnife()
		end

		character = character and character:FindFirstChild("Events")
		if not character then
			return 0
		end
		local knifeStabbed = character:FindFirstChild("KnifeStabbed")
		local handleTouched = character:FindFirstChild("HandleTouched")
		if not (knifeStabbed and handleTouched) then
			return 0
		end

		pcall(function()
			knifeStabbed:FireServer()
		end)

		local n8 = 0

		for _, v6 in ipairs(arg) do
			local character2 = v6.Character
			local humanoidRootPart = character2 and (character2:FindFirstChild("HumanoidRootPart") or character2:FindFirstChild("Torso") or character2:FindFirstChildWhichIsA("BasePart"))

			if humanoidRootPart then
				pcall(function()
					handleTouched:FireServer(humanoidRootPart)
				end)

				n8 += 1
			end
		end

		return n8
	end

	local function getAlivePlayersInRange(arg)
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		local tbl10 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")
				local humanoid = player.Character:FindFirstChildOfClass("Humanoid")

				if humanoidRootPart2 and humanoid and humanoid.Health > 0 then
					local v6 = arg and humanoidRootPart
					local flag18 = true

					if v6 then
						flag18 = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= arg
					end

					if flag18 then
						tbl10[#tbl10 + 1] = player
					end
				end
			end
		end

		return tbl10
	end

	killPlayerByName = function(arg)
		if not arg or arg == "" then
			WindUI:Notify({ Title = "No target", Content = "Pick a player first.", Duration = 2, Icon = "x" })
			return
		end

		if getMurderer() ~= localPlayer then
			WindUI:Notify({ Title = "Not Murderer!", Content = "You don't have the knife.", Duration = 2, Icon = "x" })
			return
		end
		local v6 = Players:FindFirstChild(arg)
		if not v6 then
			WindUI:Notify({ Title = "Gone", Content = arg .. " isn't in the server.", Duration = 2, Icon = "x" })
			return
		end
		local v7 = stabPlayers({ v6 })

		WindUI:Notify({
			Title = v7 > 0 and "Stabbed" or "Failed",
			Content = v7 > 0 and "Stabbed " .. arg .. "." or "Couldn't reach " .. arg .. ".",
			Duration = 2,
			Icon = v7 > 0 and "check" or "x",
		})
	end

	killAll = function()
		if getMurderer() ~= localPlayer then
			WindUI:Notify({ Title = "Not Murderer!", Content = "You don't have the knife.", Duration = 2, Icon = "x" })
			return
		end
		local v6 = stabPlayers(getAlivePlayersInRange(nil))

		WindUI:Notify({
			Title = "Kill All",
			Content = ("Stabbed %d player%s."):format(v6, v6 == 1 and "" or "s"),
			Duration = 2,
			Icon = "check",
		})
	end

	Hub.stabPlayers = stabPlayers
	Hub.getAlivePlayersInRange = getAlivePlayersInRange

	KnifeHitbox = {
		on = false,
		conn = nil,
		show = false,
		ball = nil,
		showConn = nil,
		NORMAL = 1.5,
		STEP = 0.1,
		mult = 1,
		radius = 1.5,
		setMult = function(mult)
			KnifeHitbox.mult = mult
			KnifeHitbox.radius = KnifeHitbox.NORMAL * (1 + (mult - 1) * KnifeHitbox.STEP)
		end,
		stop = function()
			if KnifeHitbox.conn then
				pcall(function()
					KnifeHitbox.conn:Disconnect()
				end)
			end

			KnifeHitbox.conn = nil

			if KnifeHitbox.thrownConn then
				pcall(function()
					KnifeHitbox.thrownConn:Disconnect()
				end)
			end

			KnifeHitbox.thrownConn = nil
		end,
		start = function()
			KnifeHitbox.stop()

			KnifeHitbox.conn = localPlayer:GetMouse().Button1Down:Connect(function()
				if not KnifeHitbox.on then
					return
				end

				if getMurderer() ~= localPlayer then
					return
				end
				stabPlayers(getAlivePlayersInRange(KnifeHitbox.radius), true)
			end)

			KnifeHitbox.thrownConn = CollectionService:GetInstanceAddedSignal("ThrowingKnife"):Connect(function(instance)
				if not KnifeHitbox.on then
					return
				end

				task.spawn(function()
					local handleLink = instance:WaitForChild("HandleLink", 3)
					handleLink = handleLink and handleLink.Value
					handleLink = handleLink and handleLink.Parent
					local character = localPlayer.Character
					if not (handleLink and character and handleLink:IsDescendantOf(character)) then
						return
					end
					local events = handleLink:FindFirstChild("Events")
					local knifeStabbed = events and events:FindFirstChild("KnifeStabbed")
					local handleTouched = events and events:FindFirstChild("HandleTouched")
					if not (knifeStabbed and handleTouched) then
						return
					end
					local tbl10 = {}

					while instance.Parent and KnifeHitbox.on do
						local position = instance:IsA("BasePart") and instance.Position
						local position2

						if position then
							position2 = position
						else
							position2 = instance:IsA("Model") and instance:GetPivot().Position
						end

						if position2 then
							for _, player in ipairs(Players:GetPlayers()) do
								if player ~= localPlayer and not tbl10[player] and player.Character then
									local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
									local humanoid = player.Character:FindFirstChildOfClass("Humanoid")

									if humanoidRootPart and humanoid and humanoid.Health > 0 and (humanoidRootPart.Position - position2).Magnitude <= KnifeHitbox.radius then
										tbl10[player] = true

										pcall(function()
											knifeStabbed:FireServer()
										end)

										pcall(function()
											handleTouched:FireServer(humanoidRootPart)
										end)
									end
								end
							end
						end

						task.wait(0.05)
					end
				end)
			end)
		end,
		hideBall = function()
			if KnifeHitbox.showConn then
				pcall(function()
					KnifeHitbox.showConn:Disconnect()
				end)
			end

			KnifeHitbox.showConn = nil

			if KnifeHitbox.ball then
				pcall(function()
					KnifeHitbox.ball:Destroy()
				end)
			end

			KnifeHitbox.ball = nil
		end,
		showBall = function()
			KnifeHitbox.hideBall()
			local part = Instance.new("Part")
			part.Name = "ChaosHitboxSphere"
			part.Shape = Enum.PartType.Ball
			part.Anchored = true
			part.CanCollide = false
			part.CanTouch = false
			part.CanQuery = false
			part.CastShadow = false
			part.Material = Enum.Material.Neon
			part.Color = Color3.fromRGB(255, 90, 90)
			part.Transparency = 0.88
			part.Size = Vector3.one * KnifeHitbox.radius * 2
			part.Parent = Workspace.CurrentCamera
			KnifeHitbox.ball = part

			KnifeHitbox.showConn = RunService.RenderStepped:Connect(function()
				if not part.Parent then
					return
				end
				local character = localPlayer.Character
				if not character then
					return
				end
				local position = nil

				for _, v6 in ipairs(CollectionService:GetTagged("ThrowingKnife")) do
					local handleLink = v6:FindFirstChild("HandleLink")
					local value = handleLink and handleLink.Value
					local parent = value and value.Parent

					if parent and parent:IsDescendantOf(character) then
						position = v6:IsA("BasePart") and v6.Position or v6:IsA("Model") and v6:GetPivot().Position
						if not position then
							continue
						end
					else
						continue
					end

					break
				end

				if not position then
					position = character:FindFirstChild("Knife")
					position = position and position:FindFirstChild("Handle")
					position = position and position.Position
				end

				if not position then
					position = character:FindFirstChild("HumanoidRootPart")
					position = position and position.Position
				end

				if position then
					part.Size = Vector3.one * KnifeHitbox.radius * 2
					part.CFrame = CFrame.new(position)
				end
			end)
		end,
	}

	SilentThrow = {
		on = false,
		conn = nil,
		disabled = {},
		conns = {},
		stop = function()
			if SilentThrow.conn then
				pcall(function()
					SilentThrow.conn:Disconnect()
				end)
			end

			SilentThrow.conn = nil
			fn62(SilentThrow.disabled)
			Hub.dropConns(SilentThrow.conns)
		end,
		start = function()
			if SilentThrow.conn then
				return
			end
			fn61("Knife", SilentThrow.disabled)

			if not getconnections then
				WindUI:Notify({
					Title = "Silent Throw",
					Content = "Your executor has no getconnections - the normal throw fires too.",
					Duration = 4,
					Icon = "x",
				})
			end

			fn63("Knife", SilentThrow.disabled, function()
				return SilentThrow.on
			end, SilentThrow.conns)

			SilentThrow.conn = localPlayer:GetMouse().Button2Down:Connect(function()
				if not SilentThrow.on then
					return
				end

				if getMurderer() ~= localPlayer then
					return
				end
				local closestPlayer = getClosestPlayer()
				if not closestPlayer then
					return
				end
				local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart and wallCheckOn and not hasLineOfSight(closestPlayer.Character, humanoidRootPart) then
					WindUI:Notify({
						Title = "Wall Detected!",
						Content = closestPlayer.Name .. " is behind a wall.",
						Duration = 2,
						Icon = "shield",
					})

					return
				end

				throwKnifeAtPlayer(closestPlayer)
			end)
		end,
	}
end

local stopAllCombat

stopAllCombat = function()
	local v6 = Triggerbot
	SilentAim.aimOn = false
	v6.enabled = false
	disableSilentAim()
	Triggerbot.stop()
	Hub.dropConns(SilentAim.conns)
	KnifeHitbox.on = false
	KnifeHitbox.stop()
	KnifeHitbox.show = false
	KnifeHitbox.hideBall()
	SilentThrow.on = false
	SilentThrow.stop()
end

MM2_GUN_ICON = "rbxassetid://79658449"

CURSORS = {
	Default = MM2_GUN_ICON,
	Paw = "rbxassetid://11767069582",
	Gengar = "rbxassetid://11759293285",
	Bunny = "rbxassetid://1912438810",
	["Hello Kitty"] = "rbxassetid://11351620343",
	["Kitty v2"] = "rbxassetid://11802094220",
	Heart = "rbxthumb://type=Asset&w=420&h=420&id=11722368344",
	Pentagram = "rbxassetid://51838212",
	Star = "rbxassetid://11716559277",
	["Star v2"] = "rbxassetid://11716557686",
	Osu = "rbxassetid://8390115370",
	["Power Star"] = "rbxassetid://1718840561",
	Troll = "rbxassetid://12438907427",
	Cross = "rbxthumb://type=Asset&w=420&h=420&id=14034486267",
	["Pink Star"] = "rbxthumb://type=Asset&w=420&h=420&id=11719595129",
	Kuromi = "rbxthumb://type=Asset&w=420&h=420&id=11893991373",
	["Red Heart"] = "rbxthumb://type=Asset&w=420&h=420&id=11754042886",
	["Green Heart"] = "rbxthumb://type=Asset&w=420&h=420&id=11754039821",
	["Blue Heart"] = "rbxthumb://type=Asset&w=420&h=420&id=11754037423",
	["Yellow Heart"] = "rbxthumb://type=Asset&w=420&h=420&id=11754042019",
	["Heart Cross"] = "rbxassetid://11739569678",
	["Clean Kitty"] = "rbxassetid://11718192673",
	["Pixel Cat"] = "rbxassetid://10878214990",
	["Evil Kitty"] = "rbxassetid://11734940424",
	["Vamp Face"] = "rbxassetid://11734893655",
	["Glowing Circle"] = "rbxassetid://10891594349",
	Bear = "rbxassetid://11722088774",
	["Shoot this guy"] = "rbxassetid://8680062686",
	Barbie = "rbxassetid://11754489642",
	Death = "rbxassetid://12472046162",
	Donut = "rbxassetid://11717104785",
	Cat = "rbxassetid://11722553511",
	["Blue Donut"] = "rbxassetid://11717093063",
}

local Crosshair, crosshairImage, applyCrosshair, uiReady, whenUiReady, resetCrosshair

do
	local n4 = 55
	Crosshair = { style = "Default", onlyWithGun = false, size = 50, spin = false }
	local mouse = localPlayer:GetMouse()
	local v7 = nil
	crosshairImage = nil
	local connection5 = nil
	local mouseIconEnabled = UserInputService.MouseIconEnabled

	local function fn50()
		return Hub.hasGun()
	end

	local function fn51()
		if connection5 then
			pcall(function()
				connection5:Disconnect()
			end)

			connection5 = nil
		end

		if v7 then
			pcall(function()
				v7:Destroy()
			end)

			v7 = nil
		end

		crosshairImage = nil
		UserInputService.MouseIconEnabled = mouseIconEnabled

		pcall(function()
			mouse.Icon = fn50() and MM2_GUN_ICON or ""
		end)
	end

	applyCrosshair = function()
		fn51()
		if Crosshair.style == "Default" or not CURSORS[Crosshair.style] then
			return
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "ChaosCrosshair"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.DisplayOrder = 10000
		screenGui.Parent = CoreGui
		local imageLabel = Instance.new("ImageLabel")
		imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		imageLabel.BackgroundTransparency = 1
		imageLabel.Image = CURSORS[Crosshair.style] or CURSORS.Paw
		imageLabel.Size = UDim2.fromOffset(Crosshair.size, Crosshair.size)
		imageLabel.ScaleType = Enum.ScaleType.Stretch
		imageLabel.Parent = screenGui
		v7 = screenGui
		crosshairImage = imageLabel

		connection5 = RunService.RenderStepped:Connect(function(deltaTime)
			if not imageLabel.Parent then
				return
			end

			if Crosshair.spin then
				imageLabel.Rotation = (imageLabel.Rotation + deltaTime * n4) % 360
			elseif imageLabel.Rotation ~= 0 then
				imageLabel.Rotation = 0
			end

			local visible = not Crosshair.onlyWithGun or fn50()
			imageLabel.Visible = visible

			if visible then
				UserInputService.MouseIconEnabled = false
			else
				UserInputService.MouseIconEnabled = mouseIconEnabled
			end

			if visible then
				local mouseLocation = UserInputService:GetMouseLocation()
				imageLabel.Position = UDim2.fromOffset(mouseLocation.X, mouseLocation.Y)
			end
		end)
	end

	uiReady = false

	whenUiReady = function(arg)
		return function(...)
			if not uiReady then
				return
			end
			return arg(...)
		end
	end

	resetCrosshair = function()
		Crosshair.style = "Default"
		fn51()
	end
end

local Tabs
Tabs = {}

ICON = {
	teal = Color3.fromHex("#14B8A6"),
	green = Color3.fromHex("#10B981"),
	grey = Color3.fromHex("#94A3B8"),
	purple = Color3.fromHex("#8B5CF6"),
	blue = Color3.fromHex("#3B82F6"),
	yellow = Color3.fromHex("#F59E0B"),
	red = Color3.fromHex("#F43F5E"),
	pink = Color3.fromHex("#EC4899"),
	gold = Color3.fromHex("#FFC107"),
	mono = Color3.fromHex("#E5E7EB"),
	tile = Color3.fromHex("#6E6E7B"),
}

Tabs.combat = Window:Tab({
	Title = "Combat",
	Icon = "lucide:shield",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.crosshair = Window:Tab({
	Title = "Crosshair",
	Icon = "lucide:crosshair",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.skins = Window:Tab({
	Title = "Skin Changer",
	Icon = "lucide:sword",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

do
	local color2 = Color3.new(1, 1, 1)
	local flag16 = false

	local function fn50()
		for _, descendant in ipairs(Window.UIElements.Main:GetDescendants()) do
			if descendant:IsA("TextLabel") and descendant.Text == "Skin Changer" then
				for _, descendant2 in ipairs(descendant.Parent.Parent:GetDescendants()) do
					if descendant2:IsA("ImageLabel") and descendant2.Name == "ImageLabel" and descendant2.ImageColor3 ~= ICON.tile then
						descendant2.ImageColor3 = color2

						descendant2:GetPropertyChangedSignal("ImageColor3"):Connect(function()
							if descendant2.ImageColor3 ~= color2 then
								descendant2.ImageColor3 = color2
							end
						end)

						flag16 = true
					end
				end

				return flag16
			end
		end

		return false
	end

	if not fn50() then
		task.spawn(function()
			for i = 1, 30 do
				RunService.RenderStepped:Wait()
				if fn50() then
					return
				end
			end
		end)
	end
end

Tabs.buttons = Window:Tab({
	Title = "Buttons",
	Icon = "lucide:gamepad-directional",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.esp = Window:Tab({
	Title = "ESP",
	Icon = "solar:eye-bold",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.fling = Window:Tab({
	Title = "Fling & Teleport",
	Icon = "solar:bolt-bold",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.farm = Window:Tab({
	Title = "Autofarm",
	Icon = "solar:dollar-minimalistic-bold",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.player = Window:Tab({
	Title = "Player",
	Icon = "solar:user-bold",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.visuals = Window:Tab({
	Title = "Visuals",
	Icon = "lucide:sparkles",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Hub.discordCard(Tabs.visuals)
Tabs.visuals:Section({ Title = "Sound Changer" })

Tabs.visuals:Toggle({
	Title = "Error Sound",
	Flag = "Toggle_Sound_Errors",
	Desc = "A cue when something fails or gets refused.",
	Type = "Toggle",
	Value = true,
	Callback = function(error_)
		Hub.sfxOn.error = error_
	end,
})

Tabs.visuals:Toggle({
	Title = "Gun Drop Sound",
	Flag = "Toggle_Sound_Gun_Drop",
	Desc = "A cue when the sheriff dies and the gun drops. Useful with the window closed.",
	Type = "Toggle",
	Value = true,
	Callback = function(gun)
		Hub.sfxOn.gun = gun
	end,
})

Tabs.visuals:Toggle({
	Title = "Button Click Sound",
	Flag = "Toggle_Sound_Button_Click",
	Desc = "A click when you press an on-screen button.",
	Type = "Toggle",
	Value = true,
	Callback = function(click)
		Hub.sfxOn.click = click
	end,
})

Tabs.visuals:Toggle({
	Title = "Toggle Sound",
	Flag = "Toggle_Sound_Switches",
	Desc = "A click when you flip a switch in the menu.",
	Type = "Toggle",
	Value = true,
	Callback = function(toggle)
		Hub.sfxOn.toggle = toggle

		if toggle and Hub.sfxReady and not Hub.sfxQuiet then
			Hub.playSfx("toggle")
		end
	end,
})

Hub.myRole = function()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	remotes = remotes and remotes:FindFirstChild("Extras")
	local getPlayerData = remotes and remotes:FindFirstChild("GetPlayerData")
	if not getPlayerData then
		return nil
	end

	local ok, result = pcall(function()
		return getPlayerData:InvokeServer()
	end)

	if not ok or type(result) ~= "table" then
		return nil
	end
	local v7 = result[localPlayer.Name]
	return v7 and v7.Role or nil
end

Hub.godMode = function()
	if Hub.godBusy then
		WindUI:Notify({ Title = "God Mode", Content = "Already running.", Duration = 3, Icon = "clock" })
		return
	end
	local v7 = next
	local children, v8 = Workspace:GetChildren()
	local v9 = nil

	for _, v10 in v7, children, v8 do
		if v10:FindFirstChild("CoinAreas") or v10:FindFirstChild("CoinContainer") then
			v9 = v10
		end
	end

	if not v9 then
		WindUI:Notify({
			Title = "No Map Yet",
			Content = "Wait till the round starts, then try again.",
			Duration = 5,
			Icon = "clock",
		})

		return
	end

	currentMap = v9
	if not (localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")) then
		WindUI:Notify({ Title = "God Mode", Content = "No character to reset.", Duration = 4, Icon = "x" })
		return
	end

	task.spawn(function()
		local v10 = Hub.myRole()

		if v10 == "Murderer" then
			WindUI:Notify({
				Title = "Murderer",
				Content = "This only works for Innocent and Sheriff.",
				Duration = 6,
				Icon = "x",
			})

			return
		end

		if v10 == "Sheriff" then
			WindUI:Popup({
				Title = "ARE YOU SURE YOU WANT TO LOSE UR GUN?",
				Icon = "shield",
				Content = "If you enable god mode you CANT pick up coins or kill someone.",
				Buttons = {
					{
						Title = "Cancel",
						Variant = "Tertiary",
						Callback = function()
						end,
					},
					{
						Title = "Yes, do it",
						Variant = "Primary",
						Callback = function()
							Hub.godRun()
						end,
					},
				},
			})

			return
		end

		Hub.godRun()
	end)
end

Hub.godRun = function()
	if Hub.godBusy then
		return
	end
	local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		WindUI:Notify({ Title = "God Mode", Content = "No character to reset.", Duration = 4, Icon = "x" })
		return
	end
	Hub.godBusy = true

	task.spawn(function()
		WindUI:Notify({
			Title = "God Mode",
			Content = "Resetting, back on the map in a second...",
			Duration = 3,
			Icon = "shield",
		})

		pcall(function()
			humanoid.Health = 0
		end)

		task.wait(1)
		local now = tick()
		local v7

		while true do
			v7 = getRootPart(localPlayer)

			if not v7 then
				task.wait(0.2)
			end

			if not (v7 or tick() - now > 10) then
				continue
			end
			break
		end

		if v7 then
			pcall(Hub.teleportHome)

			WindUI:Notify({
				Title = "God Mode On!",
				Content = "You cannot pick up coins or the gun now.",
				Duration = 6,
				Icon = "shield",
			})
		else
			WindUI:Notify({ Title = "God Mode", Content = "Respawn took too long - try again.", Duration = 5, Icon = "x" })
		end

		Hub.godBusy = false
	end)
end

Tabs.keybinds = Window:Tab({
	Title = "Keybinds",
	Icon = "lucide:keyboard",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

Tabs.settings = Window:Tab({
	Title = "Settings & Configs",
	Icon = "solar:settings-bold",
	IconColor = ICON.tile,
	IconShape = "Square",
	Border = true,
})

LOADUI.step(0.78, "Building tabs")
Hub.discordCard(Tabs.settings)

do
	local tbl12 = {
		Combat = ICON.tile,
		Crosshair = ICON.tile,
		["Skin Changer"] = ICON.tile,
		Buttons = ICON.tile,
		ESP = ICON.tile,
		["Fling & Teleport"] = ICON.tile,
		Autofarm = ICON.tile,
		Player = ICON.tile,
		Visuals = ICON.tile,
		Keybinds = ICON.tile,
		["Settings & Configs"] = ICON.tile,
	}

	local color2 = Color3.new(1, 1, 1)
	local tbl13 = {}

	local function fn50(arg, arg2)
		return math.abs(arg.R - arg2.R) < 0.02 and math.abs(arg.G - arg2.G) < 0.02 and math.abs(arg.B - arg2.B) < 0.02
	end

	task.spawn(function()
		for i = 1, 60 do
			local n4 = 0

			pcall(function()
				for _, descendant in ipairs(Window.UIElements.Main:GetDescendants()) do
					local parent = descendant:IsA("TextLabel") and tbl12[descendant.Text] and descendant.Parent and descendant.Parent.Parent or nil

					if parent and parent:IsA("ImageButton") then
						local descendants = parent:GetDescendants()
						local v7 = nil

						for _, descendant2 in ipairs(descendants) do
							if descendant2:IsA("ImageLabel") and fn50(descendant2.ImageColor3, tbl12[descendant.Text]) then
								v7 = descendant2
								break
							else
								v7 = nil
							end
						end

						if v7 then
							if not v7:FindFirstChildWhichIsA("UIGradient") then
								local uiGradient = Instance.new("UIGradient")
								uiGradient.Rotation = 90
								local new = ColorSequenceKeypoint.new
								local color3 = Color3.fromRGB
								uiGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), new(1, color3(115, 115, 125)) })
								uiGradient.Parent = v7
								n4 += 1
							end

							for _, descendant2 in ipairs(descendants) do
								if descendant2 ~= v7 and descendant2:IsA("ImageLabel") and descendant2.Name == "ImageLabel" and not tbl13[descendant2] then
									tbl13[descendant2] = true
									descendant2.ImageColor3 = color2

									descendant2:GetPropertyChangedSignal("ImageColor3"):Connect(function()
										if descendant2.ImageColor3 ~= color2 then
											descendant2.ImageColor3 = color2
										end
									end)

									n4 += 1
								end
							end
						end
					end
				end
			end)

			if n4 > 0 then
				return
			end
			RunService.RenderStepped:Wait()
		end
	end)
end

local tintButtonByText

tintButtonByText = function(arg, imageColor3, imageTransparency, textColor3)
	imageTransparency = imageTransparency or 0.55

	for _, descendant in ipairs(Window.UIElements.Main:GetDescendants()) do
		if descendant:IsA("TextLabel") and descendant.Text == arg then
			local imageButton = descendant:FindFirstAncestorWhichIsA("ImageButton")

			if imageButton then
				imageButton.ImageColor3 = imageColor3
				imageButton.ImageTransparency = imageTransparency

				imageButton:GetPropertyChangedSignal("ImageColor3"):Connect(function()
					if imageButton.ImageColor3 ~= imageColor3 then
						imageButton.ImageColor3 = imageColor3
					end
				end)

				imageButton:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
					if imageButton.ImageTransparency > imageTransparency then
						imageButton.ImageTransparency = imageTransparency
					end
				end)

				if textColor3 then
					for _, descendant2 in ipairs(imageButton:GetDescendants()) do
						if descendant2:IsA("TextLabel") then
							descendant2.TextColor3 = textColor3

							descendant2:GetPropertyChangedSignal("TextColor3"):Connect(function()
								if descendant2.TextColor3 ~= textColor3 then
									descendant2.TextColor3 = textColor3
								end
							end)
						elseif descendant2:IsA("ImageLabel") and descendant2.Size ~= UDim2.new(1, 0, 1, 0) then
							descendant2.ImageColor3 = textColor3

							descendant2:GetPropertyChangedSignal("ImageColor3"):Connect(function()
								if descendant2.ImageColor3 ~= textColor3 then
									descendant2.ImageColor3 = textColor3
								end
							end)
						end
					end
				end
			end

			return
		end
	end
end

local getParagraphContainer

getParagraphContainer = function(arg)
	local ok, result = pcall(function()
		return arg.ParagraphFrame.UIElements.Container
	end)

	if ok and typeof(result) == "Instance" then
		return result
	end
	return nil
end

local styleToggles
local styledToggles = {}

styleToggles = function(imageColor3)
	for _, descendant in ipairs(Window.UIElements.Main:GetDescendants()) do
		if not styledToggles[descendant] and descendant.Name == "ToggleFrame" then
			local layer = descendant:FindFirstChild("Layer")

			if layer then
				styledToggles[descendant] = true
				layer.ImageColor3 = imageColor3

				if not layer:FindFirstChildWhichIsA("UIGradient") then
					local uiGradient = Instance.new("UIGradient")
					uiGradient.Rotation = 115

					uiGradient.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 120, 130)),
					})

					uiGradient.Parent = layer
				end

				local frame = descendant:FindFirstChild("Frame")
				frame = frame and frame:FindFirstChild("Bar")
				frame = frame and frame:FindFirstChild("Highlight")
				local glass = frame and frame:FindFirstChild("Glass")

				if glass then
					glass.ImageColor3 = imageColor3

					glass:GetPropertyChangedSignal("ImageColor3"):Connect(function()
						if glass.ImageColor3 ~= imageColor3 then
							glass.ImageColor3 = imageColor3
						end
					end)
				end
			end
		end
	end
end

Tabs.esp:Section({ Title = "ESP — See Through Walls" })

Tabs.esp:Toggle({
	Title = "ESP Outline",
	Flag = "Toggle_ESP_Outline",
	Desc = "Glowing outline on every player through walls.",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		espOutlineOn = enabled

		if anyPlayerEspOn() then
			refreshPlayerEsp()
			startEspLoop()
		else
			espManager:RemoveGroup("players")
			stopEspLoop()
		end
	end,
})

Tabs.esp:Toggle({
	Title = "Full Body ESP",
	Flag = "Toggle_Full_Body_ESP",
	Desc = "Fills the whole body in the role colour.",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		fullBodyEspOn = enabled

		if anyPlayerEspOn() then
			refreshPlayerEsp()
			startEspLoop()
		else
			espManager:RemoveGroup("players")
			stopEspLoop()
		end
	end,
})

Tabs.esp:Toggle({
	Title = "Display Name ESP",
	Flag = "Toggle_Display_Name_ESP",
	Desc = "Their display name above their head, in the role colour.",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		displayNameEspOn = enabled

		if anyPlayerEspOn() then
			refreshPlayerEsp()
			startEspLoop()
		else
			espManager:RemoveGroup("players")
			stopEspLoop()
		end
	end,
})

Tabs.esp:Toggle({
	Title = "Dropped Gun ESP",
	Flag = "Toggle_Dropped_Gun_ESP",
	Desc = "Shows the gun on the floor after the sheriff dies.",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		gunEspOn = enabled
		refreshGunEsp()
	end,
})

Tabs.esp:Toggle({
	Title = "Trap ESP",
	Flag = "Toggle_Trap_ESP",
	Desc = "Shows traps other players hid around the map.",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		trapEspOn = enabled
		refreshTrapEsp()
	end,
})

Tabs.esp:Section({ Title = "Tracers & Distance" })

Tabs.esp:Toggle({
	Title = "Tracers",
	Flag = "Toggle_ESP_Tracers",
	Desc = "Draws a line from the bottom of your screen to every player, in their role colour.",
	Type = "Toggle",
	Value = false,
	Callback = function(lines)
		Hub.tr.lines = lines
		Hub.tr.sync()
	end,
})

Tabs.esp:Toggle({
	Title = "Distance",
	Flag = "Toggle_ESP_Distance",
	Desc = "How many studs away each player is, written under their feet.",
	Type = "Toggle",
	Value = false,
	Callback = function(dist)
		Hub.tr.dist = dist
		Hub.tr.sync()
	end,
})

Tabs.esp:Toggle({
	Title = "Off-Screen Arrows",
	Flag = "Toggle_ESP_Arrows",
	Desc = "Arrows around your crosshair pointing at the players you cannot see - including the ones behind you.",
	Type = "Toggle",
	Value = false,
	Callback = function(arrows)
		Hub.tr.arrows = arrows
		Hub.tr.sync()
	end,
})

Tabs.esp:Section({ Title = "ESP Colours" })

Tabs.esp:Colorpicker({
	Title = "Innocent",
	Flag = "Colorpicker_Innocent",
	Desc = "Outline colour for everyone else",
	Default = espColors.innocent,
	Callback = function(innocent)
		espColors.innocent = innocent
		local v7 = espOutlineOn
		local v8

		if espOutlineOn then
			v8 = v7
		else
			v8 = fullBodyEspOn
		end

		if v8 then
			refreshPlayerEsp()
		end
	end,
})

Tabs.esp:Colorpicker({
	Title = "Sheriff",
	Flag = "Colorpicker_Sheriff",
	Desc = "Outline colour for the sheriff",
	Default = espColors.sheriff,
	Callback = function(sheriff)
		espColors.sheriff = sheriff
		local v7 = espOutlineOn
		local v8

		if espOutlineOn then
			v8 = v7
		else
			v8 = fullBodyEspOn
		end

		if v8 then
			refreshPlayerEsp()
		end
	end,
})

Tabs.esp:Colorpicker({
	Title = "Murderer",
	Flag = "Colorpicker_Murderer",
	Desc = "Outline colour for the murderer",
	Default = espColors.murderer,
	Callback = function(murderer)
		espColors.murderer = murderer
		local v7 = espOutlineOn
		local v8

		if espOutlineOn then
			v8 = v7
		else
			v8 = fullBodyEspOn
		end

		if v8 then
			refreshPlayerEsp()
		end
	end,
})

Tabs.esp:Colorpicker({
	Title = "Dropped Gun",
	Flag = "Colorpicker_Dropped_Gun_Blue",
	Desc = "Highlight colour for the dropped gun",
	Default = espColors.gun,
	Callback = function(gun)
		espColors.gun = gun
		refreshGunEsp()
	end,
})

Tabs.esp:Colorpicker({
	Title = "Traps",
	Flag = "Colorpicker_Traps",
	Desc = "Highlight colour for traps",
	Default = espColors.trap,
	Callback = function(trap)
		espColors.trap = trap
		refreshTrapEsp()
	end,
})

styleToggles(ICON.mono)
Tabs.fling:Section({ Title = "Quick Actions" })

Hub.el.flingMurd = Tabs.fling:Button({
	Title = "Fling Murderer",
	Desc = "Yeet whoever has the knife",
	Icon = "lucide:flame",
	Callback = function()
		local murderer = getMurderer()
		if not murderer then
			WindUI:Notify({ Title = "Error!", Content = "No murderer this round!", Duration = 1.5, Icon = "x" })
			return
		end

		if murderer == localPlayer then
			WindUI:Notify({ Title = "Error!", Content = "You can't fling yourself!", Duration = 1.5, Icon = "x" })
			return
		end
		flingPlayer(murderer)
	end,
})

Hub.el.flingSher = Tabs.fling:Button({
	Title = "Fling Sheriff",
	Desc = "Yeet whoever has the gun",
	Icon = "lucide:flame",
	Callback = function()
		local sheriff = getSheriff()
		if not sheriff then
			WindUI:Notify({ Title = "Error!", Content = "No sheriff this round!", Duration = 1.5, Icon = "x" })
			return
		end

		if sheriff == localPlayer then
			WindUI:Notify({ Title = "Error!", Content = "You can't fling yourself!", Duration = 1.5, Icon = "x" })
			return
		end
		flingPlayer(sheriff)
	end,
})

Tabs.fling:Button({
	Title = "Fling All",
	Desc = "Yeet everyone in the server, one after another. Press again to stop",
	Icon = "lucide:flame",
	Callback = function()
		Hub.flingAll()
	end,
})

tintButtonByText("Fling Murderer", Color3.fromHex("#FCA5A5"))
tintButtonByText("Fling Sheriff", Color3.fromHex("#93C5FD"))
tintButtonByText("Fling All", Color3.fromHex("#FDBA74"))

Hub.el.tpMurd = Tabs.fling:Button({
	Title = "Teleport to Murderer",
	Desc = "Instantly go to whoever has the knife",
	Icon = "lucide:crosshair",
	Callback = function()
		teleportToPlayer(getMurderer(), "Murderer")
	end,
})

Hub.el.tpSher = Tabs.fling:Button({
	Title = "Teleport to Sheriff",
	Desc = "Instantly go to whoever has the gun",
	Icon = "lucide:shield",
	Callback = function()
		teleportToPlayer(getSheriff(), "Sheriff")
	end,
})

Tabs.fling:Section({ Title = "Target Player" })
local hudCharConn

do
	local v7 = nil

	local function fn53()
		local tbl13 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer then
				table.insert(tbl13, player.Name)
			end
		end

		return tbl13
	end

	local v8 = Tabs.fling:Dropdown({
		Title = "Target",
		Desc = "Pick a player for the buttons below",
		Multi = false,
		Value = nil,
		Values = fn53(),
		Callback = function(selected)
			v7 = selected
		end,
	})

	getSpamFlingTarget = function()
		return v7
	end

	local function fn54()
		pcall(function()
			v8:Refresh(fn53())
		end)

		pcall(function()
			killTargetDropdown:Refresh(fn53())
		end)
	end

	Hub.conns[#Hub.conns + 1] = Players.PlayerAdded:Connect(fn54)
	Hub.conns[#Hub.conns + 1] = Players.PlayerRemoving:Connect(fn54)

	local function fn55()
		if not v7 then
			WindUI:Notify({ Title = "Error!", Content = "Pick a player first!", Duration = 1.5, Icon = "x" })
			return nil
		end
		local v9 = Players:FindFirstChild(v7)
		if not v9 then
			WindUI:Notify({ Title = "Error!", Content = "Player left the game!", Duration = 1.5, Icon = "x" })
			return nil
		end

		if v9 == localPlayer then
			WindUI:Notify({ Title = "Error!", Content = "You can't target yourself!", Duration = 1.5, Icon = "x" })
			return nil
		end
		return v9
	end

	Tabs.fling:Button({
		Title = "Fling Player",
		Desc = "Fling whoever you picked above",
		Icon = "lucide:zap",
		Color = Color3.fromHex("#d6d6d6"),
		Callback = function()
			local v9 = fn55()

			if v9 then
				flingPlayer(v9)
			end
		end,
	})

	Tabs.fling:Button({
		Title = "Teleport",
		Desc = "Teleport to the selected player",
		Icon = "lucide:navigation",
		Color = Color3.fromHex("#d6d6d6"),
		Callback = function()
			local v9 = fn55()

			if v9 then
				teleportToPlayer(v9, v9.Name)
			end
		end,
	})

	local v9 = nil

	v9 = Tabs.fling:Toggle({
		Title = "Spam Fling",
		Flag = "Toggle_Spam_Fling",
		Desc = "Keeps flinging the player picked above until you turn it off",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			spamFlingOn = enabled

			if enabled then
				if not v7 then
					WindUI:Notify({
						Title = "Error!",
						Content = "Pick a player from the dropdown first!",
						Duration = 2,
						Icon = "x",
					})

					spamFlingOn = false

					pcall(function()
						v9:Set(false)
					end)

					return
				end

				startSpamFling()

				WindUI:Notify({
					Title = "Spam Fling ON",
					Content = "Spam flinging " .. v7 .. "!",
					Duration = 2,
					Icon = "flame",
				})
			else
				stopSpamFling()

				WindUI:Notify({
					Title = "Spam Fling OFF",
					Content = "Stopped spam flinging.",
					Duration = 2,
					Icon = "power-off",
				})
			end
		end,
	})

	Hub.GUN_ICON = "http://www.roblox.com/asset/?id=197518111"
	Hub.KNIFE_ICON = "rbxassetid://584555920"

	Hub.FLAG_ICON = {
		Toggle_Sound_Errors = "rbxassetid://83898160590116",
		Toggle_Sound_Button_Click = "rbxassetid://107150227368485",
		Toggle_Sound_Switches = "rbxassetid://85887872573050",
	}

	Hub.ROLE_ICON = {
		Toggle_Auto_Grab_Gun = "gun",
		Toggle_Silent_Aim = "gun",
		Toggle_Dropped_Gun_ESP = "gun",
		Toggle_Sound_Gun_Drop = "gun",
		Toggle_Silent_Throw = "knife",
		Toggle_Fling_Murderer_When_Done = "knife",
		Toggle_Kill_All_When_Bag_Full = "knife",
	}

	task.spawn(function()
		local tbl13 = {}

		for k, v10 in pairs(Hub.ROLE_ICON) do
			tbl13[k] = v10 == "gun" and Hub.GUN_ICON or Hub.KNIFE_ICON
		end

		for k, v10 in pairs(Hub.FLAG_ICON) do
			tbl13[k] = v10
		end

		local tbl14 = {}
		local startTime = os.clock() + 30

		while os.clock() < startTime do
			local elements = Hub.config and Hub.config.Elements

			if type(elements) ~= "table" then
				task.wait(0.5)
				continue
			else
				local flag16 = false

				for k, v10 in pairs(tbl13) do
					if not tbl14[k] then
						local v11 = elements[k]

						if v11 then
							pcall(function()
								v11:SetImage(v10, 28)
							end)

							tbl14[k] = true
						else
							flag16 = true
						end
					end
				end

				if flag16 then
					task.wait(0.5)
					continue
				end
			end

			break
		end

		for i = 1, 80 do
			if not (#Hub.gunEls > 0 and #Hub.knifeEls > 0 and Hub.el.flingSher and Hub.el.tpSher and Hub.el.flingMurd and Hub.el.tpMurd) then
				task.wait(0.25)
				continue
			end
			break
		end

		local tbl15 = {}

		for _, gunEl in ipairs(Hub.gunEls) do
			tbl15[#tbl15 + 1] = { gunEl, Hub.GUN_ICON }
		end

		for _, knifeEl in ipairs(Hub.knifeEls) do
			tbl15[#tbl15 + 1] = { knifeEl, Hub.KNIFE_ICON }
		end

		tbl15[#tbl15 + 1] = { Hub.el.flingSher, Hub.GUN_ICON }
		tbl15[#tbl15 + 1] = { Hub.el.tpSher, Hub.GUN_ICON }
		tbl15[#tbl15 + 1] = { Hub.el.flingMurd, Hub.KNIFE_ICON }
		tbl15[#tbl15 + 1] = { Hub.el.tpMurd, Hub.KNIFE_ICON }
		Hub.iconsApplied = 0

		for _, v10 in ipairs(tbl15) do
			if type(v10[1]) == "table" then
				if pcall(function()
					v10[1]:SetImage(v10[2], 28)
				end) then
					Hub.iconsApplied = Hub.iconsApplied + 1
				end
			end
		end

		for k in pairs(tbl14) do
			Hub.iconsApplied = Hub.iconsApplied + 1
		end
	end)

	styleToggles(ICON.mono)
	Tabs.farm:Section({ Title = "Coin Autofarm" })

	Tabs.farm:Toggle({
		Title = "Coin Autofarm",
		Flag = "Toggle_Coin_Autofarm",
		Desc = "Walks you around picking up coins.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			if enabled then
				if flyOn then
					Hub.setToggle(Hub.el.fly, false, function()
						flyOn = false
						stopFly()
					end)
				end

				startAutofarm()
				Hub.startFarmHopWatch()
				WindUI:Notify({ Title = "Autofarm Started!", Content = "Farming coins!", Duration = 2, Icon = "check" })
			else
				stopAutofarm()
				Hub.stopFarmHopWatch()
				WindUI:Notify({ Title = "Autofarm Stopped!", Content = "Stopped farming.", Duration = 2, Icon = "power-off" })
			end
		end,
	})

	Tabs.farm:Slider({
		Title = "Farm Speed",
		Flag = "Slider_Farm_Speed",
		Desc = "Meters per second",
		Step = 1,
		Value = { Min = 5, Max = 25, Default = 25 },
		Callback = function(value)
			farmSpeed = value >= 25 and 23 or value
		end,
	})

	Tabs.farm:Section({ Title = "Settings" })

	Hub.perfFarmToggle = Tabs.farm:Toggle({
		Title = "Performance Mode",
		Flag = "Toggle_Farm_Perf_Master",
		Desc = "Strips textures, shadows, particles and effects for framerate. Same switch as the one on the Visuals tab.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			if Hub.perf then
				Hub.perf.setAll(enabled)
			end
		end,
	})

	Hub.farmHopOn = true

	Tabs.farm:Toggle({
		Title = "Hop When Server Dies",
		Flag = "Toggle_Farm_Dead_Hop",
		Desc = "Hops to a fresh server when this one empties out mid-farm.",
		Type = "Toggle",
		Value = true,
		Callback = function(farmHopOn)
			Hub.farmHopOn = farmHopOn
		end,
	})

	Tabs.farm:Toggle({
		Title = "Anti-AFK",
		Flag = "Toggle_Anti_AFK",
		Desc = "Prevents you from getting AFK kicked.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			antiAfkOn = enabled

			if enabled then
				startAntiAfk()
				WindUI:Notify({ Title = "Anti-AFK Enabled!", Content = "You can go AFK now!", Duration = 2, Icon = "shield" })
			else
				stopAntiAfk()

				WindUI:Notify({
					Title = "Anti-AFK Disabled!",
					Content = "AFK protection off.",
					Duration = 2,
					Icon = "power-off",
				})
			end
		end,
	})

	Tabs.farm:Toggle({
		Title = "Auto-Reset When Bag Full",
		Flag = "Toggle_Auto_Reset_When_Bag_Full",
		Desc = "Resets you once your coin bag is full",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			autoResetBagFullOn = enabled

			if enabled then
				startAutoResetBagFull()
			else
				stopAutoResetBagFull()
			end
		end,
	})

	Tabs.farm:Toggle({
		Title = "Auto Claim Shells",
		Flag = "Toggle_Auto_Claim_Shells",
		Desc = "Claims the end-of-round reward popup for you",
		Type = "Toggle",
		Value = false,
		Callback = function(shellsOn)
			Hub.shellsOn = shellsOn

			if shellsOn then
				Hub.startShells()

				WindUI:Notify({
					Title = "Auto Claim Shells On!",
					Content = "Rewards claim themselves.",
					Duration = 2,
					Icon = "check",
				})
			else
				Hub.stopShells()

				WindUI:Notify({
					Title = "Auto Claim Shells Off!",
					Content = "Claim them yourself.",
					Duration = 2,
					Icon = "power-off",
				})
			end
		end,
	})

	Tabs.farm:Toggle({
		Title = "Fling Murderer When Done",
		Flag = "Toggle_Fling_Murderer_When_Done",
		Desc = "Yeets the murderer once your bag is full or the coins run out",
		Type = "Toggle",
		Value = false,
		Callback = function(flingWhenDone)
			Hub.flingWhenDone = flingWhenDone

			if flingWhenDone then
				Hub.flingDoneFired = false
			end
		end,
	})

	Tabs.farm:Toggle({
		Title = "Kill All When Bag Full",
		Flag = "Toggle_Kill_All_When_Bag_Full",
		Desc = "Stabs everyone once your bag fills up. Murderer only.",
		Type = "Toggle",
		Value = false,
		Callback = function(killWhenFull)
			Hub.killWhenFull = killWhenFull

			if killWhenFull then
				Hub.killFired = false
			end
		end,
	})

	antiAfkOn = true
	startAntiAfk()
	autoResetBagFullOn = true
	startAutoResetBagFull()
	Tabs.farm:Section({ Title = "Discord Webhook" })

	Hub.el.whUrl = Tabs.farm:Input({
		Title = "Webhook URL",
		Flag = "Input_Discord_Webhook",
		Desc = "Paste a Discord webhook and logging starts. Logs box opens, shell claims and round coins. Empty the box to stop.",
		Placeholder = "https://discord.com/api/webhooks/...",
		Callback = function(text)
			local whUrl = tostring(text or "")

			if whUrl ~= tostring(Hub.WH_URL or "") then
				Hub.saidHello = false
				Hub.whBreak = false
				Hub.whLastErr = nil
			end

			Hub.WH_URL = whUrl
		end,
	})

	Hub.el.whOn = Tabs.farm:Toggle({
		Title = "Start Sender",
		Flag = "Toggle_Discord_Sender",
		Desc = "Starts posting to the webhook above. Logs box opens, shell claims and the coins each round paid out.",
		Type = "Toggle",
		Value = false,
		Callback = function(whOn)
			Hub.whOn = whOn
			if not whOn then
				return
			end

			task.spawn(function()
				local v10, v11 = Hub.whHello()

				WindUI:Notify({
					Title = v10 and "Sender Started" or "Sender Failed",
					Content = v10 and "Posted the opening message to your webhook." or "Could not post: " .. tostring(v11) .. ".",
					Duration = 6,
					Icon = v10 and "check" or "x",
				})

				if not v10 then
					Hub.whOn = false
					Hub.setToggle(Hub.el.whOn, false)
				end
			end)
		end,
	})

	Tabs.farm:Section({ Title = "Auto Open Boxes" })
	Hub.el.box = {}

	for _, boxe in ipairs(Hub.BOXES) do
		local v10 = boxe[1]
		local v11 = boxe[2]
		local v12, v13 = Hub.boxPrice(v10)

		Hub.el.box[v10] = Tabs.farm:Toggle({
			Title = "Auto Open " .. v11,
			Flag = "Toggle_Box_" .. v10:gsub("%W", "_"),
			Desc = "Waits until you get " .. (v13 and Hub.comma(v13) or "?") .. " " .. Hub.curName(v12) .. ", then auto-opens the box for you!",
			Type = "Toggle",
			Value = false,
			Callback = function(enabled)
				Hub.boxOn[v10] = enabled

				if enabled then
					Hub.startBox(v10, v11)
				else
					Hub.stopBox(v10)
				end
			end,
		})

		local v14 = Hub.boxImage(v10)

		if v14 then
			pcall(function()
				Hub.el.box[v10]:SetImage(v14, 30)
			end)
		end

		if v10 == "Summer2026Box" then
			local elementFrame = Hub.el.box[v10] and Hub.el.box[v10].ElementFrame

			if typeof(elementFrame) == "Instance" then
				local uiGradient = elementFrame:FindFirstChildWhichIsA("UIGradient")

				if uiGradient then
					uiGradient:Destroy()
				end

				local uiGradient2 = Instance.new("UIGradient")
				uiGradient2.Color = ColorSequence.new(ICON.yellow, ICON.teal)
				uiGradient2.Parent = elementFrame
			end
		end
	end

	styleToggles(ICON.mono)

	Tabs.buttons:Toggle({
		Title = "Lock Buttons In Place",
		Flag = "Toggle_Lock_Buttons_In_Place",
		Desc = "Stops the on-screen buttons moving when you tap them.",
		Type = "Toggle",
		Value = false,
		Callback = function(locked)
			Hud.locked = locked
		end,
	})

	Hub.el.designDrop = Tabs.buttons:Dropdown({
		Title = "Button Design",
		Flag = "Dropdown_Button_Design",
		Desc = "Round Design is a circle with a ring that fills as the cooldown runs. Default Design puts a gauge along the bottom.",
		Multi = false,
		Value = "Default Design",
		Values = Hud.DESIGN_LIST,
		Callback = function(selected)
			Hud.setDesign(tostring(type(selected) == "table" and (selected[1] or selected.Value) or selected))
		end,
	})

	Hub.el.sizeSlider = Tabs.buttons:Slider({
		Title = "Button Size",
		Flag = "Slider_Button_Size",
		Desc = "Scales the on-screen buttons. 100 is normal.",
		Step = 1,
		Value = { Min = 50, Max = 200, Default = IS_MOBILE and 70 or 100 },
		Callback = function(value)
			local num = tonumber(value)
			local num2

			if num then
				num2 = num
			else
				num2 = type(value) == "table" and tonumber(value.Value)
			end

			Hub.hudScale = (num2 or IS_MOBILE and 70 or 100) / 100

			for _, v10 in next, Hud.parts, nil do
				if v10.scale then
					local tbl13 = { Scale = Hub.hudScale }
					TweenService:Create(v10.scale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), tbl13):Play()
				end
			end

			Hud.relayout()
		end,
	})

	Tabs.buttons:Section({ Title = "On-Screen Buttons" })

	Tabs.buttons:Toggle({
		Title = "Shoot Murderer",
		Flag = "Toggle_Shoot_Murderer",
		Desc = "Draggable on-screen button that shoots the murderer",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("Shoot", "SHOOT\nMURDERER", hudPositions.Shoot, HUDAccent.Shoot, HUDIcon.Shoot, shootMurderer)
			else
				Hud.destroy("Shoot")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Grab Gun",
		Flag = "Toggle_Grab_Gun",
		Desc = "Grabs the gun off the floor. It only drops when the sheriff dies.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("Grab", "GRAB\nGUN", hudPositions.Grab, HUDAccent.Grab, HUDIcon.Grab, grabGun)
			else
				Hud.destroy("Grab")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Throw Knife",
		Flag = "Toggle_Throw_Knife",
		Desc = "Throws your knife at the nearest player",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("Throw", "THROW\nKNIFE", hudPositions.Throw, HUDAccent.Throw, HUDIcon.Throw, throwKnife)
			else
				Hud.destroy("Throw")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Bomb Jump",
		Flag = "Toggle_Bomb_Jump",
		Desc = "Bomb jump, with the cooldown shown on the button",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("Bomb", "BOMB\nJUMP", hudPositions.Bomb, HUDAccent.Bomb, HUDIcon.Bomb, bombJump)
			else
				Hud.destroy("Bomb")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Wall Hop",
		Flag = "Toggle_Wall_Hop",
		Desc = "Climbs the wall you are standing against.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("WallHop", "WALL\nHOP", hudPositions.WallHop, HUDAccent.WallHop, HUDIcon.WallHop, wallHop)
			else
				Hud.destroy("WallHop")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Aimbot Button",
		Flag = "Toggle_Aimbot_Button",
		Desc = "Turns the aimbot on and off, and shows its state.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				local Aimbot, v10 = Hud.create("Aimbot", "AIMBOT\nOFF", hudPositions.Aimbot, HUDAccent.Aimbot, HUDIcon.Aimbot, function()
					Aimbot2.set(not Aimbot2.enabled)
				end)

				Aimbot2.label = v10
				Aimbot2.refreshLabel()
			else
				Hud.destroy("Aimbot")
				Aimbot2.label = nil
				Aimbot2.set(false)
			end
		end,
	})

	Hub.killSheriff = function()
		local sheriff = getSheriff()

		if not sheriff then
			WindUI:Notify({
				Title = "No Sheriff",
				Content = "Nobody is holding the gun right now.",
				Duration = 2,
				Icon = "x",
			})

			return
		end

		killPlayerByName(sheriff.Name)
	end

	Tabs.buttons:Section({ Title = "Extra Buttons" })

	Tabs.buttons:Toggle({
		Title = "Kill All Button  (Murderer Only)",
		Flag = "Toggle_Kill_All_Button",
		Desc = "Stabs every player at once. Murderer only.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("KillAll", "KILL ALL\nMURDER\nONLY", hudPositions.KillAll, HUDAccent.KillAll, HUDIcon.KillAll, killAll)
			else
				Hud.destroy("KillAll")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Kill Sheriff Button  (Murderer Only)",
		Flag = "Toggle_Kill_Sheriff_Button",
		Desc = "Stabs whoever is holding the gun. Murderer only.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("KillSheriff", "KILL\nSHERIFF", hudPositions.KillSheriff, HUDAccent.KillSheriff, HUDIcon.KillSheriff, Hub.killSheriff)
			else
				Hud.destroy("KillSheriff")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Free X-Ray Button",
		Flag = "Toggle_Xray_Button",
		Desc = "Unlocks the X-Ray perk for free.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("Xray", "FREE\nX-RAY", hudPositions.Xray, HUDAccent.Xray, HUDIcon.Xray, function()
					Hub.setXray(not Hub.xrayOn)
					Hud.setActive("Xray", Hub.xrayOn)
				end)

				Hud.setActive("Xray", Hub.xrayOn)
			else
				Hud.destroy("Xray")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Fly Button",
		Flag = "Toggle_Fly_Button",
		Desc = "On-screen button that turns Fly on and off. Same fly as the Player tab.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("Fly", "FLY", hudPositions.Fly, HUDAccent.Fly, HUDIcon.Fly, function()
					flyOn = not flyOn

					if flyOn then
						startFly()
					else
						stopFly()
					end

					Hud.setActive("Fly", flyOn)
					Hub.setToggle(Hub.el.fly, flyOn)
				end)

				Hud.setActive("Fly", flyOn)
			else
				Hud.destroy("Fly")
			end
		end,
	})

	Tabs.buttons:Toggle({
		Title = "Noclip Button",
		Flag = "Toggle_Noclip_Button",
		Desc = "Turns Noclip on and off - walk through walls.",
		Type = "Toggle",
		Value = true,
		Callback = function(enabled)
			if enabled then
				Hud.create("Noclip", "NOCLIP", hudPositions.Noclip, HUDAccent.Noclip, HUDIcon.Noclip, function()
					noclipOn = not noclipOn

					if noclipOn then
						startNoclip()
					else
						stopNoclip()
					end

					Hud.setActive("Noclip", noclipOn)
					Hub.setToggle(Hub.el.noclip, noclipOn)
				end)

				Hud.setActive("Noclip", noclipOn)
			else
				Hud.destroy("Noclip")
			end
		end,
	})

	Hub.BTN_GLYPH = {
		Toggle_Shoot_Murderer = "Shoot",
		Toggle_Grab_Gun = "Grab",
		Toggle_Throw_Knife = "Throw",
		Toggle_Bomb_Jump = "Bomb",
		Toggle_Wall_Hop = "WallHop",
		Toggle_Aimbot_Button = "Aimbot",
		Toggle_Kill_All_Button = "KillAll",
		Toggle_Kill_Sheriff_Button = "KillSheriff",
		Toggle_Xray_Button = "Xray",
		Toggle_Fly_Button = "Fly",
		Toggle_Noclip_Button = "Noclip",
	}

	task.spawn(function()
		for i = 1, 40 do
			if not (Hub.config and type(Hub.config.Elements) == "table") then
				task.wait(0.25)
				continue
			end
			break
		end

		local elements = Hub.config and Hub.config.Elements
		if type(elements) ~= "table" then
			return
		end

		for k, v10 in pairs(Hub.BTN_GLYPH) do
			local v11 = elements[k]
			local v12 = HUDIcon[v10]
			local v13 = v12 and ICONS[v12] or nil

			if v11 and v13 then
				pcall(function()
					v11:SetImage(v13, 28)
				end)
			end
		end
	end)

	Hud.create("Shoot", "SHOOT\nMURDERER", hudPositions.Shoot, HUDAccent.Shoot, HUDIcon.Shoot, shootMurderer)
	Hud.create("Grab", "GRAB\nGUN", hudPositions.Grab, HUDAccent.Grab, HUDIcon.Grab, grabGun)
	Hud.create("Throw", "THROW\nKNIFE", hudPositions.Throw, HUDAccent.Throw, HUDIcon.Throw, throwKnife)

	local Aimbot, v10 = Hud.create("Aimbot", "AIMBOT\nOFF", hudPositions.Aimbot, HUDAccent.Aimbot, HUDIcon.Aimbot, function()
		Aimbot2.set(not Aimbot2.enabled)
	end)

	Aimbot2.label = v10
	Aimbot2.refreshLabel()
	Hud.create("Bomb", "BOMB\nJUMP", hudPositions.Bomb, HUDAccent.Bomb, HUDIcon.Bomb, bombJump)
	Hud.create("WallHop", "WALL\nHOP", hudPositions.WallHop, HUDAccent.WallHop, HUDIcon.WallHop, wallHop)
	Hud.create("KillAll", "KILL ALL\nMURDER\nONLY", hudPositions.KillAll, HUDAccent.KillAll, HUDIcon.KillAll, killAll)
	Hud.create("KillSheriff", "KILL\nSHERIFF", hudPositions.KillSheriff, HUDAccent.KillSheriff, HUDIcon.KillSheriff, Hub.killSheriff)

	Hud.create("Xray", "FREE\nX-RAY", hudPositions.Xray, HUDAccent.Xray, HUDIcon.Xray, function()
		Hub.setXray(not Hub.xrayOn)
		Hud.setActive("Xray", Hub.xrayOn)
	end)

	Hud.create("Fly", "FLY", hudPositions.Fly, HUDAccent.Fly, HUDIcon.Fly, function()
		flyOn = not flyOn

		if flyOn then
			startFly()
		else
			stopFly()
		end

		Hud.setActive("Fly", flyOn)
		Hub.setToggle(Hub.el.fly, flyOn)
	end)

	Hud.create("Noclip", "NOCLIP", hudPositions.Noclip, HUDAccent.Noclip, HUDIcon.Noclip, function()
		noclipOn = not noclipOn

		if noclipOn then
			startNoclip()
		else
			stopNoclip()
		end

		Hud.setActive("Noclip", noclipOn)
		Hub.setToggle(Hub.el.noclip, noclipOn)
	end)

	Hud.relayout()

	task.spawn(function()
		RunService.RenderStepped:Wait()

		pcall(function()
			local main = Window.UIElements.Main
			local v11

			for k in next, Hud.guis, nil do
				local textButton = CoreGui:FindFirstChild("Chaos" .. k .. "Button")
				textButton = textButton and textButton:FindFirstChildWhichIsA("TextButton")

				if textButton then
					local n4 = textButton.AbsolutePosition.Y + textButton.AbsoluteSize.Y

					if not v11 or n4 > v11 then
						v11 = n4
					end
				end
			end

			if not v11 then
				return
			end
			local viewportSize = Workspace.CurrentCamera.ViewportSize
			local n4 = math.min(560, viewportSize.Y - 40)
			local n5 = main.AbsolutePosition.Y + main.AbsoluteSize.Y / 2
			local n6 = math.min(v11 + 12 + n4 / 2, viewportSize.Y - n4 / 2 - 8) - n5

			if n6 > 0 then
				local position = main.Position
				main.Position = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset + n6)
			end
		end)
	end)

	local function fn56()
		local v11 = BOMB_COOLDOWN
		if tick() - lastBombTime < v11 then
			return
		end
		lastBombTime = tick()

		if Hud then
			Hud.startCooldown("Bomb", BOMB_COOLDOWN, "BOMB\nJUMP")
		end
	end

	local function fn57()
		for _, v11 in ipairs(fakeBombConns) do
			pcall(function()
				v11:Disconnect()
			end)
		end

		fakeBombConns = {}

		local function fn58(arg)
			if not arg then
				return
			end
			local fakeBomb = arg:FindFirstChild("FakeBomb")

			if fakeBomb and fakeBomb:IsA("Tool") then
				table.insert(fakeBombConns, fakeBomb.Activated:Connect(fn56))
			end

			table.insert(fakeBombConns, arg.ChildAdded:Connect(function(child)
				if child.Name == "FakeBomb" and child:IsA("Tool") then
					table.insert(fakeBombConns, child.Activated:Connect(fn56))
				end
			end))
		end

		fn58(localPlayer:FindFirstChild("Backpack"))
		fn58(localPlayer.Character)
	end

	fn57()

	hudCharConn = localPlayer.CharacterAdded:Connect(function(character)
		character:WaitForChild("Humanoid")
		task.wait(0.5)
		fn57()
	end)

	styleToggles(ICON.mono)

	local function fn58()
		local Players_ = game:GetService("Players")
		local ReplicatedStorage_ = game:GetService("ReplicatedStorage")
		game:GetService("InsertService")
		local localPlayer2 = Players_.LocalPlayer

		pcall(function()
			if setthreadidentity then
				setthreadidentity(2)
			end
		end)

		if _G.__MM2Viz and _G.__MM2Viz.destroy then
			pcall(_G.__MM2Viz.destroy)
		end

		local mM2Viz = { conns = {} }
		_G.__MM2Viz = mM2Viz
		local EquipService = require(ReplicatedStorage_:WaitForChild("ClientServices"):WaitForChild("EquipService"))
		local Sync = require(ReplicatedStorage_:WaitForChild("Database"):WaitForChild("Sync"))
		local ProfileData = require(ReplicatedStorage_:WaitForChild("Modules"):WaitForChild("ProfileData"))
		local weapons = Sync.Weapons
		local inventoryDataChanged = ReplicatedStorage_:WaitForChild("Remotes"):WaitForChild("Inventory"):WaitForChild("InventoryDataChanged")

		local function fn59(arg)
			local ok, result = pcall(function()
				return game:HttpGet(arg, true)
			end)

			if ok and type(result) == "string" and #result > 0 then
				return result
			end
			local request_ = syn and syn.request or request or http_request or http and http.request
			if not request_ then
				return nil, tostring(result)
			end
			local ok2, result2 = pcall(request_, { Url = arg, Method = "GET" })
			if ok2 and type(result2) == "table" and type(result2.Body) == "string" and #result2.Body > 0 then
				return result2.Body
			end
			return nil, tostring(ok2 and result2 and result2.StatusCode or result2)
		end

		local lua = nil

		if isfile and readfile and isfile("ChaosHub/weapon.lua") then
			local ok, result = pcall(readfile, "ChaosHub/weapon.lua")

			if ok and type(result) == "string" and #result > 100000 then
				lua = result
			end
		end

		local flag16 = lua ~= nil
		local v11 = nil

		if not lua then
			lua, v11 = fn59("https://raw.githubusercontent.com/kroxn/visual/refs/heads/main/weapon.lua")
		end

		if not lua then
			error("[MM2Viz] could not fetch mesh data from " .. "https://raw.githubusercontent.com/kroxn/visual/refs/heads/main/weapon.lua" .. " -- " .. tostring(v11), 0)
		end

		local chunk, v12 = loadstring(lua .. "\nreturn MESHES_FULL")

		if not chunk and flag16 then
			lua = fn59("https://raw.githubusercontent.com/kroxn/visual/refs/heads/main/weapon.lua")
			chunk = lua and loadstring(lua .. "\nreturn MESHES_FULL")
			flag16 = false
			v12 = nil
		end

		if not chunk then
			error("[MM2Viz] mesh data failed to compile -- " .. tostring(v12), 0)
		end

		if not flag16 and writefile then
			pcall(function()
				if makefolder and isfolder and not isfolder("ChaosHub") then
					makefolder("ChaosHub")
				end

				writefile("ChaosHub/weapon.lua", lua)
			end)
		end

		local v13 = chunk()

		if type(v13) ~= "table" or next(v13) == nil then
			error("[MM2Viz] fetched file produced no MESHES_FULL table (is the URL the data file?)", 0)
		end

		local tbl13 = {}

		for k, v14 in pairs(v13) do
			tbl13[k] = v14
		end

		local sweetChroma = tbl13.SweetChroma

		if sweetChroma and sweetChroma.Model and not tbl13.Sweet then
			local fn60 = nil

			fn60 = function(arg)
				local tbl14 = { Class = arg.Class, Id = arg.Id, Name = arg.Name, Props = arg.Props, Tags = arg.Tags }

				if arg.Children then
					tbl14.Children = {}

					for _, child in ipairs(arg.Children) do
						if not (child.Class == "Decal" and child.Name == "Chroma") then
							tbl14.Children[#tbl14.Children + 1] = fn60(child)
						end
					end
				end

				return tbl14
			end

			local tbl14 = {}
			local v14 = pairs
			local meta = sweetChroma.Meta or {}

			for k, v15 in v14(meta) do
				tbl14[k] = v15
			end

			tbl14.Chroma = nil
			tbl13.Sweet = { Complete = false, Meta = tbl14, Model = fn60(sweetChroma.Model) }
		end

		local tbl14 = { Godly = true, Ancient = true }

		local function fn60(arg)
			local str = tostring(arg or "")
			return str == "" or str:match("^%?+$") ~= nil
		end

		local tbl15 = {}
		local n4 = 0

		for k, v14 in pairs(tbl13) do
			local v15 = weapons[k]

			if type(v15) == "table" and (v15.ItemType == "Knife" or v15.ItemType == "Gun") and tbl14[v15.Rarity] and not fn60(v15.ItemName) then
				tbl15[k] = v14
			else
				n4 += 1
			end
		end

		local v14 = tbl15
		local n5 = 0
		local n6 = 0

		for _, v15 in pairs(v14) do
			n5 += 1

			if v15.Model then
				n6 += 1
			end
		end

		local RunService_ = game:GetService("RunService")
		local CollectionService_ = game:GetService("CollectionService")

		local function fn61(arg)
			if type(arg) == "string" then
				return (arg:gsub("^%s+", ""):gsub("%s+$", ""))
			end
			return arg
		end

		local function fn62(arg, arg2, arg3)
			for k, v15 in pairs(arg2) do
				if not (arg3 and arg3[k]) then
					if k == "MeshId" or k == "TextureId" or k == "TextureID" or k == "Texture" then
						v15 = fn61(v15)
					end

					pcall(function()
						arg[k] = v15
					end)
				end
			end
		end

		local function createPart(arg)
			local v15 = fn61(arg.MeshId or "")
			local size = arg.Size or Vector3.one
			local v16 = nil

			pcall(function()
				v16 = game:GetService("InsertService"):CreateMeshPartAsync(v15, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Precise)
			end)

			if v16 then
				pcall(function()
					v16.Size = size
				end)

				return v16
			end

			local part = Instance.new("Part")
			part.Size = size
			local specialMesh = Instance.new("SpecialMesh")
			specialMesh.MeshType = Enum.MeshType.FileMesh

			pcall(function()
				specialMesh.MeshId = v15
			end)

			pcall(function()
				specialMesh.TextureId = fn61(arg.TextureID or "")
			end)

			specialMesh.Parent = part
			return part
		end

		local tbl16 = {}
		local color2 = Color3.fromRGB(255, 0, 0)
		local color3 = Color3.fromRGB(255, 255, 0)
		local color4 = Color3.fromRGB(0, 255, 0)
		local color5 = Color3.fromRGB(0, 255, 255)
		local color6 = Color3.fromRGB(0, 0, 255)
		local color7 = Color3.fromRGB
		tbl16[1] = color2
		tbl16[2] = color3
		tbl16[3] = color4
		tbl16[4] = color5
		tbl16[5] = color6

		do
			local values = table.pack(color7(255, 0, 255))
			table.move(values, 1, values.n, 6, tbl16)
		end

		local function fn63(arg)
			local n7 = #tbl16
			local n8 = arg % n7
			local n9 = math.floor(n8)
			return tbl16[n9 + 1]:Lerp(tbl16[(n9 + 1) % n7 + 1], n8 - n9)
		end

		local function fn64(arg, arg2)
			if arg2.Meta and arg2.Meta.Chroma == true then
				return true
			end
			return arg:sub(-6) == "Chroma"
		end

		local n7 = 1.8
		local texture = "rbxassetid://18363392181"

		local function fn65(instance)
			local tbl17 = {}
			local tbl18 = {}
			local tbl19 = {}
			local tbl20 = {}
			local flag17 = false

			for _, descendant in ipairs(instance:GetDescendants()) do
				local attribute = descendant:GetAttribute("MM2Chroma")

				if attribute then
					if attribute == "part" then
						tbl17[#tbl17 + 1] = descendant
						flag17 = true
					elseif attribute == "decal" and descendant:IsA("Decal") then
						pcall(function()
							descendant.Texture = texture
						end)

						tbl18[#tbl18 + 1] = descendant
						flag17 = true
					else
						flag17 = true

						if attribute == "fire" then
							tbl19[#tbl19 + 1] = descendant
						end
					end
				end
			end

			if not flag17 then
				for _, descendant in ipairs(instance:GetDescendants()) do
					if descendant:IsA("BasePart") and (descendant.Material == Enum.Material.Neon or descendant.Name:lower():find("light")) then
						tbl17[#tbl17 + 1] = descendant
					elseif descendant:IsA("Decal") and descendant.Name:lower():find("chroma") then
						tbl18[#tbl18 + 1] = descendant
					elseif descendant:IsA("Fire") then
						tbl19[#tbl19 + 1] = descendant
					end
				end

				if #tbl18 == 0 then
					tbl19[#tbl19 + 1] = instance
				end
			end

			local tbl21 = {}

			for _, v15 in ipairs(tbl19) do
				if v15:IsA("BasePart") then
					tbl21[v15] = true
				end
			end

			for _, v15 in ipairs(tbl17) do
				tbl21[v15] = nil
			end

			for _, descendant in ipairs(instance:GetDescendants()) do
				if descendant:IsA("SpecialMesh") and descendant.TextureId ~= "" and tbl21[descendant.Parent] then
					tbl20[#tbl20 + 1] = descendant
				end
			end

			if instance:IsA("Part") and tbl21[instance] then
				local specialMesh = instance:FindFirstChildWhichIsA("SpecialMesh")

				if specialMesh and specialMesh.TextureId ~= "" then
					tbl20[#tbl20 + 1] = specialMesh
				end
			end

			if #tbl17 == 0 and #tbl18 == 0 and #tbl19 == 0 and #tbl20 == 0 then
				return nil
			end

			return RunService_.Heartbeat:Connect(function()
				local now = os.clock()
				local v15 = fn63(now)

				for _, v16 in ipairs(tbl18) do
					v16.Color3 = v15
				end

				for _, v16 in ipairs(tbl20) do
					v16.VertexColor = Vector3.new(v15.R, v15.G, v15.B)
				end

				for _, v16 in ipairs(tbl19) do
					if v16:IsA("Fire") then
						v16.Color = v15
					elseif v16:IsA("BasePart") then
						v16.Color = v15
					end
				end

				local n8 = math.floor(now * n7)

				for i, v16 in ipairs(tbl17) do
					v16.Color = tbl16[(n8 + i - 1) % #tbl16 + 1]
				end
			end)
		end

		local tbl17 = {
			WeldConstraint = true,
			Weld = true,
			Motor6D = true,
			RigidConstraint = true,
			Bone = true,
			Snap = true,
			ManualWeld = true,
			Rotate = true,
			RotateP = true,
			RotateV = true,
		}

		local function fn66(arg, arg2)
			if not (arg and arg2.Tags) then
				return
			end

			for _, tag in ipairs(arg2.Tags) do
				local str = tag == "ChromaPart" and "part" or tag == "ChromaDecal" and "decal"
				local str2

				if str then
					str2 = str
				else
					str2 = tag == "ChromaFire" and "fire"
				end

				str2 = str2 or nil

				if str2 then
					pcall(function()
						arg:SetAttribute("MM2Chroma", str2)
					end)
				end
			end
		end

		local function fn67(arg)
			local class = arg.Class
			if tbl17[class] then
				return nil
			end
			local v15

			if class == "MeshPart" then
				v15 = createPart(arg.Props)
				fn62(v15, arg.Props, { MeshId = true, Size = true, RelCF = true, CanCollide = true })
			else
				local ok, result = pcall(Instance.new, class)
				if not ok or not result then
					return nil
				end
				v15 = result
				fn62(v15, arg.Props, { RelCF = true })
			end

			if arg.Name then
				pcall(function()
					v15.Name = arg.Name
				end)
			end

			fn66(v15, arg)
			return v15
		end

		local fn68 = nil

		fn68 = function(arg, parent, parent2, arg2, arg3, arg4)
			local v15 = ipairs
			local children = arg.Children or {}

			for _, child in v15(children) do
				local v16 = fn67(child)

				if v16 then
					arg2[child.Id] = v16

					if v16:IsA("BasePart") then
						v16.Anchored = false
						v16.CanCollide = false
						v16.CanQuery = false
						v16.CanTouch = false
						v16.Massless = true
						arg3[#arg3 + 1] = { inst = v16, relcf = child.Props.RelCF }
						v16.Parent = parent2
						fn68(child, v16, parent2, arg2, arg3, arg4)
					elseif v16:IsA("Attachment") then
						if child.Props.RelCF then
							pcall(function()
								v16.CFrame = child.Props.RelCF
							end)
						end

						v16.Parent = parent2
						fn68(child, v16, parent2, arg2, arg3, arg4)
					elseif v16:IsA("Beam") or v16:IsA("Trail") then
						v16.Parent = parent
						arg4[#arg4 + 1] = { inst = v16, a0 = child.Att0, a1 = child.Att1 }
						fn68(child, v16, parent2, arg2, arg3, arg4)
					else
						v16.Parent = parent
						fn68(child, v16, parent2, arg2, arg3, arg4)
					end
				else
					fn68(child, parent, parent2, arg2, arg3, arg4)
				end
			end
		end

		local function fn69(arg)
			local model = arg.Model
			if not model then
				return nil
			end
			local part

			if model.Class == "MeshPart" then
				part = createPart(model.Props)
				fn62(part, model.Props, { MeshId = true, Size = true, RelCF = true, CanCollide = true })
			else
				part = Instance.new("Part")
				fn62(part, model.Props, { RelCF = true, CanCollide = true })
			end

			if model.Name then
				pcall(function()
					part.Name = model.Name
				end)
			end

			fn66(part, model)
			part.Anchored = false
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.Massless = true
			local tbl18 = { [model.Id] = part }
			local tbl19 = {}
			local tbl20 = {}
			fn68(model, part, part, tbl18, tbl19, tbl20)

			for _, v15 in ipairs(tbl20) do
				if v15.a0 and tbl18[v15.a0] then
					pcall(function()
						v15.inst.Attachment0 = tbl18[v15.a0]
					end)
				end

				if v15.a1 and tbl18[v15.a1] then
					pcall(function()
						v15.inst.Attachment1 = tbl18[v15.a1]
					end)
				end
			end

			return { root = part, parts = tbl19 }
		end

		local function fn70(arg, cFrame)
			local root = arg.root

			pcall(function()
				root.CFrame = cFrame
			end)

			for _, part in ipairs(arg.parts) do
				if part.relcf then
					pcall(function()
						part.inst.CFrame = cFrame * part.relcf
					end)
				end

				local weldConstraint = Instance.new("WeldConstraint")
				weldConstraint.Part0 = part.inst
				weldConstraint.Part1 = root
				weldConstraint.Parent = part.inst
			end

			return root
		end

		local tbl18 = {
			ParticleEmitter = true,
			Fire = true,
			Smoke = true,
			Sparkles = true,
			PointLight = true,
			SpotLight = true,
			SurfaceLight = true,
		}

		local function fn71(arg)
			local v15 = nil
			local tbl19 = {}
			local tbl20 = {}
			local tbl21 = {}
			local v16 = ipairs
			local display = arg.Display or {}

			for _, v17 in v16(display) do
				if v17.Path == "(root)" then
					v15 = v17
				elseif v17.Class == "SpecialMesh" then
					tbl19[#tbl19 + 1] = v17
				elseif v17.Class == "Decal" or v17.Class == "Texture" then
					tbl20[#tbl20 + 1] = v17
				elseif tbl18[v17.Class] then
					tbl21[#tbl21 + 1] = v17
				end
			end

			if not v15 then
				return nil
			end
			local part

			if v15.Class == "MeshPart" then
				part = createPart(v15.Props)
				fn62(part, v15.Props, { MeshId = true, Size = true, CanCollide = true })
			else
				part = Instance.new("Part")
				part.Size = v15.Props.Size or Vector3.one
				fn62(part, v15.Props, { Size = true, CanCollide = true })

				for _, v17 in ipairs(tbl19) do
					local specialMesh = Instance.new("SpecialMesh")
					specialMesh.MeshType = Enum.MeshType.FileMesh
					fn62(specialMesh, v17.Props)
					specialMesh.Parent = part
				end
			end

			part.Anchored = false
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.Massless = true

			if v15.Name then
				pcall(function()
					part.Name = v15.Name
				end)
			end

			for _, v17 in ipairs(tbl20) do
				local decal = Instance.new("Decal")
				fn62(decal, v17.Props)

				if v17.Name then
					pcall(function()
						decal.Name = v17.Name
					end)
				end

				decal.Parent = part
			end

			for _, v17 in ipairs(tbl21) do
				local ok, result = pcall(Instance.new, v17.Class)

				if ok and result then
					fn62(result, v17.Props)

					if v17.Name then
						pcall(function()
							result.Name = v17.Name
						end)
					end

					result.Parent = part
				end
			end

			return { root = part, parts = {} }
		end

		local function fn72(arg)
			if arg.Model then
				return fn69(arg)
			end

			if arg.Display then
				return fn71(arg)
			end
			return nil
		end

		local function fn73(arg)
			if arg.Model then
				local model = arg.Model
				if model.Class == "MeshPart" then
					return fn61(model.Props.MeshId or "")
				end
				local v15 = ipairs
				local children = model.Children or {}

				for _, child in v15(children) do
					if child.Class == "SpecialMesh" then
						return fn61(child.Props.MeshId or "")
					end
				end

				return ""
			end

			local v15 = ipairs
			local display = arg.Display or {}

			for _, v16 in v15(display) do
				if v16.Path == "(root)" and v16.Class == "MeshPart" then
					return fn61(v16.Props.MeshId or "")
				end

				if v16.Class == "SpecialMesh" then
					return fn61(v16.Props.MeshId or "")
				end
			end

			return ""
		end

		local function fn74(instance)
			if not instance then
				return ""
			end

			if instance:IsA("MeshPart") then
				return fn61(instance.MeshId or "")
			end
			local specialMesh = instance:FindFirstChildWhichIsA("SpecialMesh", true)

			if specialMesh then
				specialMesh = fn61(specialMesh.MeshId or "")
			end

			return specialMesh or ""
		end

		local cframe = CFrame.identity
		local fn75 = nil

		fn75 = function(arg)
			local v15 = ipairs
			local children = arg.Children or {}

			for _, child in v15(children) do
				if child.Class == "Attachment" and child.Name == "CustomAttachment" and child.Props and child.Props.RelCF then
					return child.Props.RelCF
				end
				local v16 = fn75(child)
				if v16 then
					return v16
				end
			end

			return nil
		end

		local function fn76(arg)
			if arg.Model then
				return arg.Model.Props and arg.Model.Props.Size
			end
			local v15 = ipairs
			local display = arg.Display or {}

			for _, v16 in v15(display) do
				if v16.Path == "(root)" then
					return v16.Props and v16.Props.Size
				end
			end

			return nil
		end

		local function fn77(arg)
			if not arg then
				return nil
			end
			local tbl19 = { { arg.X, "X" }, { arg.Y, "Y" }, { arg.Z, "Z" } }

			table.sort(tbl19, function(arg2, arg3)
				return arg2[1] > arg3[1]
			end)

			return tbl19[1][2] .. tbl19[2][2] .. tbl19[3][2]
		end

		local tbl19 = {
			Gun_ZYX = CFrame.new(0.12991, -3e-05, 0.075, 1, 0, 0, 0, 0.70713, 0.70708, 0, -0.70708, 0.70713),
			Gun_ZXY = CFrame.new(0.12991, 0, 0.07501, 2e-05, -0.5, -0.86603, 1, -4e-05, 5e-05, -6e-05, -0.86603, 0.5),
			Gun_XYZ = CFrame.new(-0.22989, 0.09821, 0.1, 1e-05, 0.98481, -0.17362, -1e-05, 0.17362, 0.98481, 1, -1e-05, 1e-05),
			Knife_YXZ = CFrame.new(0, 0, 0, -0.0446, -0.00031, -0.99901, 0.03549, 0.99937, -0.00189, 0.99837, -0.03553, -0.04456),
			Knife_ZYX = CFrame.new(0.00151, -0.12701, -0.15448, -0.99867, 0.03727, 0.03568, -0.04098, -0.15276, -0.98741, -0.03135, -0.98756, 0.15409),
			Knife_ZXY = CFrame.new(0.00151, -0.12701, -0.15448, -0.99867, 0.03727, 0.03568, -0.04098, -0.15276, -0.98741, -0.03135, -0.98756, 0.15409),
		}

		local mM2VizLearned = _G.__MM2VizLearned or {}
		_G.__MM2VizLearned = mM2VizLearned
		local mM2VizOverride = _G.__MM2VizOverride or {}
		_G.__MM2VizOverride = mM2VizOverride
		local mM2VizOverrideGrip = _G.__MM2VizOverrideGrip or {}
		_G.__MM2VizOverrideGrip = mM2VizOverrideGrip

		local function fn78(arg)
			if not arg then
				return nil
			end
			return arg:FindFirstChild("CustomAttachment") or arg:FindFirstChildWhichIsA("Attachment")
		end

		local function fn79(arg)
			local v15 = fn74(arg)
			local v16 = fn78(arg)

			if v15 ~= "" and v16 then
				mM2VizLearned[v15] = v16.CFrame
			end
		end

		local function fn80(arg, arg2, arg3)
			if mM2VizOverride[arg] then
				return mM2VizOverride[arg]
			end

			if arg2.Model then
				return fn75(arg2.Model) or cframe
			end
			local v15 = fn73(arg2)
			if v15 ~= "" and mM2VizLearned[v15] then
				return mM2VizLearned[v15]
			end
			local v16 = fn77(fn76(arg2))
			return v16 and tbl19[(arg2.Meta and arg2.Meta.ItemType or arg3) .. "_" .. v16] or cframe
		end

		local function fn81(arg, arg2)
			local v15 = fn78(arg)
			return arg.CFrame * (v15 and v15.CFrame or cframe) * arg2:Inverse()
		end

		local function fn82(arg, instance)
			if instance:IsA("BasePart") or instance:IsA("Decal") then
				arg[#arg + 1] = { inst = instance, prop = "Transparency", val = instance.Transparency }

				pcall(function()
					instance.Transparency = 1
				end)
			elseif instance:IsA("ParticleEmitter") or instance:IsA("Trail") or instance:IsA("Beam") or instance:IsA("Fire") or instance:IsA("Smoke") or instance:IsA("Sparkles") then
				arg[#arg + 1] = { inst = instance, prop = "Enabled", val = instance.Enabled }

				pcall(function()
					instance.Enabled = false
				end)
			end
		end

		local function fn83(arg)
			for _, v15 in ipairs(arg) do
				pcall(function()
					v15.inst[v15.prop] = v15.val
				end)
			end
		end

		local function fn84(arg)
			local tbl20 = {}

			for _, v15 in ipairs(arg) do
				local inst = v15.inst
				local prop = v15.prop

				tbl20[#tbl20 + 1] = inst:GetPropertyChangedSignal(prop):Connect(function()
					if prop == "Enabled" then
						if inst.Enabled then
							inst.Enabled = false
						end
					elseif inst.Transparency ~= 1 then
						inst.Transparency = 1
					end
				end)
			end

			return tbl20
		end

		local function fn85(arg)
			local v15 = ipairs
			local tbl20 = arg or {}

			for _, v16 in v15(tbl20) do
				pcall(function()
					v16:Disconnect()
				end)
			end
		end

		local function fn86()
			return localPlayer2.Character
		end

		local function fn87(arg)
			local v15 = fn86()
			if not v15 then
				return nil
			end
			local v16 = v15:FindFirstChild("DisplayRef" .. arg)
			return v16 and v16.Value or nil
		end

		local function fn88(arg, arg2)
			local startTime = os.clock() + (arg2 or 1)

			while os.clock() < startTime do
				local v15 = fn87(arg)
				if v15 then
					return v15
				end
				task.wait(0.05)
			end

			return fn87(arg)
		end

		local tbl20 = {}
		local tbl21 = {}
		local tbl22 = {}
		local fn89 = nil

		local function fn90(arg, arg2)
			local weaponDisplays = workspace:FindFirstChild("WeaponDisplays")
			if not weaponDisplays then
				return
			end

			for _, child in ipairs(weaponDisplays:GetChildren()) do
				if child ~= arg2 and child:GetAttribute("MM2VizSlot") == arg then
					pcall(function()
						child:Destroy()
					end)
				end
			end
		end

		local function fn91(arg)
			fn90(arg)
			local v15 = tbl20[arg]
			if not v15 then
				return
			end

			if v15.chroma then
				pcall(function()
					v15.chroma:Disconnect()
				end)
			end

			if v15.overlay then
				pcall(function()
					v15.overlay:Destroy()
				end)
			end

			fn83(v15.hidden)
			tbl20[arg] = nil
		end

		local function fn92(arg, arg2)
			if tbl20[arg] and tbl21[arg] == arg2 and arg2 ~= nil then
				return
			end
			tbl22[arg] = (tbl22[arg] or 0) + 1
			local v15 = tbl22[arg]
			fn91(arg)
			local v16 = arg2 and v14[arg2]
			if not v16 then
				tbl21[arg] = arg2
				return
			end
			tbl21[arg] = arg2
			local v17 = fn87(arg) or fn88(arg, 1.5)
			if tbl22[arg] ~= v15 then
				return
			end

			if not v17 then
				if fn89 then
					fn89("No " .. arg .. " shown — equip a normal " .. arg .. " first.", Color3.fromRGB(240, 200, 120))
				end

				return
			end

			fn79(v17)
			if fn74(v17) == fn73(v16) and fn74(v17) ~= "" then
				return
			end
			local v18 = fn80(arg2, v16, arg)
			local tbl23 = {}
			fn82(tbl23, v17)

			for _, descendant in ipairs(v17:GetDescendants()) do
				fn82(tbl23, descendant)
			end

			local v19 = fn72(v16)

			if not v19 or not v19.root or tbl22[arg] ~= v15 or not v17.Parent then
				fn83(tbl23)

				if v19 and v19.root then
					v19.root:Destroy()
				end

				return
			end

			fn70(v19, fn81(v17, v18))
			local root = v19.root
			root:SetAttribute("MM2VizOverlay", true)
			root:SetAttribute("MM2VizSlot", arg)
			root.Parent = v17.Parent or v17
			local weldConstraint = Instance.new("WeldConstraint")
			weldConstraint.Part0 = root
			weldConstraint.Part1 = v17
			weldConstraint.Parent = root
			local v20 = fn64(arg2, v16) and fn65(root) or nil
			fn90(arg, root)
			tbl20[arg] = { overlay = root, hidden = tbl23, chroma = v20 }

			if fn89 then
				fn89("Showing: " .. arg2 .. " (" .. arg .. ")", Color3.fromRGB(150, 230, 170))
			end
		end

		local tbl23 = { X = Vector3.new(1, 0, 0), Y = Vector3.new(0, 1, 0), Z = Vector3.new(0, 0, 1) }

		local function fn93(arg)
			local tbl24 = { { arg.X, "X" }, { arg.Y, "Y" }, { arg.Z, "Z" } }

			table.sort(tbl24, function(arg2, arg3)
				return arg2[1] > arg3[1]
			end)

			return tbl24[1][2], tbl24[2][2], tbl24[3][2]
		end

		local tbl24 = {
			Gun = { Vector3.new(0, 0, 1), Vector3.new(0, 1, 0), Vector3.new(-1, 0, 0) },
			Knife = { Vector3.new(0, 1, 0), Vector3.new(0, 0, 1), Vector3.new(1, 0, 0) },
		}

		local tbl25 = {
			Harvester = CFrame.Angles(0, 0, -1.5707963267948966),
			Icepiercer = CFrame.Angles(0, 0, -1.5707963267948966),
		}

		local tbl26 = { Sweet = true, SweetChroma = true }
		local tbl27 = { Harvester = 0.5, Icepiercer = 0.5 }

		local function fn94(arg, arg2, arg3, arg4)
			if arg2 and tbl26[arg2] then
				return cframe
			end
			local v15 = fn76(arg3)
			local v16 = tbl24[arg4]
			if not (v15 and v16) then
				return cframe
			end
			local v17, v18, v19 = fn93(v15)
			local tbl28 = { [v17] = v16[1], [v18] = v16[2], [v19] = v16[3] }

			if tbl23[v17]:Cross(tbl23[v18]):Dot(tbl23[v19]) < 0 then
				tbl28[v19] = -tbl28[v19]
			end

			local x = tbl28.X
			local y = tbl28.Y
			local z = tbl28.Z
			local n8 = arg.Grip.Rotation * CFrame.fromMatrix(Vector3.new(), x, y, z)
			local v20 = arg2 and tbl25[arg2]

			if v20 then
				n8 *= v20
			end

			arg2 = arg2 and tbl27[arg2]

			if arg2 then
				n8 *= CFrame.new(tbl23[v17] * arg2)
			end

			return n8
		end

		local function fn95(arg, arg2)
			local v15 = fn76(arg2)
			if not v15 then
				return cframe
			end
			local v16, v17, v18 = fn93(v15)
			local v19, v20, v21 = fn93(arg)
			local tbl28 = { [v16] = tbl23[v19], [v17] = tbl23[v20], [v18] = tbl23[v21] }

			if tbl23[v16]:Cross(tbl23[v17]):Dot(tbl23[v18]) ~= tbl23[v19]:Cross(tbl23[v20]):Dot(tbl23[v21]) then
				tbl28[v18] = -tbl28[v18]
			end

			local x = tbl28.X
			local y = tbl28.Y
			local z = tbl28.Z
			return CFrame.fromMatrix(Vector3.new(), x, y, z)
		end

		local function fn96(arg)
			if not arg then
				return nil
			end
			return arg:match("^(.-)Chroma$") or arg:match("^Chroma(.+)$")
		end

		local function fn97(arg, arg2)
			local v15 = fn96(arg)
			local meta = v15 and v14[v15] and v14[v15].Meta or arg2.Meta
			if not meta then
				return nil
			end

			if meta.ItemID then
				return ("rbxthumb://type=Asset&w=150&h=150&id=%d"):format(meta.ItemID)
			end
			return meta.Image
		end

		local obj = setmetatable({}, { __mode = "k" })

		local function fn98(arg)
			local v15 = obj[arg]
			if v15 and v15.Parent then
				return v15
			end
			local playerGui = localPlayer2:FindFirstChild("PlayerGui")
			playerGui = playerGui and playerGui:FindFirstChild("BackpackUI")
			playerGui = playerGui and playerGui:FindFirstChild("BackpackFrame")
			if not playerGui then
				return nil
			end

			for _, child in ipairs(playerGui:GetChildren()) do
				local container = child:IsA("GuiObject") and child:FindFirstChild("Container")
				local nameLabel = container and container:FindFirstChild("NameLabel")

				if nameLabel and container:FindFirstChild("ToolIcon") then
					local name = child.Name
					local text = nameLabel.Text
					child.Name = name .. " "
					task.wait()
					local text2 = nameLabel.Text
					child.Name = name
					task.wait()
					nameLabel.Text = text
					if text2 == arg.Name then
						obj[arg] = container
						return container
					end
				end
			end

			return nil
		end

		local function fn99(arg, image)
			task.spawn(function()
				local v15 = fn98(arg)
				if not v15 then
					return
				end
				local toolIcon = v15:FindFirstChild("ToolIcon")

				if toolIcon then
					toolIcon.Image = image
				end

				local nameLabel = v15:FindFirstChild("NameLabel")

				if nameLabel then
					nameLabel.Text = image == "" and arg.Name or ""
				end
			end)
		end

		local function fn100(arg, textureId)
			if not textureId or textureId == "" then
				return nil
			end
			local textureId2 = arg.TextureId
			arg.TextureId = textureId
			fn99(arg, textureId)
			return textureId2
		end

		local function fn101(arg, textureId)
			if not textureId then
				return
			end

			pcall(function()
				arg.TextureId = textureId
			end)

			fn99(arg, textureId)
		end

		local tbl28 = {
			Harvester = "rbxassetid://7808472682",
			Icepiercer = "rbxassetid://7808472682",
			Raygun = "rbxassetid://92066070356304",
			RaygunChroma = "rbxassetid://92066070356304",
			Snowcannon = "rbxassetid://136161856273464",
			SnowcannonChroma = "rbxassetid://136161856273464",
			Gingerscope = "rbxassetid://74240492893421",
		}

		local mM2VizSounds = _G.__MM2VizSounds or {}
		_G.__MM2VizSounds = mM2VizSounds

		local function fn102()
			for _, player in ipairs(Players_:GetPlayers()) do
				for _, v15 in ipairs({ player.Character, player:FindFirstChild("Backpack") }) do
					local v16 = ipairs
					v15 = v15 and v15:GetChildren() or {}

					for _, v17 in v16(v15) do
						local attribute = v17:IsA("Tool") and v17:GetAttribute("ItemID")
						local handle = attribute and v17:FindFirstChild("Handle")
						handle = handle and handle:FindFirstChild("AltSound")

						if handle and handle:IsA("Sound") and handle.SoundId ~= "" and mM2VizSounds[attribute] ~= handle.SoundId then
							mM2VizSounds[attribute] = handle.SoundId
							print(("learned shot sound -- SHOT_SOUND[%q] = %q"):format(attribute, handle.SoundId))
						end
					end
				end
			end
		end

		local function fn103(arg, arg2)
			local v15 = tbl28[arg2] or mM2VizSounds[arg2]
			local handle = v15 and arg:FindFirstChild("Handle")
			handle = handle and handle:FindFirstChild("Gunshot")
			if not (handle and handle:IsA("Sound")) then
				return nil
			end
			local soundId = handle.SoundId
			handle.SoundId = v15
			return { sound = handle, old = soundId }
		end

		local function fn104(arg)
			if arg and arg.sound then
				pcall(function()
					arg.sound.SoundId = arg.old
				end)
			end
		end

		local tbl29 = {}

		local function fn105(arg)
			if arg:IsDescendantOf(localPlayer2) then
				return true
			end
			local v15 = fn86()
			return v15 ~= nil and arg:IsDescendantOf(v15)
		end

		local function fn106(arg, arg2)
			if tbl29[arg] then
				return
			end
			local handle = arg:FindFirstChild("Handle") or arg:WaitForChild("Handle", 5)
			if not handle then
				return
			end
			local v15 = ProfileData.Weapons.Equipped[arg2]
			local v16 = v15 and v14[v15]
			if not v16 then
				return
			end
			fn79(handle)
			local v17 = fn72(v16)
			if not v17 or not v17.root then
				return
			end
			local tbl30 = {}
			fn82(tbl30, handle)

			for _, descendant in ipairs(handle:GetDescendants()) do
				fn82(tbl30, descendant)
			end

			fn70(v17, handle.CFrame * (mM2VizOverrideGrip[v15] or fn94(arg, v15, v16, arg2)))
			local root = v17.root
			root.Parent = handle
			local weldConstraint = Instance.new("WeldConstraint")
			weldConstraint.Part0 = root
			weldConstraint.Part1 = handle
			weldConstraint.Parent = root
			local v18 = fn64(v15, v16) and fn65(root) or nil
			root:SetAttribute("MM2VizOverlay", true)

			tbl29[arg] = {
				overlay = root,
				hidden = tbl30,
				chroma = v18,
				icon = fn100(arg, fn97(v15, v16)),
				skin = v15,
				guards = fn84(tbl30),
				shot = fn103(arg, v15),
			}
		end

		local function fn107(arg)
			local tbl30 = {}
			local v15 = ipairs
			local v16 = CollectionService_
			local getTagged = v16.GetTagged
			local str = arg == "Gun" and "Weapon_Gun" or "Weapon_Knife"

			for _, v17 in v15(getTagged(v16, str)) do
				if fn105(v17) then
					tbl30[#tbl30 + 1] = v17
				end
			end

			return tbl30
		end

		local function fn108(arg)
			local v15 = tbl29[arg]
			if not v15 then
				return
			end

			if v15.chroma then
				pcall(function()
					v15.chroma:Disconnect()
				end)
			end

			if v15.overlay then
				pcall(function()
					v15.overlay:Destroy()
				end)
			end

			pcall(fn101, arg, v15.icon)
			fn104(v15.shot)
			fn85(v15.guards)
			fn83(v15.hidden)
			tbl29[arg] = nil
		end

		local mM2VizBaseline = _G.__MM2VizBaseline

		if not mM2VizBaseline then
			mM2VizBaseline = {}

			for k, v15 in pairs(ProfileData.Weapons.Owned) do
				mM2VizBaseline[k] = v15
			end

			_G.__MM2VizBaseline = mM2VizBaseline
		end

		local mM2VizBaselineEq = _G.__MM2VizBaselineEq

		if not mM2VizBaselineEq then
			mM2VizBaselineEq = { Knife = ProfileData.Weapons.Equipped.Knife, Gun = ProfileData.Weapons.Equipped.Gun }
			_G.__MM2VizBaselineEq = mM2VizBaselineEq
		end

		local function spawn(arg, arg2)
			local n8 = arg2 or 1
			local owned = ProfileData.Weapons.Owned
			owned[arg] = (owned[arg] or 0) + n8

			pcall(function()
				inventoryDataChanged:Fire("Weapons", arg, owned[arg])
			end)
		end

		local function despawnAll()
			local owned = ProfileData.Weapons.Owned
			local n8 = 0

			for k in pairs(v14) do
				local v15 = mM2VizBaseline[k]

				if owned[k] ~= v15 then
					owned[k] = v15

					pcall(function()
						inventoryDataChanged:Fire("Weapons", k, owned[k] or 0)
					end)

					n8 += 1
				end
			end

			for _, v15 in ipairs({ "Knife", "Gun" }) do
				local v16 = ProfileData.Weapons.Equipped[v15]

				if v16 and owned[v16] == nil then
					local str = mM2VizBaselineEq[v15]

					if not (str and owned[str]) then
						str = nil

						for k in pairs(owned) do
							local v17 = weapons[k]
							if type(v17) == "table" and v17.ItemType == v15 then
								str = k
								break
							end
						end
					end

					if not str then
						str = v15 == "Knife" and "DefaultKnife" or "DefaultGun"
					end

					ProfileData.Weapons.Equipped[v15] = str

					pcall(function()
						EquipService.EquippedChanged:Fire(v15, str)
					end)
				end
			end

			return n8
		end

		local list = {}

		for k in pairs(v14) do
			local v15 = weapons[k]

			list[#list + 1] = {
				key = k,
				name = type(v15) == "table" and v15.ItemName or k,
				type = type(v15) == "table" and v15.ItemType or "",
				rarity = type(v15) == "table" and v15.Rarity or "",
				chroma = fn64(k, v14[k]),
			}
		end

		table.sort(list, function(arg, arg2)
			if arg.type ~= arg2.type then
				return arg.type < arg2.type
			end

			if arg.rarity ~= arg2.rarity then
				return arg.rarity < arg2.rarity
			end
			return arg.name:lower() < arg2.name:lower()
		end)

		local v15 = nil
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "MM2Spawner"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.DisplayOrder = 999999

		pcall(function()
			screenGui.Parent = gethui and gethui() or game:GetService("CoreGui")
		end)

		if not screenGui.Parent then
			screenGui.Parent = localPlayer2:WaitForChild("PlayerGui")
		end

		mM2Viz.gui = screenGui
		local frame = Instance.new("Frame")
		frame.Size = UDim2.fromOffset(290, 420)
		frame.Position = UDim2.new(0, 20, 0.5, -210)
		frame.BackgroundColor3 = Color3.fromRGB(20, 20, 27)
		frame.BorderSizePixel = 0
		frame.Active = true
		frame.Draggable = true
		frame.Parent = screenGui
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
		local uiStroke = Instance.new("UIStroke", frame)
		uiStroke.Color = Color3.fromRGB(120, 90, 230)
		uiStroke.Thickness = 1.5
		local textButton = Instance.new("TextButton")
		textButton.Size = UDim2.new(0.5, -14, 0, 26)
		textButton.Position = UDim2.fromOffset(12, 10)
		textButton.BackgroundColor3 = Color3.fromRGB(60, 95, 70)
		textButton.BorderSizePixel = 0
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 12
		textButton.TextColor3 = Color3.fromRGB(200, 255, 215)
		textButton.Text = "Spawn all"
		textButton.Parent = frame
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 6)
		local textButton2 = Instance.new("TextButton")
		textButton2.Size = UDim2.new(0.5, -14, 0, 26)
		textButton2.Position = UDim2.new(0.5, 2, 0, 10)
		textButton2.BackgroundColor3 = Color3.fromRGB(95, 60, 70)
		textButton2.BorderSizePixel = 0
		textButton2.Font = Enum.Font.GothamBold
		textButton2.TextSize = 12
		textButton2.TextColor3 = Color3.fromRGB(255, 205, 215)
		textButton2.Text = "Despawn all"
		textButton2.Parent = frame
		Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 6)
		local scrollingFrame = Instance.new("ScrollingFrame")
		scrollingFrame.Size = UDim2.new(1, -20, 1, -56)
		scrollingFrame.Position = UDim2.fromOffset(10, 46)
		scrollingFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 19)
		scrollingFrame.BackgroundTransparency = 0.3
		scrollingFrame.BorderSizePixel = 0
		scrollingFrame.ScrollBarThickness = 6
		scrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(120, 90, 230)
		scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
		scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		scrollingFrame.Parent = frame
		Instance.new("UICorner", scrollingFrame).CornerRadius = UDim.new(0, 6)
		local uiListLayout = Instance.new("UIListLayout")
		uiListLayout.Padding = UDim.new(0, 2)
		uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		uiListLayout.Parent = scrollingFrame
		local uiPadding = Instance.new("UIPadding")
		uiPadding.PaddingTop = UDim.new(0, 3)
		uiPadding.PaddingBottom = UDim.new(0, 3)
		uiPadding.PaddingLeft = UDim.new(0, 3)
		uiPadding.PaddingRight = UDim.new(0, 3)
		uiPadding.Parent = scrollingFrame

		local function fn109()
		end

		local tbl30 = { Godly = Color3.fromRGB(255, 110, 190), Ancient = Color3.fromRGB(165, 95, 245) }
		local flag17 = false
		local tbl31 = {}

		local function fn110()
			if flag17 then
				return
			end
			flag17 = true

			task.spawn(function()
				for i, v16 in ipairs(list) do
					local textButton3 = Instance.new("TextButton")
					textButton3.Size = UDim2.new(1, -6, 0, 24)
					textButton3.BackgroundColor3 = v16.type == "Knife" and Color3.fromRGB(48, 44, 70) or Color3.fromRGB(44, 56, 72)
					textButton3.BackgroundTransparency = 0.25
					textButton3.Font = Enum.Font.Gotham
					textButton3.TextSize = 12
					textButton3.TextColor3 = Color3.fromRGB(235, 235, 245)
					textButton3.TextXAlignment = Enum.TextXAlignment.Left
					textButton3.TextTruncate = Enum.TextTruncate.AtEnd
					textButton3.Text = "  " .. v16.name .. (v16.chroma and "  [Chroma]" or "") .. "   -  " .. v16.rarity .. " " .. v16.type
					textButton3.LayoutOrder = i
					textButton3.Parent = scrollingFrame
					Instance.new("UICorner", textButton3).CornerRadius = UDim.new(0, 4)
					local uiStroke2 = Instance.new("UIStroke", textButton3)
					uiStroke2.Color = tbl30[v16.rarity] or Color3.fromRGB(90, 90, 110)
					uiStroke2.Thickness = 1.4
					uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local key = v16.key

					textButton3.MouseButton1Click:Connect(function()
						spawn(key, 1)
						fn109(key)
						local backgroundColor3 = textButton3.BackgroundColor3
						textButton3.BackgroundColor3 = Color3.fromRGB(0, 150, 100)

						task.delay(0.18, function()
							if textButton3.Parent then
								textButton3.BackgroundColor3 = backgroundColor3
							end
						end)
					end)

					tbl31[#tbl31 + 1] = { btn = textButton3, hay = (v16.key .. " " .. v16.name):lower() }

					if i % 60 == 0 then
						task.wait()
					end
				end
			end)
		end

		fn110()

		textButton.MouseButton1Click:Connect(function()
			if textButton.Text ~= "Spawn all" then
				return
			end
			textButton.Text = "..."

			task.spawn(function()
				for i, v16 in ipairs(list) do
					spawn(v16.key, 1)

					if i % 25 == 0 then
						task.wait()
					end
				end

				textButton.Text = "Spawn all"
			end)
		end)

		textButton2.MouseButton1Click:Connect(function()
			if textButton2.Text ~= "Despawn all" then
				return
			end
			textButton2.Text = "..."

			task.spawn(function()
				despawnAll()
				textButton2.Text = "Despawn all"
			end)
		end)

		fn89 = function(text, textColor3)
			if v15 then
				v15.Text = text
				v15.TextColor3 = textColor3 or Color3.fromRGB(190, 190, 205)
			end
		end

		local tbl32 = { Knife = nil, Gun = nil }

		pcall(function()
			tbl32.Knife = ProfileData.Weapons.Equipped.Knife
			tbl32.Gun = ProfileData.Weapons.Equipped.Gun
		end)

		task.spawn(function()
			for _, v16 in ipairs({ "Knife", "Gun" }) do
				local v17 = ProfileData.Weapons.Equipped[v16]

				if v17 then
					task.spawn(function()
						fn92(v16, v17)
					end)
				end
			end

			while _G.__MM2Viz == mM2Viz do
				for _, v16 in ipairs({ "Knife", "Gun" }) do
					local v17 = nil

					pcall(function()
						v17 = ProfileData.Weapons.Equipped[v16]
					end)

					if v17 ~= tbl32[v16] then
						tbl32[v16] = v17
						local v18 = v17

						task.spawn(function()
							fn92(v16, v18)
						end)

						for _, v19 in ipairs(fn107(v16)) do
							task.spawn(function()
								fn108(v19)
								fn106(v19, v16)
							end)
						end
					end
				end

				task.wait(0.1)
			end
		end)

		local connection6 = EquipService.EquippedChanged.Event:Connect(function(arg, arg2)
			if arg == "Knife" or arg == "Gun" then
				tbl32[arg] = arg2

				task.spawn(function()
					fn92(arg, arg2)
				end)
			end
		end)

		table.insert(mM2Viz.conns, connection6)

		local function fn111(arg)
			local connection7 = arg.ChildAdded:Connect(function(child)
				local name = child.Name

				if name == "DisplayRefKnife" or name == "DisplayRefGun" then
					local str = name == "DisplayRefKnife" and "Knife" or "Gun"

					task.delay(0.2, function()
						local v16 = tbl20[str] and tbl21[str]

						if v16 then
							tbl20[str] = nil
							fn92(str, v16)
						end
					end)
				end
			end)

			table.insert(mM2Viz.conns, connection7)
		end

		if fn86() then
			local v16 = fn86()
			fn111(v16)
		end

		local connection7 = localPlayer2.CharacterAdded:Connect(function(character)
			for _, v16 in ipairs({ "Knife", "Gun" }) do
				local v17 = tbl20[v16]

				if v17 and v17.overlay then
					pcall(function()
						v17.overlay:Destroy()
					end)
				end
			end

			tbl20 = {}
			fn111(character)

			task.delay(1, function()
				for _, v16 in ipairs({ "Knife", "Gun" }) do
					if tbl21[v16] then
						fn92(v16, tbl21[v16])
					end
				end
			end)
		end)

		table.insert(mM2Viz.conns, connection7)

		for _, v16 in ipairs({ "Weapon_Knife", "Weapon_Gun" }) do
			local str = v16 == "Weapon_Gun" and "Gun" or "Knife"

			for _, v17 in ipairs(CollectionService_:GetTagged(v16)) do
				if fn105(v17) then
					task.spawn(function()
						fn106(v17, str)
					end)
				end
			end

			table.insert(mM2Viz.conns, CollectionService_:GetInstanceAddedSignal(v16):Connect(function(arg)
				if fn105(arg) then
					task.spawn(function()
						fn106(arg, str)
					end)
				end
			end))

			table.insert(mM2Viz.conns, CollectionService_:GetInstanceRemovedSignal(v16):Connect(function(arg)
				fn108(arg)
			end))
		end

		local function fn112(arg)
			local knifeVisual = arg:WaitForChild("KnifeVisual", 5)
			if not knifeVisual then
				return
			end
			local v16 = nil

			for _, descendant in ipairs(knifeVisual:GetDescendants()) do
				if descendant:GetAttribute("MM2VizOverlay") then
					v16 = descendant
					break
				else
					v16 = nil
				end
			end

			if not v16 then
				return
			end
			local tbl33 = {}
			fn82(tbl33, knifeVisual)

			for _, descendant in ipairs(knifeVisual:GetDescendants()) do
				if descendant ~= v16 and not descendant:IsDescendantOf(v16) then
					fn82(tbl33, descendant)
				end
			end
		end

		table.insert(mM2Viz.conns, CollectionService_:GetInstanceAddedSignal("ThrowingKnife"):Connect(function(arg)
			task.spawn(fn112, arg)
		end))

		local tbl33 = {}

		local function fn113()
			local v16 = fn86()

			for _, v17 in ipairs(CollectionService_:GetTagged("Weapon_Knife")) do
				if v17:IsDescendantOf(localPlayer2) or v16 and v17:IsDescendantOf(v16) then
					return true
				end
			end

			return false
		end

		local function fn114(arg)
			local v16 = tbl33[arg]
			if not v16 then
				return
			end
			tbl33[arg] = nil

			if v16.chroma then
				pcall(function()
					v16.chroma:Disconnect()
				end)
			end

			fn85(v16.guards)

			if v16.overlay then
				pcall(function()
					v16.overlay:Destroy()
				end)
			end
		end

		local function fn115(parent)
			if tbl33[parent] or not fn113() then
				return
			end
			local knife = ProfileData.Weapons.Equipped.Knife
			local v16 = knife and v14[knife]
			if not v16 then
				return
			end
			tbl33[parent] = {}
			local v17 = fn72(v16)

			if not v17 or not v17.root or not parent.Parent then
				if v17 and v17.root then
					v17.root:Destroy()
				end

				tbl33[parent] = nil
				return
			end

			local tbl34 = {}
			fn82(tbl34, parent)

			for _, descendant in ipairs(parent:GetDescendants()) do
				fn82(tbl34, descendant)
			end

			fn70(v17, parent.CFrame * fn95(parent.Size, v16))
			local root = v17.root
			root.Parent = parent
			local weldConstraint = Instance.new("WeldConstraint")
			weldConstraint.Part0 = root
			weldConstraint.Part1 = parent
			weldConstraint.Parent = root
			tbl33[parent] = { overlay = root, chroma = fn64(knife, v16) and fn65(root) or nil, guards = fn84(tbl34) }

			parent.Destroying:Once(function()
				fn114(parent)
			end)
		end

		local function fn116(child)
			if child:IsA("BasePart") and child.Name == "StuckKnife" then
				task.spawn(fn115, child)
			end
		end

		for _, child in ipairs(workspace:GetChildren()) do
			fn116(child)
		end

		table.insert(mM2Viz.conns, workspace.ChildAdded:Connect(fn116))

		task.spawn(function()
			while _G.__MM2Viz == mM2Viz do
				pcall(fn102)
				task.wait(2)
			end
		end)

		mM2Viz.tune = function(arg, arg2, arg3, arg4)
			local v16 = tbl21[arg]
			local v17 = v16 and v14[v16]
			if not v17 then
				warn("nothing applied on " .. tostring(arg))
				return
			end
			local n8 = (mM2VizOverride[v16] or fn80(v16, v17, arg)) * CFrame.Angles(arg2 or 0, arg3 or 0, arg4 or 0)
			mM2VizOverride[v16] = n8
			local tbl34 = { n8:GetComponents() }

			for i, v18 in ipairs(tbl34) do
				tbl34[i] = string.format("%.5f", v18)
			end

			print(("OVERRIDE[%q] = CFrame.new(%s)"):format(v16, table.concat(tbl34, ", ")))

			task.spawn(function()
				tbl21[arg] = nil
				fn92(arg, v16)
			end)
		end

		mM2Viz.tuneGrip = function(arg, arg2, arg3, arg4)
			local v16 = nil

			for k in pairs(tbl29) do
				if (CollectionService_:HasTag(k, "Weapon_Gun") and "Gun" or "Knife") == arg then
					v16 = k
				end
			end

			local v17 = v16 and tbl29[v16]
			local v18 = v17 and v14[v17.skin]
			if not v18 then
				warn("not holding a " .. tostring(arg))
				return
			end
			local n8 = (mM2VizOverrideGrip[v17.skin] or fn94(v16, v17.skin, v18, arg)) * CFrame.Angles(arg2 or 0, arg3 or 0, arg4 or 0)
			mM2VizOverrideGrip[v17.skin] = n8
			local tbl34 = { n8:GetComponents() }

			for i, v19 in ipairs(tbl34) do
				tbl34[i] = string.format("%.5f", v19)
			end

			print(("OVERRIDE_GRIP[%q] = CFrame.new(%s)"):format(v17.skin, table.concat(tbl34, ", ")))

			task.spawn(function()
				fn108(v16)
				fn106(v16, arg)
			end)
		end

		mM2Viz.nudge = function(arg, arg2)
			local v16 = nil

			for k in pairs(tbl29) do
				if (CollectionService_:HasTag(k, "Weapon_Gun") and "Gun" or "Knife") == arg then
					v16 = k
				end
			end

			local v17 = v16 and tbl29[v16]
			if not v17 then
				warn("not holding a " .. tostring(arg))
				return
			end
			tbl27[v17.skin] = (tbl27[v17.skin] or 0) + (arg2 or 0)
			print(("GRIP_NUDGE[%q] = %.2f"):format(v17.skin, tbl27[v17.skin]))

			task.spawn(function()
				fn108(v16)
				fn106(v16, arg)
			end)
		end

		mM2Viz.spawn = spawn
		mM2Viz.despawnAll = despawnAll
		mM2Viz.list = list

		mM2Viz.icon = function(arg)
			local v16 = v14[arg]
			return v16 and fn97(arg, v16) or nil
		end

		mM2Viz.destroy = function()
			for _, conn in ipairs(mM2Viz.conns) do
				pcall(function()
					conn:Disconnect()
				end)
			end

			for k in pairs(tbl20) do
				pcall(fn91, k)
			end

			for k in pairs(tbl29) do
				pcall(fn108, k)
			end

			for k in pairs(tbl33) do
				pcall(fn114, k)
			end

			if mM2Viz.gui then
				pcall(function()
					mM2Viz.gui:Destroy()
				end)
			end
		end

		fn89(("Ready — %d weapons (%d full). Spawn + equip; works in-round too."):format(n5, n6))
		return _G.__MM2Viz
	end

	Tabs.skins:Paragraph({
		Title = "Visual Skin Changer — ONLY YOU CAN SEE THIS!",
		Desc = "Beta - expect the odd bug while holding items. Report them in the Chaos server.",
	})

	local v11 = nil
	local weapons = nil

	Tabs.skins:Button({
		Title = "Spawn all visual skins",
		Callback = function()
			if not v11 then
				WindUI:Notify({
					Title = "Skins",
					Content = "Still loading, try again in a second.",
					Duration = 2,
					Icon = "loader",
				})

				return
			end

			task.spawn(function()
				for _, v12 in ipairs(v11.list) do
					pcall(v11.spawn, v12.key, 1)
				end

				WindUI:Notify({ Title = "Skins", Content = ("Spawned %d skins."):format(#v11.list), Duration = 2, Icon = "check" })
			end)
		end,
	})

	Tabs.skins:Button({
		Title = "Despawn all visual skins",
		Callback = function()
			if not v11 then
				return
			end
			pcall(v11.despawnAll)
			WindUI:Notify({ Title = "Skins", Content = "Despawned.", Duration = 2, Icon = "check" })
		end,
	})

	local color2 = Color3.fromRGB
	tintButtonByText("Spawn all visual skins", Color3.fromHex("#D9D9E0"), 0.25, color2(24, 24, 27))
	local color3 = Color3.fromRGB
	tintButtonByText("Despawn all visual skins", Color3.fromHex("#2A2A32"), 0.25, color3(228, 228, 236))
	local v12 = Tabs.skins:Paragraph({ Title = "Skins", Desc = "Loading…" })
	local tbl13 = {}

	local function fn59()
		local paragraphContainer = getParagraphContainer(v12)
		if not paragraphContainer then
			warn("[CHAOS] couldn't reach the Paragraph container - skin grid skipped")
			return
		end
		local frame = Instance.new("Frame")
		frame.Name = "ChaosSkinSearch"
		frame.LayoutOrder = -1
		frame.Size = UDim2.new(1, 0, 0, 30)
		frame.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
		frame.BackgroundTransparency = 0.25
		frame.BorderSizePixel = 0
		frame.Parent = paragraphContainer
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
		local textBox = Instance.new("TextBox")
		textBox.BackgroundTransparency = 1
		textBox.Size = UDim2.new(1, -18, 1, 0)
		textBox.Position = UDim2.fromOffset(9, 0)
		textBox.Font = Enum.Font.Gotham
		textBox.TextSize = 12
		textBox.TextXAlignment = Enum.TextXAlignment.Left
		textBox.TextColor3 = Color3.fromRGB(230, 230, 240)
		textBox.PlaceholderText = "Search skins..."
		textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 135)
		textBox.ClearTextOnFocus = false
		textBox.Text = ""
		textBox.Parent = frame
		local frame2 = Instance.new("Frame")
		frame2.Name = "ChaosSkinGrid"
		frame2.LayoutOrder = 0
		frame2.BackgroundTransparency = 1
		frame2.Parent = paragraphContainer
		local uiGridLayout = Instance.new("UIGridLayout")
		uiGridLayout.CellSize = UDim2.fromOffset(84, 84)
		uiGridLayout.CellPadding = UDim2.fromOffset(6, 6)
		uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
		uiGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		uiGridLayout.Parent = frame2

		local function fn60()
			frame2.Size = UDim2.new(1, 0, 0, uiGridLayout.AbsoluteContentSize.Y)
		end

		uiGridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fn60)
		fn60()
		local clone = nil

		pcall(function()
			local playerGui = localPlayer:FindFirstChild("PlayerGui")
			if not playerGui then
				return
			end

			for _, descendant in ipairs(playerGui:GetDescendants()) do
				if descendant:IsA("Frame") and descendant.Name == "Chroma" and descendant:FindFirstChild("BG") then
					clone = descendant:Clone()
					break
				end
			end
		end)

		local tbl14 = { Godly = Color3.fromRGB(255, 110, 190), Ancient = Color3.fromRGB(165, 95, 245) }

		local function fn61(arg)
			local v14 = weapons and weapons[arg]

			if v14 then
				local image = type(v14.Image) == "string" and v14.Image or nil
				local pos

				if image then
					pos = image:find("rbxassetid") or image:find("rbxthumb")
				else
					pos = image
				end

				if pos then
					return image
				end

				if image then
					local match = image:match("[Aa]sset[Ii][Dd]=(%d+)") or image:match("[?&]id=(%d+)")
					if match then
						return "rbxthumb://type=Asset&w=150&h=150&id=" .. match
					end
				end

				if tonumber(v14.ItemID) then
					return ("rbxthumb://type=Asset&w=150&h=150&id=%s"):format(tostring(v14.ItemID))
				end
			end

			return v11.icon(arg) or ""
		end

		local tbl15 = { Ancient = 1, Godly = 2 }
		local tbl16 = {}

		for _, v14 in ipairs(v11.list) do
			tbl16[#tbl16 + 1] = v14
		end

		table.sort(tbl16, function(arg, arg2)
			local n4 = tbl15[arg.rarity] or 3
			local n5 = tbl15[arg2.rarity] or 3
			if n4 ~= n5 then
				return n4 < n5
			end
			return arg.name:lower() < arg2.name:lower()
		end)

		for i, v14 in ipairs(tbl16) do
			local textButton = Instance.new("TextButton")
			textButton.Name = v14.key
			textButton.LayoutOrder = i
			textButton.Text = ""
			textButton.AutoButtonColor = false
			textButton.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
			textButton.BackgroundTransparency = 0.25
			textButton.BorderSizePixel = 0
			textButton.Parent = frame2
			Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 10)
			local uiStroke = Instance.new("UIStroke")
			uiStroke.Thickness = 1.5
			uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStroke.Color = tbl14[v14.rarity] or Color3.fromRGB(255, 255, 255)
			uiStroke.Transparency = 0.55
			uiStroke.Parent = textButton
			local imageLabel = Instance.new("ImageLabel")
			imageLabel.BackgroundTransparency = 1
			imageLabel.AnchorPoint = Vector2.new(0.5, 0)
			imageLabel.Position = UDim2.new(0.5, 0, 0, 5)
			imageLabel.Size = UDim2.fromOffset(56, 56)
			imageLabel.Image = fn61(v14.key)
			imageLabel.ScaleType = Enum.ScaleType.Fit
			imageLabel.Parent = textButton
			local textLabel = Instance.new("TextLabel")
			textLabel.BackgroundTransparency = 1
			textLabel.AnchorPoint = Vector2.new(0.5, 1)
			textLabel.Position = UDim2.new(0.5, 0, 1, -4)
			textLabel.Size = UDim2.new(1, -6, 0, 18)
			textLabel.Font = Enum.Font.GothamBold
			textLabel.TextSize = 10
			textLabel.TextWrapped = true
			textLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
			textLabel.Text = v14.name
			textLabel.Parent = textButton

			if v14.chroma then
				local clone2

				if clone then
					clone2 = clone:Clone()
					clone2.Visible = true
					clone2.AnchorPoint = Vector2.new(0, 1)
					clone2.Position = UDim2.new(0, 3, 0, 61)
					clone2.Size = UDim2.fromOffset(36, 11)
					local tagName = clone2:FindFirstChild("TagName")

					if tagName and tagName:IsA("TextLabel") then
						tagName.TextSize = 9
					end
				else
					clone2 = Instance.new("TextLabel")
					clone2.BackgroundTransparency = 0.3
					clone2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					clone2.AnchorPoint = Vector2.new(0, 1)
					clone2.Position = UDim2.new(0, 3, 0, 61)
					clone2.Size = UDim2.fromOffset(36, 11)
					clone2.Font = Enum.Font.SourceSansBold
					clone2.TextSize = 9
					clone2.TextColor3 = Color3.fromRGB(255, 255, 255)
					clone2.Text = "Chroma"
					Instance.new("UICorner", clone2).CornerRadius = UDim.new(0, 4)
				end

				clone2.Name = "ChromaTag"
				clone2.ZIndex = 5

				for _, descendant in ipairs(clone2:GetDescendants()) do
					if descendant:IsA("GuiObject") then
						descendant.ZIndex = 5
					end
				end

				clone2.Parent = textButton
			end

			textButton.MouseButton1Click:Connect(function()
				local ok = pcall(v11.spawn, v14.key, 1)

				WindUI:Notify({
					Title = ok and "Spawned" or "Failed",
					Content = ok and v14.name .. " — equip it from your inventory." or "Couldn't spawn " .. v14.name,
					Duration = 2,
					Icon = ok and "check" or "x",
				})
			end)

			tbl13[#tbl13 + 1] = { tile = textButton, search = v14.name:lower() }
		end

		textBox:GetPropertyChangedSignal("Text"):Connect(function()
			local str = textBox.Text:lower()

			for _, v14 in ipairs(tbl13) do
				v14.tile.Visible = str == "" or v14.search:find(str, 1, true) ~= nil
			end
		end)

		v12:SetDesc(("%d skins — click one to add it, then equip it normally."):format(#v11.list))

		task.spawn(function()
			local tbl17 = {}

			for _, v14 in ipairs(tbl13) do
				local imageLabel = v14.tile:FindFirstChildWhichIsA("ImageLabel")

				if imageLabel then
					tbl17[#tbl17 + 1] = imageLabel
				end
			end

			pcall(function()
				game:GetService("ContentProvider"):PreloadAsync(tbl17)
			end)
		end)
	end

	task.spawn(function()
		local v13 = getthreadidentity and getthreadidentity() or nil
		local ok, result = pcall(fn58)

		pcall(function()
			weapons = require(game:GetService("ReplicatedStorage").Database.Sync).Weapons
		end)

		if v13 and setthreadidentity then
			pcall(setthreadidentity, v13)
		end

		if not ok or not result then
			pcall(function()
				v12:SetDesc("Couldn't load skins: " .. tostring(result):sub(1, 120))
			end)

			return
		end

		v11 = result

		pcall(function()
			if v11.gui then
				v11.gui.Enabled = false
			end
		end)

		fn59()
	end)

	Tabs.combat:Section({ Title = "Misc" })

	Tabs.combat:Toggle({
		Title = "Auto Grab Gun",
		Flag = "Toggle_Auto_Grab_Gun",
		Desc = "Picks up the dropped gun for you.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			if enabled then
				startAutoGrabGun()
			else
				stopAutoGrabGun()
			end
		end,
	})

	Tabs.combat:Toggle({
		Title = "Wall Check",
		Flag = "Toggle_Wall_Check",
		Desc = "Only act when you can actually see the target. Covers Silent Aim, Triggerbot and the on-screen buttons.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			wallCheckOn = enabled
		end,
	})

	Hub.gunEls = {}
	Hub.knifeEls = {}
	Tabs.combat:Section({ Title = "Sheriff — you have the gun" })

	Hub.el.silentaim = Tabs.combat:Toggle({
		Title = "Silent Aim",
		Flag = "Toggle_Silent_Aim",
		Desc = "Bends your shots to the murderer when you click. Needs the gun, and the aimbot turns it on too.",
		Type = "Toggle",
		Value = false,
		Callback = function(aimOn)
			SilentAim.aimOn = aimOn

			if aimOn then
				enableSilentAim()
			else
				disableSilentAim()
			end
		end,
	})

	Hub.gunEls[#Hub.gunEls + 1] = Hub.el.silentaim

	Hub.gunEls[#Hub.gunEls + 1] = Tabs.combat:Toggle({
		Title = "Triggerbot",
		Flag = "Toggle_Triggerbot",
		Desc = "Fires by itself when the murderer crosses your crosshair. Sheriff only.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Triggerbot.enabled = enabled

			if enabled then
				Triggerbot.start()
			else
				Triggerbot.stop()
			end
		end,
	})

	Tabs.combat:Section({ Title = "Murderer — you have the knife" })
	local n4 = 0

	UserInputService.InputBegan:Connect(function()
		n4 = os.clock()
	end)

	local function fn60()
		return os.clock() - n4 < 1
	end

	KnifeHitbox.on = true
	KnifeHitbox.start()

	Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Slider({
		Title = "Change Knife Hitbox  (OP!)",
		Flag = "Slider_Change_Knife_Hitbox",
		Desc = "Change the size of your Knife! (1 is default hitbox)",
		Step = 1,
		Value = { Min = 1, Max = 200, Default = 1 },
		Callback = function(value)
			local num = tonumber(value) or type(value) == "table" and tonumber(value.Value)

			if num then
				KnifeHitbox.setMult(num)
			end
		end,
	})

	Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Toggle({
		Title = "Show Hitbox",
		Flag = "Toggle_Show_Hitbox",
		Desc = "Draws the reach as a sphere.",
		Type = "Toggle",
		Value = false,
		Callback = function(show)
			if not fn60() then
				return
			end
			KnifeHitbox.show = show

			if show then
				KnifeHitbox.showBall()
			else
				KnifeHitbox.hideBall()
			end
		end,
	})

	Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Toggle({
		Title = "Silent Throw",
		Flag = "Toggle_Silent_Throw",
		Desc = "Right click throws the knife at the nearest player. Murderer only.",
		Type = "Toggle",
		Value = false,
		Callback = function(on)
			SilentThrow.on = on

			if on then
				SilentThrow.start()
			else
				SilentThrow.stop()
			end
		end,
	})

	killTargetDropdown = Tabs.combat:Dropdown({
		Title = "Target",
		Desc = "Pick who to stab, then use the button below.",
		Multi = false,
		Value = nil,
		Values = fn53(),
		Callback = function(selected)
			selectedKillTarget = selected
		end,
	})
end

Hub.knifeEls[#Hub.knifeEls + 1] = killTargetDropdown

Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Button({
	Title = "Kill Target",
	Desc = "Instantly stabs the player picked above.",
	Callback = function()
		killPlayerByName(selectedKillTarget)
	end,
})

Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Button({
	Title = "Kill All",
	Desc = "Instantly stabs every player in the server.",
	Callback = function()
		killAll()
	end,
})

tintButtonByText("Kill All", Color3.fromHex("#7F1D1D"), 0.25)
styleToggles(ICON.mono)
tintButtonByText("Change Knife Hitbox  (OP!)", Color3.fromHex("#7F1D1D"), 0.25)

Hub.perf = {
	LIGHTING = game:GetService("Lighting"),
	UNCAPPED = 999,
	on = {
		textures = false,
		effects = false,
		weaponfx = false,
		pets = false,
		anims = false,
		lighting = false,
		terrain = false,
		sounds = false,
		quality = false,
		fpsCounter = false,
	},
	el = {},
	stash = {
		parent = {},
		part = {},
		texid = {},
		volume = {},
		enabled = {},
		post = {},
		light = nil,
		terrain = nil,
		quality = nil,
	},
	animConns = {},
	watchConn = nil,
	playerConn = nil,
	owner = {},
}

Hub.perf.ours = function(arg)
	while arg do
		if arg.Name:sub(1, 5) == "Chaos" then
			return true
		end
		arg = arg.Parent
	end

	return false
end

Hub.perf.FX = {
	ParticleEmitter = true,
	Trail = true,
	Smoke = true,
	Fire = true,
	Sparkles = true,
	Beam = true,
	Explosion = true,
	PointLight = true,
	SpotLight = true,
	SurfaceLight = true,
}

Hub.perf.reparent = function(arg, parent)
	arg.Parent = parent
end

Hub.perf.restorePart = function(arg, arg2)
	local v7 = arg2[2]
	local v8 = arg2[3]
	arg.Material = arg2[1]
	arg.CastShadow = v7
	arg.Reflectance = v8
end

Hub.perf.CHUNK = 75
Hub.perf.sweeping = false

Hub.perf.breathe = function(arg)
	if arg % Hub.perf.CHUNK == 0 then
		task.wait()
	end
end

Hub.perf.keysOf = function(arg)
	local tbl13 = {}
	local n4 = 0

	for k in next, arg, nil do
		n4 += 1
		tbl13[n4] = k
	end

	return tbl13, n4
end

Hub.perf.readProp = function(arg, arg2)
	return arg[arg2]
end

Hub.perf.TERRAIN = {
	{ "Decoration", false },
	{ "WaterWaveSize", 0 },
	{ "WaterWaveSpeed", 0 },
	{ "WaterReflectance", 0 },
	{ "WaterTransparency", 1 },
}

Hub.perf.setProp = function(arg, arg2, arg3)
	arg[arg2] = arg3
end

Hub.perf.detach = function(arg, arg2)
	if Hub.perf.stash.parent[arg] ~= nil then
		return
	end
	local parent = arg.Parent
	if not parent then
		return
	end
	Hub.perf.stash.parent[arg] = parent
	Hub.perf.owner[arg] = arg2
	pcall(Hub.perf.reparent, arg, nil)
end

Hub.perf.stripTexture = function(instance)
	if instance:IsA("Decal") or instance:IsA("Texture") or instance:IsA("SurfaceAppearance") then
		Hub.perf.detach(instance, "textures")
	elseif instance:IsA("SpecialMesh") then
		if Hub.perf.stash.texid[instance] == nil and instance.TextureId ~= "" then
			Hub.perf.stash.texid[instance] = instance.TextureId
			pcall(Hub.perf.setProp, instance, "TextureId", "")
		end
	elseif instance:IsA("BasePart") and not instance:IsA("Terrain") then
		if Hub.perf.stash.part[instance] == nil then
			Hub.perf.stash.part[instance] = { instance.Material, instance.CastShadow, instance.Reflectance }
			instance.Material = Enum.Material.SmoothPlastic
			instance.CastShadow = false
			instance.Reflectance = 0
		end
	end
end

Hub.perf.clearEmitter = function(arg)
	arg:Clear()
end

Hub.perf.killFX = function(instance, arg2)
	if instance:IsA("ParticleEmitter") then
		if Hub.perf.stash.enabled[instance] == nil then
			Hub.perf.stash.enabled[instance] = instance.Enabled
		end

		instance.Enabled = false
		pcall(Hub.perf.clearEmitter, instance)
	end

	Hub.perf.detach(instance, arg2)
end

Hub.perf.stripEffect = function(arg)
	if Hub.perf.FX[arg.ClassName] then
		Hub.perf.killFX(arg, "effects")
	end
end

Hub.perf.stripWeaponFX = function(arg)
	for _, descendant in ipairs(arg:GetDescendants()) do
		if Hub.perf.FX[descendant.ClassName] then
			Hub.perf.killFX(descendant, "weaponfx")
		end
	end
end

Hub.perf.stripSound = function(instance)
	if instance:IsA("Sound") and Hub.perf.stash.volume[instance] == nil then
		Hub.perf.stash.volume[instance] = instance.Volume
		pcall(Hub.perf.setProp, instance, "Volume", 0)
	end
end

Hub.perf.hookAnimator = function(arg)
	if Hub.perf.animConns[arg] then
		return
	end

	pcall(function()
		for _, track in ipairs(arg:GetPlayingAnimationTracks()) do
			track:Stop(0)
		end
	end)

	local ok, result = pcall(function()
		return arg.AnimationPlayed:Connect(function(animationTrack)
			if not Hub.perf.on.anims then
				return
			end

			pcall(function()
				animationTrack:Stop(0)
			end)
		end)
	end)

	if ok and result then
		Hub.perf.animConns[arg] = result
	end
end

Hub.perf.apply = function(instance)
	if Hub.perf.ours(instance) then
		return
	end

	if Hub.perf.on.textures then
		Hub.perf.stripTexture(instance)
	end

	if Hub.perf.on.effects then
		Hub.perf.stripEffect(instance)
	end

	if Hub.perf.on.sounds then
		Hub.perf.stripSound(instance)
	end

	if Hub.perf.on.anims and instance:IsA("Animator") then
		Hub.perf.hookAnimator(instance)
	end

	if Hub.perf.on.weaponfx then
		if instance:IsA("Tool") then
			Hub.perf.stripWeaponFX(instance)
		elseif Hub.perf.FX[instance.ClassName] and instance:FindFirstAncestorWhichIsA("Tool") then
			Hub.perf.killFX(instance, "weaponfx")
		end
	end

	if Hub.perf.on.pets then
		local parent = instance.Parent

		if parent and parent.Name == "PetContainer" then
			Hub.perf.detach(instance, "pets")
		end
	end
end

Hub.perf.queue = {}
Hub.perf.queueN = 0
Hub.perf.drainThread = nil
Hub.perf.qHead = 1

Hub.perf.enqueue = function(arg)
	local queueN = Hub.perf.queueN + 1
	Hub.perf.queueN = queueN
	Hub.perf.queue[queueN] = arg
end

Hub.perf.drainStep = function()
	local queue = Hub.perf.queue
	local qHead = Hub.perf.qHead
	local queueN = Hub.perf.queueN

	if queueN < qHead then
		if queueN > 0 then
			local perf = Hub.perf
			local perf2 = Hub.perf
			Hub.perf.queue = {}
			perf.queueN = 0
			perf2.qHead = 1
		end

		return
	end

	local n4 = qHead + Hub.perf.CHUNK - 1

	if not (n4 > queueN) then
		queueN = n4
	end

	for i = qHead, queueN do
		Hub.perf.safeApply(queue[i])
		queue[i] = nil
	end

	Hub.perf.qHead = queueN + 1
end

Hub.perf.stopDrain = function()
	if Hub.perf.drainThread then
		pcall(task.cancel, Hub.perf.drainThread)
		Hub.perf.drainThread = nil
	end

	local perf = Hub.perf
	local perf2 = Hub.perf
	Hub.perf.queue = {}
	perf.queueN = 0
	perf2.qHead = 1
end

Hub.perf.startDrain = function()
	Hub.perf.stopDrain()

	Hub.perf.drainThread = task.spawn(function()
		while true do
			task.wait()
			local ok, result = pcall(Hub.perf.drainStep)

			if not ok then
				warn("[CHAOS] performance queue: " .. tostring(result))
			end
		end
	end)
end

Hub.perf.safeApply = function(arg)
	pcall(Hub.perf.apply, arg)
end

Hub.perf.sweepBody = function()
	local descendants = Workspace:GetDescendants()

	for i = 1, #descendants do
		Hub.perf.safeApply(descendants[i])
		Hub.perf.breathe(i)
	end

	if Hub.perf.on.weaponfx then
		local descendants2 = localPlayer:GetDescendants()

		for i = 1, #descendants2 do
			local v7 = descendants2[i]

			if v7:IsA("Tool") then
				pcall(Hub.perf.stripWeaponFX, v7)
			end

			Hub.perf.breathe(i)
		end
	end
end

Hub.perf.resweep = false

Hub.perf.sweep = function()
	if Hub.perf.sweeping then
		Hub.perf.resweep = true
		return
	end
	Hub.perf.sweeping = true

	while true do
		Hub.perf.resweep = false
		local ok, result = pcall(Hub.perf.sweepBody)

		if not ok then
			warn("[CHAOS] performance sweep: " .. tostring(result))
		end

		if Hub.perf.resweep then
			continue
		end
		break
	end

	Hub.perf.sweeping = false
end

Hub.perf.PROP_STASHES = { "part", "volume", "texid", "enabled" }

Hub.perf.prune = function()
	local n4 = 0

	for _, propStashe in ipairs(Hub.perf.PROP_STASHES) do
		local v7 = Hub.perf.stash[propStashe]

		if v7 then
			local v8, v9 = Hub.perf.keysOf(v7)

			for i = 1, v9 do
				local v10 = v8[i]
				local ok, result = pcall(Hub.perf.readProp, v10, "Parent")

				if not ok or result == nil then
					v7[v10] = nil
					n4 += 1
				end

				Hub.perf.breathe(i)
			end
		end
	end

	local v7, v8 = Hub.perf.keysOf(Hub.perf.stash.parent)

	for i = 1, v8 do
		local v9 = v7[i]
		local v10 = Hub.perf.stash.parent[v9]

		if v10 ~= nil then
			local ok, result = pcall(Hub.perf.inGame, v10)

			if not ok or not result then
				Hub.perf.stash.parent[v9] = nil
				Hub.perf.owner[v9] = nil
				n4 += 1
			end
		end

		Hub.perf.breathe(i)
	end

	return n4
end

Hub.perf.inGame = function(arg)
	return arg:IsDescendantOf(game)
end

Hub.perf.PULSE = 10
Hub.perf.pulseThread = nil

Hub.perf.stopPulse = function()
	if Hub.perf.pulseThread then
		pcall(task.cancel, Hub.perf.pulseThread)
		Hub.perf.pulseThread = nil
	end

	Hub.perf.sweeping = false
end

Hub.perf.startPulse = function()
	Hub.perf.stopPulse()

	Hub.perf.pulseThread = task.spawn(function()
		while true do
			task.wait(Hub.perf.PULSE)
			local ok, result = pcall(Hub.perf.sweep)

			if not ok then
				warn("[CHAOS] performance re-sweep: " .. tostring(result))
			end

			local ok2, result2 = pcall(Hub.perf.prune)

			if not ok2 then
				warn("[CHAOS] performance prune: " .. tostring(result2))
			end
		end
	end)
end

Hub.perf.syncWatcher = function()
	local textures = Hub.perf.on.textures or Hub.perf.on.effects or Hub.perf.on.sounds or Hub.perf.on.anims or Hub.perf.on.weaponfx or Hub.perf.on.pets

	if textures and not Hub.perf.watchConn then
		Hub.perf.watchConn = Workspace.DescendantAdded:Connect(Hub.perf.enqueue)
		Hub.perf.startDrain()
		Hub.perf.startPulse()
	elseif not textures and Hub.perf.watchConn then
		pcall(function()
			Hub.perf.watchConn:Disconnect()
		end)

		Hub.perf.watchConn = nil
		Hub.perf.stopDrain()
		Hub.perf.stopPulse()
	end

	if Hub.perf.on.weaponfx and not Hub.perf.playerConn then
		Hub.perf.playerConn = localPlayer.DescendantAdded:Connect(Hub.perf.enqueue)
	elseif not Hub.perf.on.weaponfx and Hub.perf.playerConn then
		pcall(function()
			Hub.perf.playerConn:Disconnect()
		end)

		Hub.perf.playerConn = nil
	end
end

Hub.perf.restoreOwned = function(arg)
	local v7, v8 = Hub.perf.keysOf(Hub.perf.stash.parent)

	for i = 1, v8 do
		local v9 = v7[i]
		local v10 = Hub.perf.stash.parent[v9]

		if v10 ~= nil and Hub.perf.owner[v9] == arg then
			pcall(Hub.perf.reparent, v9, v10)
			Hub.perf.stash.parent[v9] = nil
			Hub.perf.owner[v9] = nil
		end

		Hub.perf.breathe(i)
	end
end

Hub.perf.restoreEnabled = function(arg)
	local v7, v8 = Hub.perf.keysOf(Hub.perf.stash.enabled)

	for i = 1, v8 do
		local v9 = v7[i]
		local v10 = Hub.perf.stash.enabled[v9]

		if v10 ~= nil and Hub.perf.owner[v9] == arg then
			pcall(Hub.perf.setProp, v9, "Enabled", v10)
			Hub.perf.stash.enabled[v9] = nil
		end

		Hub.perf.breathe(i)
	end
end

Hub.perf.restoreTextures = function()
	Hub.perf.restoreOwned("textures")
	local v7, v8 = Hub.perf.keysOf(Hub.perf.stash.texid)

	for i = 1, v8 do
		local v9 = v7[i]
		local v10 = Hub.perf.stash.texid[v9]

		if v10 ~= nil then
			if v9.Parent then
				pcall(Hub.perf.setProp, v9, "TextureId", v10)
			end

			Hub.perf.stash.texid[v9] = nil
		end

		Hub.perf.breathe(i)
	end

	local v9, v10 = Hub.perf.keysOf(Hub.perf.stash.part)

	for i = 1, v10 do
		local v11 = v9[i]
		local v12 = Hub.perf.stash.part[v11]

		if v12 ~= nil then
			if v11.Parent then
				pcall(Hub.perf.restorePart, v11, v12)
			end

			Hub.perf.stash.part[v11] = nil
		end

		Hub.perf.breathe(i)
	end
end

Hub.perf.features = {}

do
	local perf = Hub.perf
	local perf2 = Hub.perf
	Hub.perf.gui = nil
	perf.label = nil
	perf2.fpsConn = nil
end

Hub.perf.killCounter = function()
	if Hub.perf.fpsConn then
		pcall(function()
			Hub.perf.fpsConn:Disconnect()
		end)

		Hub.perf.fpsConn = nil
	end

	if Hub.perf.dragConn then
		pcall(function()
			Hub.perf.dragConn:Disconnect()
		end)

		Hub.perf.dragConn = nil
	end

	if Hub.perf.gui then
		pcall(function()
			Hub.perf.gui:Destroy()
		end)

		Hub.perf.gui = nil
	end

	Hub.perf.label = nil
end

Hub.perf.buildCounter = function()
	Hub.perf.killCounter()
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "ChaosFPSButton"
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 9000
	screenGui.Parent = CoreGui
	local textButton = Instance.new("TextButton")
	textButton.AutoButtonColor = false
	textButton.Text = ""
	textButton.AnchorPoint = Vector2.new(0.5, 0)
	textButton.Position = Hub.perf.fpsPos or UDim2.new(0.5, 0, 0, 6)
	textButton.Size = UDim2.fromOffset(72, 26)
	textButton.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
	textButton.BackgroundTransparency = 0.25
	textButton.BorderSizePixel = 0
	textButton.Parent = screenGui
	Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)
	local uiStroke = Instance.new("UIStroke")
	uiStroke.Thickness = 1
	uiStroke.Color = Color3.fromRGB(255, 255, 255)
	uiStroke.Transparency = 0.85
	uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStroke.Parent = textButton
	local textLabel = Instance.new("TextLabel")
	textLabel.BackgroundTransparency = 1
	textLabel.Size = UDim2.fromScale(1, 1)
	textLabel.Font = Enum.Font.GothamBold
	textLabel.TextSize = 13
	textLabel.Text = "-- FPS"
	textLabel.TextColor3 = Color3.fromRGB(240, 240, 246)
	textLabel.Parent = textButton
	local perf = Hub.perf
	Hub.perf.gui = screenGui
	perf.label = textLabel
	local flag16 = false
	local v7 = nil
	local v8 = nil

	textButton.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local position = input.Position
			local position2 = textButton.Position
			flag16 = true
			v7 = position
			v8 = position2
		end
	end)

	textButton.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			flag16 = false
			Hub.perf.fpsPos = textButton.Position
		end
	end)

	Hub.perf.dragConn = UserInputService.InputChanged:Connect(function(input)
		if not flag16 then
			return
		end

		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		local position = input.Position - v7
		textButton.Position = UDim2.new(v8.X.Scale, v8.X.Offset + position.X, v8.Y.Scale, v8.Y.Offset + position.Y)
	end)

	local n4 = 0
	local now = os.clock()

	Hub.perf.fpsConn = RunService.RenderStepped:Connect(function()
		n4 += 1
		local now2 = os.clock()
		local n5 = now2 - now
		if n5 < 0.5 then
			return
		end
		local n6 = math.floor(n4 / n5 + 0.5)
		n4 = 0
		now = now2
		textLabel.Text = n6 .. " FPS"
		textLabel.TextColor3 = n6 >= 50 and ICON.green or n6 >= 30 and ICON.yellow or ICON.red
	end)
end

Hub.perf.batch = false

Hub.perf.set = function(arg, arg2)
	local flag16 = arg2 and true or false
	if Hub.perf.on[arg] == flag16 then
		return
	end
	local v7 = Hub.perf.features[arg]
	if not v7 then
		return
	end
	Hub.perf.on[arg] = flag16
	if Hub.perf.batch and flag16 and v7.sweeps then
		return
	end
	local ok, result = pcall(flag16 and v7.on or v7.off)

	if not ok then
		warn("[CHAOS] performance '" .. arg .. "' failed: " .. tostring(result))
	end

	Hub.perf.syncWatcher()
end

Hub.perf.MASTER = {
	"fpsCounter",
	"textures",
	"effects",
	"weaponfx",
	"pets",
	"anims",
	"lighting",
	"terrain",
	"sounds",
	"quality",
}

Hub.perf.MIRRORS = { "master", "masterFarm" }
Hub.perf.settingAll = false

Hub.perf.setAll = function(arg)
	if Hub.perf.settingAll then
		return
	end
	Hub.perf.settingAll = true
	Hub.perf.sweeping = false
	Hub.perf.batch = true

	local ok, result = pcall(function()
		for _, v7 in ipairs(Hub.perf.MASTER) do
			Hub.setToggle(Hub.perf.el[v7], arg)
			Hub.perf.set(v7, arg)
		end
	end)

	for _, mirror in ipairs(Hub.perf.MIRRORS) do
		Hub.setToggle(Hub.perf.el[mirror], arg)
	end

	Hub.perf.batch = false
	Hub.perf.settingAll = false

	if not ok then
		warn("[CHAOS] performance master failed: " .. tostring(result))
	end

	if arg then
		pcall(Hub.perf.sweep)
	end

	Hub.perf.syncWatcher()
end

Hub.perf.restoreAll = function()
	Hub.perf.stopPulse()
	Hub.perf.stopDrain()

	for k in next, Hub.perf.features, nil do
		Hub.perf.set(k, false)
	end

	Hub.perf.killCounter()

	if Hub.perf.capped then
		Hub.perf.capped = false

		pcall(function()
			if setfpscap then
				setfpscap(Hub.perf.UNCAPPED)
			end
		end)
	end
end

Hub.perf.el.masterFarm = Hub.perfFarmToggle
Tabs.visuals:Section({ Title = "Performance Mode" })

Tabs.visuals:Paragraph({
	Title = "Read me first",
	Desc = "All client-side and fully reversible - switch it off and the map is back. Roughly 10-30% more frames.",
})

Hub.perf.el.master = Tabs.visuals:Toggle({
	Title = "Performance Mode",
	Flag = "Toggle_Perf_Master",
	Desc = "Strips textures, shadows, particles, effects, pets, animations and sounds, and drops the graphics quality. Ugly, and fast.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.setAll(arg)
	end),
})

Hub.perf.features.fpsCounter = {
	on = function()
		Hub.perf.buildCounter()
	end,
	off = function()
		Hub.perf.killCounter()
	end,
}

Hub.perf.el.fpsCounter = Tabs.visuals:Toggle({
	Title = "FPS Counter",
	Flag = "Toggle_Perf_FPS",
	Desc = "Live framerate at the top of the screen -- drag it anywhere. Green 50+, amber 30+, red below.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("fpsCounter", arg)
	end),
})

Hub.perf.features.textures = {
	sweeps = true,
	on = function()
		Hub.perf.sweep()
	end,
	off = function()
		Hub.perf.restoreTextures()
	end,
}

Hub.perf.el.textures = Tabs.visuals:Toggle({
	Title = "Remove Textures",
	Flag = "Toggle_Perf_Textures",
	Desc = "Textures and decals off, every part flat, nothing casting a shadow. The biggest single win.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("textures", arg)
	end),
})

Hub.perf.features.effects = {
	sweeps = true,
	on = function()
		Hub.perf.sweep()
	end,
	off = function()
		Hub.perf.restoreEnabled("effects")
		Hub.perf.restoreOwned("effects")
	end,
}

Hub.perf.el.effects = Tabs.visuals:Toggle({
	Title = "Remove Particles & Effects",
	Flag = "Toggle_Perf_Effects",
	Desc = "Particles, trails, beams, smoke, fire and every dynamic light. Chaos's own ESP and crosshair stay.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("effects", arg)
	end),
})

Hub.perf.features.weaponfx = {
	sweeps = true,
	on = function()
		Hub.perf.sweep()
	end,
	off = function()
		Hub.perf.restoreEnabled("weaponfx")
		Hub.perf.restoreOwned("weaponfx")
	end,
}

Hub.perf.features.pets = {
	on = function()
		local petContainer = Workspace:FindFirstChild("PetContainer")

		if petContainer then
			for _, child in ipairs(petContainer:GetChildren()) do
				Hub.perf.detach(child, "pets")
			end
		end
	end,
	off = function()
		Hub.perf.restoreOwned("pets")
	end,
}

Hub.perf.features.anims = {
	sweeps = true,
	on = function()
		Hub.perf.sweep()
	end,
	off = function()
		for k, v7 in next, Hub.perf.animConns, nil do
			pcall(function()
				v7:Disconnect()
			end)

			Hub.perf.animConns[k] = nil
		end
	end,
}

Hub.perf.el.anims = Tabs.visuals:Toggle({
	Title = "Remove Animations",
	Flag = "Toggle_Perf_Anims",
	Desc = "Freezes every animation. Everyone slides around, you included. Movement still works.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("anims", arg)
	end),
})

Hub.perf.features.sounds = {
	sweeps = true,
	on = function()
		Hub.perf.sweep()
	end,
	off = function()
		local v7, v8 = Hub.perf.keysOf(Hub.perf.stash.volume)

		for i = 1, v8 do
			local v9 = v7[i]
			local v10 = Hub.perf.stash.volume[v9]

			if v10 ~= nil then
				if v9.Parent then
					pcall(Hub.perf.setProp, v9, "Volume", v10)
				end

				Hub.perf.stash.volume[v9] = nil
			end

			Hub.perf.breathe(i)
		end
	end,
}

Hub.perf.el.sounds = Tabs.visuals:Toggle({
	Title = "Mute All Sounds",
	Flag = "Toggle_Perf_Sounds",
	Desc = "Mutes the map. You lose footsteps, so think twice as innocent.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("sounds", arg)
	end),
})

Hub.perf.features.lighting = {
	on = function()
		if not Hub.perf.stash.light then
			Hub.perf.stash.light = {
				shadows = Hub.perf.LIGHTING.GlobalShadows,
				diffuse = Hub.perf.LIGHTING.EnvironmentDiffuseScale,
				spec = Hub.perf.LIGHTING.EnvironmentSpecularScale,
				soft = Hub.perf.LIGHTING.ShadowSoftness,
			}
		end

		pcall(function()
			Hub.perf.LIGHTING.GlobalShadows = false
			Hub.perf.LIGHTING.EnvironmentDiffuseScale = 0
			Hub.perf.LIGHTING.EnvironmentSpecularScale = 0
			Hub.perf.LIGHTING.ShadowSoftness = 0
		end)

		for _, child in ipairs(Hub.perf.LIGHTING:GetChildren()) do
			if child:IsA("PostEffect") then
				if Hub.perf.stash.post[child] == nil then
					Hub.perf.stash.post[child] = child.Enabled

					pcall(function()
						child.Enabled = false
					end)
				end
			elseif child:IsA("Atmosphere") then
				Hub.perf.detach(child, "lighting")
			end
		end

		for _, child in ipairs(Workspace.Terrain:GetChildren()) do
			if child:IsA("Clouds") then
				Hub.perf.detach(child, "lighting")
			end
		end
	end,
	off = function()
		local light = Hub.perf.stash.light

		if light then
			pcall(function()
				Hub.perf.LIGHTING.GlobalShadows = light.shadows
				Hub.perf.LIGHTING.EnvironmentDiffuseScale = light.diffuse
				Hub.perf.LIGHTING.EnvironmentSpecularScale = light.spec
				Hub.perf.LIGHTING.ShadowSoftness = light.soft
			end)

			Hub.perf.stash.light = nil
		end

		for k, v7 in next, Hub.perf.stash.post, nil do
			pcall(function()
				if k.Parent then
					k.Enabled = v7
				end
			end)
		end

		Hub.perf.stash.post = {}
		Hub.perf.restoreOwned("lighting")
	end,
}

Hub.perf.el.lighting = Tabs.visuals:Toggle({
	Title = "Remove Shadows & Lighting FX",
	Flag = "Toggle_Perf_Lighting",
	Desc = "Shadows, bloom, blur, sun rays, depth of field and clouds. Second biggest win after textures.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("lighting", arg)
	end),
})

Hub.perf.features.terrain = {
	on = function()
		local terrain = Workspace.Terrain
		Hub.perf.stash.terrain = Hub.perf.stash.terrain or {}

		for _, v7 in ipairs(Hub.perf.TERRAIN) do
			local v8 = v7[1]
			local v9 = v7[2]
			local ok, result = pcall(Hub.perf.readProp, terrain, v8)

			if ok and Hub.perf.stash.terrain[v8] == nil then
				Hub.perf.stash.terrain[v8] = result
				pcall(Hub.perf.setProp, terrain, v8, v9)
			end
		end
	end,
	off = function()
		local terrain = Hub.perf.stash.terrain
		if not terrain then
			return
		end
		local terrain2 = Workspace.Terrain

		for k, v7 in next, terrain, nil do
			pcall(Hub.perf.setProp, terrain2, k, v7)
		end

		Hub.perf.stash.terrain = nil
	end,
}

Hub.perf.el.terrain = Tabs.visuals:Toggle({
	Title = "Flat Terrain & Water",
	Flag = "Toggle_Perf_Terrain",
	Desc = "Kills grass blades and the animated water waves.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("terrain", arg)
	end),
})

Hub.perf.features.quality = {
	on = function()
		if Hub.perf.stash.quality == nil then
			pcall(function()
				Hub.perf.stash.quality = settings().Rendering.QualityLevel
			end)
		end

		pcall(function()
			local level01 = Enum.QualityLevel.Level01
			settings().Rendering.QualityLevel = level01
		end)

		pcall(function()
			local qualityLevel1 = Enum.SavedQualitySetting.QualityLevel1
			UserSettings():GetService("UserGameSettings").SavedQualityLevel = qualityLevel1
		end)
	end,
	off = function()
		local quality = Hub.perf.stash.quality

		if quality ~= nil then
			pcall(function()
				settings().Rendering.QualityLevel = quality
			end)

			Hub.perf.stash.quality = nil
		end

		pcall(function()
			local automatic = Enum.SavedQualitySetting.Automatic
			UserSettings():GetService("UserGameSettings").SavedQualityLevel = automatic
		end)
	end,
}

Hub.perf.el.quality = Tabs.visuals:Toggle({
	Title = "Lowest Graphics Quality",
	Flag = "Toggle_Perf_Quality",
	Desc = "Sets Roblox's own graphics slider to 1. Needs a level 8 executor.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(arg)
		Hub.perf.set("quality", arg)
	end),
})

styleToggles(ICON.mono)

do
	local tbl13 = { ToggleGUI = Enum.KeyCode.G }

	local tbl14 = {
		ToggleGUI = function()
			Window:Toggle()
		end,
		Shoot = function()
			shootMurderer()
		end,
		Grab = function()
			grabGun()
		end,
		Throw = function()
			throwKnife()
		end,
		Bomb = function()
			bombJump()
		end,
		Aimbot = function()
			Aimbot2.set(not Aimbot2.enabled)
		end,
		WallHop = function()
			wallHop()
		end,
		Noclip = function()
			Hub.setToggle(Hub.el.noclip, not noclipOn, function(arg)
				noclipOn = arg

				if arg then
					startNoclip()
				else
					stopNoclip()
				end
			end)
		end,
		Fly = function()
			Hub.setToggle(Hub.el.fly, not flyOn, function(arg)
				flyOn = arg

				if arg then
					startFly()
				else
					stopFly()
				end
			end)
		end,
		InfJump = function()
			Hub.setToggle(Hub.el.infjump, not infJumpOn, function(arg)
				infJumpOn = arg

				if arg then
					startInfJump()
				else
					stopInfJump()
				end
			end)
		end,
		AntiFling = function()
			Hub.setToggle(Hub.el.antifling, not antiFlingOn, function(arg)
				antiFlingOn = arg

				if arg then
					startAntiFling()
				else
					stopAntiFling()
				end
			end)
		end,
		Speed = function()
			local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
			setWalkSpeed(humanoid and humanoid.WalkSpeed ~= 16 and 16 or walkSpeed)
		end,
		Jump = function()
			local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
			setJumpPower(humanoid and humanoid.JumpPower ~= 50 and 50 or jumpPower)
		end,
	}

	keybindConn = UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end

		if input.KeyCode == Enum.KeyCode.Unknown then
			return
		end

		if UserInputService:GetFocusedTextBox() then
			return
		end

		for k, v7 in pairs(tbl13) do
			v7 = v7 and input.KeyCode == v7

			if v7 then
				local v8 = tbl14[k]

				if v8 then
					task.spawn(function()
						pcall(v8)
					end)
				end
			end
		end
	end)

	local function fn53(arg, arg2, arg3, arg4, arg5)
		arg:Keybind({
			Title = arg2,
			Desc = arg3,
			Flag = "Keybind_" .. arg4,
			Value = arg5,
			Callback = function(key)
				local ok, result = pcall(function()
					return Enum.KeyCode[key]
				end)

				if ok and result and result ~= Enum.KeyCode.Unknown then
					tbl13[arg4] = result
				else
					tbl13[arg4] = nil
				end
			end,
		})
	end

	Tabs.keybinds:Section({ Title = "Interface" })
	fn53(Tabs.keybinds, "Toggle GUI", "Show or hide the window.", "ToggleGUI", "G")
	Hub.UNBOUND = "Unbound - click to set a key. Ignore the key shown until you do."
	Tabs.keybinds:Section({ Title = "Actions" })
	fn53(Tabs.keybinds, "Shoot Murderer", Hub.UNBOUND, "Shoot", "Unknown")
	fn53(Tabs.keybinds, "Grab Gun", Hub.UNBOUND, "Grab", "Unknown")
	fn53(Tabs.keybinds, "Throw Knife", Hub.UNBOUND, "Throw", "Unknown")
	fn53(Tabs.keybinds, "Bomb Jump", Hub.UNBOUND, "Bomb", "Unknown")
	fn53(Tabs.keybinds, "Toggle Aimbot", Hub.UNBOUND, "Aimbot", "Unknown")
	Tabs.keybinds:Section({ Title = "Player" })
	fn53(Tabs.keybinds, "Toggle Noclip", Hub.UNBOUND, "Noclip", "Unknown")
	fn53(Tabs.keybinds, "Toggle Fly", Hub.UNBOUND, "Fly", "Unknown")
	fn53(Tabs.keybinds, "Toggle Infinite Jump", Hub.UNBOUND, "InfJump", "Unknown")
	fn53(Tabs.keybinds, "Toggle Anti-Fling", Hub.UNBOUND, "AntiFling", "Unknown")
	fn53(Tabs.keybinds, "Toggle Walk Speed", Hub.UNBOUND .. " Snaps between your slider speed and 16.", "Speed", "Unknown")
	fn53(Tabs.keybinds, "Toggle Jump Power", Hub.UNBOUND .. " Snaps between your slider jump and 50.", "Jump", "Unknown")
	fn53(Tabs.keybinds, "Wall Hop", "Unbound — click to set a key. Ignore the key shown until you do.", "WallHop", "Unknown")
end

Tabs.player:Section({ Title = "Speeds" })

Tabs.player:Slider({
	Title = "Walk Speed",
	Flag = "Slider_Walk_Speed",
	Desc = "How fast you walk — crank it to outrun the murderer",
	Step = 1,
	Value = { Min = 16, Max = 100, Default = 16 },
	Callback = function(value)
		setWalkSpeed(value)
	end,
})

Tabs.player:Slider({
	Title = "Jump Power",
	Flag = "Slider_Jump_Power",
	Desc = "How high you jump",
	Step = 1,
	Value = { Min = 50, Max = 200, Default = 50 },
	Callback = function(value)
		setJumpPower(value)
	end,
})

Tabs.player:Section({ Title = "Escape & Defense" })

Hub.el.antifling = Tabs.player:Toggle({
	Title = "Anti-Fling",
	Flag = "Toggle_Anti_Fling",
	Desc = "Blocks other players from flinging you. On by default.",
	Type = "Toggle",
	Value = true,
	Callback = function(enabled)
		antiFlingOn = enabled

		if enabled then
			startAntiFling()
			WindUI:Notify({ Title = "Anti-Fling ON", Content = "Fling protection on!", Duration = 2, Icon = "shield" })
		else
			stopAntiFling()

			WindUI:Notify({
				Title = "Anti-Fling OFF",
				Content = "Fling protection off.",
				Duration = 2,
				Icon = "power-off",
			})
		end
	end,
})

Hub.el.noclip = Tabs.player:Toggle({
	Title = "Noclip",
	Flag = "Toggle_Noclip",
	Desc = "Walk through walls",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		noclipOn = enabled

		if enabled then
			startNoclip()
		else
			stopNoclip()
		end

		if Hud then
			Hud.setActive("Noclip", enabled)
		end
	end,
})

Hub.el.infjump = Tabs.player:Toggle({
	Title = "Infinite Jump",
	Flag = "Toggle_Infinite_Jump",
	Desc = "Jump as many times as you want mid-air",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		infJumpOn = enabled

		if enabled then
			startInfJump()
		else
			stopInfJump()
		end
	end,
})

Hub.el.fly = Tabs.player:Toggle({
	Title = "Fly",
	Flag = "Toggle_Fly",
	Desc = "Fly around the map freely. WASD + Space / LeftShift",
	Type = "Toggle",
	Value = false,
	Callback = function(enabled)
		flyOn = enabled

		if enabled then
			startFly()
		else
			stopFly()
		end

		if Hud then
			Hud.setActive("Fly", enabled)
		end
	end,
})

Tabs.player:Slider({
	Title = "Fly Speed",
	Flag = "Slider_Fly_Speed",
	Desc = "How fast you fly",
	Step = 1,
	Value = { Min = 10, Max = 200, Default = 50 },
	Callback = function(value)
		flySpeed = value
	end,
})

Tabs.player:Section({ Title = "Beta" })

Tabs.player:Button({
	Title = "God Mode  [BETA]",
	Desc = "Nothing can kill you - but you cannot pick up coins or the gun. Needs a round in progress.",
	Callback = function()
		Hub.godMode()
	end,
})

tintButtonByText("God Mode  [BETA]", Color3.fromHex("#FDE68A"))
styleToggles(ICON.mono)
Tabs.crosshair:Section({ Title = "Sheriff Crosshair" })

Tabs.crosshair:Toggle({
	Title = "Spin Cursor",
	Flag = "Toggle_Spin_Cursor",
	Desc = "Slowly rotates the crosshair image.",
	Type = "Toggle",
	Value = false,
	Callback = whenUiReady(function(spin)
		Crosshair.spin = spin
	end),
})

Tabs.crosshair:Slider({
	Title = "Crosshair Size",
	Flag = "Slider_Crosshair_Size",
	Desc = "Size in pixels.",
	Step = 1,
	Value = { Min = 12, Max = 80, Default = 50 },
	Callback = whenUiReady(function(size)
		Crosshair.size = size

		if crosshairImage then
			crosshairImage.Size = UDim2.fromOffset(size, size)
		end
	end),
})

CURSOR_ORDER = {
	"Default",
	"Hello Kitty",
	"Kitty v2",
	"Clean Kitty",
	"Evil Kitty",
	"Kuromi",
	"Pixel Cat",
	"Paw",
	"Cat",
	"Heart",
	"Red Heart",
	"Green Heart",
	"Blue Heart",
	"Yellow Heart",
	"Heart Cross",
	"Star",
	"Star v2",
	"Pink Star",
	"Power Star",
	"Cross",
	"Pentagram",
	"Gengar",
	"Bunny",
	"Vamp Face",
	"Osu",
	"Troll",
	"Glowing Circle",
	"Donut",
	"Blue Donut",
	"Death",
	"Bear",
	"Barbie",
	"Shoot this guy",
}

do
	local tbl13 = {}
	local v7 = Tabs.crosshair:Paragraph({ Title = "Crosshair", Desc = "" })

	local function fn53()
		for k, v8 in pairs(tbl13) do
			local flag16 = k == Crosshair.style
			v8.stroke.Color = flag16 and ICON.pink or Color3.fromRGB(255, 255, 255)
			v8.stroke.Transparency = flag16 and 0.1 or 0.85
			v8.label.TextColor3 = flag16 and Color3.fromRGB(240, 240, 246) or Color3.fromRGB(150, 150, 160)
		end
	end

	local paragraphContainer = getParagraphContainer(v7)

	if not paragraphContainer then
		warn("[CHAOS] couldn't reach the Paragraph container - cursor grid skipped")
	else
		local v9 = math.ceil(#CURSOR_ORDER / 4)
		local frame = Instance.new("Frame")
		frame.Name = "ChaosCursorGrid"
		frame.BackgroundTransparency = 1
		frame.Size = UDim2.new(1, 0, 0, v9 * 84 + (v9 - 1) * 6)
		frame.Parent = paragraphContainer
		local uiGridLayout = Instance.new("UIGridLayout")
		uiGridLayout.CellSize = UDim2.fromOffset(84, 84)
		uiGridLayout.CellPadding = UDim2.fromOffset(6, 6)
		uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
		uiGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		uiGridLayout.Parent = frame

		local function fn54()
			frame.Size = UDim2.new(1, 0, 0, uiGridLayout.AbsoluteContentSize.Y)
		end

		uiGridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fn54)
		fn54()

		for i, v10 in ipairs(CURSOR_ORDER) do
			local textButton = Instance.new("TextButton")
			textButton.Name = v10
			textButton.LayoutOrder = i
			textButton.Text = ""
			textButton.AutoButtonColor = false
			textButton.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
			textButton.BackgroundTransparency = 0.25
			textButton.BorderSizePixel = 0
			textButton.Parent = frame
			Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 10)
			local uiStroke = Instance.new("UIStroke")
			uiStroke.Thickness = 1.5
			uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			uiStroke.Parent = textButton
			local imageLabel = Instance.new("ImageLabel")
			imageLabel.BackgroundTransparency = 1
			imageLabel.AnchorPoint = Vector2.new(0.5, 0)
			imageLabel.Position = UDim2.new(0.5, 0, 0, 5)
			imageLabel.Size = UDim2.fromOffset(56, 56)
			imageLabel.Image = CURSORS[v10]
			imageLabel.ScaleType = Enum.ScaleType.Stretch
			imageLabel.Parent = textButton
			local textLabel = Instance.new("TextLabel")
			textLabel.BackgroundTransparency = 1
			textLabel.AnchorPoint = Vector2.new(0.5, 1)
			textLabel.Position = UDim2.new(0.5, 0, 1, -4)
			textLabel.Size = UDim2.new(1, -6, 0, 18)
			textLabel.Font = Enum.Font.GothamBold
			textLabel.TextSize = 10
			textLabel.TextWrapped = true
			textLabel.Text = v10
			textLabel.Parent = textButton

			textButton.MouseButton1Click:Connect(function()
				Crosshair.style = v10
				applyCrosshair()
				fn53()
			end)

			tbl13[v10] = { tile = textButton, stroke = uiStroke, label = textLabel, img = imageLabel }
		end

		fn53()
	end
end

uiReady = true
applyCrosshair()
styleToggles(ICON.mono)
Tabs.settings:Section({ Title = "Interface" })

Hub.setOpacity = function(arg)
	local uiOpacity = math.clamp(tonumber(arg) or 60, 0, 100)
	Hub.uiOpacity = uiOpacity
	local n4 = 1 - uiOpacity / 100

	pcall(function()
		Window:SetBackgroundTransparency(n4)
	end)

	pcall(function()
		Window:SetBackgroundImageTransparency(n4 * 0.875)
	end)

	local opTok = (Hub.opTok or 0) + 1
	Hub.opTok = opTok

	task.delay(0.12, function()
		if Hub.opTok ~= opTok then
			return
		end

		pcall(function()
			local chaosTheme = WindUI.Themes and WindUI.Themes.Chaos
			if not chaosTheme then
				return
			end
			chaosTheme.ElementBackgroundTransparency = math.min(n4 * 0.75, 0.6)
			WindUI:SetTheme("Chaos")
		end)
	end)
end

Tabs.settings:Slider({
	Title = "UI Opacity",
	Flag = "Slider_UI_Opacity",
	Desc = "How solid the window is. 100 hides the game behind it completely, low turns it to glass.",
	Step = 1,
	Value = { Min = 0, Max = 100, Default = 60 },
	Callback = function(value)
		Hub.setOpacity(tonumber(value) or type(value) == "table" and tonumber(value.Value) or 60)
	end,
})

Tabs.settings:Section({ Title = "Protection" })
Hub.antiStealer = false

Tabs.settings:Toggle({
	Title = "Anti Stealer",
	Flag = "Toggle_Anti_Stealer",
	Desc = "Stops other scripts you run from taking your godlys and other valuable items.",
	Type = "Toggle",
	Value = false,
	Callback = function(antiStealer)
		Hub.antiStealer = antiStealer
	end,
})

Tabs.settings:Section({ Title = "Server" })

Tabs.settings:Button({
	Title = "Server Hop",
	Desc = "Quickly join another server",
	Icon = "lucide:arrow-right-left",
	Callback = function()
		task.spawn(serverHop)
	end,
})

Tabs.settings:Button({
	Title = "Smallest Server",
	Desc = "Join the server with the fewest players",
	Icon = "lucide:users",
	Callback = function()
		task.spawn(hopToSmallestServer)
	end,
})

Tabs.settings:Section({ Title = "Config" })
Hub.cfgName = ""

Hub.namedConfig = function(arg)
	local config = Window.ConfigManager:GetConfig(arg) or Window.ConfigManager:CreateConfig(arg)

	if config and Hub.config and Hub.config.Elements then
		config.Elements = Hub.config.Elements
	end

	return config
end

Hub.hudFileFor = function(arg)
	if not arg or arg == "" or arg == "autosave" then
		return Hub.hudFile
	end
	return Hub.hudDir .. "/" .. arg .. ".json"
end

Hub.hudSaveTo = function(arg)
	pcall(function()
		if writefile then
			local v7 = HttpService
			local jsonEncode = v7.JSONEncode
			local captureHud = Hub.captureHud
			writefile(Hub.hudFileFor(arg), jsonEncode(v7, captureHud()))
		end
	end)
end

Hub.hudLoadFrom = function(arg)
	pcall(function()
		local v7 = Hub.hudFileFor(arg)

		if isfile and isfile(v7) then
			local data = HttpService:JSONDecode(readfile(v7))

			if type(data) == "table" then
				Hub.hudPos = data
				Hub.applyHud()
			end
		end
	end)
end

Hub.namedList = function()
	local tbl13 = {}

	pcall(function()
		local v7 = ipairs
		local config = Hub.config and Window.ConfigManager:AllConfigs() or {}

		for _, v8 in v7(config) do
			if v8 ~= "autosave" and not tostring(v8):match("^chaos_hud") then
				tbl13[#tbl13 + 1] = v8
			end
		end
	end)

	return tbl13
end

Hub.el.cfgList = Tabs.settings:Dropdown({
	Title = "Saved Configs",
	Desc = "Pick one, then use Load or Delete",
	Multi = false,
	Value = nil,
	Values = Hub.namedList(),
	Callback = function(selected)
		Hub.cfgName = tostring(selected or "")
	end,
})

Hub.refreshCfgList = function()
	pcall(function()
		if Hub.el.cfgList and Hub.el.cfgList.Refresh then
			Hub.el.cfgList:Refresh(Hub.namedList())
		elseif Hub.el.cfgList and Hub.el.cfgList.SetValues then
			Hub.el.cfgList:SetValues(Hub.namedList())
		end
	end)
end

Hub.el.cfgInput = Tabs.settings:Input({
	Title = "Config Name",
	Desc = "Name to save under, or type an existing one to load/delete",
	Placeholder = "myconfig",
	Callback = function(text)
		Hub.cfgName = tostring(text or "")
	end,
})

Hub.DEFAULT_CFG = "Chaos_Default"

pcall(function()
	local config = Window.ConfigManager:GetConfig(Hub.DEFAULT_CFG) or Window.ConfigManager:CreateConfig(Hub.DEFAULT_CFG)

	if Hub.config and Hub.config.Elements then
		config.Elements = Hub.config.Elements
	end

	config:Save()
	local tbl13 = {}

	for k, v7 in next, hudPositions, nil do
		tbl13[k] = { v7.X.Scale, v7.X.Offset, v7.Y.Scale, v7.Y.Offset }
	end

	if writefile then
		local v7 = HttpService
		local jsonEncode = v7.JSONEncode
		writefile(Hub.hudFileFor(Hub.DEFAULT_CFG), jsonEncode(v7, tbl13))
	end
end)

Hub.refreshCfgList()

Hub.cfgPick = function(arg)
	local str = (Hub.cfgName or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if str == "" then
		WindUI:Notify({ Title = "Config", Content = "Pick or type a name first.", Duration = 4, Icon = "x" })
		return nil
	end

	if str == "autosave" then
		WindUI:Notify({
			Title = "Config",
			Content = "That name is reserved for the autosave.",
			Duration = 4,
			Icon = "x",
		})

		return nil
	end

	if str == Hub.DEFAULT_CFG and arg ~= "load" then
		WindUI:Notify({
			Title = "Protected Config",
			Content = "Chaos_Default is the built-in fallback - it cannot be " .. (arg == "delete" and "deleted." or "overwritten."),
			Duration = 5,
			Icon = "shield",
		})

		return nil
	end

	return str
end

Hub.cfgApply = function(arg)
	if arg ~= Hub.DEFAULT_CFG then
		pcall(function()
			Hub.namedConfig(Hub.DEFAULT_CFG):Load()
		end)

		task.wait(0.35)
	end

	return (pcall(function()
		Hub.namedConfig(arg):Load()
	end))
end

Tabs.settings:Button({
	Title = "Load Config",
	Desc = "Applies the named config to every setting and button position.",
	Icon = "lucide:folder-open",
	Callback = function()
		local load = Hub.cfgPick("load")
		if not load then
			return
		end

		task.spawn(function()
			local v7 = Hub.cfgApply(load)
			Hub.hudLoadFrom(load)

			task.delay(1, function()
				pcall(Hub.saveNow)
			end)

			WindUI:Notify({
				Title = v7 and "Config Loaded!" or "Config",
				Content = v7 and "Loaded " .. load or "Could not load that config.",
				Duration = 4,
				Icon = v7 and "check" or "x",
			})
		end)
	end,
})

Tabs.settings:Button({
	Title = "Save Config",
	Desc = "Writes your current settings and button positions to the name above.",
	Icon = "lucide:save",
	Callback = function()
		local save = Hub.cfgPick("save")
		if not save then
			return
		end

		local ok = pcall(function()
			Hub.namedConfig(save):Save()
		end)

		Hub.hudSaveTo(save)
		Hub.refreshCfgList()

		WindUI:Notify({
			Title = ok and "Config Saved!" or "Config",
			Content = ok and "Saved as " .. save or "Could not save.",
			Duration = 4,
			Icon = ok and "check" or "x",
		})
	end,
})

Tabs.settings:Button({
	Title = "Delete Config",
	Desc = "Removes the named config. Leaves the autosave alone.",
	Icon = "lucide:trash",
	Callback = function()
		local delete = Hub.cfgPick("delete")
		if not delete then
			return
		end

		local ok = pcall(function()
			local config = Window.ConfigManager:GetConfig(delete)

			if config then
				config:Delete()
			else
				Window.ConfigManager:DeleteConfig(delete)
			end
		end)

		pcall(function()
			local v7 = Hub.hudFileFor(delete)

			if delfile and isfile and isfile(v7) then
				delfile(v7)
			end
		end)

		if Hub.cfgName == delete then
			Hub.cfgName = ""
		end

		Hub.refreshCfgList()

		WindUI:Notify({
			Title = ok and "Config Deleted!" or "Config",
			Content = ok and delete .. " removed." or "Could not delete that config.",
			Duration = 4,
			Icon = ok and "check" or "x",
		})
	end,
})

Tabs.settings:Paragraph({
	Title = "Autosave Config",
	Desc = "Everything saves itself a couple of seconds after you change it and comes back next time you execute. Separate from the named configs above.",
})

Tabs.settings:Button({
	Title = "Delete Autosave Config",
	Desc = "Wipes the saved config and goes back to defaults on next execute",
	Icon = "lucide:trash-2",
	Callback = function()
		if not Hub.config then
			WindUI:Notify({ Title = "Config", Content = "Nothing to delete.", Duration = 3, Icon = "x" })
			return
		end
		Hub.cfgWiped = true
		Hub.hudPos = {}

		local ok = pcall(function()
			Hub.config:Delete()
		end)

		pcall(function()
			if delfile and isfile and isfile(Hub.hudFile) then
				delfile(Hub.hudFile)
			end
		end)

		WindUI:Notify({
			Title = ok and "Config Deleted!" or "Config",
			Content = ok and "Re-execute the script to come up on defaults." or "Could not delete the config file.",
			Duration = 6,
			Icon = ok and "check" or "x",
		})
	end,
})

tintButtonByText("Load Config", Color3.fromHex("#86EFAC"))
tintButtonByText("Save Config", Color3.fromHex("#FDE68A"))
tintButtonByText("Delete Config", Color3.fromHex("#FCA5A5"))
tintButtonByText("Delete Autosave Config", Color3.fromHex("#FCA5A5"))

do
	local ProximityPromptService = game:GetService("ProximityPromptService")
	local TextChatService = game:GetService("TextChatService")

	local Ported = {
		knifeAuraOn = false,
		knifeAuraRange = 5,
		autoKillEveryoneOn = false,
		autoKillSheriffOn = false,
		autoShootOn = false,
		gunAuraOn = false,
		gunAuraRange = 5,
		gunDropNotifyOn = false,
		gunPickupNotifyOn = false,
		autoEquipGunOn = false,
		autoNotifyRolesOn = false,
		hitboxOn = false,
		hitboxSize = Vector3.new(2, 2, 2),
		hitboxTransparency = 0.75,
		hitboxColor = Color3.fromRGB(250, 250, 250),
		hitboxMaterial = "Plastic",
		hitboxOriginalColor = Color3.fromRGB(250, 250, 250),
		hitboxOriginalSize = Vector3.new(2, 1, 1),
		orbitOn = false,
		orbitSpeed = 5,
		orbitOffset = CFrame.new(6, 0, 0),
		spinOn = false,
		spinSpeed = Vector3.new(0, 5, 0),
		savedPosition = nil,
		loopFirstPersonOn = false,
		removeChromaOn = false,
		removePetsOn = false,
		removeTrapsOn = false,
		removeCoinsOn = false,
		removeCorpsesOn = false,
		disableFootstepsOn = false,
		muteCoinSoundOn = false,
		disableBankScannerOn = false,
		instantInteractConn = nil,
		promptDistances = {},
		gunDrop = nil,
		gen = {},
		conns = {},
	}
	Hub.ported = Ported

	local COIN_SOUNDS = {
		CoinSound = true,
		EggSound = true,
		BeachBallSound = true,
		SnowTokenSound = true,
		CandySound = true,
		HeartSound = true,
	}

	local HITBOX_MATERIALS = {
		"Plastic", "SmoothPlastic", "Neon", "Wood", "ForceField", "WoodPlanks", "Marble", "Slate", "Concrete", "Granite",
		"Brick", "Pebble", "Cobblestone", "CorrodedMetal", "DiamondPlate", "Foil", "Metal", "Grass", "Sand", "Fabric", "Ice",
	}

	local function notify(title, content, icon)
		WindUI:Notify({ Title = title, Content = content, Duration = 3, Icon = icon or "info" })
	end

	local function sliderNumber(value)
		return tonumber(value) or type(value) == "table" and tonumber(value.Value)
	end

	local function myCharacter()
		return localPlayer and localPlayer.Character
	end

	local function myRoot()
		local character = myCharacter()
		return character and character:FindFirstChild("HumanoidRootPart")
	end

	local function isAlive(player)
		local character = player and player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		return humanoid ~= nil and humanoid.Health > 0
	end

	local function roundActive()
		if Hub.inActiveRound then
			local ok, active = pcall(Hub.inActiveRound)
			return ok and active
		end
		return true
	end

	local function runLoop(key, interval, body)
		Ported.gen[key] = (Ported.gen[key] or 0) + 1
		local generation = Ported.gen[key]

		task.spawn(function()
			while Ported.gen[key] == generation and _G.ChaosHub == Window do
				local ok, err = pcall(body)
				if not ok then
					warn("[Chaos] " .. key .. ": " .. tostring(err))
				end
				task.wait(interval)
			end
		end)
	end

	local function stopLoop(key)
		Ported.gen[key] = (Ported.gen[key] or 0) + 1
	end

	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		Ported.conns[#Ported.conns + 1] = connection
		return connection
	end

	local function targetPlayer()
		local name = getSpamFlingTarget and getSpamFlingTarget()
		local player = name and Players:FindFirstChild(name)
		if not player then
			notify("Error!", "Pick a player in Fling > Target Player first!", "x")
		end
		return player
	end

	local function setGunDrop(object)
		Ported.gunDrop = object

		if Ported.gunDropNotifyOn then
			local root = myRoot()
			if root and object:IsA("BasePart") then
				local distance = math.floor((object.Position - root.Position).Magnitude)
				notify("Gun Dropped", "The gun was dropped from " .. distance .. " studs away.", "info")
			end
		end
	end

	local function onGunDropRemoved(object)
		if object ~= Ported.gunDrop then
			return
		end
		Ported.gunDrop = nil

		if not (Ported.gunPickupNotifyOn or Ported.autoEquipGunOn) then
			return
		end

		task.spawn(function()
			task.wait(0.5)
			local sheriff = getSheriff()
			if not sheriff then
				return
			end

			if Ported.gunPickupNotifyOn then
				notify("Gun Picked Up", sheriff.Name .. " grabbed the gun.", "info")
			end

			if Ported.autoEquipGunOn and sheriff == localPlayer then
				local character = myCharacter()
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local backpack = localPlayer:FindFirstChildOfClass("Backpack")
				local gun = backpack and backpack:FindFirstChild("Gun")
				if humanoid and gun then
					humanoid:EquipTool(gun)
				end
			end
		end)
	end

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant.Name == "GunDrop" and descendant:IsA("BasePart") then
			Ported.gunDrop = descendant
		end
	end

	connect(Workspace.DescendantAdded, function(descendant)
		if descendant.Name == "GunDrop" and descendant:IsA("BasePart") then
			setGunDrop(descendant)
		end
	end)

	connect(Workspace.DescendantRemoving, onGunDropRemoved)

	local function bringGun(gun, root)
		local original = gun.CFrame
		local count = 0

		while count < 6 and gun.Parent do
			gun.CFrame = root.CFrame
			task.wait(0.1)
			count += 1
		end

		if gun.Parent then
			gun.CFrame = original
		end
	end

	local function knifeAuraStep()
		if not Ported.knifeAuraOn or getMurderer() ~= localPlayer or not roundActive() then
			return
		end
		local targets = Hub.getAlivePlayersInRange(Ported.knifeAuraRange)
		if #targets > 0 then
			Hub.stabPlayers(targets)
		end
	end

	local function autoKillEveryoneStep()
		if not Ported.autoKillEveryoneOn or getMurderer() ~= localPlayer or not roundActive() then
			return
		end
		local targets = Hub.getAlivePlayersInRange(nil)
		if #targets > 0 then
			Hub.stabPlayers(targets)
		end
	end

	local function autoKillSheriffStep()
		if not Ported.autoKillSheriffOn or getMurderer() ~= localPlayer or not roundActive() then
			return
		end
		local sheriff = getSheriff()
		if sheriff and sheriff ~= localPlayer and isAlive(sheriff) then
			Hub.stabPlayers({ sheriff })
		end
	end

	local function autoShootStep()
		if not Ported.autoShootOn or getSheriff() ~= localPlayer or not roundActive() then
			return
		end
		local murderer = getMurderer()
		if not murderer or murderer == localPlayer or not isAlive(murderer) then
			return
		end
		local root = myRoot()
		local murdererRoot = murderer.Character:FindFirstChild("HumanoidRootPart")
		if not root or not murdererRoot then
			return
		end
		if (root.Position - murdererRoot.Position).Magnitude > 300 then
			return
		end
		if wallCheckOn and not hasLineOfSight(murderer.Character, myCharacter():FindFirstChild("RightHand") or root) then
			return
		end
		shootMurderer()
	end

	local function gunAuraStep()
		if not Ported.gunAuraOn or getMurderer() == localPlayer or not isAlive(localPlayer) then
			return
		end
		local gun = Ported.gunDrop
		local root = myRoot()
		if not gun or not gun.Parent or not root then
			return
		end
		if (root.Position - gun.Position).Magnitude > Ported.gunAuraRange then
			return
		end
		bringGun(gun, root)
		task.wait(0.5)
	end

	local function stealGun()
		if getMurderer() == localPlayer or not isAlive(localPlayer) then
			notify("Error!", "You can't steal the gun as the murderer or while dead.", "x")
			return
		end
		local sheriff = getSheriff()
		if not sheriff or sheriff == localPlayer then
			notify("Error!", "No sheriff to take the gun from.", "x")
			return
		end

		task.spawn(function()
			flingPlayer(sheriff)
			local startTime = os.clock()

			repeat
				if os.clock() - startTime > 5 then
					notify("Steal Gun", "The gun didn't drop in time.", "x")
					return
				end
				task.wait()
			until Ported.gunDrop and Ported.gunDrop.Parent

			local root = myRoot()
			if not root or not isAlive(localPlayer) then
				return
			end
			bringGun(Ported.gunDrop, root)
		end)
	end

	local function forEachOtherRoot(callback)
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				local root = player.Character:FindFirstChild("HumanoidRootPart")
				if root then
					callback(root)
				end
			end
		end
	end

	local function hitboxStep()
		if not Ported.hitboxOn then
			return
		end
		forEachOtherRoot(function(root)
			root.Transparency = Ported.hitboxTransparency
			root.Material = Ported.hitboxMaterial
			root.Color = Ported.hitboxColor
			root.Size = Ported.hitboxSize
			root.CanCollide = false
		end)
	end

	local function restoreHitboxes()
		forEachOtherRoot(function(root)
			pcall(function()
				root.Transparency = 1
				root.Material = "Plastic"
				root.Color = Ported.hitboxOriginalColor
				root.Size = Ported.hitboxOriginalSize
				root.CanCollide = true
			end)
		end)
	end

	local function notifyRoles()
		local murderer = getMurderer()
		local sheriff = getSheriff()
		if murderer then
			notify("Roles", murderer.Name .. " is the Murderer", "info")
		end
		if sheriff then
			notify("Roles", sheriff.Name .. " is the Sheriff", "info")
		end
		if not murderer and not sheriff then
			notify("Roles", "No roles found yet.", "x")
		end
	end

	local function sendChat(message)
		local channels = TextChatService:FindFirstChild("TextChannels")
		local general = channels and channels:FindFirstChild("RBXGeneral")
		if not general then
			notify("Error!", "RBXGeneral chat channel not found.", "x")
			return false
		end
		general:SendAsync(message)
		return true
	end

	local function exposeMurderer()
		local murderer = getMurderer()
		if murderer then
			sendChat("Murderer is: " .. murderer.Name)
		end
	end

	local function exposeSheriff()
		local sheriff = getSheriff()
		if sheriff then
			sendChat("Sheriff is: " .. sheriff.Name)
		end
	end

	local lastRoles = { murderer = nil, sheriff = nil }

	local function autoNotifyRolesStep()
		if not Ported.autoNotifyRolesOn then
			return
		end
		local murderer = getMurderer()
		local sheriff = getSheriff()
		if murderer ~= lastRoles.murderer or sheriff ~= lastRoles.sheriff then
			lastRoles.murderer = murderer
			lastRoles.sheriff = sheriff
			if murderer or sheriff then
				notifyRoles()
			end
		end
	end

	local function orbitWorker()
		Ported.gen.orbit = (Ported.gen.orbit or 0) + 1
		local generation = Ported.gen.orbit

		task.spawn(function()
			local savedFrame = nil
			local angle = 0

			while Ported.orbitOn and Ported.gen.orbit == generation and _G.ChaosHub == Window do
				RunService.Heartbeat:Wait()
				local root = myRoot()
				local name = getSpamFlingTarget and getSpamFlingTarget()
				local target = name and Players:FindFirstChild(name)
				local targetRoot = target and target ~= localPlayer and target.Character and target.Character:FindFirstChild("HumanoidRootPart")

				if root and targetRoot then
					if not savedFrame then
						savedFrame = root.CFrame
					end
					angle += Ported.orbitSpeed
					root.CFrame = CFrame.new(targetRoot.Position) * CFrame.Angles(0, math.rad(angle), 0) * Ported.orbitOffset
				elseif root and savedFrame then
					root.CFrame = savedFrame
					root.Velocity = Vector3.zero
					savedFrame = nil
				end
			end

			local root = myRoot()
			if root and savedFrame then
				root.CFrame = savedFrame
				root.Velocity = Vector3.zero
			end
		end)
	end

	local function stopSpin()
		local root = myRoot()
		local angular = root and root:FindFirstChild("angular")
		if angular and angular:IsA("BodyAngularVelocity") then
			angular:Destroy()
		end
	end

	local function spinStep()
		if not Ported.spinOn then
			return
		end
		local root = myRoot()
		if not root then
			return
		end
		local angular = root:FindFirstChild("angular")
		if not angular then
			angular = Instance.new("BodyAngularVelocity")
			angular.Name = "angular"
			angular.MaxTorque = Vector3.new(0, math.huge, 0)
			angular.Parent = root
		end
		angular.AngularVelocity = Ported.spinSpeed
	end

	local function spectate(player)
		local camera = Workspace.CurrentCamera
		if camera and player and player.Character then
			camera.CameraSubject = player.Character
		end
	end

	local function unspectate()
		local camera = Workspace.CurrentCamera
		local character = myCharacter()
		if camera and character then
			camera.CameraSubject = character:FindFirstChildOfClass("Humanoid") or character
		end
	end

	local function firstPerson()
		localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
	end

	local function cleanupMatch(object)
		local name = object.Name
		if Ported.removeChromaOn and name == "Chroma" then
			return true
		end
		if Ported.removePetsOn and name == "Pets" then
			return true
		end
		if Ported.removeTrapsOn and name == "Trap" and object.ClassName == "Model" then
			return true
		end
		if Ported.removeCorpsesOn and name == "Raggy" then
			return true
		end
		if Ported.removeCoinsOn and name == "Coin_Server" then
			return true
		end
		if Ported.disableFootstepsOn and name == "Footsteps" then
			return true
		end
		return false
	end

	local function applyToObject(object)
		if cleanupMatch(object) then
			pcall(function()
				object:Destroy()
			end)
			return
		end
		if Ported.muteCoinSoundOn and object.ClassName == "Sound" and COIN_SOUNDS[object.Name] then
			object.Volume = 0
		end
		if object.Name == "Sensor" and object.Parent and object.Parent.Name == "MetalDetector" then
			pcall(function()
				object.CanTouch = not Ported.disableBankScannerOn
			end)
		end
	end

	local function sweepWorld()
		for _, descendant in ipairs(Workspace:GetDescendants()) do
			applyToObject(descendant)
		end
	end

	connect(Workspace.DescendantAdded, function(descendant)
		if Ported.removeChromaOn or Ported.removePetsOn or Ported.removeTrapsOn or Ported.removeCorpsesOn
			or Ported.removeCoinsOn or Ported.disableFootstepsOn or Ported.muteCoinSoundOn or Ported.disableBankScannerOn then
			task.defer(applyToObject, descendant)
		end
	end)

	local function removeBarriers()
		local count = 0
		for _, descendant in ipairs(Workspace:GetDescendants()) do
			if descendant.Name == "InvisWall" or descendant.Name == "GlitchProof" then
				pcall(function()
					descendant:Destroy()
				end)
				count += 1
			end
		end
		notify("Barriers", "Removed " .. count .. " barrier part(s).", "check")
	end

	local function setNoRespawnDelay(enabled)
		local playerGui = localPlayer:FindFirstChild("PlayerGui")
		local mainGui = playerGui and playerGui:FindFirstChild("MainGUI")
		if mainGui then
			mainGui.ResetOnSpawn = not enabled
		end
	end

	local function firePrompt(prompt)
		if fireproximityprompt then
			fireproximityprompt(prompt)
			return
		end
		local duration = prompt.HoldDuration
		local distance = prompt.MaxActivationDistance
		local enabled = prompt.Enabled
		local lineOfSight = prompt.RequiresLineOfSight
		prompt.MaxActivationDistance = math.huge
		prompt.HoldDuration = 0
		prompt.Enabled = true
		prompt.RequiresLineOfSight = false
		task.wait()
		prompt:InputHoldBegin()
		prompt:InputHoldEnd()
		prompt.HoldDuration = duration
		prompt.MaxActivationDistance = distance
		prompt.Enabled = enabled
		prompt.RequiresLineOfSight = lineOfSight
	end

	local function setUnlimitedPrompts(enabled)
		for _, object in ipairs(Workspace:GetDescendants()) do
			if object.ClassName == "ProximityPrompt" then
				if enabled then
					if Ported.promptDistances[object] == nil then
						Ported.promptDistances[object] = object.MaxActivationDistance
					end
					object.MaxActivationDistance = 999999
				elseif Ported.promptDistances[object] then
					object.MaxActivationDistance = Ported.promptDistances[object]
					Ported.promptDistances[object] = nil
				end
			end
		end
	end

	local function fireAllPrompts()
		local count = 0
		for _, object in ipairs(Workspace:GetDescendants()) do
			if object.ClassName == "ProximityPrompt" then
				task.spawn(pcall, firePrompt, object)
				count += 1
			end
		end
		notify("Prompts", "Fired " .. count .. " prompt(s).", "check")
	end

	Ported.stopAll = function()
		for _, key in ipairs({ "knifeAuraOn", "autoKillEveryoneOn", "autoKillSheriffOn", "autoShootOn", "gunAuraOn",
			"autoNotifyRolesOn", "orbitOn", "spinOn", "loopFirstPersonOn" }) do
			Ported[key] = false
		end
		for key in pairs(Ported.gen) do
			Ported.gen[key] += 1
		end
		if Ported.hitboxOn then
			Ported.hitboxOn = false
			restoreHitboxes()
		end
		pcall(stopSpin)
		if Ported.instantInteractConn then
			pcall(function()
				Ported.instantInteractConn:Disconnect()
			end)
			Ported.instantInteractConn = nil
		end
		pcall(setUnlimitedPrompts, false)
		Hub.dropConns(Ported.conns)
	end

	Tabs.combat:Section({ Title = "Murderer — auto" })

	Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Toggle({
		Title = "Knife Aura",
		Flag = "Toggle_Knife_Aura",
		Desc = "Stabs anyone inside the range every half second. Murderer only.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.knifeAuraOn = enabled
			if enabled then
				runLoop("knifeAura", 0.5, knifeAuraStep)
			else
				stopLoop("knifeAura")
			end
		end,
	})

	Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Slider({
		Title = "Knife Aura Range",
		Flag = "Slider_Knife_Aura_Range",
		Desc = "Studs around you that Knife Aura reaches.",
		Step = 1,
		Value = { Min = 1, Max = 255, Default = 5 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Ported.knifeAuraRange = num
			end
		end,
	})

	Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Toggle({
		Title = "Auto Kill Everyone",
		Flag = "Toggle_Auto_Kill_Everyone",
		Desc = "Stabs every living player each half second while you're the murderer.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.autoKillEveryoneOn = enabled
			if enabled then
				runLoop("autoKillEveryone", 0.5, autoKillEveryoneStep)
			else
				stopLoop("autoKillEveryone")
			end
		end,
	})

	Hub.knifeEls[#Hub.knifeEls + 1] = Tabs.combat:Toggle({
		Title = "Auto Kill Sheriff",
		Flag = "Toggle_Auto_Kill_Sheriff",
		Desc = "Stabs the sheriff each half second while you're the murderer.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.autoKillSheriffOn = enabled
			if enabled then
				runLoop("autoKillSheriff", 0.5, autoKillSheriffStep)
			else
				stopLoop("autoKillSheriff")
			end
		end,
	})

	Tabs.combat:Section({ Title = "Sheriff — auto" })

	Hub.gunEls[#Hub.gunEls + 1] = Tabs.combat:Toggle({
		Title = "Auto Shoot Murderer",
		Flag = "Toggle_Auto_Shoot_Murderer",
		Desc = "Shoots the murderer by itself when in range (300 studs). Respects Wall Check.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.autoShootOn = enabled
			if enabled then
				runLoop("autoShoot", 0.5, autoShootStep)
			else
				stopLoop("autoShoot")
			end
		end,
	})

	Tabs.combat:Toggle({
		Title = "Auto Equip Gun On Pickup",
		Flag = "Toggle_Auto_Equip_Gun_On_Pickup",
		Desc = "Equips the gun as soon as you pick it up.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.autoEquipGunOn = enabled
		end,
	})

	Tabs.combat:Section({ Title = "Dropped Gun" })

	Tabs.combat:Toggle({
		Title = "Gun Aura",
		Flag = "Toggle_Gun_Aura",
		Desc = "Pulls the dropped gun to you when it's inside the range.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.gunAuraOn = enabled
			if enabled then
				runLoop("gunAura", 0.1, gunAuraStep)
			else
				stopLoop("gunAura")
			end
		end,
	})

	Tabs.combat:Slider({
		Title = "Gun Aura Range",
		Flag = "Slider_Gun_Aura_Range",
		Desc = "Studs around you that Gun Aura reaches.",
		Step = 1,
		Value = { Min = 1, Max = 20, Default = 5 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Ported.gunAuraRange = num
			end
		end,
	})

	Tabs.combat:Button({
		Title = "Steal Gun",
		Desc = "Flings the sheriff, then pulls the dropped gun to you.",
		Callback = stealGun,
	})

	Tabs.combat:Toggle({
		Title = "Gun Drop Notify",
		Flag = "Toggle_Gun_Drop_Notify",
		Desc = "Tells you how far away the gun dropped.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.gunDropNotifyOn = enabled
		end,
	})

	Tabs.combat:Toggle({
		Title = "Gun Pickup Notify",
		Flag = "Toggle_Gun_Pickup_Notify",
		Desc = "Tells you who picked the gun up.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.gunPickupNotifyOn = enabled
		end,
	})

	Tabs.combat:Section({ Title = "Hitbox Expander" })

	Tabs.combat:Toggle({
		Title = "Enable Hitbox Expander",
		Flag = "Toggle_Hitbox_Expander",
		Desc = "Makes other players' root parts bigger.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.hitboxOn = enabled
			if enabled then
				runLoop("hitbox", 0.25, hitboxStep)
			else
				stopLoop("hitbox")
				restoreHitboxes()
			end
		end,
	})

	Tabs.combat:Colorpicker({
		Title = "Hitbox Color",
		Flag = "Colorpicker_Hitbox_Color",
		Default = Color3.fromRGB(250, 250, 250),
		Callback = function(color)
			Ported.hitboxColor = color
		end,
	})

	Tabs.combat:Slider({
		Title = "Hitbox Size",
		Flag = "Slider_Hitbox_Size",
		Step = 1,
		Value = { Min = 1, Max = 10, Default = 2 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Ported.hitboxSize = Vector3.new(num, num, num)
			end
		end,
	})

	Tabs.combat:Slider({
		Title = "Hitbox Transparency (%)",
		Flag = "Slider_Hitbox_Transparency",
		Step = 1,
		Value = { Min = 1, Max = 100, Default = 75 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Ported.hitboxTransparency = num / 100
			end
		end,
	})

	Tabs.combat:Dropdown({
		Title = "Hitbox Shape Type",
		Flag = "Dropdown_Hitbox_Shape_Type",
		Multi = false,
		Value = "Plastic",
		Values = HITBOX_MATERIALS,
		Callback = function(selected)
			if type(selected) == "string" then
				Ported.hitboxMaterial = selected
			end
		end,
	})

	Tabs.fling:Section({ Title = "Roles" })

	Tabs.fling:Button({
		Title = "Notify Roles",
		Desc = "Shows who the murderer and sheriff are.",
		Callback = notifyRoles,
	})

	Tabs.fling:Toggle({
		Title = "Auto Notify Roles",
		Flag = "Toggle_Auto_Notify_Roles",
		Desc = "Shows the roles by itself whenever they change.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.autoNotifyRolesOn = enabled
			if enabled then
				lastRoles.murderer = nil
				lastRoles.sheriff = nil
				runLoop("autoNotifyRoles", 1, autoNotifyRolesStep)
			else
				stopLoop("autoNotifyRoles")
			end
		end,
	})

	Tabs.fling:Button({
		Title = "Expose Murderer",
		Desc = "Says the murderer's name in chat.",
		Callback = exposeMurderer,
	})

	Tabs.fling:Button({
		Title = "Expose Sheriff",
		Desc = "Says the sheriff's name in chat.",
		Callback = exposeSheriff,
	})

	Tabs.fling:Section({ Title = "Spectate" })

	Tabs.fling:Button({
		Title = "Spectate Murderer",
		Callback = function()
			local murderer = getMurderer()
			if murderer then
				spectate(murderer)
			else
				notify("Error!", "No murderer this round!", "x")
			end
		end,
	})

	Tabs.fling:Button({
		Title = "Spectate Sheriff",
		Callback = function()
			local sheriff = getSheriff()
			if sheriff then
				spectate(sheriff)
			else
				notify("Error!", "No sheriff this round!", "x")
			end
		end,
	})

	Tabs.fling:Button({
		Title = "Spectate Target",
		Desc = "Watches the player picked in Target Player.",
		Callback = function()
			spectate(targetPlayer())
		end,
	})

	Tabs.fling:Button({
		Title = "Stop Spectating",
		Callback = unspectate,
	})

	Tabs.fling:Section({ Title = "Orbit" })

	Tabs.fling:Toggle({
		Title = "Orbit Target",
		Flag = "Toggle_Orbit_Target",
		Desc = "Circles the player picked in Target Player.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.orbitOn = enabled
			if enabled then
				orbitWorker()
			end
		end,
	})

	Tabs.fling:Slider({
		Title = "Orbit Speed",
		Flag = "Slider_Orbit_Speed",
		Step = 1,
		Value = { Min = 1, Max = 20, Default = 5 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Ported.orbitSpeed = num
			end
		end,
	})

	Tabs.fling:Slider({
		Title = "Orbit Distance",
		Flag = "Slider_Orbit_Distance",
		Step = 1,
		Value = { Min = 1, Max = 10, Default = 6 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Ported.orbitOffset = CFrame.new(num, 0, 0)
			end
		end,
	})

	Tabs.player:Section({ Title = "Position" })

	Tabs.player:Button({
		Title = "Save Position",
		Callback = function()
			local root = myRoot()
			if not root then
				return
			end
			Ported.savedPosition = root.CFrame
			local position = root.Position
			notify("Position", ("Saved %d, %d, %d"):format(position.X // 1, position.Y // 1, position.Z // 1), "check")
		end,
	})

	Tabs.player:Button({
		Title = "Teleport To Saved Position",
		Callback = function()
			local root = myRoot()
			if not root then
				return
			end
			if not Ported.savedPosition then
				notify("Error!", "Save a position first!", "x")
				return
			end
			root.CFrame = Ported.savedPosition
		end,
	})

	Tabs.player:Section({ Title = "Spin" })

	Tabs.player:Toggle({
		Title = "Spin",
		Flag = "Toggle_Spin",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.spinOn = enabled
			if enabled then
				runLoop("spin", 1, spinStep)
			else
				stopLoop("spin")
				pcall(stopSpin)
			end
		end,
	})

	Tabs.player:Slider({
		Title = "Spin Speed",
		Flag = "Slider_Spin_Speed",
		Step = 1,
		Value = { Min = 1, Max = 40, Default = 5 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Ported.spinSpeed = Vector3.new(0, num, 0)
			end
		end,
	})

	Tabs.player:Section({ Title = "Proximity Prompts" })

	Tabs.player:Toggle({
		Title = "Instant Interact",
		Flag = "Toggle_Instant_Interact",
		Desc = "Finishes hold-to-interact prompts the moment you start holding.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			if Ported.instantInteractConn then
				pcall(function()
					Ported.instantInteractConn:Disconnect()
				end)
				Ported.instantInteractConn = nil
			end
			if enabled then
				Ported.instantInteractConn = ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
					pcall(firePrompt, prompt)
				end)
			end
		end,
	})

	Tabs.player:Toggle({
		Title = "No Interactions Distance Limit",
		Flag = "Toggle_No_Interactions_Distance_Limit",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			pcall(setUnlimitedPrompts, enabled)
		end,
	})

	Tabs.player:Button({
		Title = "Fire All Interactions",
		Callback = fireAllPrompts,
	})

	Tabs.visuals:Section({ Title = "Camera" })

	Tabs.visuals:Slider({
		Title = "Field Of View",
		Flag = "Slider_Field_Of_View",
		Step = 1,
		Value = { Min = 1, Max = 100, Default = 70 },
		Callback = function(value)
			local num = sliderNumber(value)
			local camera = Workspace.CurrentCamera
			if num and camera then
				camera.FieldOfView = num
			end
		end,
	})

	Tabs.visuals:Slider({
		Title = "Min Distance Zoom",
		Flag = "Slider_Min_Distance_Zoom",
		Step = 0.5,
		Value = { Min = 0, Max = 1000, Default = 0.5 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				localPlayer.CameraMinZoomDistance = num
			end
		end,
	})

	Tabs.visuals:Slider({
		Title = "Max Distance Zoom",
		Flag = "Slider_Max_Distance_Zoom",
		Step = 1,
		Value = { Min = 0, Max = 1000, Default = 128 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				localPlayer.CameraMaxZoomDistance = num
			end
		end,
	})

	Tabs.visuals:Toggle({
		Title = "Loop To First Person Camera",
		Flag = "Toggle_Loop_First_Person",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Ported.loopFirstPersonOn = enabled
			if enabled then
				runLoop("firstPerson", 0.5, firstPerson)
			else
				stopLoop("firstPerson")
				localPlayer.CameraMode = Enum.CameraMode.Classic
			end
		end,
	})

	Tabs.visuals:Button({
		Title = "To First Person Camera",
		Callback = function()
			firstPerson()
			task.delay(0.1, function()
				if not Ported.loopFirstPersonOn then
					localPlayer.CameraMode = Enum.CameraMode.Classic
				end
			end)
		end,
	})

	Tabs.visuals:Section({ Title = "World Cleanup" })

	Tabs.visuals:Button({
		Title = "Remove Barriers",
		Desc = "Deletes InvisWall and GlitchProof parts.",
		Callback = removeBarriers,
	})

	local function cleanupToggle(title, flag, key, desc)
		Tabs.visuals:Toggle({
			Title = title,
			Flag = flag,
			Desc = desc,
			Type = "Toggle",
			Value = false,
			Callback = function(enabled)
				Ported[key] = enabled
				if enabled or key == "disableBankScannerOn" then
					task.spawn(sweepWorld)
				end
			end,
		})
	end

	cleanupToggle("Disable Footsteps", "Toggle_Disable_Footsteps", "disableFootstepsOn", "Removes the footsteps perk trail.")
	cleanupToggle("Auto Remove Chroma Effects", "Toggle_Auto_Remove_Chroma", "removeChromaOn", nil)
	cleanupToggle("Auto Remove Pets Display", "Toggle_Auto_Remove_Pets", "removePetsOn", nil)
	cleanupToggle("Auto Remove Traps", "Toggle_Auto_Remove_Traps", "removeTrapsOn", nil)
	cleanupToggle("Auto Remove Coins", "Toggle_Auto_Remove_Coins", "removeCoinsOn", "Turn this off while Coin Autofarm runs.")
	cleanupToggle("Auto Remove Corpses", "Toggle_Auto_Remove_Corpses", "removeCorpsesOn", nil)
	cleanupToggle("Mute Coin Sound", "Toggle_Mute_Coin_Sound", "muteCoinSoundOn", nil)
	cleanupToggle("Disable Bank Scanner", "Toggle_Disable_Bank_Scanner", "disableBankScannerOn", nil)

	Tabs.visuals:Toggle({
		Title = "No Respawn Delay",
		Flag = "Toggle_No_Respawn_Delay",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			pcall(setNoRespawnDelay, enabled)
		end,
	})

	styleToggles(ICON.mono)
end

do
	local Lighting = game:GetService("Lighting")

	local Pulse = {
		roleFarm = {
			inno = false,
			sheriff = false,
			murder = false,
			exp = false,
			state = "Off",
			role = nil,
			kills = 0,
			seen = {},
			flung = setmetatable({}, { __mode = "k" }),
			flingWait = 0,
		},
		autoPrestigeOn = false,
		prestigeLast = 0,
		prestigeDone = 0,
		prestigeLevel = nil,
		prestigeRank = nil,
		antiCoinOn = false,
		antiCoinStrict = false,
		coinTouch = setmetatable({}, { __mode = "k" }),
		charTouch = setmetatable({}, { __mode = "k" }),
		touchFlingOn = false,
		touchFlingBusy = false,
		touchFlingLast = setmetatable({}, { __mode = "k" }),
		clickFlingOn = false,
		clickHighlight = nil,
		gravityOn = false,
		gravityValue = 196,
		gravityBase = nil,
		hipOn = false,
		hipValue = 4,
		hipHum = nil,
		hipBase = nil,
		glitch = { on = false, max = 120, accel = 60, cur = 0, air = false, landAt = 0 },
		korbloxOn = false,
		headlessOn = false,
		korbloxParts = {},
		korbloxSaved = {},
		korbloxMesh = nil,
		headlessSaved = {},
		noclipCamOn = false,
		occlusionBase = nil,
		antiGlareOn = false,
		darken = 0,
		lightBase = nil,
		no3dOn = false,
		no3dFps = 15,
		fpsBefore = nil,
		bgSaverOn = false,
		bgOff = false,
		bgCap = nil,
		roundTimerOn = false,
		roundTimerGui = nil,
		joinJobId = "",
		teleportBusy = false,
		gen = {},
		conns = {},
	}
	Hub.pulse = Pulse

	local KORBLOX_MESH = "rbxassetid://9598310133"
	local KORBLOX_TEXTURE = "rbxassetid://902843398"
	local DEFAULT_FPS_CAP = 240

	local function notify(title, content, icon)
		WindUI:Notify({ Title = title, Content = content, Duration = 3, Icon = icon or "info" })
	end

	local function sliderNumber(value)
		return tonumber(value) or type(value) == "table" and tonumber(value.Value)
	end

	local function myCharacter()
		return localPlayer and localPlayer.Character
	end

	local function myRoot()
		local character = myCharacter()
		return character and character:FindFirstChild("HumanoidRootPart")
	end

	local function myHumanoid()
		local character = myCharacter()
		return character and character:FindFirstChildOfClass("Humanoid")
	end

	local function isAlive(player)
		local character = player and player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		return humanoid ~= nil and humanoid.Health > 0
	end

	local function runLoop(key, interval, body)
		Pulse.gen[key] = (Pulse.gen[key] or 0) + 1
		local generation = Pulse.gen[key]

		task.spawn(function()
			while Pulse.gen[key] == generation and _G.ChaosHub == Window do
				local ok, err = pcall(body)
				if not ok then
					warn("[Chaos] " .. key .. ": " .. tostring(err))
				end
				task.wait(interval)
			end
		end)
	end

	local function stopLoop(key)
		Pulse.gen[key] = (Pulse.gen[key] or 0) + 1
	end

	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		Pulse.conns[#Pulse.conns + 1] = connection
		return connection
	end

	local function guiParent()
		return gethui and gethui() or CoreGui
	end

	local roundClient = nil
	local roleCache, roleTime, roleBusy = nil, -100, false

	local function fetchRoleData()
		if not roundClient then
			local modules = ReplicatedStorage:FindFirstChild("Modules")
			local module = modules and modules:FindFirstChild("CurrentRoundClient")
			if module then
				local ok, result = pcall(require, module)
				if ok and type(result) == "table" then
					roundClient = result
				end
			end
		end

		if roundClient and type(roundClient.GetLatestPlayerData) == "function" then
			local ok, data = pcall(roundClient.GetLatestPlayerData)
			if ok and type(data) == "table" then
				return data
			end
		end

		local remote = ReplicatedStorage:FindFirstChild("GetPlayerData", true)
		if remote and remote:IsA("RemoteFunction") then
			local ok, data = pcall(function()
				return remote:InvokeServer()
			end)
			if ok and type(data) == "table" then
				return data
			end
		end

		return nil
	end

	local function roleData()
		if not roleBusy and os.clock() - roleTime > 0.5 then
			roleBusy = true
			task.spawn(function()
				local data = fetchRoleData()
				roleTime, roleBusy = os.clock(), false
				if data then
					roleCache = data
				end
			end)
		end
		return roleCache
	end

	local function entryAlive(entry)
		return type(entry) == "table" and entry.Role ~= nil and entry.Dead ~= true and entry.Killed ~= true
	end

	local function myRole(data)
		local entry = data and data[localPlayer.Name]
		if entryAlive(entry) then
			return tostring(entry.Role)
		end
		return nil
	end

	local function whoHasRole(data, needle)
		for name, entry in pairs(data or {}) do
			if entryAlive(entry) and tostring(entry.Role):lower():find(needle, 1, true) then
				local player = Players:FindFirstChild(name)
				if player and player ~= localPlayer and isAlive(player) then
					return player
				end
			end
		end
		return nil
	end

	local function lobbyCFrame()
		local lobby = Workspace:FindFirstChild("RegularLobby") or Workspace:FindFirstChild("Lobby")
		local spot = nil
		if lobby then
			local spawns = lobby:FindFirstChild("Spawns")
			spot = (spawns and spawns:FindFirstChildWhichIsA("BasePart")) or lobby:FindFirstChildWhichIsA("SpawnLocation", true)
		end
		spot = spot or Workspace:FindFirstChildWhichIsA("SpawnLocation", true)
		return spot and spot.CFrame + Vector3.new(0, 4, 0) or nil
	end

	local function currentMapModel()
		for _, child in ipairs(Workspace:GetChildren()) do
			if child:IsA("Model") and not string.find(child.Name, "Lobby", 1, true) then
				if child:FindFirstChild("CoinContainer") or child:FindFirstChild("Spawns") then
					return child
				end
			end
		end
		return nil
	end

	local function moveTo(frame)
		local root = myRoot()
		if not (root and frame) then
			return false
		end
		pcall(function()
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
			root.CFrame = frame
		end)
		return true
	end

	local function teleportToLobby()
		if not moveTo(lobbyCFrame()) then
			notify("Error!", "No lobby spawn found.", "x")
		end
	end

	local function teleportToMap()
		local map = currentMapModel()
		if not map then
			notify("Error!", "No map loaded.", "x")
			return
		end

		local spawnParts = {}
		local spawns = map:FindFirstChild("Spawns")
		if spawns then
			for _, child in ipairs(spawns:GetChildren()) do
				if child:IsA("BasePart") then
					spawnParts[#spawnParts + 1] = child
				end
			end
		end

		if #spawnParts > 0 then
			moveTo(spawnParts[math.random(1, #spawnParts)].CFrame + Vector3.new(0, 4, 0))
			return
		end

		local coins = map:FindFirstChild("CoinContainer")
		local coin = coins and coins:FindFirstChildWhichIsA("BasePart", true)
		if coin then
			moveTo(CFrame.new(coin.Position + Vector3.new(0, 3, 0)))
			return
		end

		moveTo(map:GetPivot() + Vector3.new(0, 6, 0))
	end

	local roleFarm = Pulse.roleFarm

	local function inLobby()
		local root = myRoot()
		local frame = lobbyCFrame()
		return root ~= nil and frame ~= nil and (root.Position - frame.Position).Magnitude < 300
	end

	local function farmToLobby()
		if inLobby() then
			return
		end
		moveTo(lobbyCFrame())
	end

	local function findGun()
		local character = myCharacter()
		local gun = character and character:FindFirstChild("Gun")
		if gun then
			return gun, true
		end
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		return backpack and backpack:FindFirstChild("Gun"), false
	end

	local function touchPart(part)
		local character = myCharacter()
		if not (character and part and firetouchinterest) then
			return
		end
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("BasePart") then
				pcall(function()
					firetouchinterest(child, part, 0)
					firetouchinterest(child, part, 1)
				end)
			end
		end
	end

	local function currentGunDrop()
		local drop = Hub.ported and Hub.ported.gunDrop
		if drop and drop.Parent and drop:IsDescendantOf(Workspace) then
			return drop
		end
		return nil
	end

	local function grabDroppedGun()
		local drop = currentGunDrop()
		if not drop then
			return false
		end

		local startTime = os.clock()
		while os.clock() - startTime < 0.6 and drop.Parent and not findGun() and isAlive(localPlayer) do
			touchPart(drop)
			RunService.Heartbeat:Wait()
		end

		if not findGun() and drop.Parent then
			local root = myRoot()
			startTime = os.clock()
			while root and os.clock() - startTime < 1.2 and drop.Parent and not findGun() and isAlive(localPlayer) do
				pcall(function()
					root.AssemblyLinearVelocity = Vector3.zero
					root.CFrame = CFrame.new(drop.Position + Vector3.new(0, 2.5, 0))
				end)
				touchPart(drop)
				RunService.Heartbeat:Wait()
			end
		end

		farmToLobby()
		return findGun() ~= nil
	end

	local function farmShoot()
		local gun, equipped = findGun()
		if not gun then
			return
		end
		if not equipped then
			local humanoid = myHumanoid()
			if humanoid then
				pcall(function()
					humanoid:EquipTool(gun)
				end)
			end
			return
		end

		local murderer = getMurderer()
		if not murderer or murderer == localPlayer or not isAlive(murderer) then
			return
		end
		local root = myRoot()
		local murdererRoot = murderer.Character and murderer.Character:FindFirstChild("HumanoidRootPart")
		if not root or not murdererRoot or (root.Position - murdererRoot.Position).Magnitude > 300 then
			return
		end
		if wallCheckOn and not hasLineOfSight(murderer.Character, myCharacter():FindFirstChild("RightHand") or root) then
			return
		end
		roleFarm.target = murderer.Name
		shootMurderer()
	end

	local function farmStabAll(data)
		local character = myCharacter()
		if character and not character:FindFirstChild("Knife") then
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			local knife = backpack and backpack:FindFirstChild("Knife")
			local humanoid = myHumanoid()
			if knife and humanoid then
				pcall(function()
					humanoid:EquipTool(knife)
				end)
			end
			return
		end

		local targets = {}
		for _, player in ipairs(Hub.getAlivePlayersInRange(nil)) do
			local entry = data and data[player.Name]
			if entry == nil or entryAlive(entry) then
				targets[#targets + 1] = player
			end
		end
		if #targets > 0 then
			Hub.stabPlayers(targets)
		end
	end

	local function countKills(data)
		for name, entry in pairs(data) do
			if name ~= localPlayer.Name and type(entry) == "table" then
				if entry.Dead == true or entry.Killed == true then
					if roleFarm.seen[name] then
						roleFarm.seen[name] = nil
						if roleFarm.state == "Killing" or (roleFarm.state == "Shooting" and roleFarm.target == name) then
							roleFarm.kills += 1
						end
					end
				else
					roleFarm.seen[name] = true
				end
			end
		end
	end

	local function expInnocent(data)
		if findGun() then
			roleFarm.state = "Shooting"
			farmShoot()
			return
		end

		local holder = whoHasRole(data, "sheriff") or whoHasRole(data, "hero")
		if holder and os.clock() >= roleFarm.flingWait and (roleFarm.flung[holder] or 0) < 4 and not flingActive then
			roleFarm.flung[holder] = (roleFarm.flung[holder] or 0) + 1
			roleFarm.state = "Flinging"
			flingPlayer(holder)
			roleFarm.flingWait = os.clock() + 2.5
			farmToLobby()
			return
		end

		if currentGunDrop() then
			roleFarm.state = "Picking Gun"
			grabDroppedGun()
			return
		end

		farmToLobby()
		roleFarm.state = "Surviving"
	end

	local function roleFarmStep()
		local on = roleFarm
		if not (on.inno or on.sheriff or on.murder or on.exp) then
			roleFarm.state = "Off"
			roleFarm.role = nil
			return
		end

		local data = roleData()
		local role = myRole(data)
		roleFarm.role = role
		if not role or not isAlive(localPlayer) then
			roleFarm.state = "Waiting"
			if not role then
				table.clear(roleFarm.seen)
			end
			return
		end

		countKills(data)
		local lower = role:lower()

		if lower:find("murder", 1, true) then
			if on.murder or on.exp then
				roleFarm.state = "Killing"
				farmStabAll(data)
				return
			end
		elseif lower == "sheriff" or lower == "hero" then
			if on.sheriff and lower == "sheriff" or on.exp then
				roleFarm.state = "Shooting"
				farmShoot()
				return
			elseif on.inno and lower == "hero" then
				farmToLobby()
				roleFarm.state = "Surviving"
				return
			end
		elseif on.exp then
			expInnocent(data)
			return
		elseif on.inno then
			farmToLobby()
			roleFarm.state = "Surviving"
			return
		end

		roleFarm.state = "Waiting"
	end

	local function updateRoleFarmLoop()
		if roleFarm.inno or roleFarm.sheriff or roleFarm.murder or roleFarm.exp then
			if not Pulse.roleFarmRunning then
				Pulse.roleFarmRunning = true
				runLoop("roleFarm", 0.1, roleFarmStep)
			end
		else
			Pulse.roleFarmRunning = false
			stopLoop("roleFarm")
			roleFarm.state = "Off"
			roleFarm.role = nil
		end
	end

	local levelModule, profileData = nil, nil

	local function readLevel()
		if not (levelModule and profileData) then
			pcall(function()
				local modules = ReplicatedStorage:WaitForChild("Modules", 5)
				levelModule = require(modules:WaitForChild("LevelModule", 5))
				profileData = require(modules:WaitForChild("ProfileData", 5))
			end)
		end
		if not (levelModule and profileData) then
			return nil, nil
		end
		local ok, level = pcall(levelModule.GetLevel, profileData.NewXP)
		return ok and tonumber(level) or nil, tonumber(profileData.Prestige) or 0
	end

	local function autoPrestigeStep()
		local level, prestige = readLevel()
		if not level then
			return
		end
		Pulse.prestigeLevel = level
		Pulse.prestigeRank = prestige
		if Pulse.autoPrestigeOn and level >= 100 and prestige < 10 and os.clock() - Pulse.prestigeLast > 15 then
			local remotes = ReplicatedStorage:FindFirstChild("Remotes")
			local inventory = remotes and remotes:FindFirstChild("Inventory")
			local remote = inventory and inventory:FindFirstChild("Prestige")
			if remote and remote:IsA("RemoteEvent") then
				Pulse.prestigeLast = os.clock()
				remote:FireServer()
				Pulse.prestigeDone += 1
				notify("Auto Prestige", "Prestige requested (level " .. level .. ").", "crown")
			end
		end
	end

	local function setCoinUntouchable(part)
		if not part:IsA("BasePart") then
			return
		end
		if Pulse.coinTouch[part] == nil then
			Pulse.coinTouch[part] = part.CanTouch
		end
		if part.CanTouch then
			part.CanTouch = false
		end
	end

	local function sweepCoins()
		for _, child in ipairs(Workspace:GetChildren()) do
			local container = child:FindFirstChild("CoinContainer")
			if container then
				for _, coin in ipairs(container:GetChildren()) do
					pcall(setCoinUntouchable, coin)
				end
			end
		end
	end

	local function lockOwnParts()
		local character = myCharacter()
		if not character then
			return
		end
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("BasePart") then
				if Pulse.charTouch[child] == nil then
					Pulse.charTouch[child] = child.CanTouch
				end
				if child.CanTouch then
					pcall(function()
						child.CanTouch = false
					end)
				end
			end
		end
	end

	local function restoreTouch()
		for part, canTouch in pairs(Pulse.coinTouch) do
			if part.Parent then
				pcall(function()
					part.CanTouch = canTouch
				end)
			end
			Pulse.coinTouch[part] = nil
		end
		for part, canTouch in pairs(Pulse.charTouch) do
			if part.Parent then
				pcall(function()
					part.CanTouch = canTouch
				end)
			end
			Pulse.charTouch[part] = nil
		end
		Pulse.antiCoinStrict = false
	end

	local function antiCoinStep()
		if not Pulse.antiCoinOn then
			return
		end
		sweepCoins()
		if Pulse.antiCoinStrict then
			lockOwnParts()
		end
	end

	connect(Workspace.DescendantAdded, function(descendant)
		if Pulse.antiCoinOn and descendant.Parent and descendant.Parent.Name == "CoinContainer" then
			pcall(setCoinUntouchable, descendant)
		end
	end)

	task.spawn(function()
		local remotes = ReplicatedStorage:WaitForChild("Remotes", 30)
		local gameplay = remotes and remotes:WaitForChild("Gameplay", 30)
		local coinCollected = gameplay and gameplay:WaitForChild("CoinCollected", 30)
		if not coinCollected or _G.ChaosHub ~= Window then
			return
		end
		connect(coinCollected.OnClientEvent, function()
			if Pulse.antiCoinOn and not Pulse.antiCoinStrict then
				Pulse.antiCoinStrict = true
				pcall(lockOwnParts)
				notify("Anti Coin", "A coin still got picked up, strict mode is on.", "shield")
			end
		end)
	end)

	local function flingFromTouch(player)
		if Pulse.touchFlingBusy or flingActive then
			return
		end
		if os.clock() - (Pulse.touchFlingLast[player] or 0) < 1 then
			return
		end
		Pulse.touchFlingBusy = true
		Pulse.touchFlingLast[player] = os.clock()
		task.spawn(function()
			pcall(flingPlayer, player)
			Pulse.touchFlingBusy = false
		end)
	end

	local hookedCharacter = nil

	local function hookTouchFling(character)
		if not character or hookedCharacter == character then
			return
		end
		hookedCharacter = character
		for _, part in ipairs(character:GetChildren()) do
			if part:IsA("BasePart") then
				connect(part.Touched, function(hit)
					if not Pulse.touchFlingOn then
						return
					end
					local model = hit and hit:FindFirstAncestorWhichIsA("Model")
					local player = model and Players:GetPlayerFromCharacter(model)
					if player and player ~= localPlayer and isAlive(player) then
						flingFromTouch(player)
					end
				end)
			end
		end
	end

	local clickRayParams = RaycastParams.new()
	clickRayParams.FilterType = Enum.RaycastFilterType.Exclude

	local function playerModelAt(x, y)
		local camera = Workspace.CurrentCamera
		if not camera then
			return nil
		end
		local ray = camera:ViewportPointToRay(x, y)
		clickRayParams.FilterDescendantsInstances = { myCharacter() }
		local result = Workspace:Raycast(ray.Origin, ray.Direction * 5000, clickRayParams)
		local model = result and result.Instance and result.Instance:FindFirstAncestorWhichIsA("Model")
		local player = model and Players:GetPlayerFromCharacter(model)
		if player and player ~= localPlayer and isAlive(player) then
			return model, player
		end
		return nil
	end

	local function clickHighlight()
		local highlight = Pulse.clickHighlight
		if highlight and highlight.Parent then
			return highlight
		end
		highlight = Instance.new("Highlight")
		highlight.Name = "ChaosClickFlingHL"
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.FillColor = Color3.fromRGB(255, 70, 70)
		highlight.FillTransparency = 0.55
		highlight.OutlineColor = Color3.fromRGB(255, 110, 110)
		highlight.OutlineTransparency = 0
		pcall(function()
			highlight.Parent = guiParent()
		end)
		if not highlight.Parent then
			highlight.Parent = Workspace
		end
		Pulse.clickHighlight = highlight
		return highlight
	end

	connect(RunService.RenderStepped, function()
		if not Pulse.clickFlingOn or not UserInputService.MouseEnabled then
			if Pulse.clickHighlight then
				Pulse.clickHighlight.Adornee = nil
			end
			return
		end
		local mouse = UserInputService:GetMouseLocation()
		local model = playerModelAt(mouse.X, mouse.Y)
		local highlight = clickHighlight()
		highlight.Adornee = model
		if model then
			highlight.FillTransparency = 0.42 + 0.16 * math.abs(0.5 - tick() % 1) * 2
		end
	end)

	connect(UserInputService.InputBegan, function(input, processed)
		if not Pulse.clickFlingOn or processed then
			return
		end
		local x, y
		if input.UserInputType == Enum.UserInputType.Touch then
			x, y = input.Position.X, input.Position.Y
		elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
			local mouse = UserInputService:GetMouseLocation()
			x, y = mouse.X, mouse.Y
		else
			return
		end
		local _, player = playerModelAt(x, y)
		if player and not flingActive then
			task.spawn(pcall, flingPlayer, player)
		end
	end)

	local function applyGravity()
		if Pulse.gravityOn then
			if Pulse.gravityBase == nil then
				Pulse.gravityBase = Workspace.Gravity
			end
			if math.abs(Workspace.Gravity - Pulse.gravityValue) > 0.01 then
				Workspace.Gravity = Pulse.gravityValue
			end
		elseif Pulse.gravityBase ~= nil then
			Workspace.Gravity = Pulse.gravityBase
			Pulse.gravityBase = nil
		end
	end

	local function applyHipHeight()
		local humanoid = myHumanoid()
		if Pulse.hipOn and humanoid then
			if Pulse.hipHum ~= humanoid then
				Pulse.hipHum, Pulse.hipBase = humanoid, humanoid.HipHeight
			end
			if math.abs(humanoid.HipHeight - Pulse.hipValue) > 0.01 then
				humanoid.HipHeight = Pulse.hipValue
			end
		elseif not Pulse.hipOn and Pulse.hipHum then
			if Pulse.hipHum == humanoid and Pulse.hipBase then
				pcall(function()
					humanoid.HipHeight = Pulse.hipBase
				end)
			end
			Pulse.hipHum, Pulse.hipBase = nil, nil
		end
	end

	local glitch = Pulse.glitch

	local function resetGlitch()
		glitch.cur = 0
		glitch.air = false
	end

	connect(RunService.Heartbeat, function(deltaTime)
		if not glitch.on then
			if glitch.cur ~= 0 or glitch.air then
				resetGlitch()
			end
			return
		end

		local humanoid = myHumanoid()
		local root = humanoid and humanoid.RootPart
		if not root or humanoid.Health <= 0 or flyOn or flingActive then
			resetGlitch()
			return
		end

		local state = humanoid:GetState()
		if state == Enum.HumanoidStateType.Climbing or state == Enum.HumanoidStateType.Swimming
			or state == Enum.HumanoidStateType.Seated or state == Enum.HumanoidStateType.Dead then
			resetGlitch()
			return
		end

		deltaTime = math.min(deltaTime or 1 / 60, 0.1)
		local now = os.clock()
		local inAir = state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Jumping
		local move = humanoid.MoveDirection
		local flatMove = Vector3.new(move.X, 0, move.Z)
		local moving = flatMove.Magnitude > 0.1
		local velocity = root.AssemblyLinearVelocity
		local flatVelocity = Vector3.new(velocity.X, 0, velocity.Z)
		local speed = flatVelocity.Magnitude

		if inAir then
			glitch.air = true
			if moving then
				if glitch.cur < humanoid.WalkSpeed then
					glitch.cur = humanoid.WalkSpeed
				end
				if speed > glitch.cur and speed <= glitch.max then
					glitch.cur = speed
				end
				if glitch.cur < glitch.max then
					glitch.cur = math.min(glitch.max, glitch.cur + glitch.accel * deltaTime)
				end
			end
		else
			if glitch.air then
				glitch.air = false
				glitch.landAt = now
			end
			if now - glitch.landAt > 0.3 then
				glitch.cur = 0
			end
		end

		if glitch.cur > glitch.max then
			glitch.cur = glitch.max
		end

		if glitch.cur > 0 and moving and (inAir or now - glitch.landAt <= 0.25) and speed < glitch.cur + 1 then
			local target = flatMove.Unit * glitch.cur
			if (flatVelocity - target).Magnitude > 0.5 then
				root.AssemblyLinearVelocity = Vector3.new(target.X, velocity.Y, target.Z)
			end
		end
	end)

	local function clearKorblox()
		for _, part in ipairs(Pulse.korbloxParts) do
			pcall(function()
				part:Destroy()
			end)
		end
		Pulse.korbloxParts = {}
		for part, saved in pairs(Pulse.korbloxSaved) do
			for property, value in pairs(saved) do
				pcall(function()
					part[property] = value
				end)
			end
		end
		Pulse.korbloxSaved = {}
		if Pulse.korbloxMesh then
			pcall(function()
				Pulse.korbloxMesh:Destroy()
			end)
			Pulse.korbloxMesh = nil
		end
	end

	local function attachKorbloxMesh(part)
		local fake = Instance.new("Part")
		fake.Name = "ChaosKorblox"
		fake.Size = Vector3.new(1, 1, 1)
		fake.CanCollide = false
		fake.CanQuery = false
		fake.CanTouch = false
		fake.Massless = true
		fake.Anchored = false
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.FileMesh
		mesh.MeshId = KORBLOX_MESH
		mesh.TextureId = KORBLOX_TEXTURE
		mesh.Scale = Vector3.new(1, 1, 1)
		mesh.Parent = fake
		fake.Parent = part
		fake.CFrame = part.CFrame
		local weld = Instance.new("Weld")
		weld.Part0 = part
		weld.Part1 = fake
		weld.C0 = CFrame.new()
		weld.Parent = fake
		Pulse.korbloxParts[#Pulse.korbloxParts + 1] = fake
	end

	local function korbloxUpperLeg(part)
		if not part then
			return
		end
		local saved = { Transparency = part.Transparency }
		Pulse.korbloxSaved[part] = saved
		local meshId, textureId = part.MeshId, part.TextureID
		local swapped = pcall(function()
			part.MeshId = KORBLOX_MESH
			part.TextureID = KORBLOX_TEXTURE
		end) and part.MeshId == KORBLOX_MESH
		if swapped then
			saved.MeshId, saved.TextureID = meshId, textureId
			return
		end
		pcall(function()
			part.MeshId = meshId
			part.TextureID = textureId
		end)
		pcall(attachKorbloxMesh, part)
		part.Transparency = 1
	end

	local function hidePart(part)
		if not part then
			return
		end
		pcall(function()
			Pulse.korbloxSaved[part] = Pulse.korbloxSaved[part] or {}
			if Pulse.korbloxSaved[part].Transparency == nil then
				Pulse.korbloxSaved[part].Transparency = part.Transparency
			end
			part.Transparency = 1
		end)
	end

	local function applyKorblox()
		if not Pulse.korbloxOn then
			return
		end
		local character = myCharacter()
		if not character then
			return
		end
		clearKorblox()
		local lowerLeg = character:FindFirstChild("RightLowerLeg")
		if lowerLeg then
			korbloxUpperLeg(character:FindFirstChild("RightUpperLeg"))
			hidePart(lowerLeg)
			hidePart(character:FindFirstChild("RightFoot"))
		else
			local rightLeg = character:FindFirstChild("Right Leg")
			if rightLeg then
				local mesh = Instance.new("SpecialMesh")
				mesh.MeshType = Enum.MeshType.FileMesh
				mesh.MeshId = KORBLOX_MESH
				mesh.TextureId = KORBLOX_TEXTURE
				mesh.Parent = rightLeg
				Pulse.korbloxMesh = mesh
			end
		end
	end

	local function clearHeadless()
		for item, transparency in pairs(Pulse.headlessSaved) do
			pcall(function()
				item.Transparency = transparency
			end)
		end
		Pulse.headlessSaved = {}
	end

	local function applyHeadless()
		if not Pulse.headlessOn then
			return
		end
		local character = myCharacter()
		local head = character and character:FindFirstChild("Head")
		if not head then
			return
		end
		clearHeadless()
		pcall(function()
			Pulse.headlessSaved[head] = head.Transparency
			head.Transparency = 1
		end)
		for _, descendant in ipairs(character:GetDescendants()) do
			if descendant:IsA("Decal") and descendant.Name == "face" then
				pcall(function()
					Pulse.headlessSaved[descendant] = descendant.Transparency
					descendant.Transparency = 1
				end)
			end
		end
	end

	connect(localPlayer.CharacterAdded, function(character)
		task.wait(0.6)
		Pulse.korbloxParts, Pulse.korbloxSaved, Pulse.korbloxMesh, Pulse.headlessSaved = {}, {}, nil, {}
		Pulse.hipHum, Pulse.hipBase = nil, nil
		Pulse.charTouch = setmetatable({}, { __mode = "k" })
		pcall(applyKorblox)
		pcall(applyHeadless)
		pcall(hookTouchFling, character)
	end)

	pcall(hookTouchFling, myCharacter())

	local function setNoclipCamera(enabled)
		Pulse.noclipCamOn = enabled
		pcall(function()
			if enabled then
				if Pulse.occlusionBase == nil then
					Pulse.occlusionBase = localPlayer.DevCameraOcclusionMode
				end
				localPlayer.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
			elseif Pulse.occlusionBase ~= nil then
				localPlayer.DevCameraOcclusionMode = Pulse.occlusionBase
				Pulse.occlusionBase = nil
			end
		end)
	end

	local function applyGlare()
		pcall(function()
			if Pulse.antiGlareOn then
				if not Pulse.lightBase then
					Pulse.lightBase = { Lighting.Brightness, Lighting.Ambient, Lighting.OutdoorAmbient }
				end
				local base = Pulse.lightBase
				local amount = math.clamp((tonumber(Pulse.darken) or 0) / 100, 0, 1)
				local black = Color3.new(0, 0, 0)
				Lighting.Brightness = base[1] * (1 - amount * 0.8)
				Lighting.Ambient = base[2]:Lerp(black, amount)
				Lighting.OutdoorAmbient = base[3]:Lerp(black, amount)
			elseif Pulse.lightBase then
				local base = Pulse.lightBase
				Pulse.lightBase = nil
				Lighting.Brightness, Lighting.Ambient, Lighting.OutdoorAmbient = base[1], base[2], base[3]
			end
		end)
	end

	local function currentFpsCap()
		local ok, cap = pcall(function()
			return getfpscap and getfpscap()
		end)
		return ok and tonumber(cap) or nil
	end

	local function setCap(value)
		if setfpscap then
			pcall(setfpscap, value)
		end
	end

	local function applyNo3d()
		pcall(function()
			RunService:Set3dRenderingEnabled(not Pulse.no3dOn)
		end)
		if Pulse.no3dOn then
			if Pulse.fpsBefore == nil then
				Pulse.fpsBefore = currentFpsCap() or DEFAULT_FPS_CAP
			end
			setCap(math.clamp(tonumber(Pulse.no3dFps) or 15, 5, 60))
		elseif Pulse.fpsBefore ~= nil then
			setCap(Pulse.fpsBefore)
			Pulse.fpsBefore = nil
		end
	end

	connect(UserInputService.WindowFocusReleased, function()
		if not Pulse.bgSaverOn or Pulse.bgOff then
			return
		end
		Pulse.bgOff = true
		Pulse.bgCap = currentFpsCap() or DEFAULT_FPS_CAP
		pcall(function()
			RunService:Set3dRenderingEnabled(false)
		end)
		setCap(10)
	end)

	local function leaveBackground()
		if not Pulse.bgOff then
			return
		end
		Pulse.bgOff = false
		pcall(function()
			RunService:Set3dRenderingEnabled(not Pulse.no3dOn)
		end)
		if Pulse.no3dOn then
			setCap(math.clamp(tonumber(Pulse.no3dFps) or 15, 5, 60))
		else
			setCap(Pulse.bgCap or DEFAULT_FPS_CAP)
		end
	end

	connect(UserInputService.WindowFocused, leaveBackground)

	local function roundTimerLabel()
		local gui = Pulse.roundTimerGui
		if gui and gui.Parent then
			return gui:FindFirstChild("Label")
		end
		gui = Instance.new("ScreenGui")
		gui.Name = "ChaosRoundTimer"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 50
		local label = Instance.new("TextLabel")
		label.Name = "Label"
		label.AnchorPoint = Vector2.new(0.5, 0)
		label.Position = UDim2.new(0.5, 0, 0, 58)
		label.Size = UDim2.fromOffset(96, 30)
		label.BackgroundColor3 = Color3.fromRGB(18, 10, 16)
		label.BackgroundTransparency = 0.2
		label.TextColor3 = Color3.fromRGB(255, 227, 234)
		label.Font = Enum.Font.GothamBold
		label.TextSize = 18
		label.Text = ""
		label.Parent = gui
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = label
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(255, 45, 85)
		stroke.Transparency = 0.4
		stroke.Parent = label
		gui.Parent = guiParent()
		Pulse.roundTimerGui = gui
		return label
	end

	local function roundTimerStep()
		local label = roundTimerLabel()
		local timerPart = Workspace:FindFirstChild("RoundTimerPart")
		local seconds = timerPart and timerPart:GetAttribute("Time")
		if type(seconds) == "number" and seconds > 0 then
			label.Text = string.format("%d:%02d", math.floor(seconds / 60), math.floor(seconds % 60))
			label.Visible = true
		else
			label.Visible = false
		end
	end

	local function removeRoundTimer()
		if Pulse.roundTimerGui then
			pcall(function()
				Pulse.roundTimerGui:Destroy()
			end)
			Pulse.roundTimerGui = nil
		end
	end

	local function startTeleport(action)
		if Pulse.teleportBusy then
			return
		end
		Pulse.teleportBusy = true
		task.spawn(function()
			local ok, err = pcall(action)
			if not ok then
				Pulse.teleportBusy = false
				notify("Error!", "Teleport failed: " .. tostring(err), "x")
			end
		end)
	end

	connect(TeleportService.TeleportInitFailed, function(_, result, message)
		Pulse.teleportBusy = false
		notify("Error!", "Teleport failed: " .. tostring(message or result), "x")
	end)

	local function rejoinServer()
		notify("Rejoin", "Rejoining...", "loader")
		startTeleport(function()
			if #Players:GetPlayers() <= 1 then
				TeleportService:Teleport(game.PlaceId, localPlayer)
			else
				TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
			end
		end)
	end

	local function copyJobId()
		if Hub.copyText(tostring(game.JobId)) then
			notify("Job ID", "Copied!", "check")
		else
			notify("Error!", "This executor has no clipboard function.", "x")
		end
	end

	local function joinJobId()
		local jobId = tostring(Pulse.joinJobId or ""):gsub("^%s+", ""):gsub("%s+$", "")
		if jobId == "" then
			notify("Error!", "Paste a Job ID first.", "x")
			return
		end
		if jobId == tostring(game.JobId) then
			notify("Error!", "You are already on this server.", "x")
			return
		end
		notify("Join Job ID", "Joining...", "loader")
		startTeleport(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, localPlayer)
		end)
	end

	local function showRoundRoles()
		local data = fetchRoleData()
		if not data then
			notify("Error!", "Round data isn't available.", "x")
			return
		end
		local found = 0
		for name, entry in pairs(data) do
			if type(entry) == "table" and entry.Role then
				local role = tostring(entry.Role)
				local lower = role:lower()
				if lower:find("murder", 1, true) or lower == "sheriff" or lower == "hero" then
					local status = (entry.Dead == true or entry.Killed == true) and " (dead)" or ""
					notify("Roles", name .. " is the " .. role .. status, "info")
					found += 1
				end
			end
		end
		if found == 0 then
			notify("Roles", "No roles found yet.", "x")
		end
	end

	Pulse.stopAll = function()
		roleFarm.inno, roleFarm.sheriff, roleFarm.murder, roleFarm.exp = false, false, false, false
		Pulse.roleFarmRunning = false
		Pulse.autoPrestigeOn = false
		Pulse.touchFlingOn = false
		Pulse.clickFlingOn = false
		glitch.on = false
		for key in pairs(Pulse.gen) do
			Pulse.gen[key] += 1
		end

		if Pulse.antiCoinOn then
			Pulse.antiCoinOn = false
			pcall(restoreTouch)
		end
		if Pulse.gravityOn then
			Pulse.gravityOn = false
			pcall(applyGravity)
		end
		if Pulse.hipOn then
			Pulse.hipOn = false
			pcall(applyHipHeight)
		end
		if Pulse.korbloxOn then
			Pulse.korbloxOn = false
			pcall(clearKorblox)
		end
		if Pulse.headlessOn then
			Pulse.headlessOn = false
			pcall(clearHeadless)
		end
		if Pulse.noclipCamOn then
			pcall(setNoclipCamera, false)
		end
		if Pulse.antiGlareOn then
			Pulse.antiGlareOn = false
			pcall(applyGlare)
		end
		Pulse.bgSaverOn = false
		pcall(leaveBackground)
		if Pulse.no3dOn then
			Pulse.no3dOn = false
			pcall(applyNo3d)
		end
		Pulse.roundTimerOn = false
		pcall(removeRoundTimer)
		if Pulse.clickHighlight then
			pcall(function()
				Pulse.clickHighlight:Destroy()
			end)
			Pulse.clickHighlight = nil
		end
		Hub.dropConns(Pulse.conns)
	end

	Tabs.farm:Section({ Title = "Role Farm" })

	local roleFarmStatus = Tabs.farm:Paragraph({
		Title = "Role Farm",
		Desc = "Role: -  |  Status: Off  |  Kills: 0",
	})

	local function roleFarmToggle(title, flag, key, desc)
		Tabs.farm:Toggle({
			Title = title,
			Flag = flag,
			Desc = desc,
			Type = "Toggle",
			Value = false,
			Callback = function(enabled)
				roleFarm[key] = enabled
				updateRoleFarmLoop()
			end,
		})
	end

	roleFarmToggle("Innocent Win Farm", "Toggle_Innocent_Win_Farm", "inno",
		"As innocent or hero, waits out the round in the lobby. Turn Coin Autofarm off first.")
	roleFarmToggle("Sheriff Win Farm", "Toggle_Sheriff_Win_Farm", "sheriff",
		"As sheriff, equips the gun and shoots the murderer once they are inside 300 studs.")
	roleFarmToggle("Murderer Kill Farm", "Toggle_Murderer_Kill_Farm", "murder",
		"As murderer, stabs everyone still alive.")
	roleFarmToggle("EXP Farm", "Toggle_EXP_Farm", "exp",
		"All roles: kill as murderer, shoot as sheriff/hero, otherwise fling the gun holder and take the gun.")

	Tabs.farm:Section({ Title = "Prestige & Coins" })

	Tabs.farm:Toggle({
		Title = "Auto Prestige",
		Flag = "Toggle_Auto_Prestige",
		Desc = "Prestiges as soon as you reach level 100 (up to prestige 10).",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.autoPrestigeOn = enabled
		end,
	})

	Tabs.farm:Toggle({
		Title = "Anti Coin",
		Flag = "Toggle_Anti_Coin",
		Desc = "Stops you from picking up coins. Turn Coin Autofarm off first.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.antiCoinOn = enabled
			if enabled then
				pcall(sweepCoins)
				runLoop("antiCoin", 0.5, antiCoinStep)
			else
				stopLoop("antiCoin")
				pcall(restoreTouch)
			end
		end,
	})

	runLoop("prestige", 2, autoPrestigeStep)

	runLoop("roleFarmStatus", 0.5, function()
		local role = roleFarm.role or "-"
		local text = ("Role: %s  |  Status: %s  |  Kills: %d"):format(role, roleFarm.state, roleFarm.kills)
		if Pulse.prestigeLevel then
			text = text .. ("\nLevel: %d  |  Prestige: %d"):format(Pulse.prestigeLevel, Pulse.prestigeRank or 0)
		end
		if Pulse.lastStatusText ~= text then
			Pulse.lastStatusText = text
			roleFarmStatus:SetDesc(text)
		end
	end)

	Tabs.fling:Section({ Title = "Teleport Spots" })

	Tabs.fling:Button({
		Title = "Teleport to Lobby",
		Callback = teleportToLobby,
	})

	Tabs.fling:Button({
		Title = "Teleport to Map",
		Desc = "Random map spawn.",
		Callback = teleportToMap,
	})

	Tabs.fling:Section({ Title = "Fling Tricks" })

	Tabs.fling:Toggle({
		Title = "Touch Fling",
		Flag = "Toggle_Touch_Fling",
		Desc = "Flings any player who touches you.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.touchFlingOn = enabled
			if enabled then
				pcall(hookTouchFling, myCharacter())
			end
		end,
	})

	Tabs.fling:Toggle({
		Title = "Click Fling",
		Flag = "Toggle_Click_Fling",
		Desc = "Click or tap a player to fling them.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.clickFlingOn = enabled
			if not enabled and Pulse.clickHighlight then
				Pulse.clickHighlight.Adornee = nil
			end
		end,
	})

	Tabs.fling:Section({ Title = "Round Data" })

	Tabs.fling:Button({
		Title = "Show Roles From Round Data",
		Desc = "Reads the game's round data, so the Hero shows up too.",
		Callback = function()
			task.spawn(showRoundRoles)
		end,
	})

	Tabs.player:Section({ Title = "Movement Extras" })

	Tabs.player:Toggle({
		Title = "Speed Glitch",
		Flag = "Toggle_Speed_Glitch",
		Desc = "Builds speed while you jump and keep moving.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			glitch.on = enabled
			resetGlitch()
		end,
	})

	Tabs.player:Slider({
		Title = "Glitch Speed",
		Flag = "Slider_Glitch_Speed",
		Step = 1,
		Value = { Min = 30, Max = 300, Default = 120 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				glitch.max = num
			end
		end,
	})

	Tabs.player:Slider({
		Title = "Glitch Acceleration",
		Flag = "Slider_Glitch_Acceleration",
		Step = 1,
		Value = { Min = 10, Max = 300, Default = 60 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				glitch.accel = num
			end
		end,
	})

	Tabs.player:Toggle({
		Title = "Gravity",
		Flag = "Toggle_Gravity",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.gravityOn = enabled
			if enabled then
				runLoop("gravity", 0.5, applyGravity)
			else
				stopLoop("gravity")
				applyGravity()
			end
		end,
	})

	Tabs.player:Slider({
		Title = "Gravity Value",
		Flag = "Slider_Gravity_Value",
		Step = 1,
		Value = { Min = 5, Max = 400, Default = 196 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Pulse.gravityValue = num
				if Pulse.gravityOn then
					applyGravity()
				end
			end
		end,
	})

	Tabs.player:Toggle({
		Title = "Hip Height",
		Flag = "Toggle_Hip_Height",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.hipOn = enabled
			if enabled then
				runLoop("hipHeight", 0.5, applyHipHeight)
			else
				stopLoop("hipHeight")
				applyHipHeight()
			end
		end,
	})

	Tabs.player:Slider({
		Title = "Hip Height Value",
		Flag = "Slider_Hip_Height_Value",
		Step = 0.1,
		Value = { Min = 0, Max = 30, Default = 4 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Pulse.hipValue = num
				if Pulse.hipOn then
					applyHipHeight()
				end
			end
		end,
	})

	Tabs.visuals:Section({ Title = "Fake Items (only you see them)" })

	Tabs.visuals:Toggle({
		Title = "Fake Korblox",
		Flag = "Toggle_Fake_Korblox",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.korbloxOn = enabled
			if enabled then
				pcall(applyKorblox)
			else
				pcall(clearKorblox)
			end
		end,
	})

	Tabs.visuals:Toggle({
		Title = "Fake Headless",
		Flag = "Toggle_Fake_Headless",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.headlessOn = enabled
			if enabled then
				pcall(applyHeadless)
			else
				pcall(clearHeadless)
			end
		end,
	})

	Tabs.visuals:Section({ Title = "Camera & Light" })

	Tabs.visuals:Toggle({
		Title = "No Clip Camera",
		Flag = "Toggle_No_Clip_Camera",
		Desc = "Walls between the camera and you turn see-through.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			setNoclipCamera(enabled)
		end,
	})

	Tabs.visuals:Toggle({
		Title = "Anti-Glare",
		Flag = "Toggle_Anti_Glare",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.antiGlareOn = enabled
			applyGlare()
		end,
	})

	Tabs.visuals:Slider({
		Title = "Darken (%)",
		Flag = "Slider_Anti_Glare_Darken",
		Step = 1,
		Value = { Min = 0, Max = 100, Default = 0 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Pulse.darken = num
				applyGlare()
			end
		end,
	})

	Tabs.visuals:Toggle({
		Title = "Show Round Timer",
		Flag = "Toggle_Show_Round_Timer",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.roundTimerOn = enabled
			if enabled then
				runLoop("roundTimer", 0.25, roundTimerStep)
			else
				stopLoop("roundTimer")
				removeRoundTimer()
			end
		end,
	})

	Tabs.visuals:Section({ Title = "AFK Rendering" })

	Tabs.visuals:Toggle({
		Title = "Disable 3D Rendering",
		Flag = "Toggle_Disable_3D_Rendering",
		Desc = "Black screen and a low FPS cap to save battery while you farm.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.no3dOn = enabled
			applyNo3d()
		end,
	})

	Tabs.visuals:Slider({
		Title = "3D Off FPS Cap",
		Flag = "Slider_Disable_3D_FPS_Cap",
		Step = 1,
		Value = { Min = 5, Max = 60, Default = 15 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Pulse.no3dFps = num
				if Pulse.no3dOn then
					setCap(math.clamp(num, 5, 60))
				end
			end
		end,
	})

	Tabs.visuals:Toggle({
		Title = "Background Saver",
		Flag = "Toggle_Background_Saver",
		Desc = "Stops 3D rendering and caps FPS at 10 while the game window isn't focused.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Pulse.bgSaverOn = enabled
			if not enabled then
				leaveBackground()
			end
		end,
	})

	Tabs.settings:Section({ Title = "Server Tools" })

	Tabs.settings:Button({
		Title = "Rejoin Server",
		Icon = "lucide:refresh-cw",
		Callback = rejoinServer,
	})

	Tabs.settings:Button({
		Title = "Copy Job ID",
		Icon = "lucide:copy",
		Callback = copyJobId,
	})

	Tabs.settings:Input({
		Title = "Job ID",
		Desc = "Paste a Job ID, then press Join Job ID",
		Placeholder = "00000000-0000-0000-0000-000000000000",
		Callback = function(text)
			Pulse.joinJobId = tostring(text or "")
		end,
	})

	Tabs.settings:Button({
		Title = "Join Job ID",
		Icon = "lucide:log-in",
		Callback = joinJobId,
	})

	styleToggles(ICON.mono)
end

do
	local Lighting = game:GetService("Lighting")
	local SoundService = game:GetService("SoundService")

	local Batch = {
		mapVoteOn = false,
		voteBoard = "Board 1",
		safezone = nil,
		clickTpOn = false,
		clickTpKey = "LeftAlt",
		avoidOn = false,
		avoidDistance = 35,
		avoidNext = 0,
		gunTouchOn = false,
		gunTouchNext = setmetatable({}, { __mode = "k" }),
		autoTrapOn = false,
		autoTrapConn = nil,
		trapped = setmetatable({}, { __mode = "k" }),
		antiTrapOn = false,
		coinEspOn = false,
		coinEsp = {},
		knifeEspOn = false,
		knifeEsp = {},
		knifeEspConn = nil,
		fullbrightOn = false,
		lightSaved = nil,
		radioId = "",
		radioMode = "Server (FE)",
		radioVolume = 50,
		radioLoop = false,
		radioSound = nil,
		muteRadiosOn = false,
		muted = {},
		muteConns = {},
		event = {
			claim = false,
			craft = false,
			buyTier = false,
			buyFinal = false,
			keep = 0,
			tried = {},
			lastTier = 0,
			lastFinal = 0,
		},
		eventLoopOn = false,
		gen = {},
		conns = {},
	}
	Hub.batch2 = Batch

	local SAFEZONE_OFFSET = Vector3.new(10000, 150, 0)
	local SECRET_ROOM_CFRAME = CFrame.new(-29, 520, 66)
	local TRAPPED_WALKSPEED = 0.0099999997764825821
	local FULLBRIGHT_AMBIENT = Color3.new(0.6980392336845398, 0.6980392336845398, 0.6980392336845398)
	local TRAP_ROTATION = {
		0.7621428370475769, -6.6211791605041981e-09, 0.64740890264511108,
		2.9349132013578583e-09, 1, 6.7721592778013928e-09,
		-0.64740890264511108, -3.2612639255802378e-09, 0.7621428370475769,
	}
	local LOBBY_NAMES = { "Lobby", "NormalLobby", "SummerLobby", "HalloweenLobby", "ChristmasLobby", "EasterLobby" }
	local CLICK_TP_KEYS = { "LeftAlt", "LeftControl", "RightAlt" }

	local function notify(title, content, icon)
		WindUI:Notify({ Title = title, Content = content, Duration = 3, Icon = icon or "info" })
	end

	local function sliderNumber(value)
		return tonumber(value) or type(value) == "table" and tonumber(value.Value)
	end

	local function dropdownValue(selected)
		if type(selected) == "table" then
			return tostring(selected[1] or selected.Value or "")
		end
		return tostring(selected or "")
	end

	local function myCharacter()
		return localPlayer and localPlayer.Character
	end

	local function myRoot()
		local character = myCharacter()
		return character and character:FindFirstChild("HumanoidRootPart")
	end

	local function myHumanoid()
		local character = myCharacter()
		return character and character:FindFirstChildOfClass("Humanoid")
	end

	local function isAlive(player)
		local character = player and player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		return humanoid ~= nil and humanoid.Health > 0
	end

	local function runLoop(key, interval, body)
		Batch.gen[key] = (Batch.gen[key] or 0) + 1
		local generation = Batch.gen[key]

		task.spawn(function()
			while Batch.gen[key] == generation and _G.ChaosHub == Window do
				local ok, err = pcall(body)
				if not ok then
					warn("[Chaos] " .. key .. ": " .. tostring(err))
				end
				task.wait(interval)
			end
		end)
	end

	local function stopLoop(key)
		Batch.gen[key] = (Batch.gen[key] or 0) + 1
	end

	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		Batch.conns[#Batch.conns + 1] = connection
		return connection
	end

	local function moveTo(frame)
		local root = myRoot()
		if not (root and frame) then
			return false
		end
		pcall(function()
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
			root.CFrame = frame
		end)
		return true
	end

	local function currentMapModel()
		for _, child in ipairs(Workspace:GetChildren()) do
			if child:IsA("Model") and not string.find(child.Name, "Lobby", 1, true) then
				if child:FindFirstChild("CoinContainer") or child:FindFirstChild("Spawns") then
					return child
				end
			end
		end
		return nil
	end

	local function currentGunDrop()
		local drop
		if Hub.ported then
			drop = Hub.ported.gunDrop
		else
			drop = Workspace:FindFirstChild("GunDrop", true)
		end
		if drop and drop.Parent and drop:IsA("BasePart") and drop:IsDescendantOf(Workspace) then
			return drop
		end
		return nil
	end

	local function votePads()
		for _, name in ipairs(LOBBY_NAMES) do
			local lobby = Workspace:FindFirstChild(name)
			local pads = lobby and lobby:FindFirstChild("VotePads")
			if pads then
				return pads
			end
		end
		return Workspace:FindFirstChild("VotePads", true)
	end

	local function chosenPad()
		local pads = votePads()
		if not pads then
			return nil
		end
		local number = string.match(tostring(Batch.voteBoard), "%d") or "1"
		return pads:FindFirstChild("VotePad" .. number)
	end

	local function padCFrame(pad)
		local padPart = pad and pad:FindFirstChild("Pad")
		if not (padPart and padPart:IsA("BasePart")) then
			return nil
		end
		local info = pad:FindFirstChild("MapInfoGui")
		local adornee = info and info:IsA("SurfaceGui") and info.Adornee
		local target = padPart.Position + Vector3.new(0, 3, 0)
		if adornee and adornee:IsA("BasePart") then
			return CFrame.lookAt(target, Vector3.new(adornee.Position.X, target.Y, adornee.Position.Z))
		end
		return padPart.CFrame + Vector3.new(0, 3, 0)
	end

	local function padLabel(pad, name)
		local info = pad and pad:FindFirstChild("VoteInfoGui")
		local container = info and info:FindFirstChild("Container")
		local label = container and container:FindFirstChild(name)
		if label and label:IsA("TextLabel") then
			return label.Text
		end
		return nil
	end

	local function padVotes(pad)
		local text = padLabel(pad, "Votes")
		return text and tonumber(string.match(text, "%d+")) or 0
	end

	local function votingActive()
		local pads = votePads()
		if not pads then
			return false
		end
		for _, pad in ipairs(pads:GetChildren()) do
			local info = pad:FindFirstChild("VoteInfoGui")
			if info and info:IsA("SurfaceGui") and info.Enabled then
				return true
			end
		end
		return false
	end

	local function standOn(frame)
		local character = myCharacter()
		local root = myRoot()
		if not (character and root and isAlive(localPlayer)) then
			return false
		end
		pcall(function()
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
			character:PivotTo(frame)
			root.CFrame = frame
		end)
		return true
	end

	local function resetForVote()
		local character = myCharacter()
		local humanoid = myHumanoid()
		if humanoid and humanoid.Health > 0 then
			pcall(function()
				humanoid.Health = 0
			end)
			if humanoid.Health > 0 then
				pcall(function()
					character:BreakJoints()
				end)
			end
		end
	end

	local function waitForRespawn(timeout)
		local deadline = os.clock() + timeout
		while os.clock() < deadline and Batch.mapVoteOn do
			if myRoot() and isAlive(localPlayer) then
				task.wait(0.12)
				return
			end
			task.wait(0.05)
		end
	end

	local function mapVoteStep()
		if not (Batch.mapVoteOn and votingActive()) then
			return
		end
		local pad = chosenPad()
		local frame = padCFrame(pad)
		if not frame then
			return
		end

		local startVotes = padVotes(pad)
		standOn(frame)
		local rose = false
		local started = os.clock()
		while Batch.mapVoteOn and votingActive() and os.clock() - started < 3 do
			if padVotes(pad) > startVotes then
				rose = true
				break
			end
			if os.clock() - started > 1.2 then
				standOn(frame)
			end
			task.wait(0.05)
		end

		if rose and Batch.mapVoteOn and votingActive() then
			resetForVote()
			waitForRespawn(6)
		end
	end

	local function teleportToVotingBoard()
		local pad = chosenPad()
		local frame = padCFrame(pad)
		if not frame then
			notify("Error!", "Voting board not found.", "x")
			return
		end
		moveTo(frame)
		local mapName = padLabel(pad, "MapName")
		local label = Batch.voteBoard
		if mapName and mapName ~= "" then
			label = label .. " (" .. mapName .. ")"
		end
		notify("Teleport", "Moved to " .. label .. ".", "map-pin")
	end

	local function safezonePart()
		if Batch.safezone and Batch.safezone.Parent then
			return Batch.safezone
		end
		local existing = Workspace:FindFirstChild("ChaosSafezone")
		if existing then
			existing:Destroy()
		end
		local root = myRoot()
		local origin = root and root.Position or Vector3.new(0, 200, 0)

		local model = Instance.new("Model")
		model.Name = "ChaosSafezone"
		local part = Instance.new("Part")
		part.Name = "Base"
		part.Size = Vector3.new(40, 1, 40)
		part.Anchored = true
		part.CanCollide = true
		part.Material = Enum.Material.Neon
		part.Color = Color3.fromRGB(0, 170, 255)
		part.Transparency = 0.2
		part.TopSurface = Enum.SurfaceType.Smooth
		part.BottomSurface = Enum.SurfaceType.Smooth
		part.CFrame = CFrame.new(origin + SAFEZONE_OFFSET)
		part.Parent = model
		model.Parent = Workspace
		Batch.safezone = part
		return part
	end

	local function teleportToSafezone()
		if not myRoot() then
			notify("Error!", "Your character isn't loaded.", "x")
			return
		end
		moveTo(safezonePart().CFrame + Vector3.new(0, 3, 0))
	end

	local function teleportToRandomPlayer()
		local choices = {}
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and isAlive(player) and player.Character:FindFirstChild("HumanoidRootPart") then
				choices[#choices + 1] = player
			end
		end
		if #choices == 0 then
			notify("Error!", "No other player to teleport to.", "x")
			return
		end
		local target = choices[math.random(1, #choices)]
		moveTo(target.Character.HumanoidRootPart.CFrame)
		notify("Teleport", "Moved to " .. target.Name .. ".", "map-pin")
	end

	connect(UserInputService.InputBegan, function(input, processed)
		if processed or not Batch.clickTpOn or input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end
		local key = Enum.KeyCode[Batch.clickTpKey]
		if not (key and UserInputService:IsKeyDown(key)) then
			return
		end
		local mouse = localPlayer:GetMouse()
		local root = myRoot()
		if root and mouse and mouse.Hit then
			root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3.200000047683716, 0))
			root.AssemblyLinearVelocity = Vector3.zero
		end
	end)

	local function avoidStep()
		if not Batch.avoidOn or os.clock() < Batch.avoidNext then
			return
		end
		local murderer = getMurderer()
		if not murderer or murderer == localPlayer then
			return
		end
		local murdererRoot = murderer.Character and murderer.Character:FindFirstChild("HumanoidRootPart")
		local root = myRoot()
		if not (murdererRoot and root and isAlive(localPlayer)) then
			return
		end
		if (murdererRoot.Position - root.Position).Magnitude > Batch.avoidDistance then
			return
		end
		local map = currentMapModel()
		if not map then
			return
		end

		local best, bestDistance = nil, -math.huge
		for _, descendant in ipairs(map:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant.Name == "Spawn" then
				local distance = (descendant.Position - murdererRoot.Position).Magnitude
				if distance > bestDistance then
					best, bestDistance = descendant, distance
				end
			end
		end
		if not best then
			return
		end

		Batch.avoidNext = os.clock() + 1
		moveTo(best.CFrame + Vector3.new(0, best.Size.Y * 0.5 + root.Size.Y * 0.5 + 0.15, 0))
	end

	local function hasGun()
		local character = myCharacter()
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		return (character and character:FindFirstChild("Gun")) or (backpack and backpack:FindFirstChild("Gun"))
	end

	local function touchDroppedGun(drop)
		local character = myCharacter()
		local part = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso"))
		if part and typeof(firetouchinterest) == "function" then
			for _ = 1, 4 do
				if not drop.Parent then
					break
				end
				pcall(function()
					firetouchinterest(part, drop, 0)
					firetouchinterest(part, drop, 1)
				end)
			end
		end

		local transmitter = drop:FindFirstChildOfClass("TouchTransmitter") or drop:FindFirstChild("TouchInterest")
		if transmitter and typeof(firetouchtransmitter) == "function" then
			pcall(firetouchtransmitter, transmitter)
		end

		task.spawn(function()
			local humanoid = myHumanoid()
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			for _ = 1, 10 do
				local gun = backpack and backpack:FindFirstChild("Gun")
				if gun and gun:IsA("Tool") and humanoid and humanoid.Health > 0 then
					pcall(function()
						humanoid:EquipTool(gun)
					end)
					return
				end
				task.wait(0.03)
			end
		end)
	end

	local function gunTouchStep()
		if not Batch.gunTouchOn or getMurderer() == localPlayer or hasGun() or not isAlive(localPlayer) then
			return
		end
		local drop = currentGunDrop()
		if not drop then
			return
		end
		local now = os.clock()
		if (Batch.gunTouchNext[drop] or 0) > now then
			return
		end
		Batch.gunTouchNext[drop] = now + 0.5
		touchDroppedGun(drop)
	end

	local function trapRemote()
		local character = myCharacter()
		local trap = character and character:FindFirstChild("Trap")
		local activate = trap and trap:FindFirstChild("Activate")
		if activate and activate:IsA("RemoteEvent") then
			return activate
		end
		return nil
	end

	local function trapAt(position)
		local remote = trapRemote()
		if not remote then
			return false
		end
		local frame = CFrame.new(position.X, position.Y, position.Z, table.unpack(TRAP_ROTATION))
		local ok = pcall(function()
			remote:FireServer(frame)
		end)
		return ok
	end

	local function trapDroppedGun(silent)
		local drop = currentGunDrop()
		if not drop then
			if not silent then
				notify("Error!", "The gun hasn't dropped.", "x")
			end
			return
		end
		if not trapRemote() then
			if not silent then
				notify("Error!", "Equip your Trap first (Character.Trap not found).", "x")
			end
			return
		end
		if Batch.trapped[drop] then
			return
		end
		if trapAt(drop.Position) then
			Batch.trapped[drop] = true
			if not silent then
				notify("Trap", "Trap placed on the dropped gun.", "check")
			end
		end
	end

	local function setAutoTrap(enabled)
		Batch.autoTrapOn = enabled
		if Batch.autoTrapConn then
			Batch.autoTrapConn:Disconnect()
			Batch.autoTrapConn = nil
		end
		if not enabled then
			return
		end
		trapDroppedGun(true)
		Batch.autoTrapConn = CollectionService:GetInstanceAddedSignal("GunDrop"):Connect(function(drop)
			if Batch.autoTrapOn and drop:IsA("BasePart") and trapRemote() and not Batch.trapped[drop] then
				if trapAt(drop.Position) then
					Batch.trapped[drop] = true
				end
			end
		end)
	end

	local function antiTrapStep()
		local humanoid = myHumanoid()
		if Batch.antiTrapOn and humanoid and math.abs(humanoid.WalkSpeed - TRAPPED_WALKSPEED) < 1e-6 then
			humanoid.WalkSpeed = 16
		end
	end

	local COIN_FILL = Color3.fromRGB(255, 190, 35)
	local COIN_OUTLINE = Color3.fromRGB(255, 226, 110)

	local function isCoin(part)
		return part:IsA("BasePart") and (part.Name == "Coin_Server" or part.Name == "Candy_Server")
	end

	local function coinAdornee(coin)
		local visual = coin:FindFirstChild("CoinVisual")
		if not visual then
			return coin
		end
		if visual:IsA("Model") then
			return visual
		end
		local main = visual:FindFirstChild("MainCoin", true)
		if main and main:IsA("BasePart") and main.Transparency < 0.99 and main.LocalTransparencyModifier < 0.99 then
			return main
		end
		for _, descendant in ipairs(visual:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant.Transparency < 0.99 and descendant.LocalTransparencyModifier < 0.99 then
				return descendant
			end
		end
		return visual
	end

	local function clearCoinEsp()
		for coin, folder in pairs(Batch.coinEsp) do
			pcall(function()
				folder:Destroy()
			end)
			Batch.coinEsp[coin] = nil
		end
	end

	local function coinEspStep()
		for coin, folder in pairs(Batch.coinEsp) do
			if not (coin.Parent and folder.Parent) then
				pcall(function()
					folder:Destroy()
				end)
				Batch.coinEsp[coin] = nil
			end
		end
		if not Batch.coinEspOn then
			return
		end
		local map = currentMapModel()
		if not map then
			return
		end
		local container = map:FindFirstChild("CoinContainer") or map:FindFirstChild("CandyContainer") or map:FindFirstChild("CoinContainer", true) or map:FindFirstChild("CandyContainer", true) or map
		for _, descendant in ipairs(container:GetDescendants()) do
			if isCoin(descendant) and not Batch.coinEsp[descendant] then
				local folder = Instance.new("Folder")
				folder.Name = "ChaosCoinESP"
				local highlight = Instance.new("Highlight")
				highlight.Adornee = coinAdornee(descendant)
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				highlight.FillColor = COIN_FILL
				highlight.FillTransparency = 0.3
				highlight.OutlineColor = COIN_OUTLINE
				highlight.OutlineTransparency = 0
				highlight.Parent = folder
				folder.Parent = descendant
				Batch.coinEsp[descendant] = folder
			end
		end
	end

	local KNIFE_COLOR = Color3.fromRGB(255, 0, 0)

	local function addKnifeEsp(model)
		if not (Batch.knifeEspOn and model.Name == "ThrowingKnife" and model:IsA("Model")) or Batch.knifeEsp[model] then
			return
		end
		local highlight = Instance.new("Highlight")
		highlight.Name = "ChaosThrownKnifeESP"
		highlight.Adornee = model
		highlight.FillColor = KNIFE_COLOR
		highlight.OutlineColor = KNIFE_COLOR
		highlight.FillTransparency = 0.35
		highlight.OutlineTransparency = 0
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Parent = model
		Batch.knifeEsp[model] = highlight
	end

	local function setKnifeEsp(enabled)
		Batch.knifeEspOn = enabled
		if Batch.knifeEspConn then
			Batch.knifeEspConn:Disconnect()
			Batch.knifeEspConn = nil
		end
		for model, highlight in pairs(Batch.knifeEsp) do
			pcall(function()
				highlight:Destroy()
			end)
			Batch.knifeEsp[model] = nil
		end
		if not enabled then
			return
		end
		Batch.knifeEspConn = Workspace.DescendantAdded:Connect(addKnifeEsp)
		for _, descendant in ipairs(Workspace:GetDescendants()) do
			if descendant.Name == "ThrowingKnife" then
				addKnifeEsp(descendant)
			end
		end
	end

	local function setFullbright(enabled)
		Batch.fullbrightOn = enabled
		if enabled then
			if not Batch.lightSaved then
				local atmospheres = {}
				for _, child in ipairs(Lighting:GetChildren()) do
					if child:IsA("Atmosphere") then
						atmospheres[child] = child.Density
					end
				end
				Batch.lightSaved = {
					props = {
						Brightness = Lighting.Brightness,
						ClockTime = Lighting.ClockTime,
						FogEnd = Lighting.FogEnd,
						FogStart = Lighting.FogStart,
						GlobalShadows = Lighting.GlobalShadows,
						Ambient = Lighting.Ambient,
						OutdoorAmbient = Lighting.OutdoorAmbient,
					},
					atmos = atmospheres,
				}
			end
			runLoop("fullbright", 0.5, function()
				Lighting.Brightness = 2
				Lighting.ClockTime = 14
				Lighting.FogEnd = 1000000
				Lighting.FogStart = 1000000
				Lighting.GlobalShadows = false
				Lighting.Ambient = FULLBRIGHT_AMBIENT
				Lighting.OutdoorAmbient = FULLBRIGHT_AMBIENT
				for atmosphere in pairs(Batch.lightSaved.atmos) do
					pcall(function()
						atmosphere.Density = 0
					end)
				end
			end)
			return
		end

		stopLoop("fullbright")
		local saved = Batch.lightSaved
		Batch.lightSaved = nil
		if not saved then
			return
		end
		for key, value in pairs(saved.props) do
			pcall(function()
				Lighting[key] = value
			end)
		end
		for atmosphere, density in pairs(saved.atmos) do
			pcall(function()
				atmosphere.Density = density
			end)
		end
	end

	local function playSongRemote()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local inventory = remotes and remotes:FindFirstChild("Inventory")
		local remote = inventory and inventory:FindFirstChild("PlaySong")
		if remote and remote:IsA("RemoteEvent") then
			return remote
		end
		return nil
	end

	local function localRadio()
		if Batch.radioSound and Batch.radioSound.Parent then
			return Batch.radioSound
		end
		local old = SoundService:FindFirstChild("ChaosLocalRadio")
		if old then
			old:Destroy()
		end
		local sound = Instance.new("Sound")
		sound.Name = "ChaosLocalRadio"
		sound.Volume = Batch.radioVolume / 100
		sound.Looped = Batch.radioLoop
		sound.Parent = SoundService
		Batch.radioSound = sound
		return sound
	end

	local function playLocal(id)
		local sound = localRadio()
		sound:Stop()
		sound.SoundId = "rbxassetid://" .. id
		sound.TimePosition = 0
		sound:Play()
	end

	local function playRadio()
		local id = string.match(Batch.radioId, "(%d+)")
		if not id or tonumber(id) == 0 then
			notify("Radio", "Enter a valid Roblox audio ID.", "triangle-alert")
			return
		end

		if Batch.radioMode == "Server (FE)" then
			local remote = playSongRemote()
			if localPlayer:GetAttribute("Radio") and remote then
				remote:FireServer("https://www.roblox.com/asset/?id=" .. id)
				notify("Radio", "Playing through MM2's server radio.", "radio")
				return
			end
			playLocal(id)
			notify("Radio", "MM2 Radio access was not detected. Playing locally instead.", "headphones")
			return
		end

		playLocal(id)
	end

	local function stopRadio()
		if Batch.radioSound then
			Batch.radioSound:Stop()
			Batch.radioSound.SoundId = ""
		end
		if Batch.radioMode == "Server (FE)" then
			local remote = playSongRemote()
			if localPlayer:GetAttribute("Radio") and remote then
				remote:FireServer("")
			end
		end
	end

	local function isOtherRadio(sound)
		if not sound:IsA("Sound") or sound == Batch.radioSound then
			return false
		end
		for _, player in ipairs(Players:GetPlayers()) do
			local character = player ~= localPlayer and player.Character or nil
			if character and sound:IsDescendantOf(character) then
				local node = sound
				while node and node ~= character do
					local name = string.lower(node.Name)
					if string.find(name, "radio", 1, true) or string.find(name, "boombox", 1, true) then
						return true
					end
					node = node.Parent
				end
				return false
			end
		end
		return false
	end

	local function unmute(sound)
		local entry = Batch.muted[sound]
		if not entry then
			return
		end
		entry.conn:Disconnect()
		if sound.Parent then
			pcall(function()
				sound.Volume = entry.volume
			end)
		end
		Batch.muted[sound] = nil
	end

	local function mute(sound)
		if not Batch.muteRadiosOn or Batch.muted[sound] or not isOtherRadio(sound) then
			return
		end
		Batch.muted[sound] = {
			volume = sound.Volume,
			conn = sound:GetPropertyChangedSignal("Volume"):Connect(function()
				if Batch.muteRadiosOn and sound.Parent and sound.Volume ~= 0 then
					sound.Volume = 0
				end
			end),
		}
		sound.Volume = 0
	end

	local function setMuteRadios(enabled)
		Batch.muteRadiosOn = enabled
		for _, conn in ipairs(Batch.muteConns) do
			conn:Disconnect()
		end
		Batch.muteConns = {}

		if not enabled then
			for sound in pairs(Batch.muted) do
				unmute(sound)
			end
			return
		end

		Batch.muteConns[1] = Workspace.DescendantAdded:Connect(mute)
		Batch.muteConns[2] = Workspace.DescendantRemoving:Connect(function(descendant)
			if Batch.muted[descendant] then
				unmute(descendant)
			end
		end)
		task.spawn(function()
			for index, descendant in ipairs(Workspace:GetDescendants()) do
				if not Batch.muteRadiosOn then
					break
				end
				if descendant:IsA("Sound") then
					mute(descendant)
				end
				if index % 250 == 0 then
					RunService.Heartbeat:Wait()
				end
			end
		end)
	end

	local eventService, profileData = nil, nil

	local function requireOnce(parentName, moduleName)
		local parent = ReplicatedStorage:FindFirstChild(parentName)
		local module = parent and parent:FindFirstChild(moduleName)
		if not module then
			return nil
		end
		local ok, result = pcall(require, module)
		if ok and type(result) == "table" then
			return result
		end
		return nil
	end

	local function mainEvent()
		eventService = eventService or requireOnce("SharedServices", "EventInfoService")
		profileData = profileData or requireOnce("Modules", "ProfileData")
		if not (eventService and profileData and eventService.Initialized) then
			return nil
		end
		local ok, main = pcall(eventService.GetMainEvent, eventService)
		if not ok or type(main) ~= "table" or main.Status ~= "Started" or type(main.EventStartInfo) ~= "table" then
			return nil
		end
		return main
	end

	local function eventProfile(main)
		local profile = profileData[main.Title]
		return type(profile) == "table" and profile or nil
	end

	local function owned(category, item)
		local group = profileData[category]
		local list = type(group) == "table" and group.Owned or nil
		if type(list) ~= "table" then
			return 0
		end
		return tonumber(list[item]) or 0
	end

	local function eventContext(main, remoteName)
		local events = ReplicatedStorage:FindFirstChild("Events")
		local remotes = events and events:FindFirstChild(tostring(main.Title) .. "Remotes")
		local remote = remotes and remotes:FindFirstChild(remoteName)
		local profile = eventProfile(main)
		local pass = main.EventStartInfo.BattlePass
		if type(pass) ~= "table" then
			pass = nil
		end
		if not (remote and profile) then
			return nil
		end
		return remote, profile, pass
	end

	local function claimPassRewards(main)
		local remote, profile, pass = eventContext(main, "ClaimBattlePassReward")
		if not (remote and pass and type(pass.Rewards) == "table") then
			return
		end
		local claimed = type(profile.ClaimedRewards) == "table" and profile.ClaimedRewards or {}
		local current = tonumber(profile.CurrentTier) or 0
		local tiers = {}
		for key, reward in pairs(pass.Rewards) do
			local tier = tonumber(key)
			if tier and tier <= current and claimed[tier] ~= true and not (type(reward) == "table" and reward.Final) then
				tiers[#tiers + 1] = tier
			end
		end
		table.sort(tiers)
		for _, tier in ipairs(tiers) do
			if (Batch.event.tried[tier] or 0) < os.clock() then
				Batch.event.tried[tier] = os.clock() + 20
				remote:FireServer(tier)
				task.wait(0.4)
			end
		end
	end

	local function craftRecipes(main)
		local remote, profile = eventContext(main, "CraftRecipe")
		local recipes = main.EventStartInfo.CraftingRecipes
		if not (remote and type(recipes) == "table") then
			return
		end
		local crafted = type(profile.Crafted) == "table" and profile.Crafted or {}
		for name, recipe in pairs(recipes) do
			if not crafted[name] and type(recipe) == "table" and type(recipe.Input) == "table" and #recipe.Input > 0 then
				local enough = true
				for _, ingredient in ipairs(recipe.Input) do
					if owned(ingredient.ItemType, ingredient.ItemID) < (tonumber(ingredient.Amount) or 1) then
						enough = false
						break
					end
				end
				local key = "craft" .. tostring(name)
				if enough and (Batch.event.tried[key] or 0) < os.clock() then
					Batch.event.tried[key] = os.clock() + 30
					remote:FireServer(name)
					task.wait(0.5)
				end
			end
		end
	end

	local function currency(main)
		return owned("Materials", main.EventStartInfo.CurrencyName)
	end

	local function buyTier(main)
		local remote, profile, pass = eventContext(main, "BuyBattlePassTiers")
		if not (remote and pass) then
			return
		end
		local current = tonumber(profile.CurrentTier) or 0
		local cost = tonumber(pass.TierCost) or math.huge
		local total = tonumber(pass.TotalTiers) or 0
		if total <= current or currency(main) - cost < Batch.event.keep then
			return
		end
		remote:FireServer(1)
	end

	local function buyFinal(main)
		local remote, profile, pass = eventContext(main, "BuyBattlePassFinalReward")
		if not (remote and pass) then
			return
		end
		local current = tonumber(profile.CurrentTier) or 0
		local total = tonumber(pass.TotalTiers) or math.huge
		if current < total or currency(main) - (tonumber(pass.FinalRewardCost) or math.huge) < Batch.event.keep then
			return
		end
		remote:FireServer()
	end

	local function eventStep()
		local event = Batch.event
		local main = mainEvent()
		if not main then
			return
		end
		if event.claim then
			claimPassRewards(main)
		end
		if event.buyTier and os.clock() - event.lastTier >= 1.5 then
			event.lastTier = os.clock()
			buyTier(main)
		end
		if event.buyFinal and os.clock() - event.lastFinal >= 4 then
			event.lastFinal = os.clock()
			buyFinal(main)
		end
		if event.craft then
			craftRecipes(main)
		end
	end

	local function syncEventLoop()
		local event = Batch.event
		if event.claim or event.craft or event.buyTier or event.buyFinal then
			if not Batch.eventLoopOn then
				Batch.eventLoopOn = true
				runLoop("event", 2, eventStep)
			end
		else
			Batch.eventLoopOn = false
			stopLoop("event")
		end
	end

	Batch.stopAll = function()
		Batch.mapVoteOn = false
		Batch.clickTpOn = false
		Batch.avoidOn = false
		Batch.gunTouchOn = false
		Batch.antiTrapOn = false
		Batch.coinEspOn = false
		Batch.eventLoopOn = false
		Batch.event.claim, Batch.event.craft, Batch.event.buyTier, Batch.event.buyFinal = false, false, false, false
		for key in pairs(Batch.gen) do
			Batch.gen[key] += 1
		end

		pcall(setAutoTrap, false)
		pcall(setKnifeEsp, false)
		pcall(clearCoinEsp)
		pcall(setFullbright, false)
		pcall(setMuteRadios, false)
		pcall(function()
			if Batch.radioSound then
				Batch.radioSound:Destroy()
				Batch.radioSound = nil
			end
		end)
		pcall(function()
			if Batch.safezone and Batch.safezone.Parent then
				Batch.safezone.Parent:Destroy()
			end
			Batch.safezone = nil
		end)

		for _, connection in ipairs(Batch.conns) do
			pcall(function()
				connection:Disconnect()
			end)
		end
		Batch.conns = {}
	end

	Tabs.fling:Section({ Title = "Map Vote & More Teleports" })

	Tabs.fling:Dropdown({
		Title = "Voting Board",
		Flag = "Dropdown_Voting_Board",
		Desc = "Which lobby vote pad Auto Map Vote and the teleport button use.",
		Multi = false,
		Value = "Board 1",
		Values = { "Board 1", "Board 2", "Board 3" },
		Callback = function(selected)
			local value = dropdownValue(selected)
			if value ~= "" then
				Batch.voteBoard = value
			end
		end,
	})

	Tabs.fling:Toggle({
		Title = "Auto Map Vote",
		Flag = "Toggle_Auto_Map_Vote",
		Desc = "While voting is open, stands on the chosen pad. Once your vote counts it resets your character and votes again.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.mapVoteOn = enabled
			if enabled then
				runLoop("mapVote", 0.3, mapVoteStep)
			else
				stopLoop("mapVote")
			end
		end,
	})

	Tabs.fling:Button({
		Title = "Teleport to Voting Board",
		Icon = "lucide:vote",
		Callback = teleportToVotingBoard,
	})

	Tabs.fling:Button({
		Title = "Teleport to Safe Zone",
		Desc = "Builds a platform far from the map that only you see, then puts you on it.",
		Icon = "lucide:shield",
		Callback = teleportToSafezone,
	})

	Tabs.fling:Button({
		Title = "Teleport to Secret Room",
		Icon = "lucide:door-open",
		Callback = function()
			if not moveTo(SECRET_ROOM_CFRAME) then
				notify("Error!", "Your character isn't loaded.", "x")
			end
		end,
	})

	Tabs.fling:Button({
		Title = "Teleport to Random Player",
		Icon = "lucide:shuffle",
		Callback = teleportToRandomPlayer,
	})

	Tabs.fling:Toggle({
		Title = "Click Teleport",
		Flag = "Toggle_Click_Teleport",
		Desc = "Hold the key below and left-click to teleport to where you click. PC only.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.clickTpOn = enabled
		end,
	})

	Tabs.fling:Dropdown({
		Title = "Click Teleport Key",
		Flag = "Dropdown_Click_Teleport_Key",
		Multi = false,
		Value = "LeftAlt",
		Values = CLICK_TP_KEYS,
		Callback = function(selected)
			local value = dropdownValue(selected)
			if table.find(CLICK_TP_KEYS, value) then
				Batch.clickTpKey = value
			end
		end,
	})

	Tabs.combat:Section({ Title = "Survival & Dropped Gun" })

	Tabs.combat:Toggle({
		Title = "Avoid Murderer",
		Flag = "Toggle_Avoid_Murderer",
		Desc = "When the Murderer gets close, teleports you to the map spawn farthest from them.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.avoidOn = enabled
			Batch.avoidNext = 0
			if enabled then
				runLoop("avoid", 0.15, avoidStep)
			else
				stopLoop("avoid")
			end
		end,
	})

	Tabs.combat:Slider({
		Title = "Avoid Murderer Distance",
		Flag = "Slider_Avoid_Murderer_Distance",
		Step = 1,
		Value = { Min = 10, Max = 150, Default = 35 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Batch.avoidDistance = math.clamp(num, 10, 150)
			end
		end,
	})

	Tabs.combat:Toggle({
		Title = "Auto Take Gun (No Teleport)",
		Flag = "Toggle_Auto_Take_Gun_No_Teleport",
		Desc = "When the gun drops, touches it from where you stand and equips it. Needs firetouchinterest.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.gunTouchOn = enabled
			if enabled then
				if typeof(firetouchinterest) ~= "function" then
					notify("Error!", "Your executor has no firetouchinterest.", "x")
				end
				runLoop("gunTouch", 0.1, gunTouchStep)
			else
				stopLoop("gunTouch")
			end
		end,
	})

	Tabs.combat:Button({
		Title = "Trap Dropped Gun",
		Desc = "Murderer with the Trap equipped: places it on the dropped gun.",
		Icon = "lucide:crosshair",
		Callback = function()
			trapDroppedGun(false)
		end,
	})

	Tabs.combat:Toggle({
		Title = "Auto Trap Dropped Gun",
		Flag = "Toggle_Auto_Trap_Dropped_Gun",
		Desc = "Places your equipped Trap on the gun whenever it drops.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			setAutoTrap(enabled)
		end,
	})

	Tabs.combat:Toggle({
		Title = "Anti Trap",
		Flag = "Toggle_Anti_Trap",
		Desc = "Gives you normal walk speed back when a trap freezes you.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.antiTrapOn = enabled
			if enabled then
				runLoop("antiTrap", 2, antiTrapStep)
			else
				stopLoop("antiTrap")
			end
		end,
	})

	Tabs.esp:Section({ Title = "Coins & Thrown Knives" })

	Tabs.esp:Toggle({
		Title = "Coin ESP",
		Flag = "Toggle_Coin_ESP",
		Desc = "Highlights coins and candy on the map through walls.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.coinEspOn = enabled
			if enabled then
				runLoop("coinEsp", 1, coinEspStep)
			else
				stopLoop("coinEsp")
				clearCoinEsp()
			end
		end,
	})

	Tabs.esp:Toggle({
		Title = "Thrown Knife ESP",
		Flag = "Toggle_Thrown_Knife_ESP",
		Desc = "Highlights thrown knives in red while they fly.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			setKnifeEsp(enabled)
		end,
	})

	Tabs.visuals:Section({ Title = "Fullbright & Radio" })

	Tabs.visuals:Toggle({
		Title = "Fullbright",
		Flag = "Toggle_Fullbright",
		Desc = "Bright daytime lighting with no fog or shadows. Turning it off puts your old lighting back.",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			setFullbright(enabled)
		end,
	})

	Tabs.visuals:Input({
		Title = "Radio Audio ID",
		Desc = "Roblox audio ID for Play Radio.",
		Placeholder = "Enter a Roblox audio ID",
		Callback = function(text)
			Batch.radioId = tostring(text or "")
		end,
	})

	Tabs.visuals:Dropdown({
		Title = "Radio Mode",
		Flag = "Dropdown_Radio_Mode",
		Desc = "Server (FE) uses MM2's own radio and needs Radio access. Local is heard only by you.",
		Multi = false,
		Value = "Server (FE)",
		Values = { "Server (FE)", "Local" },
		Callback = function(selected)
			local value = dropdownValue(selected)
			if value == "Server (FE)" or value == "Local" then
				pcall(stopRadio)
				Batch.radioMode = value
			end
		end,
	})

	Tabs.visuals:Slider({
		Title = "Local Radio Volume",
		Flag = "Slider_Local_Radio_Volume",
		Step = 1,
		Value = { Min = 0, Max = 100, Default = 50 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Batch.radioVolume = math.clamp(num, 0, 100)
				if Batch.radioSound then
					Batch.radioSound.Volume = Batch.radioVolume / 100
				end
			end
		end,
	})

	Tabs.visuals:Toggle({
		Title = "Loop Local Radio",
		Flag = "Toggle_Loop_Local_Radio",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.radioLoop = enabled
			if Batch.radioSound then
				Batch.radioSound.Looped = enabled
			end
		end,
	})

	Tabs.visuals:Button({
		Title = "Play Radio",
		Icon = "lucide:play",
		Callback = playRadio,
	})

	Tabs.visuals:Button({
		Title = "Stop Radio",
		Icon = "lucide:square",
		Callback = function()
			pcall(stopRadio)
		end,
	})

	Tabs.visuals:Toggle({
		Title = "Mute Other Players' Radios",
		Flag = "Toggle_Mute_Other_Players_Radios",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			setMuteRadios(enabled)
		end,
	})

	Tabs.farm:Section({ Title = "Event Battle Pass" })

	Tabs.farm:Paragraph({
		Title = "Event Battle Pass",
		Desc = "Works only while an MM2 event is running. Buying tiers and the final reward spends the event currency, never Robux.",
	})

	Tabs.farm:Toggle({
		Title = "Auto Claim Pass Rewards",
		Flag = "Toggle_Auto_Claim_Pass_Rewards",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.event.claim = enabled
			syncEventLoop()
		end,
	})

	Tabs.farm:Toggle({
		Title = "Auto Craft Event Recipes",
		Flag = "Toggle_Auto_Craft_Event_Recipes",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.event.craft = enabled
			syncEventLoop()
		end,
	})

	Tabs.farm:Toggle({
		Title = "Auto Buy Pass Tiers",
		Flag = "Toggle_Auto_Buy_Pass_Tiers",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.event.buyTier = enabled
			syncEventLoop()
		end,
	})

	Tabs.farm:Toggle({
		Title = "Auto Buy Final Reward",
		Flag = "Toggle_Auto_Buy_Final_Reward",
		Type = "Toggle",
		Value = false,
		Callback = function(enabled)
			Batch.event.buyFinal = enabled
			syncEventLoop()
		end,
	})

	Tabs.farm:Slider({
		Title = "Keep Event Currency",
		Flag = "Slider_Keep_Event_Currency",
		Desc = "Auto buy never spends below this amount.",
		Step = 1,
		Value = { Min = 0, Max = 100000, Default = 0 },
		Callback = function(value)
			local num = sliderNumber(value)
			if num then
				Batch.event.keep = math.clamp(num, 0, 100000)
			end
		end,
	})

	styleToggles(ICON.mono)
end

local function chaosHubCleanup()
	pcall(function()
		if Hub.ported then
			Hub.ported.stopAll()
		end
	end)

	pcall(function()
		if Hub.pulse then
			Hub.pulse.stopAll()
		end
	end)

	pcall(function()
		if Hub.batch2 then
			Hub.batch2.stopAll()
		end
	end)

	stopEspLoop()
	stopSpamFling()
	espOutlineOn = false
	fullBodyEspOn = false
	displayNameEspOn = false
	espManager:Destroy()
	Hub.unreveal()
	noclipOn = false
	flyOn = false
	infJumpOn = false
	antiFlingOn = false
	stopNoclip()
	stopFly()
	stopInfJump()
	stopAntiFling()
	setWalkSpeed(16)
	setJumpPower(50)
	stopAutofarm()
	stopAutoResetBagFull()
	stopAntiAfk()
	Hub.stopShells()
	local v7 = ipairs
	local boxes = Hub.BOXES or {}

	for _, boxe in v7(boxes) do
		Hub.boxOn[boxe[1]] = false
	end

	Hub.stopFarmHopWatch()
	Hub.flingAllRunning = false
	Aimbot2.enabled = false
	Aimbot2.stop()
	stopAllCombat()
	stopAutoGrabGun()

	pcall(function()
		if _G.__MM2Viz and _G.__MM2Viz.destroy then
			_G.__MM2Viz.destroy()
		end
	end)

	if keybindConn then
		pcall(function()
			keybindConn:Disconnect()
		end)

		keybindConn = nil
	end

	if gunFiredHook then
		pcall(function()
			gunFiredHook:Disconnect()
		end)

		gunFiredHook = nil
	end

	if knifeAnimConn then
		pcall(function()
			knifeAnimConn:Disconnect()
		end)

		knifeAnimConn = nil
	end

	if knifeCharConn then
		pcall(function()
			knifeCharConn:Disconnect()
		end)

		knifeCharConn = nil
	end

	if bombCharConn then
		pcall(function()
			bombCharConn:Disconnect()
		end)

		bombCharConn = nil
	end

	if bombDiedConn then
		pcall(function()
			bombDiedConn:Disconnect()
		end)

		bombDiedConn = nil
	end

	if hudCharConn then
		pcall(function()
			hudCharConn:Disconnect()
		end)

		hudCharConn = nil
	end

	for _, v8 in ipairs(fakeBombConns) do
		pcall(function()
			v8:Disconnect()
		end)
	end

	fakeBombConns = {}
	Hud.destroyAll()
	resetCrosshair()

	pcall(function()
		if Hub.perf then
			Hub.perf.restoreAll()
		end
	end)

	pcall(function()
		if ROLEBOX then
			ROLEBOX.stop()
		end
	end)

	Hub.stopVelTracker()
	Hub.tr.stop()
	Hub.setXray(false)
	Hub.dropConns(Hub.conns)
	Hub.reclip(Hub.clipWas)
	Hub.reclip(Hub.farmClipWas)
	_G.ChaosSilentTarget = nil
end

Window:OnDestroy(function()
	Hub.farewell()
	chaosHubCleanup()
	local tbl13 = {}

	pcall(function()
		local hui = gethui and gethui() or CoreGui

		for _, child in ipairs(hui:GetChildren()) do
			if child.Name == "WindUI" or child.Name:match("^WindUI/") then
				tbl13[#tbl13 + 1] = child
			end
		end
	end)

	task.delay(0.6, function()
		for _, v7 in ipairs(tbl13) do
			pcall(function()
				v7:Destroy()
			end)
		end
	end)

	if _G.ChaosHub == Window then
		_G.ChaosHub = nil
	end

	if _G.ChaosHubCleanup == chaosHubCleanup then
		_G.ChaosHubCleanup = nil
	end
end)

_G.ChaosHubCleanup = chaosHubCleanup
Window:Open()
Hub.pinOpenPill()
Window:SelectTab(1)

task.spawn(function()
	for i = 1, 60 do
		RunService.RenderStepped:Wait()

		if Window.CurrentTab ~= 1 then
			Window:SelectTab(1)
		end
	end
end)

Hub.captureHud = function()
	local tbl13 = {}

	for k, v7 in next, Hub.hudBtns, nil do
		if v7 and v7.Parent then
			local position = v7.Position
			tbl13[k] = { position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset }
		end
	end

	return tbl13
end

Hub.applyHud = function()
	for k, v7 in next, Hub.hudPos, nil do
		local v8 = Hub.hudBtns[k]

		if v8 and v8.Parent and type(v7) == "table" and #v7 == 4 then
			v8.Position = UDim2.new(v7[1], v7[2], v7[3], v7[4])
		end
	end
end

Hub.snapshot = function()
	if not Hub.config then
		return ""
	end

	local ok, result = pcall(function()
		return HttpService:JSONEncode({ data = Hub.config:GetData(), hud = Hub.captureHud() })
	end)

	return ok and result or ""
end

Hub.saveNow = function()
	if Hub.cfgWiped then
		return
	end

	pcall(function()
		if writefile then
			writefile(Hub.hudFile, HttpService:JSONEncode(Hub.captureHud()))
		end
	end)

	if Hub.config then
		pcall(function()
			Hub.config:Save()
		end)
	end

	Hub.cfgSnapshot = Hub.snapshot()
end

task.spawn(function()
	if not Hub.config then
		Hub.notifyReady = true
		Hub.sfxReady = true

		Hub.notifyNow({
			Title = "Config",
			Content = "ConfigManager unavailable - settings will not persist.",
			Duration = 5,
			Icon = "x",
		})

		return
	end

	pcall(function()
		return Hub.config:Load()
	end)

	Hub.applyHud()
	task.wait(1)
	Hub.cfgSnapshot = Hub.snapshot()
	Hub.notifyReady = true
	Hub.sfxReady = true

	while _G.ChaosHub == Window do
		task.wait(2)

		if not Hub.cfgWiped then
			local v7 = Hub.snapshot()

			if v7 ~= "" and v7 ~= Hub.cfgSnapshot then
				Hub.saveNow()
			end
		end
	end
end)

LOADUI.step(1, "Ready")
LOADUI.done()

Hub.notifyNow({
	Title = "Chaos Hub",
	Content = "Loaded. G toggles the window." .. (Hub.DISCORD_INVITE ~= "" and (" Invite copied - discord.gg/" .. Hub.DISCORD_INVITE) or ""),
	Duration = 10,
	Icon = "solar:fire-bold",
})

task.delay(1.5, function()
	pcall(function()
		Hub.card({
			title = "Welcome to Chaos",
			subtitle = "Murder Mystery 2  |  Mobile & PC",
			body = "Script not working correctly? Use the red Restore Settings button to reset all settings to their defaults.",
			actions = {
				{
					label = "Restore Settings",
					flex = 3,
					tint = Color3.fromHex("#E5484D"),
					callback = function()
						local ok = pcall(function()
							Hub.namedConfig(Hub.DEFAULT_CFG):Load()
						end)

						Hub.hudLoadFrom(Hub.DEFAULT_CFG)

						task.delay(1, function()
							pcall(Hub.saveNow)
						end)

						WindUI:Notify({
							Title = ok and "Defaults Restored!" or "Restore Failed",
							Content = ok and "Every setting is back to how it ships." or "Could not load Chaos_Default.",
							Duration = 5,
							Icon = ok and "check" or "x",
						})
					end,
				},
				{ label = "Close", flex = 4 },
			},
		})
	end)
end)

if Hub.DISCORD_INVITE ~= "" then
	local str = "https://discord.gg/" .. Hub.DISCORD_INVITE
	local genv = getgenv and getgenv() or _G
	local flag16 = false

	for _, v7 in ipairs({
		"setclipboard",
		"toclipboard",
		"tosetclipboard",
		"set_clipboard",
		"write_clipboard",
		"setClipboard",
	}) do
		if not flag16 then
			local value = rawget(genv, v7)
			local v8

			if type(value) ~= "function" then
				local ok, result = pcall(function()
					return getfenv(0)[v7]
				end)

				if ok and type(result) == "function" then
					v8 = result
				else
					v8 = value
				end
			else
				v8 = value
			end

			if type(v8) == "function" and pcall(v8, str) then
				flag16 = true
			end
		end
	end

	if not flag16 then
		local v7 = ipairs
		local tbl13 = {}
		local tbl14 = { syn, "write_clipboard" }
		local tbl15 = { syn, "set_clipboard" }
		local tbl16 = { rawget(genv, "Clipboard"), "set" }
		local tbl17 = { rawget(genv, "Clipboard"), "Set" }
		tbl13[1] = tbl14
		tbl13[2] = tbl15
		tbl13[3] = tbl16
		tbl13[4] = tbl17

		for _, v8 in v7(tbl13) do
			local v9 = v8[1]
			local v10 = v8[2]

			if not flag16 and type(v9) == "table" and type(rawget(v9, v10)) == "function" then
				if pcall(v9[v10], str) then
					flag16 = true
				end
			end
		end
	end
end
