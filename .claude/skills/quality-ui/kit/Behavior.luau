--!strict
-- ReplicatedStorage/UI/Behavior (client only)
-- Adds feel to UI built with Components: hover, press, disabled and gamepad-selected states,
-- click sounds, modal open/close, counters that tick up, and toasts.
--
-- Client Main: Screen.start(), then Behavior.start(). Everything with a "UIKind" attribute in the
-- player's layers is bound automatically, including UI added later.
--   Disable a button:   button:SetAttribute("Disabled", true)
--   Update a counter:   pill:SetAttribute("Value", 1250)
--   Update a bar:       bar:SetAttribute("Fraction", 0.4)
--   Modals:             Behavior.open(modal) / Behavior.close(modal); "Close" buttons close their modal.
--   Toasts:             Behavior.toast("Saved!", "Success")

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Theme = require(script.Parent.Theme)
local Components = require(script.Parent.Components)
local Screen = require(script.Parent.Screen)

local Behavior = {}

local bound: { [Instance]: boolean } = setmetatable({}, { __mode = "k" }) :: any
local openModals: { [Frame]: boolean } = {}
local audioPlayers: { [string]: AudioPlayer } = {}
local hiddenSelection = Instance.new("Frame") -- replaces the default gamepad selection box
hiddenSelection.BackgroundTransparency = 1

local function tween(instance: Instance, duration: number, props: { [string]: any }, style: Enum.EasingStyle?, direction: Enum.EasingDirection?): Tween
	local t = TweenService:Create(
		instance,
		TweenInfo.new(duration, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out),
		props
	)
	t:Play()
	return t
end

-- Plays a UI sound from Theme.Sound (2D, through the Audio API). Missing sounds are skipped.
function Behavior.playSound(name: string)
	local asset = (Theme.Sound :: any)[name]
	if not asset then
		return
	end
	local player = audioPlayers[asset]
	if not player then
		player = Instance.new("AudioPlayer")
		player.Name = "UISound_" .. name
		player.Asset = asset
		player.Volume = Theme.SoundVolume
		local output = Instance.new("AudioDeviceOutput")
		output.Parent = player
		local wire = Instance.new("Wire")
		wire.SourceInstance = player
		wire.TargetInstance = output
		wire.Parent = player
		player.Parent = SoundService
		audioPlayers[asset] = player
	end
	player.TimePosition = 0
	player:Play()
end

local function bindButton(button: TextButton)
	local face = button:FindFirstChild("Face") :: Frame?
	local stateScale = button:FindFirstChild("StateScale") :: UIScale?
	if not (face and stateScale) then
		return
	end
	local faceStroke = face:FindFirstChildOfClass("UIStroke")
	local label = face:FindFirstChild("Label") :: TextLabel?
	local lip = if button:FindFirstChild("Lip") then Theme.Style.Lip else 0
	local strokeColor = faceStroke and faceStroke.Color
	local strokeThickness = faceStroke and faceStroke.Thickness
	local strokeTransparency = faceStroke and faceStroke.Transparency
	local hovered, pressed, selected = false, false, false
	button.SelectionImageObject = hiddenSelection

	local function render()
		local disabled = button:GetAttribute("Disabled") == true
		local faceColor, _, faceTransparency = Components.variantColors(button:GetAttribute("Variant") or "Secondary")
		button.Interactable = not disabled
		face.BackgroundColor3 = if disabled then Theme.Color.SurfaceAlt else faceColor
		face.BackgroundTransparency = faceTransparency
		if label then
			label.TextTransparency = if disabled then 0.5 else 0
		end

		local scale = 1
		if not disabled then
			scale = if pressed then 0.95 elseif hovered or selected then 1.04 else 1
		end
		local duration = if pressed then 0.08 else Theme.Motion.Fast
		tween(stateScale, duration, { Scale = scale })
		tween(face, duration, { Position = UDim2.fromOffset(0, if pressed and not disabled then lip else 0) })

		if faceStroke then
			faceStroke.Color = if selected then Theme.Color.Accent else strokeColor :: Color3
			faceStroke.Thickness = if selected then Theme.Stroke.Bold + 1 else strokeThickness :: number
			faceStroke.Transparency = if selected then 0 else strokeTransparency :: number
		end
	end

	button.MouseEnter:Connect(function()
		hovered = true
		render()
	end)
	button.MouseLeave:Connect(function()
		hovered, pressed = false, false
		render()
	end)
	button.MouseButton1Down:Connect(function()
		pressed = true
		render()
	end)
	button.MouseButton1Up:Connect(function()
		pressed = false
		render()
	end)
	button.SelectionGained:Connect(function()
		selected = true
		render()
	end)
	button.SelectionLost:Connect(function()
		selected = false
		render()
	end)
	button:GetAttributeChangedSignal("Disabled"):Connect(render)
	button.Activated:Connect(function()
		Behavior.playSound("Click")
		if button:GetAttribute("Action") == "Close" then
			local modal = button:FindFirstAncestorWhichIsA("Frame")
			while modal and modal:GetAttribute("UIKind") ~= "Modal" do
				modal = modal:FindFirstAncestorWhichIsA("Frame")
			end
			if modal then
				Behavior.close(modal)
			end
		end
	end)
	render()
end

local function formatNumber(n: number): string
	local text = tostring(math.floor(n))
	local formatted = text:reverse():gsub("(%d%d%d)", "%1,"):reverse()
	return (formatted:gsub("^,", ""))
end

local function bindCurrencyPill(pill: Frame)
	local valueLabel = pill:FindFirstChild("Value") :: TextLabel?
	local stateScale = pill:FindFirstChild("StateScale") :: UIScale?
	if not (valueLabel and stateScale) then
		return
	end
	local counter = Instance.new("NumberValue")
	counter.Value = pill:GetAttribute("Value") or 0
	valueLabel.Text = formatNumber(counter.Value)
	counter.Changed:Connect(function(value)
		valueLabel.Text = formatNumber(value)
	end)
	pill:GetAttributeChangedSignal("Value"):Connect(function()
		local target = pill:GetAttribute("Value") or 0
		local gained = target > counter.Value
		tween(counter, Theme.Motion.Slow, { Value = target }, Enum.EasingStyle.Quad)
		if gained then
			stateScale.Scale = 1.08
			tween(stateScale, Theme.Motion.Slow, { Scale = 1 }, Enum.EasingStyle.Back)
		end
	end)
end

local function bindProgressBar(bar: Frame)
	local fill = bar:FindFirstChild("Fill") :: Frame?
	if not fill then
		return
	end
	bar:GetAttributeChangedSignal("Fraction"):Connect(function()
		local fraction = math.clamp(bar:GetAttribute("Fraction") or 0, 0, 1)
		tween(fill, Theme.Motion.Base, { Size = UDim2.fromScale(fraction, 1) })
	end)
end

local function bind(instance: Instance)
	if bound[instance] then
		return
	end
	local kind = instance:GetAttribute("UIKind")
	if kind == "Button" and instance:IsA("TextButton") then
		bindButton(instance)
	elseif kind == "CurrencyPill" and instance:IsA("Frame") then
		bindCurrencyPill(instance)
	elseif kind == "ProgressBar" and instance:IsA("Frame") then
		bindProgressBar(instance)
	else
		return
	end
	bound[instance] = true
end

-- Binds everything with a UIKind under root, now and when added later.
function Behavior.bind(root: Instance)
	for _, descendant in root:GetDescendants() do
		bind(descendant)
	end
	root.DescendantAdded:Connect(bind)
end

local function firstSelectable(root: Instance): GuiObject?
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("GuiButton") and descendant.Selectable and descendant:GetAttribute("Action") ~= "Close" then
			return descendant
		end
	end
	return nil
end

-- Opens a modal built with Components.Modal: dims in, scales the window up, hides the HUD.
function Behavior.open(modal: Frame)
	if openModals[modal] then
		return
	end
	openModals[modal] = true
	local window = modal:FindFirstChild("Window")
	local openScale = window and window:FindFirstChild("OpenScale") :: UIScale?
	modal.BackgroundTransparency = 1
	modal.Visible = true
	tween(modal, Theme.Motion.Base, { BackgroundTransparency = Theme.Transparency.Backdrop })
	if openScale then
		openScale.Scale = 0.9
		tween(openScale, Theme.Motion.Base, { Scale = 1 }, Enum.EasingStyle.Back)
	end
	Behavior.playSound("Open")
	Screen.setHudVisible(false)
	if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
		GuiService.SelectedObject = firstSelectable(modal)
	end
end

-- Closes a modal (faster than it opened) and brings the HUD back when no modal is left open.
function Behavior.close(modal: Frame)
	if not openModals[modal] then
		return
	end
	openModals[modal] = nil
	local window = modal:FindFirstChild("Window")
	local openScale = window and window:FindFirstChild("OpenScale") :: UIScale?
	if openScale then
		tween(openScale, 0.15, { Scale = 0.95 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	end
	local fade = tween(modal, 0.15, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	fade.Completed:Connect(function()
		if not openModals[modal] then
			modal.Visible = false
		end
	end)
	Behavior.playSound("Close")
	if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(modal) then
		GuiService.SelectedObject = nil
	end
	if next(openModals) == nil then
		Screen.setHudVisible(true)
	end
end

-- Shows a short message at the top of the screen. kind: "Info" | "Success" | "Error".
function Behavior.toast(text: string, kind: string?, seconds: number?)
	local toasts = Screen.getRoot("Notifications"):FindFirstChild("Toasts")
	if not toasts then
		return
	end
	local toast = Components.Toast(text, kind)
	local stateScale = toast:FindFirstChild("StateScale") :: UIScale
	stateScale.Scale = 0.9
	toast.Parent = toasts
	tween(stateScale, Theme.Motion.Base, { Scale = 1 }, Enum.EasingStyle.Back)
	if kind == "Success" or kind == "Error" then
		Behavior.playSound(kind)
	end
	task.delay(seconds or 3, function()
		if toast.Parent then
			tween(stateScale, 0.15, { Scale = 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			task.wait(0.15)
			toast:Destroy()
		end
	end)
end

-- Binds every UI layer the player has, including ones copied in later.
function Behavior.start()
	local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
	for _, child in playerGui:GetChildren() do
		if child:IsA("ScreenGui") then
			Behavior.bind(child)
		end
	end
	playerGui.ChildAdded:Connect(function(child)
		if child:IsA("ScreenGui") then
			Behavior.bind(child)
		end
	end)
end

return Behavior
