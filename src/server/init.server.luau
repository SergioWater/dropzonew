-- Drop Arrow Server Script
print("Server starting...")

-- Arrow-Shaped Dropzone Generator
local TOP_Y = 1250
local BOTTOM_Y = 0 
local OFFSET = Vector3.new(-66, 0, -56)
local BLOCK_SIZE = 4
local WALL_THICKNESS = 4
local HOLE_SIZE = 12  -- Size of hole in platforms

-- Arrow dimensions (will scale with height like the cone did)
local TOP_ARROW_SIZE = 120    -- Arrow size at top
local BOTTOM_ARROW_SIZE = 20  -- Arrow size at bottom

local folder = Instance.new("Folder", workspace)
folder.Name = "ArrowDropzone"

-- Function to check if a point is inside an arrow shape
local function isInsideArrow(x, z, arrowSize)
	-- Arrow pointing down
	-- Arrow head (triangle pointing down) - bottom half
	-- Arrow body (rectangle) - top half
	
	local bodyWidth = arrowSize * 0.4   -- Width of arrow shaft
	local bodyHeight = arrowSize * 0.5  -- Height of arrow shaft (top portion)
	local headWidth = arrowSize         -- Full width of arrow head
	local headHeight = arrowSize * 0.5  -- Height of arrow head (bottom portion)
	
	-- Check if in arrow body (rectangle at top)
	local inBody = (math.abs(x) <= bodyWidth / 2) and (z >= 0 and z <= bodyHeight)
	
	-- Check if in arrow head (triangle at bottom pointing down)
	-- Triangle from z=0 down to z=-headHeight, width narrows from headWidth to 0
	local headProgress = math.abs(z) / headHeight  -- 0 at z=0, 1 at tip
	local widthAtZ = headWidth / 2 * (1 - headProgress)
	local inHead = (z <= 0 and z >= -headHeight) and (math.abs(x) <= widthAtZ)
	
	return inBody or inHead
end

-- Function to check if point is on arrow edge (wall)
local function isOnArrowEdge(x, z, arrowSize)
	local inner = isInsideArrow(x, z, arrowSize - WALL_THICKNESS)
	local outer = isInsideArrow(x, z, arrowSize)
	return outer and not inner
end

-- Generate the dropzone
for y = BOTTOM_Y, TOP_Y, BLOCK_SIZE do
	local heightFactor = (y - BOTTOM_Y) / (TOP_Y - BOTTOM_Y)
	local currentArrowSize = BOTTOM_ARROW_SIZE + (TOP_ARROW_SIZE - BOTTOM_ARROW_SIZE) * heightFactor
	local isPlatformLayer = (y % 200 < BLOCK_SIZE) and (y ~= BOTTOM_Y)
	
	-- Scan area for arrow shape
	local scanRange = currentArrowSize + BLOCK_SIZE
	
	for x = -scanRange, scanRange, BLOCK_SIZE do
		for z = -scanRange, scanRange, BLOCK_SIZE do
			local isWall = isOnArrowEdge(x, z, currentArrowSize)
			
			-- Platform with center hole
			local isPlatform = false
			if isPlatformLayer then
				local isInArrow = isInsideArrow(x, z, currentArrowSize - WALL_THICKNESS)
				local isInHole = (math.abs(x) <= HOLE_SIZE) and (math.abs(z) <= HOLE_SIZE)
				isPlatform = isInArrow and not isInHole
			end
			
			if isWall or isPlatform then
				local part = Instance.new("Part")
				part.Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE)
				part.Position = Vector3.new(OFFSET.X + x, y, OFFSET.Z + z)
				part.Anchored = true
				
				-- Visual settings
				part.Color = Color3.fromRGB(3, 31, 53)
				part.Transparency = 0
				part.Material = Enum.Material.Sand
				part.CastShadow = false
				
				part.Parent = folder
			end
		end
	end
end

print("Arrow Dropzone created!")
