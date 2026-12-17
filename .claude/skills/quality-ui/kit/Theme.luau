--!strict
-- ReplicatedStorage/UI/Theme
-- The one source of every color, size, font, sound and icon the UI uses.
-- Never style a UI instance with a value that isn't in here.
--
-- Sizes are design pixels for a 1080-px-tall screen. Screen scales them per device:
-- never below Scale.MinTouch on phones, so a ButtonHeight.Small button stays >= 44 points.

local PRESET = "Clean" -- "Clean" or "Stylized". One per game; never mix them.

local function rgb(r: number, g: number, b: number): Color3
	return Color3.fromRGB(r, g, b)
end

local function family(name: string, weight: Enum.FontWeight): Font
	return Font.new("rbxasset://fonts/families/" .. name .. ".json", weight)
end

local presets = {
	-- Dark translucent panels, one accent, thin strokes, Builder Sans.
	Clean = {
		Color = {
			Backdrop = rgb(6, 8, 12), -- modal dim (used with Transparency.Backdrop)
			Surface = rgb(20, 23, 31),
			SurfaceAlt = rgb(31, 35, 46),
			Stroke = rgb(255, 255, 255), -- used with Transparency.Stroke
			Text = rgb(236, 238, 243),
			TextMuted = rgb(150, 157, 173),
			TextOnAccent = rgb(14, 16, 22),
			Accent = rgb(255, 190, 60),
			AccentPressed = rgb(222, 160, 38),
			Secondary = rgb(42, 47, 61),
			Success = rgb(76, 201, 120),
			Danger = rgb(236, 88, 88),
			Currency = rgb(255, 205, 70),
			Shadow = rgb(0, 0, 0), -- button lip; unused when Style.Lip is 0
		},
		Transparency = { Surface = 0.08, Backdrop = 0.45, Stroke = 0.88, Ghost = 1 },
		Font = {
			Display = family("BuilderSans", Enum.FontWeight.Bold),
			Body = family("BuilderSans", Enum.FontWeight.Medium),
			Strong = family("BuilderSans", Enum.FontWeight.Bold),
		},
		Radius = { Small = 8, Large = 14 },
		TextSize = { Caption = 15, Body = 18, Label = 20, Title = 28, Display = 40 },
		Stroke = { Thin = 1, Bold = 2, Text = 0 },
		Style = { Gradient = false, Lip = 0, TextStrokeColor = rgb(0, 0, 0) },
	},

	-- "Front-page" look: chunky rounded font, thick dark outlines, lighter-top gradient, bottom lip.
	Stylized = {
		Color = {
			Backdrop = rgb(10, 12, 28),
			Surface = rgb(44, 58, 104),
			SurfaceAlt = rgb(58, 76, 134),
			Stroke = rgb(16, 20, 42),
			Text = rgb(255, 255, 255),
			TextMuted = rgb(196, 206, 238),
			TextOnAccent = rgb(255, 255, 255),
			Accent = rgb(255, 176, 32),
			AccentPressed = rgb(230, 146, 14),
			Secondary = rgb(64, 150, 255),
			Success = rgb(84, 206, 84),
			Danger = rgb(244, 76, 76),
			Currency = rgb(255, 212, 64),
			Shadow = rgb(16, 20, 42),
		},
		Transparency = { Surface = 0, Backdrop = 0.4, Stroke = 0, Ghost = 1 },
		Font = {
			Display = family("FredokaOne", Enum.FontWeight.Regular),
			Body = family("FredokaOne", Enum.FontWeight.Regular),
			Strong = family("FredokaOne", Enum.FontWeight.Regular),
		},
		Radius = { Small = 12, Large = 20 },
		TextSize = { Caption = 16, Body = 20, Label = 24, Title = 36, Display = 52 },
		Stroke = { Thin = 3, Bold = 4, Text = 2.5 }, -- Text: outline on Label size and up only
		Style = { Gradient = true, Lip = 6, TextStrokeColor = rgb(16, 20, 42) },
	},
}

local preset = presets[PRESET]
assert(preset, "Theme: unknown PRESET " .. PRESET)

local Theme = {
	Preset = PRESET,
	Color = preset.Color,
	Transparency = preset.Transparency,
	Font = preset.Font,
	Radius = preset.Radius,
	Stroke = preset.Stroke,
	Style = preset.Style,
	TextSize = preset.TextSize,

	Space = { XS = 4, S = 8, M = 12, L = 16, XL = 24, XXL = 32, XXXL = 48, Huge = 64 },
	ButtonHeight = { Small = 52, Medium = 60, Large = 72 },
	IconSize = { Small = 24, Medium = 32, Large = 48 },
	Motion = { Fast = 0.12, Base = 0.22, Slow = 0.4 },

	-- Root UIScale = clamp(screen height / ReferenceHeight, Min, Max).
	-- Touch uses MinTouch so tap targets and text stay usable on phones.
	-- On a landscape phone that leaves a canvas of only about 990 x 460 design px: every screen must fit it.
	Scale = { ReferenceHeight = 1080, MinPointer = 0.5, MinTouch = 0.85, Max = 1.5 },

	-- ScreenGui DisplayOrder per layer.
	Layers = { HUD = 0, Menus = 10, Modals = 20, Notifications = 30 },

	-- "rbxassetid://..." values. Leave nil until a real sound is chosen (see quality-audio).
	Sound = {
		Click = nil :: string?,
		Open = nil :: string?,
		Close = nil :: string?,
		Success = nil :: string?,
		Error = nil :: string?,
	},
	SoundVolume = 0.5,

	-- Icon name -> "rbxassetid://...". One icon set for the whole game (see quality-ui, "Icons").
	Icons = {} :: { [string]: string },
}

return Theme
