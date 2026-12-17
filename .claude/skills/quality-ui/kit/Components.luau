--!strict
-- ReplicatedStorage/UI/Components
-- Builds UI instances from Theme. No event connections here, so it works in edit mode:
-- build screens into StarterGui with execute_luau, screenshot them, and let Behavior (client)
-- add hover, press, sounds and animation at runtime. Each interactive piece gets a "UIKind" attribute.

local Theme = require(script.Parent.Theme)

local Components = {}

type Props = { [string]: any }

-- Creates an instance, sets its properties, and parents the given children to it.
local function make(className: string, props: Props?, children: { Instance }?): any
	local instance = Instance.new(className)
	if props then
		for key, value in props do
			(instance :: any)[key] = value
		end
	end
	if children then
		for _, child in children do
			child.Parent = instance
		end
	end
	return instance
end
Components.make = make

local function corner(radius: number): UICorner
	return make("UICorner", { CornerRadius = UDim.new(0, radius) })
end

local function padding(all: number, horizontal: number?): UIPadding
	local h = horizontal or all
	return make("UIPadding", {
		PaddingTop = UDim.new(0, all),
		PaddingBottom = UDim.new(0, all),
		PaddingLeft = UDim.new(0, h),
		PaddingRight = UDim.new(0, h),
	})
end

local function stroke(thickness: number, color: Color3?, transparency: number?): UIStroke
	return make("UIStroke", {
		Thickness = thickness,
		Color = color or Theme.Color.Stroke,
		Transparency = transparency or Theme.Transparency.Stroke,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

-- The style's one allowed gradient: subtle, vertical, lighter on top.
local function gradient(): UIGradient
	return make("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(205, 205, 205)),
	})
end

local function list(direction: Enum.FillDirection, gap: number, hAlign: Enum.HorizontalAlignment?, vAlign: Enum.VerticalAlignment?): UIListLayout
	return make("UIListLayout", {
		FillDirection = direction,
		Padding = UDim.new(0, gap),
		HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Left,
		VerticalAlignment = vAlign or Enum.VerticalAlignment.Top,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
end

-- Text label. opts: Name, Size (Theme.TextSize key), Font (Theme.Font key), Color (Theme.Color key),
-- Align ("Left" | "Center" | "Right"), Wrap, LayoutOrder.
function Components.Label(text: string, opts: Props?): TextLabel
	local o = opts or {}
	local label = make("TextLabel", {
		Name = o.Name or "Label",
		Text = text,
		FontFace = Theme.Font[o.Font or "Body"],
		TextSize = Theme.TextSize[o.Size or "Body"],
		TextColor3 = Theme.Color[o.Color or "Text"],
		TextXAlignment = Enum.TextXAlignment[o.Align or "Left"],
		TextWrapped = o.Wrap ~= false,
		BackgroundTransparency = 1,
		AutomaticSize = if o.Wrap == false then Enum.AutomaticSize.XY else Enum.AutomaticSize.Y,
		Size = if o.Wrap == false then UDim2.new() else UDim2.fromScale(1, 0),
		LayoutOrder = o.LayoutOrder or 0,
	})
	-- Outlined text only at Label size and up: outlines make small text muddy.
	if Theme.Stroke.Text > 0 and label.TextSize >= Theme.TextSize.Label then
		make("UIStroke", {
			Thickness = Theme.Stroke.Text,
			Color = Theme.Style.TextStrokeColor,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			Parent = label,
		})
	end
	return label
end

-- Panel. opts: Name, Size (UDim2), Alt (use SurfaceAlt), Padding (Theme.Space key), Layout ("Vertical" | "Horizontal"),
-- Gap (Theme.Space key), LayoutOrder.
function Components.Panel(opts: Props?): Frame
	local o = opts or {}
	local panel = make("Frame", {
		Name = o.Name or "Panel",
		Size = o.Size or UDim2.fromScale(1, 0),
		AutomaticSize = if o.Size then Enum.AutomaticSize.None else Enum.AutomaticSize.Y,
		BackgroundColor3 = if o.Alt then Theme.Color.SurfaceAlt else Theme.Color.Surface,
		BackgroundTransparency = Theme.Transparency.Surface,
		LayoutOrder = o.LayoutOrder or 0,
	}, {
		corner(Theme.Radius.Large),
		stroke(Theme.Stroke.Thin),
		padding(Theme.Space[o.Padding or "XL"]),
	})
	if Theme.Style.Gradient then
		gradient().Parent = panel
	end
	if o.Layout then
		local direction = if o.Layout == "Horizontal" then Enum.FillDirection.Horizontal else Enum.FillDirection.Vertical
		list(direction, Theme.Space[o.Gap or "M"]).Parent = panel
	end
	return panel
end

-- Icon from Theme.Icons. A missing name gives an empty image, which the UI audit reports.
function Components.Icon(name: string, opts: Props?): ImageLabel
	local o = opts or {}
	local size = Theme.IconSize[o.Size or "Medium"]
	local image = Theme.Icons[name]
	if not image then
		warn(`UI Components: no icon "{name}" in Theme.Icons`)
	end
	return make("ImageLabel", {
		Name = o.Name or (name .. "Icon"),
		Image = image or "",
		ImageColor3 = Theme.Color[o.Color or "Text"],
		ScaleType = Enum.ScaleType.Fit,
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(size, size),
		LayoutOrder = o.LayoutOrder or 0,
	})
end

-- Close glyph drawn from two bars, so a modal never needs a text "X" or an emoji.
local function closeGlyph(size: number, color: Color3): Frame
	local glyph = make("Frame", {
		Name = "CloseGlyph",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(size, size),
	})
	for _, rotation in { 45, -45 } do
		make("Frame", {
			Name = "Bar",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.new(1.2, 0, 0, math.max(2, math.round(size / 8))),
			Rotation = rotation,
			BackgroundColor3 = color,
			BorderSizePixel = 0,
			Parent = glyph,
		}, { corner(2) })
	end
	return glyph
end

-- Face color and text color for a button variant.
function Components.variantColors(variant: string): (Color3, Color3, number)
	local c = Theme.Color
	if variant == "Primary" then
		return c.Accent, c.TextOnAccent, 0
	elseif variant == "Danger" then
		return c.Danger, c.Text, 0
	elseif variant == "Ghost" then
		return c.Surface, c.Accent, Theme.Transparency.Ghost
	end
	return c.Secondary, c.Text, 0
end

local function buttonShell(name: string, variant: string, height: number, square: boolean): (TextButton, Frame)
	local faceColor, _, faceTransparency = Components.variantColors(variant)
	local lip = if variant == "Ghost" then 0 else Theme.Style.Lip

	local button = make("TextButton", {
		Name = name,
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Selectable = true,
		Size = UDim2.fromOffset(if square then height else 0, height + lip),
		AutomaticSize = if square then Enum.AutomaticSize.None else Enum.AutomaticSize.X,
	})
	button:SetAttribute("UIKind", "Button")
	button:SetAttribute("Variant", variant)
	make("UIScale", { Name = "StateScale", Parent = button })

	if lip > 0 then
		make("Frame", {
			Name = "Lip",
			Size = UDim2.new(1, 0, 0, height),
			Position = UDim2.fromOffset(0, lip),
			BackgroundColor3 = Theme.Color.Shadow,
			ZIndex = 0,
			Parent = button,
		}, { corner(Theme.Radius.Small) })
	end

	local face = make("Frame", {
		Name = "Face",
		Size = UDim2.fromOffset(if square then height else 0, height),
		AutomaticSize = if square then Enum.AutomaticSize.None else Enum.AutomaticSize.X,
		BackgroundColor3 = faceColor,
		BackgroundTransparency = faceTransparency,
		ZIndex = 1,
		Parent = button,
	}, {
		corner(Theme.Radius.Small),
		list(Enum.FillDirection.Horizontal, Theme.Space.S, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center),
	})
	if variant ~= "Ghost" then
		local isStylized = Theme.Style.Lip > 0
		stroke(Theme.Stroke.Thin, if isStylized then Theme.Color.Stroke else nil).Parent = face
		if Theme.Style.Gradient then
			gradient().Parent = face
		end
	end
	if not square then
		padding(0, Theme.Space.XL).Parent = face
		make("UISizeConstraint", { MinSize = Vector2.new(height * 2, 0), Parent = face })
	end
	return button, face
end

-- Button with text and an optional icon. opts: Name, Text, Variant ("Primary" | "Secondary" | "Danger" | "Ghost"),
-- Size ("Small" | "Medium" | "Large"), Icon (Theme.Icons name), LayoutOrder, Action (e.g. "Close").
-- Connect button.Activated in a client system; set the "Disabled" attribute to disable it.
function Components.Button(opts: Props): TextButton
	local variant = opts.Variant or "Secondary"
	local height = Theme.ButtonHeight[opts.Size or "Medium"]
	local button, face = buttonShell(opts.Name or "Button", variant, height, false)
	local _, textColor = Components.variantColors(variant)
	button.LayoutOrder = opts.LayoutOrder or 0
	if opts.Action then
		button:SetAttribute("Action", opts.Action)
	end
	if opts.Icon then
		local icon = Components.Icon(opts.Icon, { Size = "Small", LayoutOrder = 1 })
		icon.ImageColor3 = textColor
		icon.Parent = face
	end
	local label = Components.Label(opts.Text or "", {
		Name = "Label",
		Font = "Strong",
		Size = if opts.Size == "Large" then "Title" else "Label",
		Wrap = false,
		LayoutOrder = 2,
	})
	label.TextColor3 = textColor
	label.Parent = face
	return button
end

-- Square icon-only button. opts: Name, Icon (Theme.Icons name, or "Close" for the built-in glyph),
-- Variant, Size, LayoutOrder, Action.
function Components.IconButton(opts: Props): TextButton
	local variant = opts.Variant or "Secondary"
	local height = Theme.ButtonHeight[opts.Size or "Small"]
	local button, face = buttonShell(opts.Name or ((opts.Icon or "Icon") .. "Button"), variant, height, true)
	local _, glyphColor = Components.variantColors(variant)
	button.LayoutOrder = opts.LayoutOrder or 0
	if opts.Action then
		button:SetAttribute("Action", opts.Action)
	end
	if opts.Icon == "Close" and not Theme.Icons.Close then
		closeGlyph(math.round(height * 0.38), glyphColor).Parent = face
	else
		local icon = Components.Icon(opts.Icon or "", { Size = if height >= 60 then "Medium" else "Small" })
		icon.ImageColor3 = glyphColor
		icon.Parent = face
	end
	return button
end

-- Currency counter pill. Set the "Value" attribute at runtime; Behavior counts it up.
function Components.CurrencyPill(opts: Props): Frame
	local height = Theme.ButtonHeight.Small
	local pill = make("Frame", {
		Name = opts.Name or "CurrencyPill",
		Size = UDim2.fromOffset(0, height),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Theme.Color.Surface,
		BackgroundTransparency = Theme.Transparency.Surface,
		LayoutOrder = opts.LayoutOrder or 0,
	}, {
		make("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
		stroke(Theme.Stroke.Thin),
		padding(0, Theme.Space.L),
		list(Enum.FillDirection.Horizontal, Theme.Space.S, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center),
		make("UIScale", { Name = "StateScale" }),
	})
	pill:SetAttribute("UIKind", "CurrencyPill")
	pill:SetAttribute("Value", opts.Value or 0)
	if opts.Icon then
		local icon = Components.Icon(opts.Icon, { Size = "Small", Color = "Currency", LayoutOrder = 1 })
		icon.Parent = pill
	end
	local value = Components.Label(tostring(opts.Value or 0), { Name = "Value", Font = "Strong", Size = "Label", Wrap = false, LayoutOrder = 2 })
	value.Parent = pill
	return pill
end

-- Progress bar. Set the "Fraction" attribute (0-1) at runtime; Behavior animates it.
function Components.ProgressBar(opts: Props?): Frame
	local o = opts or {}
	local fraction = math.clamp(o.Fraction or 0, 0, 1)
	local bar = make("Frame", {
		Name = o.Name or "ProgressBar",
		Size = o.Size or UDim2.new(1, 0, 0, Theme.Space.L),
		BackgroundColor3 = Theme.Color.SurfaceAlt,
		LayoutOrder = o.LayoutOrder or 0,
	}, {
		make("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
		stroke(Theme.Stroke.Thin),
		make("Frame", {
			Name = "Fill",
			Size = UDim2.fromScale(fraction, 1),
			BackgroundColor3 = Theme.Color[o.Color or "Accent"],
		}, { make("UICorner", { CornerRadius = UDim.new(0.5, 0) }) }),
	})
	bar:SetAttribute("UIKind", "ProgressBar")
	bar:SetAttribute("Fraction", fraction)
	return bar
end

-- Modal: a dim backdrop with a centered window, title, close button and a scrolling Content frame.
-- Put it in the Modals layer's Root. opts: Name, Title, Width (design px, default 640), Height (share of screen height).
-- Returns the modal and its Content frame. Open and close it with Behavior.open / Behavior.close.
function Components.Modal(opts: Props): (Frame, ScrollingFrame)
	local width = opts.Width or 640
	local modal = make("Frame", {
		Name = opts.Name or "Modal",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.Color.Backdrop,
		BackgroundTransparency = Theme.Transparency.Backdrop,
		Active = true, -- blocks clicks to what's behind
		Visible = false,
	})
	modal:SetAttribute("UIKind", "Modal")

	local window = Components.Panel({ Name = "Window", Size = UDim2.new(0, width, opts.Height or 0.8, 0) })
	window.AnchorPoint = Vector2.new(0.5, 0.5)
	window.Position = UDim2.fromScale(0.5, 0.5)
	make("UISizeConstraint", { MaxSize = Vector2.new(width, 760), Parent = window })
	make("UIScale", { Name = "OpenScale", Parent = window })
	window.Parent = modal

	local header = make("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.ButtonHeight.Small + Theme.Style.Lip),
		Parent = window,
	})
	local title = Components.Label(opts.Title or "", { Name = "Title", Font = "Display", Size = "Title", Wrap = false })
	title.AnchorPoint = Vector2.new(0, 0.5)
	title.Position = UDim2.fromScale(0, 0.5)
	title.Parent = header
	local close = Components.IconButton({ Name = "Close", Icon = "Close", Action = "Close" })
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.fromScale(1, 0)
	close.Parent = header

	local headerHeight = header.Size.Y.Offset + Theme.Space.L
	local content = make("ScrollingFrame", {
		Name = "Content",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, headerHeight),
		Size = UDim2.new(1, 0, 1, -headerHeight),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = Theme.Space.XS,
		ScrollBarImageColor3 = Theme.Color.TextMuted,
		Parent = window,
	}, { list(Enum.FillDirection.Vertical, Theme.Space.M) })
	return modal, content
end

-- Toast notification (built at runtime by Behavior.toast). kind: "Info" | "Success" | "Error".
function Components.Toast(text: string, kind: string?): Frame
	local stripeColor = if kind == "Success" then Theme.Color.Success elseif kind == "Error" then Theme.Color.Danger else Theme.Color.Accent
	local toast = make("Frame", {
		Name = "Toast",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Theme.Color.Surface,
		BackgroundTransparency = Theme.Transparency.Surface,
	}, {
		corner(Theme.Radius.Small),
		stroke(Theme.Stroke.Thin),
		make("UIPadding", {
			PaddingTop = UDim.new(0, Theme.Space.M),
			PaddingBottom = UDim.new(0, Theme.Space.M),
			PaddingLeft = UDim.new(0, Theme.Space.L + Theme.Space.S),
			PaddingRight = UDim.new(0, Theme.Space.L),
		}),
		make("UIScale", { Name = "StateScale" }),
	})
	make("Frame", {
		Name = "Stripe",
		Position = UDim2.new(0, -Theme.Space.L, 0, 0),
		Size = UDim2.new(0, Theme.Space.XS, 1, 0),
		BackgroundColor3 = stripeColor,
		BorderSizePixel = 0,
		Parent = toast,
	}, { make("UICorner", { CornerRadius = UDim.new(0.5, 0) }) })
	Components.Label(text, { Name = "Message", Size = "Body" }).Parent = toast
	return toast
end

return Components
