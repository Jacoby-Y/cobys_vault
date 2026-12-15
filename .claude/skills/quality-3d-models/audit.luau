--!nocheck
-- Read-only model audit for Roblox Studio. Changes nothing.
-- Run with execute_luau after setting TARGET_PATH below to the model or folder to check,
-- e.g. "Workspace.Map.Tavern" or "Workspace.Props.Crate".
-- Prints: FLOAT (groups of parts joined to nothing that rests on the ground; meant-to-float
-- things like sparkles are fine, say so), GAP (parts 0.03-0.2 studs from a neighbour they
-- should probably touch: a visible seam), DUPLICATE (identical stacked parts, z-fighting),
-- palette and material stats,
-- mesh fidelity settings, and decor collision settings.
-- Overlap tests use exact shapes via unparented probe copies. Takes ~1 s per 3,000 parts.
-- Triangle counts aren't readable from Luau: check them in the importer or Blender.

local TARGET_PATH = "Workspace.CHANGE_ME"
local TOUCH = 0.03 -- parts closer than this count as joined
local GAP = 0.2 -- parts closer than this but not joined are reported as GAP (a visible seam)
local MAX_LIST = 15

local function resolve(path)
	local node = game
	for name in string.gmatch(path, "[^%.]+") do
		if node == game and name == "Workspace" then
			node = workspace
		else
			node = node:FindFirstChild(name)
		end
		if not node then return nil end
	end
	return node
end

local target = resolve(TARGET_PATH)
assert(target, "Not found: " .. TARGET_PATH)

local parts = {}
if target:IsA("BasePart") then table.insert(parts, target) end
for _, d in target:GetDescendants() do
	if d:IsA("BasePart") and d.Transparency < 1 then table.insert(parts, d) end
end
assert(#parts > 0, "No visible parts under " .. TARGET_PATH)
local index = {}
for i, p in parts do index[p] = i end

-- Exact-shape overlap test: an unparented, slightly grown copy of the part (never added to the place).
local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Include
overlapParams.FilterDescendantsInstances = parts
local function overlapping(p, pad)
	local probe = p:Clone()
	probe:ClearAllChildren()
	probe.Size = p.Size + Vector3.one * (pad * 2)
	probe.CFrame = p.CFrame
	local hits = workspace:GetPartsInPart(probe, overlapParams)
	probe:Destroy()
	return hits
end

-- Connectivity: union-find over parts that touch.
local parent = {}
for i = 1, #parts do parent[i] = i end
local function find(i)
	while parent[i] ~= i do parent[i] = parent[parent[i]]; i = parent[i] end
	return i
end
local touching = {}
for i, p in parts do
	if i % 300 == 0 then task.wait() end -- keep Studio responsive on big builds
	touching[i] = {}
	for _, q in overlapping(p, TOUCH) do
		local j = index[q]
		if j and j ~= i then
			touching[i][j] = true
			parent[find(i)] = find(j)
		end
	end
end

-- Which groups rest on something outside the target (ground, terrain, other models)?
local outside = RaycastParams.new()
outside.FilterType = Enum.RaycastFilterType.Exclude
outside.FilterDescendantsInstances = { target }
local grounded = {}
for i, p in parts do
	local cf, s = p.CFrame, p.Size
	-- Half the part's real vertical extent, whatever its rotation.
	local halfY = 0.5 * (math.abs(cf.RightVector.Y) * s.X + math.abs(cf.UpVector.Y) * s.Y + math.abs(cf.LookVector.Y) * s.Z)
	if workspace:Raycast(p.Position, Vector3.new(0, -(halfY + 0.3), 0), outside) then
		grounded[find(i)] = true
	end
end
local anyGrounded = next(grounded) ~= nil

local issues = { FLOAT = {}, GAP = {}, DUPLICATE = {} }
local function add(kind, text)
	table.insert(issues[kind], text)
end

-- FLOAT: list each connected group that rests on nothing, once, by its first part.
local floatGroups = {}
for i, p in parts do
	local root = find(i)
	if anyGrounded and not grounded[root] then
		if not floatGroups[root] then
			floatGroups[root] = { first = p, count = 0 }
			table.insert(issues.FLOAT, floatGroups[root])
		end
		floatGroups[root].count += 1
	end
end
for k, g in issues.FLOAT do
	issues.FLOAT[k] = ("%s  (group of %d part%s)"):format(g.first:GetFullName(), g.count, g.count == 1 and "" or "s")
end

for i, p in parts do
	if i % 300 == 0 then task.wait() end
	-- A near-miss only matters when the part isn't already joined to that neighbour's group.
	local nearMiss
	for _, q in overlapping(p, GAP) do
		local j = index[q]
		if j and j ~= i and not touching[i][j] and find(i) ~= find(j) then
			nearMiss = q
			break
		end
	end
	if nearMiss then
		add("GAP", p:GetFullName() .. "  (almost touches " .. nearMiss.Name .. ")")
	end
	for _, q in overlapping(p, 0) do
		local j = index[q]
		if j and j > i and q.Size == p.Size and (q.Position - p.Position).Magnitude < 0.001 then
			add("DUPLICATE", p:GetFullName())
		end
	end
end

-- Palette and materials.
local colors, materials, nColors = {}, {}, 0
local defaultGray, neon, smooth, plasticDefault = 0, 0, 0, 0
local function textured(p)
	return p:IsA("MeshPart") and (p.TextureID ~= "" or p:FindFirstChildOfClass("SurfaceAppearance") ~= nil)
end
for _, p in parts do
	materials[p.Material.Name] = (materials[p.Material.Name] or 0) + 1
	if not textured(p) then -- textured meshes get their color from the texture
		local key = p.Color:ToHex()
		if not colors[key] then colors[key] = 0; nColors += 1 end
		colors[key] += 1
		if key == "a3a2a5" then defaultGray += 1 end
	end
	if p.Material == Enum.Material.Neon then neon += 1 end
	if p.Material == Enum.Material.SmoothPlastic then smooth += 1 end
	if p.Material == Enum.Material.Plastic then plasticDefault += 1 end
end

-- Meshes and collision.
local meshes, preciseRender, preciseCollide, decorColliding, shapes = 0, 0, 0, 0, {}
for _, p in parts do
	if p:IsA("MeshPart") then
		meshes += 1
		if p.RenderFidelity == Enum.RenderFidelity.Precise then preciseRender += 1 end
		if p.CollisionFidelity == Enum.CollisionFidelity.PreciseConvexDecomposition then preciseCollide += 1 end
	elseif p:IsA("Part") then
		shapes[p.Shape.Name] = (shapes[p.Shape.Name] or 0) + 1
	end
	if p.Size.Magnitude < 4 and p.CanCollide then decorColliding += 1 end
end

local out = {}
local function line(s) table.insert(out, s) end
line(("AUDIT %s: %d visible parts (%d MeshParts)"):format(TARGET_PATH, #parts, meshes))
if not anyGrounded then line("NOTE: nothing in the target rests on the ground/terrain; FLOAT check skipped (is it placed yet?)") end
for _, kind in { "FLOAT", "GAP", "DUPLICATE" } do
	local list = issues[kind]
	line(("%s: %d"):format(kind, #list))
	for k = 1, math.min(#list, MAX_LIST) do line("  " .. list[k]) end
	if #list > MAX_LIST then line(("  ...and %d more"):format(#list - MAX_LIST)) end
end
line(("UNTEXTURED COLORS: %d distinct  (one prop: ~3-8; one building or area: shades of a small palette, not random hues)"):format(nColors))
line(("DEFAULT GRAY parts: %d%s"):format(defaultGray, defaultGray > 0 and "  <- never ship default gray" or ""))
local matList = {}
for name, n in materials do table.insert(matList, ("%s=%d"):format(name, n)) end
table.sort(matList)
line("MATERIALS: " .. table.concat(matList, ", "))
line(("NEON parts: %d  (Neon is for real light sources only: lamps, screens, signs)"):format(neon))
if neon >= 3 and neon / #parts > 0.05 then line("WARN: >5% Neon; check each one is a real light source") end
if smooth / #parts > 0.8 then line("WARN: >80% SmoothPlastic; fine only if the flat style is deliberate everywhere") end
if plasticDefault / #parts > 0.5 then line("WARN: mostly default Plastic; choose materials on purpose") end
local shapeList = {}
for name, n in shapes do table.insert(shapeList, ("%s=%d"):format(name, n)) end
line("PART SHAPES: " .. table.concat(shapeList, ", ") .. "  (mostly Ball/Cylinder on an organic model = primitive look)")
line(("MESH: Precise RenderFidelity=%d, PreciseConvexDecomposition=%d"):format(preciseRender, preciseCollide))
line(("SMALL PARTS WITH CanCollide ON: %d  (decor should be off unless players stand on it)"):format(decorColliding))
print(table.concat(out, "\n"))
return table.concat(out, "\n")
