--[[ Nox Hub - VantaUI ]]

local cloneref = (cloneref or clonereference or function(instance)
	return instance
end)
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

local BASE = "https://raw.githubusercontent.com/MrRos3/VantaTest/main/"
local versionToken = tostring(os.time()) .. "-" .. tostring(math.random(100000, 999999))
local VantaUI = assert(loadstring(game:HttpGet(BASE .. "main.lua?v=" .. versionToken)))()
assert(type(VantaUI) == "table" and type(VantaUI.CreateWindow) == "function", "VantaUI library did not initialize")
VantaUI.TransparencyValue = 0

-- Create Nox Hub with the production VantaUI loader and the existing monochrome look.
local Window = VantaUI:CreateWindow({
    Title = "NOX HUB | Route 1610",
    Folder = "NoxHub",
    Theme = "Vanta Smoked",
    Size = UDim2.fromOffset(700, 465),
    StartupTab = 1,
    Background = "",
    BackgroundImageTransparency = 1,
    Branding = {
        UseDefault = false,
        Name = "NOX HUB",
        Image = RobloxProfileIcon,
        WindowIcon = RobloxProfileIcon,
        Folder = "NoxHub",
        IconSize = 30,
        IconRadius = 15,
        OpenButtonIconRadius = 15,
        Intro = false,
    },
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

                VantaUI:Notify({
                    Title = "Roblox Profile",
                    Content = "Account created: " .. createdDate
                        .. "\nTime since hub loaded: " .. elapsedText,
                    Duration = 10,
                })
            end)
        end,
    },
    OpenButton = {
        Title = "Open Nox Hub",
        Icon = RobloxProfileIcon,
        ImageZoom = 1,
        Enabled = true,
        OnlyMobile = false,
        OnlyIcon = false,
        Draggable = true,
    },
    Topbar = {
        Height = 44,
        ButtonsType = "Mac",
    },
    Sounds = { Enabled = true, Preset = "Soft", Volume = 0.45 },
})

local TweenService = cloneref(game:GetService("TweenService"))

-- Animate the minimized pill's outline using the selected profile-ring colors.
task.spawn(function()
	local buttonRoot
	for _ = 1, 50 do
		buttonRoot = Window.OpenButtonMain and Window.OpenButtonMain.Button
		if buttonRoot then break end
		task.wait(0.1)
	end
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

---- Move the Mac-style window controls right and set their standard close/fullscreen colors.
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
		local scale = VantaUI.UIScale or 1
		local padding = Window.UIPadding or 14
		controls.AnchorPoint = Vector2.new(1, 0.5)
		controls.Position = UDim2.new(1, 0, 0.5, 0)
		local function keepBrandingLeft()
			topbar.Left.Position = UDim2.new(0, 0, 0, 0)
			topbar.Center.Position = UDim2.new(0, topbar.Left.AbsoluteSize.X / scale + padding, 0.5, 0)
			topbar.Center.Size = UDim2.new(1, -(topbar.Left.AbsoluteSize.X / scale + controls.AbsoluteSize.X / scale + padding * 2), 1, 0)
		end
		keepBrandingLeft()
		-- VantaUI's Mac layout normally offsets the title after the controls. Re-apply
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
			-- In some VantaUI builds the topbar thumbnail URI is normalized differently.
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
		-- VantaUI places the footer profile button under Main.Main, alongside the
		-- sidebar container, with its portrait frame named UserIcon.
		local profileRoot = Window.UIElements and Window.UIElements.Main and Window.UIElements.Main.Main
		for _ = 1, 20 do
			if profileRoot then
				-- VantaUI wraps the account portrait in a round frame named UserIcon.
				local profileFrame = profileRoot:FindFirstChild("UserIcon", true)
				if profileFrame then
					sidebarAvatar = profileFrame:FindFirstChildWhichIsA("ImageLabel", true)
				end
				-- Fallback for VantaUI builds that don't name the profile frame.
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
		VantaUI:Notify({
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
				VantaUI:Notify({ Title = "Invite Copied", Content = DiscordInvite, Duration = 4 })
				return
			end
		end
		VantaUI:Notify({ Title = "Nox Hub Discord", Content = DiscordInvite, Duration = 6 })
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
