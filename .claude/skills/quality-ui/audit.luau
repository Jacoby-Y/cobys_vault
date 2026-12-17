--!nocheck
-- Read-only UI audit for Roblox Studio (edit mode). Changes nothing.
-- Run with execute_luau after setting TARGET_PATH to the ScreenGui or folder to check (default: all of StarterGui).
-- Compares everything against ReplicatedStorage.UI.Theme when it exists. Prints one section per problem:
--   EMOJI      emoji or symbol characters in text (never use them as icons or decoration)
--   FONT       legacy/deprecated fonts, or fonts not in Theme.Font
--   COLOR      colors not in Theme.Color (backgrounds, text, images, strokes)
--   TEXTSIZE   text sizes not in Theme.TextSize
--   TEXTSCALED TextScaled with no UITextSizeConstraint
--   TEXTFITS   text that doesn't fit its box (clipped)
--   RADIUS     corner radii not in Theme.Radius
--   DEFAULT    default-looking frames: Studio gray/white with a black border
--   TAP        buttons smaller than 44 points on a phone (design size x Theme.Scale.MinTouch)
--   OUTSIDE    objects poking outside their parent or the screen
--   IMAGE      image labels/buttons with no image (missing icon)
--   STATES     buttons without kit behavior (no UIKind) that still use AutoButtonColor
--   GAMEPAD    buttons that can't be selected with a gamepad
--   LAYER      ScreenGuis with Global ZIndexBehavior or no safe-area insets
--   NAMES      instances still using their default class name
-- Edit mode only shows UI that exists in StarterGui (build screens there with the kit; see quality-ui).

local TARGET_PATH = "StarterGui"
local MAX_LIST = 12
local COLOR_TOLERANCE = 3 / 255

local function resolve(path)
	local node = game
	for name in string.gmatch(path, "[^%.]+") do
		node = if node == game then game:GetService(name) else node:FindFirstChild(name)
		if not node then return nil end
	end
	return node
end

local target = resolve(TARGET_PATH)
assert(target, "Not found: " .. TARGET_PATH)

local theme
do
	local ui = game:GetService("ReplicatedStorage"):FindFirstChild("UI")
	local module = ui and ui:FindFirstChild("Theme")
	if module then
		local ok, result = pcall(require, module)
		theme = ok and result or nil
		if not ok then print("Theme failed to load: " .. tostring(result)) end
	end
end

local findings = {}
local order = {}
local function report(kind, instance, detail)
	if not findings[kind] then
		findings[kind] = {}
		table.insert(order, kind)
	end
	table.insert(findings[kind], instance:GetFullName() .. (detail and ("  (" .. detail .. ")") or ""))
end

-- Theme lookups
local themeColors, themeSizes, themeRadii, themeFonts = {}, {}, {}, {}
if theme then
	for _, c in theme.Color do table.insert(themeColors, c) end
	for _, s in theme.TextSize do themeSizes[s] = true end
	for _, r in theme.Radius do themeRadii[r] = true end
	for _, f in theme.Font do themeFonts[f.Family .. "|" .. f.Weight.Name] = true end
end
local function inTheme(color)
	if not theme then return true end
	for _, c in themeColors do
		if math.abs(c.R - color.R) <= COLOR_TOLERANCE and math.abs(c.G - color.G) <= COLOR_TOLERANCE and math.abs(c.B - color.B) <= COLOR_TOLERANCE then
			return true
		end
	end
	return false
end
local function rgb(c) return string.format("%d,%d,%d", c.R * 255 + 0.5, c.G * 255 + 0.5, c.B * 255 + 0.5) end
local function checkColor(instance, prop, color)
	if not inTheme(color) then report("COLOR", instance, prop .. " " .. rgb(color)) end
end

local function hasEmoji(text)
	local ok, result = pcall(function()
		for _, code in utf8.codes(text) do
			if (code >= 0x1F000 and code <= 0x1FAFF) or (code >= 0x2600 and code <= 0x27BF)
				or (code >= 0x2B00 and code <= 0x2BFF) or code == 0xFE0F then
				return true
			end
		end
		return false
	end)
	return ok and result
end

local BAD_FONT = { "Legacy", "Arial", "SourceSans", "Gotham" }
local DEFAULT_NAMES = { Frame = true, TextLabel = true, TextButton = true, ImageLabel = true, ImageButton = true, ScrollingFrame = true, ScreenGui = true }

local function isVisible(gui)
	local node = gui
	while node and node:IsA("GuiObject") do
		if not node.Visible then return false end
		node = node.Parent
	end
	return true
end

local function uiScaleProduct(gui)
	local product, node = 1, gui
	while node do
		local s = node:FindFirstChildOfClass("UIScale")
		if s then product *= s.Scale end
		if node:IsA("LayerCollector") then break end
		node = node.Parent
	end
	return product
end

local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
local minTouch = theme and theme.Scale and theme.Scale.MinTouch or 1
local tapNote = theme and "" or " (no Theme: assuming scale 1)"

local function checkText(gui)
	local text = gui.Text
	if hasEmoji(text) then report("EMOJI", gui, '"' .. text:sub(1, 30) .. '"') end
	local font = gui.FontFace
	for _, bad in BAD_FONT do
		if string.find(font.Family, bad, 1, true) then report("FONT", gui, font.Family) end
	end
	if theme and not themeFonts[font.Family .. "|" .. font.Weight.Name] then
		report("FONT", gui, "not in Theme: " .. (font.Family:match("([^/]+)%.json$") or font.Family) .. " " .. font.Weight.Name)
	end
	if gui.TextScaled then
		if not gui:FindFirstChildOfClass("UITextSizeConstraint") then report("TEXTSCALED", gui) end
	elseif theme and not themeSizes[gui.TextSize] then
		report("TEXTSIZE", gui, tostring(gui.TextSize))
	end
	if text ~= "" and not gui.TextFits and isVisible(gui) then report("TEXTFITS", gui, '"' .. text:sub(1, 30) .. '"') end
	if gui.TextTransparency < 1 then checkColor(gui, "TextColor3", gui.TextColor3) end
end

for _, d in target:GetDescendants() do
	if d:IsA("ScreenGui") then
		if d.ZIndexBehavior == Enum.ZIndexBehavior.Global then report("LAYER", d, "ZIndexBehavior Global") end
		if d.ScreenInsets == Enum.ScreenInsets.None and d.Name ~= "Modals" then report("LAYER", d, "ScreenInsets None") end
	end
	if DEFAULT_NAMES[d.Name] and d.Name == d.ClassName then report("NAMES", d) end

	if d:IsA("GuiObject") then
		if d.BackgroundTransparency < 1 then
			checkColor(d, "Background", d.BackgroundColor3)
			local bg = rgb(d.BackgroundColor3)
			if (bg == "163,162,165" or bg == "255,255,255") and d.BorderSizePixel > 0 and not d:FindFirstChildOfClass("UICorner") then
				report("DEFAULT", d, "default " .. bg .. " with border")
			end
		end
		if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then checkText(d) end
		if d:IsA("ImageLabel") or d:IsA("ImageButton") then
			if d.Image == "" then report("IMAGE", d, "no image") end
			if d.ImageTransparency < 1 then checkColor(d, "ImageColor3", d.ImageColor3) end
		end
		if d:IsA("GuiButton") and isVisible(d) then
			local scale = uiScaleProduct(d)
			local design = math.min(d.AbsoluteSize.X, d.AbsoluteSize.Y) / scale
			local phone = design * minTouch
			if phone < 44 then report("TAP", d, string.format("%d design px -> %d pt on phone%s", design, phone, tapNote)) end
			if not d:GetAttribute("UIKind") and d.AutoButtonColor then report("STATES", d, "AutoButtonColor, no hover/press states") end
			if not d.Selectable then report("GAMEPAD", d, "Selectable = false") end
		end
		-- Outside parent / screen (rotated objects and the kit's lip are exempt).
		if isVisible(d) and d.Rotation == 0 and d.Name ~= "Lip" then
			local pos, size = d.AbsolutePosition, d.AbsoluteSize
			local parent = d.Parent
			if parent and parent:IsA("GuiObject") and not parent:IsA("ScrollingFrame") and parent.Name ~= "Root" then
				local pp, ps = parent.AbsolutePosition, parent.AbsoluteSize
				if pos.X < pp.X - 2 or pos.Y < pp.Y - 2 or pos.X + size.X > pp.X + ps.X + 2 or pos.Y + size.Y > pp.Y + ps.Y + 2 then
					report("OUTSIDE", d, "outside parent " .. parent.Name)
				end
			end
			if pos.X + size.X < 0 or pos.Y + size.Y < 0 or pos.X > viewport.X or pos.Y > viewport.Y then
				report("OUTSIDE", d, "off screen")
			end
		end
	elseif d:IsA("UICorner") then
		local r = d.CornerRadius
		if theme and r.Scale == 0 and not themeRadii[r.Offset] and r.Offset > 2 then report("RADIUS", d, tostring(r.Offset)) end
	elseif d:IsA("UIStroke") then
		if d.Transparency < 1 then checkColor(d, "Stroke", d.Color) end
	end
end

local lines = { "UI audit of " .. TARGET_PATH .. (theme and (" against Theme (" .. tostring(theme.Preset) .. ")") or " (no ReplicatedStorage.UI.Theme found: color/font/size checks skipped)") }
if #order == 0 then
	table.insert(lines, "No problems found. Now look at it on several devices (quality-ui, Verify).")
end
for _, kind in order do
	local list = findings[kind]
	table.insert(lines, string.format("%s: %d", kind, #list))
	for i = 1, math.min(#list, MAX_LIST) do table.insert(lines, "  " .. list[i]) end
	if #list > MAX_LIST then table.insert(lines, string.format("  ... and %d more", #list - MAX_LIST)) end
end
local out = table.concat(lines, "\n")
print(out)
return out
