-- Defold-style player controller pseudocode.
-- This script documents the intended movement logic for a 2D asset refinement prototype.

local M = {}

M.speed = 180

function M.move(position, input, dt)
    local dx = 0
    local dy = 0

    if input.left then
        dx = dx - 1
    end
    if input.right then
        dx = dx + 1
    end
    if input.up then
        dy = dy + 1
    end
    if input.down then
        dy = dy - 1
    end

    position.x = position.x + dx * M.speed * dt
    position.y = position.y + dy * M.speed * dt

    return position
end

return M
