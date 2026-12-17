--!strict
-- ReplicatedStorage/UI/Screen
-- UI layers (one ScreenGui each) and the per-device root scale.
--
-- Edit time (execute_luau): Screen.createLayers(game.StarterGui) builds the four layers once.
--   Each layer is ScreenGui > Frame "Root" > UIScale "RootScale"; put screens inside Root.
--   Screen.preview(scale) applies a scale to the StarterGui layers so edit-mode screenshots match a device.
-- Runtime (client Main): Screen.start() keeps every layer's scale right as the window or input changes.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Theme = require(script.Parent.Theme)

local Screen = {}

local LAYER_ORDER = { "HUD", "Menus", "Modals", "Notifications" }

-- Root UIScale for a screen of this size. Touch never goes below Theme.Scale.MinTouch.
function Screen.scaleFor(screenSize: Vector2, isTouch: boolean): number
	local config = Theme.Scale
	local minimum = if isTouch then config.MinTouch else config.MinPointer
	return math.clamp(screenSize.Y / config.ReferenceHeight, minimum, config.Max)
end

-- Applies a scale to one layer: Root is sized 1/scale so after scaling it still fills the screen.
function Screen.apply(layer: ScreenGui, scale: number)
	local root = layer:FindFirstChild("Root")
	local rootScale = root and root:FindFirstChild("RootScale")
	if not (root and root:IsA("Frame") and rootScale and rootScale:IsA("UIScale")) then
		return
	end
	root.Size = UDim2.fromScale(1 / scale, 1 / scale)
	rootScale.Scale = scale
end

local function newLayer(name: string, parent: Instance): ScreenGui
	local layer = Instance.new("ScreenGui")
	layer.Name = name
	layer.DisplayOrder = Theme.Layers[name]
	layer.ResetOnSpawn = false
	layer.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	-- Modals dim the whole screen, so their layer ignores insets; windows inside stay centered.
	layer.ScreenInsets = if name == "Modals" then Enum.ScreenInsets.None else Enum.ScreenInsets.CoreUISafeInsets

	local root = Instance.new("Frame")
	root.Name = "Root"
	root.BackgroundTransparency = 1
	root.Size = UDim2.fromScale(1, 1)
	root.Parent = layer

	local rootScale = Instance.new("UIScale")
	rootScale.Name = "RootScale"
	rootScale.Parent = root

	if name == "Notifications" then
		local toasts = Instance.new("Frame")
		toasts.Name = "Toasts"
		toasts.BackgroundTransparency = 1
		toasts.AnchorPoint = Vector2.new(0.5, 0)
		toasts.Position = UDim2.new(0.5, 0, 0, Theme.Space.L)
		toasts.Size = UDim2.new(0, 560, 1, -Theme.Space.L)
		toasts.Parent = root

		local list = Instance.new("UIListLayout")
		list.Padding = UDim.new(0, Theme.Space.S)
		list.HorizontalAlignment = Enum.HorizontalAlignment.Center
		list.SortOrder = Enum.SortOrder.LayoutOrder
		list.Parent = toasts
	end

	layer.Parent = parent
	return layer
end

-- Edit time: creates any missing layers under parent (normally StarterGui). Safe to run again.
function Screen.createLayers(parent: Instance): { [string]: ScreenGui }
	local layers = {}
	for _, name in LAYER_ORDER do
		local existing = parent:FindFirstChild(name)
		layers[name] = if existing and existing:IsA("ScreenGui") then existing else newLayer(name, parent)
	end
	return layers
end

-- Edit time: preview a device scale on the StarterGui layers, e.g. Screen.preview(0.85) for a phone.
-- Always call Screen.preview(1) afterwards so the saved place keeps scale 1.
function Screen.preview(scale: number)
	for _, name in LAYER_ORDER do
		local layer = game:GetService("StarterGui"):FindFirstChild(name)
		if layer and layer:IsA("ScreenGui") then
			Screen.apply(layer, scale)
		end
	end
end

local function isLayer(instance: Instance): boolean
	return instance:IsA("ScreenGui") and Theme.Layers[instance.Name] ~= nil
end

-- Runtime: shows or hides the HUD layer (hide it while a full-screen menu or modal is open).
function Screen.setHudVisible(visible: boolean)
	local playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local hud = playerGui and playerGui:FindFirstChild("HUD")
	if hud and hud:IsA("ScreenGui") then
		hud.Enabled = visible
	end
end

-- Runtime: returns a layer's Root from PlayerGui, waiting for StarterGui to copy it in.
function Screen.getRoot(layerName: string): Frame
	local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
	return playerGui:WaitForChild(layerName):WaitForChild("Root") :: Frame
end

-- Runtime (client): keeps every layer scaled for the current screen and input type.
function Screen.start()
	local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

	local function refresh(layer: ScreenGui)
		local isTouch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
		Screen.apply(layer, Screen.scaleFor(layer.AbsoluteSize, isTouch))
	end

	local function track(instance: Instance)
		if not isLayer(instance) then
			return
		end
		local layer = instance :: ScreenGui
		refresh(layer)
		layer:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			refresh(layer)
		end)
	end

	for _, child in playerGui:GetChildren() do
		track(child)
	end
	playerGui.ChildAdded:Connect(track)

	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		for _, child in playerGui:GetChildren() do
			if isLayer(child) then
				refresh(child :: ScreenGui)
			end
		end
	end)
end

return Screen
