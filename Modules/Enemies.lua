local M = {
	current_enemy_type = nil, -- Tracks which enemy triggered the battle

	templates = {
		slime = {name = "rat", hp = 30, max_hp = 30, attack = 5, skills = {}},
	}
}

-- Returns a brand-new copy so battle changes never alter the template
function M.create_instance(enemy_type)
	local template = M.templates[enemy_type]
	local copy = {}
	for k, v in pairs(template) do
		copy[k] = v
	end
	return copy
end

return M