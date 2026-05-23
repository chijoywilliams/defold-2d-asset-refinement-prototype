-- Defold-style collection logic pseudocode.
-- This file documents how collectible asset behavior would be structured.

local M = {}

function M.check_overlap(player, collectible)
    local dx = player.x - collectible.x
    local dy = player.y - collectible.y
    local distance_squared = dx * dx + dy * dy
    local radius_sum = player.radius + collectible.radius

    return distance_squared <= radius_sum * radius_sum
end

function M.collect_item(state, collectible_id)
    if not state.collected[collectible_id] then
        state.collected[collectible_id] = true
        state.score = state.score + 1
    end

    return state
end

return M
