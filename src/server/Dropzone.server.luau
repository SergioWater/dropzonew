local TOP_Y = 1250
local BOTTOM_Y = 0 
local TOP_RADIUS = 123
local BOTTOM_RADIUS = 20 
local OFFSET = Vector3.new(-66, 0, -56)
local BLOCK_SIZE = 4
local WALL_THICKNESS = 4
local HOLE_RADIUS = 15

local folder = Instance.new("Folder", workspace)
folder.Name = "FinalDropzone"

for y = BOTTOM_Y, TOP_Y, BLOCK_SIZE do
	local heightFactor = (y - BOTTOM_Y) / (TOP_Y - BOTTOM_Y)
	local currentRadius = BOTTOM_RADIUS + (TOP_RADIUS - BOTTOM_RADIUS) * heightFactor
	local isPlatformLayer = (y % 200 < BLOCK_SIZE) and (y ~= BOTTOM_Y)

	for x = -currentRadius, currentRadius, BLOCK_SIZE do
		for z = -currentRadius, currentRadius, BLOCK_SIZE do
			local pos = Vector3.new(x, 0, z)
			local dist = pos.Magnitude

			local isWall = dist <= currentRadius and dist >= (currentRadius - WALL_THICKNESS)
			local isPlatform = isPlatformLayer and dist <= currentRadius and dist > HOLE_RADIUS

			if isWall or isPlatform then
				local part = Instance.new("Part")
				part.Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE)
				part.Position = Vector3.new(OFFSET.X + x, y, OFFSET.Z + z)
				part.Anchored = true

				-- Applied visual settings
				part.Color = Color3.fromRGB(3, 31, 53)
				part.Transparency = 0
				part.Material = Enum.Material.Sand
				part.CastShadow = false

				part.Parent = folder
			end
		end
	end
end
