local RunService = game:GetService("RunService")
--[[

    WindUI Example (wip)
    
]]

local cloneref = (cloneref or clonereference or function(instance)
	return instance
end)
local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local HttpService = cloneref(game:GetService("HttpService"))
local Players = cloneref(game:GetService("Players"))
local LocalPlayer = Players.LocalPlayer
local HubStartedAt = os.clock()
local DiscordInvite = "https://discord.gg/Z4sTw3Aekq"
local RobloxProfileIcon = "user-round"
local AvatarRingAnimations = {}
local AvatarRingGradients = {}
local SelectedRingStyle = "Black & White"
local CustomRingColorCount = 2
local CustomRingColors = {
	Color3.fromHex("#000000"),
	Color3.fromHex("#FFFFFF"),
	Color3.fromHex("#7A1FFF"),
	Color3.fromHex("#00D5FF"),
	Color3.fromHex("#FF3B6B"),
}
local AvatarRingPalettes = {
	["Black & White"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 34, 34)),
		ColorSequenceKeypoint.new(0.24, Color3.fromRGB(48, 48, 48)),
		ColorSequenceKeypoint.new(0.38, Color3.fromRGB(118, 118, 118)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(235, 235, 235)),
		ColorSequenceKeypoint.new(0.54, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.62, Color3.fromRGB(224, 224, 224)),
		ColorSequenceKeypoint.new(0.76, Color3.fromRGB(92, 92, 92)),
		ColorSequenceKeypoint.new(0.9, Color3.fromRGB(42, 42, 42)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 34, 34)),
	}),
	Gold = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(61, 38, 7)),
		ColorSequenceKeypoint.new(0.35, Color3.fromRGB(202, 148, 38)),
		ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 231, 145)),
		ColorSequenceKeypoint.new(0.78, Color3.fromRGB(166, 112, 18)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(61, 38, 7)),
	}),
	Diamond = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 54, 67)),
		ColorSequenceKeypoint.new(0.32, Color3.fromRGB(145, 204, 229)),
		ColorSequenceKeypoint.new(0.52, Color3.fromRGB(248, 255, 255)),
		ColorSequenceKeypoint.new(0.76, Color3.fromRGB(119, 156, 184)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 54, 67)),
	}),
	Emerald = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(5, 48, 36)),
		ColorSequenceKeypoint.new(0.34, Color3.fromRGB(15, 142, 88)),
		ColorSequenceKeypoint.new(0.53, Color3.fromRGB(138, 255, 194)),
		ColorSequenceKeypoint.new(0.78, Color3.fromRGB(8, 104, 65)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 48, 36)),
	}),
	Amethyst = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(49, 22, 73)),
		ColorSequenceKeypoint.new(0.34, Color3.fromRGB(132, 57, 191)),
		ColorSequenceKeypoint.new(0.53, Color3.fromRGB(226, 174, 255)),
		ColorSequenceKeypoint.new(0.78, Color3.fromRGB(95, 42, 152)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(49, 22, 73)),
	}),
}

local function createCustomRingSequence()
	local points = {}
	for index = 1, CustomRingColorCount do
		local time = (index - 1) / (CustomRingColorCount - 1)
		table.insert(points, ColorSequenceKeypoint.new(time, CustomRingColors[index]))
	end
	return ColorSequence.new(points)
end

local function getAvatarRingPalette(styleName)
	if styleName == "Custom" then
		return createCustomRingSequence()
	end
	return AvatarRingPalettes[styleName]
end
pcall(function()
	local thumbnail = Players:GetUserThumbnailAsync(
		LocalPlayer.UserId,
		Enum.ThumbnailType.HeadShot,
		Enum.ThumbnailSize.Size48x48
	)
	if thumbnail then RobloxProfileIcon = thumbnail end
end)

local WindUI

do
	local ok, result = pcall(function()
		return require("./src/Init")
	end)

	if ok then
		WindUI = result
	else
		if cloneref(game:GetService("RunService")):IsStudio() then
			WindUI = require(cloneref(ReplicatedStorage:WaitForChild("WindUI"):WaitForChild("Init")))
		else
			WindUI =
				loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()
		end
	end
end

WindUI.TransparencyValue = 0

--[[

WindUI.Creator.AddIcons("solar", {
    ["CheckSquareBold"] = "rbxassetid://132438947521974",
    ["CursorSquareBold"] = "rbxassetid://120306472146156",
    ["FileTextBold"] = "rbxassetid://89294979831077",
    ["FolderWithFilesBold"] = "rbxassetid://74631950400584",
    ["HamburgerMenuBold"] = "rbxassetid://134384554225463",
    ["Home2Bold"] = "rbxassetid://92190299966310",
    ["InfoSquareBold"] = "rbxassetid://119096461016615",
    ["PasswordMinimalisticInputBold"] = "rbxassetid://109919668957167",
    ["SolarSquareTransferHorizontalBold"] = "rbxassetid://125444491429160",
})--]]

function createPopup()
	return WindUI:Popup({
		Title = "Welcome to the WindUI!",
		Icon = "bird",
		Content = "Hello!",
		Buttons = {
			{
				Title = "Hahaha",
				Icon = "bird",
				Variant = "Tertiary",
			},
			{
				Title = "Hahaha",
				Icon = "bird",
				Variant = "Tertiary",
			},
			{
				Title = "Hahaha",
				Icon = "bird",
				Variant = "Tertiary",
			},
		},
	})
end

-- */  Window  /* --
local Window = WindUI:CreateWindow({
	Title = "VANTA HUB  |  Route 1610",
	--Author = "by .ftgs • Footagesus",
	Folder = "ftgshub",
	Icon = RobloxProfileIcon,
	IconSize = 30,
	IconRadius = 15,
	Theme = "Dark",
	Transparent = false,
	Acrylic = false,
	NewElements = true,
	--Size = UDim2.fromOffset(700,700),

	User = {
		Enabled = true,
		Anonymous = false,
		Callback = function()
			task.spawn(function()
				local createdDate = "Unavailable"
				local ok, response = pcall(function()
					return game:HttpGet("https://users.roblox.com/v1/users/" .. tostring(LocalPlayer.UserId))
				end)
				if ok then
					local decoded, data = pcall(function() return HttpService:JSONDecode(response) end)
					if decoded and type(data) == "table" and type(data.created) == "string" then
						local year, month, day = string.match(data.created, "^(%d%d%d%d)%-(%d%d)%-(%d%d)")
						if year then createdDate = year .. "-" .. month .. "-" .. day end
					end
				end

				local elapsed = math.max(0, math.floor(os.clock() - HubStartedAt))
				local days = math.floor(elapsed / 86400)
				local hours = math.floor((elapsed % 86400) / 3600)
				local minutes = math.floor((elapsed % 3600) / 60)
				local seconds = elapsed % 60
				local elapsedText = days > 0
					and string.format("%dd %02d:%02d:%02d", days, hours, minutes, seconds)
					or string.format("%02d:%02d:%02d", hours, minutes, seconds)

				WindUI:Notify({
					Title = "Roblox Profile",
					Content = "Account created: " .. createdDate
						.. "\nTime since hub loaded: " .. elapsedText,
					Duration = 10,
				})
			end)
		end,
	},
	HideSearchBar = false,

	OpenButton = {
		Title = "Open VANTA HUB", -- can be changed
		CornerRadius = UDim.new(1, 0), -- fully rounded
		StrokeThickness = 3, -- removing outline
		Enabled = true, -- enable or disable openbutton
		Draggable = true,
		OnlyMobile = false,
		Scale = 0.5,

		Color = ColorSequence.new( -- gradient
			Color3.fromHex("#686868"),
			Color3.fromHex("#F2F2F2")
		),
	},
	Topbar = {
		Height = 44,
		ButtonsType = "Mac", -- Default or Mac
	},
})

-- Bubble-expand search from its sidebar button; clicks outside or on Search collapse it back.
local UserInputService = cloneref(game:GetService("UserInputService"))
local TweenService = cloneref(game:GetService("TweenService"))
local SearchButton
local ManagedSearchOverlay
local SearchOverlayCreatedAt = 0
local SearchClickStartedAt = 0
local SearchAnimationId = 0
local SearchTweens = {}

-- Move a silver/color highlight around the launch pill's outline; keep the button still.
task.spawn(function()
	local buttonRoot = Window.OpenButtonMain and Window.OpenButtonMain.Button
	if not buttonRoot or buttonRoot:GetAttribute("NoxOpenButtonRingAdded") then return end
	buttonRoot:SetAttribute("NoxOpenButtonRingAdded", true)
	local ring = buttonRoot:FindFirstChildOfClass("UIStroke")
	if not ring then
		ring = Instance.new("UIStroke")
		ring.Name = "NoxOpenButtonRing"
		ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		ring.Thickness = 2
		ring.Parent = buttonRoot
	end
	local ringGradient = ring:FindFirstChildOfClass("UIGradient")
	if not ringGradient then
		ringGradient = Instance.new("UIGradient")
		ringGradient.Parent = ring
	end
	ringGradient.Color = getAvatarRingPalette(SelectedRingStyle)
	table.insert(AvatarRingGradients, ringGradient)
	local ringAnimation = TweenService:Create(
		ringGradient,
		TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
		{ Rotation = 360 }
	)
	table.insert(AvatarRingAnimations, ringAnimation)
	ringAnimation:Play()
end)

local function findSearchButton()
	local sidebar = Window.UIElements and Window.UIElements.SideBarContainer
	if not sidebar then return nil end
	for _, item in ipairs(sidebar:GetDescendants()) do
		if item:IsA("TextButton") then
			local label = item:FindFirstChildWhichIsA("TextLabel", true)
			if label and label.Text == "Search" then return item end
		end
	end
	return nil
end

local function getSearchOverlay()
	local main = Window.UIElements and Window.UIElements.Main
	if not main then return nil end
	for _, textBox in ipairs(main:GetDescendants()) do
		if textBox:IsA("TextBox") and textBox.PlaceholderText == "Search..." then
			local overlay = textBox.Parent
			while overlay and overlay ~= main do
				if overlay:FindFirstChildOfClass("UIScale") then return overlay, textBox end
				overlay = overlay.Parent
			end
		end
	end
	return nil
end

-- Keep the search panel fully opaque so page headings do not show through it.
local function applySearchBackground(overlay)
	if not overlay then return end
	for _, child in ipairs(overlay:GetChildren()) do
		if child:IsA("ImageLabel") then
			child.ImageTransparency = 0
		end
	end
end

local function getSearchBlur()
	local main = Window.UIElements and Window.UIElements.Main
	if not main then return nil end
	for _, item in ipairs(main:GetDescendants()) do
		if item:IsA("ImageLabel") and item.ZIndex == 999 then return item end
	end
	return nil
end

local function isPointInside(point, guiObject)
	if not guiObject or not guiObject.Visible then return false end
	local topLeft = guiObject.AbsolutePosition
	local bottomRight = topLeft + guiObject.AbsoluteSize
	return point.X >= topLeft.X and point.X <= bottomRight.X
		and point.Y >= topLeft.Y and point.Y <= bottomRight.Y
end

local function getSearchButtonPosition(overlay)
	if not SearchButton or not SearchButton.Parent or not overlay.Parent then
		return UDim2.new(0.5, 0, 0.5, 0)
	end
	local buttonCenter = SearchButton.AbsolutePosition + SearchButton.AbsoluteSize / 2
	local parentPosition = overlay.Parent.AbsolutePosition
	local scaleFactor = math.max(tonumber(WindUI.UIScale) or 1, 0.01)
	return UDim2.fromOffset(
		(buttonCenter.X - parentPosition.X) / scaleFactor,
		(buttonCenter.Y - parentPosition.Y) / scaleFactor
	)
end

local function installAnimatedSearchClose(overlay, textBox)
	if not overlay or not textBox or overlay:FindFirstChild("NoxSearchCloseInstalled", true) then return end
	applySearchBackground(overlay)
	local closeImage
	for _, child in ipairs(textBox.Parent:GetChildren()) do
		if child:IsA("ImageLabel") then
			local originalButton = child:FindFirstChildWhichIsA("TextButton")
			if originalButton then
				closeImage = child
				originalButton.Visible = false
				break
			end
		end
	end
	if not closeImage then return end

	local closeButton = Instance.new("TextButton")
	closeButton.Name = "NoxSearchCloseInstalled"
	closeButton.Size = UDim2.new(0, 26, 0, 26)
	closeButton.Position = UDim2.new(0.5, 0, 0.5, 0)
	closeButton.AnchorPoint = Vector2.new(0.5, 0.5)
	closeButton.BackgroundTransparency = 1
	closeButton.BorderSizePixel = 0
	closeButton.Text = ""
	closeButton.AutoButtonColor = false
	closeButton.ZIndex = closeImage.ZIndex + 1
	closeButton.Parent = closeImage
	closeButton.Activated:Connect(function()
		local currentOverlay = getSearchOverlay()
		if currentOverlay then
			ManagedSearchOverlay = currentOverlay
			SearchButton = SearchButton or findSearchButton()
			-- The library's original close control is disabled so this runs the full collapse animation.
			local anchor = getSearchButtonPosition(currentOverlay)
			SearchAnimationId += 1
			local animationId = SearchAnimationId
			for _, tween in ipairs(SearchTweens) do pcall(function() tween:Cancel() end) end
			SearchTweens = {}
			local scale = currentOverlay:FindFirstChildOfClass("UIScale")
			if not scale then return end
			Window.CanResize = false
			local info = TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			local moveTween = TweenService:Create(currentOverlay, info, { Position = anchor })
			local scaleTween = TweenService:Create(scale, info, { Scale = 0.04 })
			local blur = getSearchBlur()
			local blurTween = blur and TweenService:Create(blur, info, { ImageTransparency = 1 })
			SearchTweens = { moveTween, scaleTween }
			if blurTween then table.insert(SearchTweens, blurTween); blurTween:Play() end
			moveTween.Completed:Connect(function(state)
				if animationId ~= SearchAnimationId or state ~= Enum.PlaybackState.Completed then return end
				currentOverlay.Visible = false
				if blur then blur.Active = false; blur.ImageTransparency = 1 end
				Window.CanResize = true
			end)
			moveTween:Play()
			scaleTween:Play()
		end
	end)
end

local function animateSearch(overlay, opening)
	if not overlay or not overlay.Parent then return end
	local scale = overlay:FindFirstChildOfClass("UIScale")
	if not scale then return end
	SearchAnimationId += 1
	local animationId = SearchAnimationId
	for _, tween in ipairs(SearchTweens) do pcall(function() tween:Cancel() end) end
	SearchTweens = {}
	local blur = getSearchBlur()
	local anchor = getSearchButtonPosition(overlay)
	local center = UDim2.new(0.5, 0, 0.5, 0)
	local duration = opening and 0.34 or 0.24
	local easingStyle = opening and Enum.EasingStyle.Back or Enum.EasingStyle.Quad
	local easingDirection = opening and Enum.EasingDirection.Out or Enum.EasingDirection.In
	local info = TweenInfo.new(duration, easingStyle, easingDirection)

	if opening then
		overlay.Visible = true
		overlay.Position = anchor
		scale.Scale = 0.04
		Window.CanResize = false
		if blur then blur.Active = true; blur.ImageTransparency = 1 end
	else
		Window.CanResize = false
	end

	local moveTween = TweenService:Create(overlay, info, { Position = opening and center or anchor })
	local scaleTween = TweenService:Create(scale, info, { Scale = opening and 1 or 0.04 })
	local blurTween = blur and TweenService:Create(blur, TweenInfo.new(duration, Enum.EasingStyle.Quad), {
		ImageTransparency = opening and 0.65 or 1,
	})
	SearchTweens = { moveTween, scaleTween }
	if blurTween then table.insert(SearchTweens, blurTween); blurTween:Play() end
	moveTween.Completed:Connect(function(state)
		if animationId ~= SearchAnimationId or state ~= Enum.PlaybackState.Completed then return end
		if opening then
			overlay.Position = center
			scale.Scale = 1
		else
			overlay.Visible = false
			if blur then blur.Active = false; blur.ImageTransparency = 1 end
			Window.CanResize = true
		end
	end)
	moveTween:Play()
	scaleTween:Play()
end

local function bindSearchControls()
	SearchButton = findSearchButton()
	if not SearchButton then return false end
	SearchButton.Activated:Connect(function()
		local overlay, textBox = getSearchOverlay()
		if not overlay then return end
		installAnimatedSearchClose(overlay, textBox)
		if overlay ~= ManagedSearchOverlay then
			ManagedSearchOverlay = overlay
			return
		end
		-- Let the just-created panel's first click open it instead of treating it as a toggle.
		if SearchClickStartedAt > 0 and SearchOverlayCreatedAt >= SearchClickStartedAt
			and os.clock() - SearchClickStartedAt < 0.8 then return end
		animateSearch(overlay, not overlay.Visible)
	end)
	return true
end

task.spawn(function()
	while not bindSearchControls() do task.wait(0.1) end
end)

local mainWindowRoot = Window.UIElements and Window.UIElements.Main
if mainWindowRoot then
	mainWindowRoot.DescendantAdded:Connect(function(item)
		if item:IsA("TextBox") and item.PlaceholderText == "Search..." then
			SearchOverlayCreatedAt = os.clock()
			local createdAt = SearchOverlayCreatedAt
			local animationToken = SearchAnimationId
			task.defer(function()
				local overlay, textBox = getSearchOverlay()
				if not overlay then return end
				ManagedSearchOverlay = overlay
				installAnimatedSearchClose(overlay, textBox)
				task.delay(0.03, function()
					if overlay.Visible and SearchAnimationId == animationToken
						and SearchClickStartedAt > 0 and createdAt >= SearchClickStartedAt
						and os.clock() - SearchClickStartedAt < 0.8 then
						animateSearch(overlay, true)
					end
				end)
			end)
		end
	end)
end

UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton1
		and input.UserInputType ~= Enum.UserInputType.Touch then return end
	if isPointInside(input.Position, SearchButton) then
		SearchClickStartedAt = os.clock()
		return
	end
	task.defer(function()
		local overlay, textBox = getSearchOverlay()
		if not overlay or not overlay.Visible or isPointInside(input.Position, overlay) then return end
		installAnimatedSearchClose(overlay, textBox)
		ManagedSearchOverlay = overlay
		animateSearch(overlay, false)
	end)
end)

-- Move the Mac-style window controls right and set their standard close/fullscreen colors.
task.defer(function()
	task.wait()
	pcall(function()
		local topbar = Window.UIElements.Main.Main.Topbar
		local controls = topbar.Right
		-- Put the version chip in the left branding row, between the avatar and title.
		local tagHolder = topbar.Center:FindFirstChild("Holder")
		if tagHolder then
			for _, item in ipairs(tagHolder:GetDescendants()) do
				if item:IsA("TextLabel") and item.Text == "v1.0.00" then
					local versionChip = item.Parent and item.Parent.Parent
					if versionChip then
						versionChip.Parent = topbar.Left
						versionChip.LayoutOrder = 3
					end
					break
				end
			end
		end
		local leftLayout = topbar.Left:FindFirstChildOfClass("UIListLayout")
		if leftLayout then leftLayout.Padding = UDim.new(0, 8) end
		local titleFrame = topbar.Left:FindFirstChild("Title")
		if titleFrame then titleFrame.LayoutOrder = 2 end
		local scale = WindUI.UIScale or 1
		local padding = Window.UIPadding or 14
		controls.AnchorPoint = Vector2.new(1, 0.5)
		controls.Position = UDim2.new(1, 0, 0.5, 0)
		local function keepBrandingLeft()
			topbar.Left.Position = UDim2.new(0, 0, 0, 0)
			topbar.Center.Position = UDim2.new(0, topbar.Left.AbsoluteSize.X / scale + padding, 0.5, 0)
			topbar.Center.Size = UDim2.new(1, -(topbar.Left.AbsoluteSize.X / scale + controls.AbsoluteSize.X / scale + padding * 2), 1, 0)
		end
		keepBrandingLeft()
		-- WindUI's Mac layout normally offsets the title after the controls. Re-apply
		-- the left alignment after its layout events so only the controls stay right.
		topbar.Left:GetPropertyChangedSignal("Position"):Connect(keepBrandingLeft)
		topbar.Left:GetPropertyChangedSignal("AbsoluteSize"):Connect(keepBrandingLeft)
		controls:GetPropertyChangedSignal("AbsoluteSize"):Connect(keepBrandingLeft)
		task.defer(keepBrandingLeft)

		local buttonSettings = {
			-- Reverse the internal order so the right-anchored row reads red, yellow, green visually.
			Close = { Order = 3, Color = Color3.fromHex("#F4695F") },
			Minimize = { Order = 2, Color = Color3.fromHex("#F4C948") },
			Fullscreen = { Order = 1, Color = Color3.fromHex("#60C762") },
		}
		for _, entry in pairs(Window.TopBarButtons) do
			local setting = buttonSettings[entry.Name]
			if setting then
				entry.Object.LayoutOrder = setting.Order
				local buttonFace = entry.Object:FindFirstChildWhichIsA("ImageButton")
				if buttonFace then
					buttonFace.ImageColor3 = setting.Color
					local circleFill = buttonFace:FindFirstChild("CircleFill", true)
					if circleFill and circleFill:IsA("Frame") then
						circleFill.BackgroundColor3 = setting.Color
					end
				end
			end
		end

		local avatarImage
		for _ = 1, 10 do
			for _, item in ipairs(topbar.Left:GetDescendants()) do
				if item:IsA("ImageLabel") and (item.Image == RobloxProfileIcon or string.find(item.Image, "rbxthumb://", 1, true)) then
					avatarImage = item
					break
				end
			end
			-- In some WindUI builds the topbar thumbnail URI is normalized differently.
			-- The avatar is the only image in the branding area, so use it as a fallback.
			if not avatarImage then
				for _, item in ipairs(topbar.Left:GetDescendants()) do
					if item:IsA("ImageLabel") then
						avatarImage = item
						break
					end
				end
			end
			if avatarImage then break end
			task.wait(0.1)
		end
		local function addAnimatedAvatarRing(image)
			if image:FindFirstChild("AvatarRing") then return end
			local rounded = image:FindFirstChildOfClass("UICorner")
			if rounded then rounded.CornerRadius = UDim.new(1, 0) end
			local ring = Instance.new("UIStroke")
			ring.Name = "AvatarRing"
			ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			ring.Thickness = 2
			ring.Color = Color3.fromRGB(255, 255, 255)
			ring.Transparency = 0
			ring.Parent = image
			local ringGradient = Instance.new("UIGradient")
			ringGradient.Color = getAvatarRingPalette(SelectedRingStyle)
			ringGradient.Rotation = 0
			ringGradient.Parent = ring
			table.insert(AvatarRingGradients, ringGradient)
			local ringAnimation = game:GetService("TweenService"):Create(
				ringGradient,
				TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
				{ Rotation = 360 }
			)
			table.insert(AvatarRingAnimations, ringAnimation)
			ringAnimation:Play()
		end
		if avatarImage then addAnimatedAvatarRing(avatarImage) end

		local sidebarAvatar
		-- WindUI places the footer profile button under Main.Main, alongside the
		-- sidebar container, with its portrait frame named UserIcon.
		local profileRoot = Window.UIElements and Window.UIElements.Main and Window.UIElements.Main.Main
		for _ = 1, 20 do
			if profileRoot then
				-- WindUI wraps the account portrait in a round frame named UserIcon.
				local profileFrame = profileRoot:FindFirstChild("UserIcon", true)
				if profileFrame then
					sidebarAvatar = profileFrame:FindFirstChildWhichIsA("ImageLabel", true)
				end
				-- Fallback for WindUI builds that don't name the profile frame.
				if not sidebarAvatar then
					for _, item in ipairs(profileRoot:GetDescendants()) do
						if item:IsA("ImageLabel") and item.Image == RobloxProfileIcon then
							sidebarAvatar = item
							break
						end
					end
				end
			end
			if sidebarAvatar then break end
			task.wait(0.1)
		end
		if sidebarAvatar then addAnimatedAvatarRing(sidebarAvatar) end
	end)
end)

--createPopup()

--Window:SetUIScale(.8)

-- */  Tags  /* --
do
	Window:Tag({
		Title = "v1.0.00",
		Icon = "route",
		Color = Color3.fromHex("#353535"),
		Border = true,
	})
end

-- */ Settings Tab /* --
local SettingsTab = Window:Tab({
	Title = "Settings",
	Icon = "settings",
})

local function setAvatarRingStyle(styleName)
	SelectedRingStyle = styleName
	local palette = getAvatarRingPalette(styleName)
	for _, gradient in ipairs(AvatarRingGradients) do
		if gradient.Parent then gradient.Color = palette end
	end
end

local ProfileRingSection = SettingsTab:Section({
	Title = "Profile Ring Style",
})

for _, styleName in ipairs({ "Black & White", "Gold", "Diamond", "Emerald", "Amethyst" }) do
	local selectedStyleName = styleName
	ProfileRingSection:Button({
		Title = selectedStyleName,
		Icon = selectedStyleName == "Black & White" and "circle-dot" or "gem",
		Callback = function()
			setAvatarRingStyle(selectedStyleName)
		end,
	})
end

ProfileRingSection:Button({
	Title = "Custom color",
	Icon = "palette",
	Desc = "Use your own gradient colors",
	Callback = function()
		setAvatarRingStyle("Custom")
	end,
})

ProfileRingSection:Slider({
	Title = "Gradient color stops",
	Desc = "Mix 2 to 5 colors around the profile ring",
	Step = 1,
	Value = { Min = 2, Max = 5, Default = CustomRingColorCount },
	Callback = function(value)
		CustomRingColorCount = math.clamp(math.floor(tonumber(value) or 2), 2, 5)
		if SelectedRingStyle == "Custom" then
			setAvatarRingStyle("Custom")
		end
	end,
})

for index = 1, 5 do
	local colorIndex = index
	ProfileRingSection:Colorpicker({
		Title = "Custom color " .. tostring(colorIndex),
		Desc = "Choose a color with the picker, HEX, or RGB fields",
		Default = CustomRingColors[colorIndex],
		Callback = function(color)
			CustomRingColors[colorIndex] = color
			CustomRingColorCount = math.max(CustomRingColorCount, colorIndex)
			setAvatarRingStyle("Custom")
		end,
	})
end

-- */ Discord Tab /* --
local DiscordTab = Window:Tab({
	Title = "Discord",
	Desc = "Join the Nox Hub community",
	Icon = "message-circle",
})

local DiscordSection = DiscordTab:Section({
	Title = "Nox Hub Server",
})

DiscordSection:Paragraph({
	Title = "Community, updates, and support",
	Desc = "Join the server to chat, get updates, and find help.\nInvite: " .. DiscordInvite,
})

DiscordSection:Button({
	Title = "Join Discord",
	Icon = "external-link",
	Callback = function()
		local opened = pcall(function()
			game:GetService("GuiService"):OpenBrowserWindow(DiscordInvite)
		end)
		if opened then
			return
		end
		if setclipboard then
			pcall(setclipboard, DiscordInvite)
		end
		WindUI:Notify({
			Title = "Nox Hub Discord",
			Content = "Invite copied: " .. DiscordInvite,
			Duration = 6,
		})
	end,
})

DiscordSection:Button({
	Title = "Copy Invite Link",
	Icon = "copy",
	Callback = function()
		if setclipboard then
			local copied = pcall(setclipboard, DiscordInvite)
			if copied then
				WindUI:Notify({ Title = "Invite Copied", Content = DiscordInvite, Duration = 4 })
				return
			end
		end
		WindUI:Notify({ Title = "Nox Hub Discord", Content = DiscordInvite, Duration = 6 })
	end,
})

-- */  Colors  /* --
local Purple = Color3.fromHex("#7775F2")
local Yellow = Color3.fromHex("#ECA201")
local Green = Color3.fromHex("#10C550")
local Grey = Color3.fromHex("#83889E")
local Blue = Color3.fromHex("#257AF7")
local Red = Color3.fromHex("#EF4F1D")

-- */ Other Functions /* --
local function parseJSON(luau_table, indent, level, visited)
	indent = indent or 2
	level = level or 0
	visited = visited or {}

	local currentIndent = string.rep(" ", level * indent)
	local nextIndent = string.rep(" ", (level + 1) * indent)

	if luau_table == nil then
		return "null"
	end

	local dataType = type(luau_table)

	if dataType == "table" then
		if visited[luau_table] then
			return '"[Circular Reference]"'
		end

		visited[luau_table] = true

		local isArray = true
		local maxIndex = 0

		for k, _ in pairs(luau_table) do
			if type(k) == "number" and k > maxIndex then
				maxIndex = k
			end
			if type(k) ~= "number" or k <= 0 or math.floor(k) ~= k then
				isArray = false
				break
			end
		end

		local count = 0
		for _ in pairs(luau_table) do
			count = count + 1
		end
		if count ~= maxIndex and isArray then
			isArray = false
		end

		if count == 0 then
			return "{}"
		end

		if isArray then
			if count == 0 then
				return "[]"
			end

			local result = "[\n"

			for i = 1, maxIndex do
				result = result .. nextIndent .. parseJSON(luau_table[i], indent, level + 1, visited)
				if i < maxIndex then
					result = result .. ","
				end
				result = result .. "\n"
			end

			result = result .. currentIndent .. "]"
			return result
		else
			local result = "{\n"
			local first = true

			local keys = {}
			for k in pairs(luau_table) do
				table.insert(keys, k)
			end
			table.sort(keys, function(a, b)
				if type(a) == type(b) then
					return tostring(a) < tostring(b)
				else
					return type(a) < type(b)
				end
			end)

			for _, k in ipairs(keys) do
				local v = luau_table[k]
				if not first then
					result = result .. ",\n"
				else
					first = false
				end

				if type(k) == "string" then
					result = result .. nextIndent .. '"' .. k .. '": '
				else
					result = result .. nextIndent .. '"' .. tostring(k) .. '": '
				end

				result = result .. parseJSON(v, indent, level + 1, visited)
			end

			result = result .. "\n" .. currentIndent .. "}"
			return result
		end
	elseif dataType == "string" then
		local escaped = luau_table:gsub("\\", "\\\\")
		escaped = escaped:gsub('"', '\\"')
		escaped = escaped:gsub("\n", "\\n")
		escaped = escaped:gsub("\r", "\\r")
		escaped = escaped:gsub("\t", "\\t")

		return '"' .. escaped .. '"'
	elseif dataType == "number" then
		return tostring(luau_table)
	elseif dataType == "boolean" then
		return luau_table and "true" or "false"
	elseif dataType == "function" then
		return '"function"'
	else
		return '"' .. dataType .. '"'
	end
end

local function tableToClipboard(luau_table, indent)
	indent = indent or 4
	local jsonString = parseJSON(luau_table, indent)
	setclipboard(jsonString)
	return jsonString
end
