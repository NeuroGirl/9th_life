local M = {}

local TILE_SIZE = 16
local HALF_TILE_SIZE = 8

-- raycast from pos in the given direction in three points of a tile
function M.RaycastTile(pos, direction, delta, collisionSize, groups)
	local rayDelta = direction * delta
	
	local sizeDir
	if math.abs(direction.x) == 1 then
		sizeDir = vmath.vector3(0,1,0)
	else
		sizeDir = vmath.vector3(1,0,0)
	end
	local sizeDelta = sizeDir * collisionSize
	
	local pos1 = pos - sizeDelta
	local raycastRes1 = physics.raycast(pos1, pos1 + rayDelta, groups)
	
    local raycastRes2 = physics.raycast(pos, pos + rayDelta, groups)
    
	local pos3 = pos + sizeDelta
	local raycastRes3 = physics.raycast(pos3, pos3 + rayDelta, groups)
    
	if raycastRes1 ~= nil then 
		return raycastRes1
	elseif raycastRes2 ~= nil then 
		return raycastRes2
	elseif raycastRes3 ~= nil then
		return raycastRes3
	else
		return nil
	end
end

-- round given position to the position of the nearest tile center
function M.TileRound(pos)
    local shift = vmath.vector3(HALF_TILE_SIZE, HALF_TILE_SIZE, 0)
    pos = pos - shift
    pos.x = pos.x % 1 > 0.5 and math.ceil(pos.x) or math.floor(pos.x) 
    pos.y = pos.y % 1 > 0.5 and math.ceil(pos.y) or math.floor(pos.y) 
    local deltaX = pos.x % TILE_SIZE
    if deltaX > HALF_TILE_SIZE then
        deltaX = TILE_SIZE - deltaX
    else
        deltaX = deltaX * -1
    end
    
    local deltaY = pos.y % TILE_SIZE
    if deltaY > HALF_TILE_SIZE then
        deltaY = TILE_SIZE - deltaY
    else
        deltaY = deltaY * -1
    end
    
    local result = vmath.vector3(pos.x + deltaX, pos.y + deltaY, pos.z) + shift

    return result
end

return M