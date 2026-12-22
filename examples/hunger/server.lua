local HOURS = 2                                        -- from full to empty
local FOOD = {sandwich = 0.45, coffee = 0.1, whisky = 0.05}
local level = {}                                       -- player -> 0 (starving) to 1 (full)

local function show(id)
    local v = level[id]
    SetHudBar(id, 'hunger', v, 'Hunger', v < 0.2 and 0xE8604EFF or 0xE8C880FF)
end
local function start(id)
    if GetPlayerCharacter(id) == 0 then return end     -- guests don't eat
    level[id] = GetPlayerData(id, 'hunger:level') or 1
    show(id)
end

AddEventHandler('playerJoined', start)
AddEventHandler('playerDropped', function(id)
    if level[id] then SetPlayerData(id, 'hunger:level', level[id]) end
    level[id] = nil
end)
AddEventHandler('itemUsed', function(id, item)
    if not level[id] or not FOOD[item] then return end
    level[id] = math.min(1, level[id] + FOOD[item])
    show(id)
end)

CreateThread(function()
    while true do
        Wait(30 * 1000)
        for id, v in pairs(level) do
            local now = math.max(0, v - 30 / (HOURS * 3600))
            level[id] = now
            show(id)
            if now < 0.2 and v >= 0.2 then NotifyPlayer(id, 'Your stomach growls. Eat something.', 'warn') end
            SetPlayerSpeedScale(id, now == 0 and 0.7 or 1)
            SetPlayerData(id, 'hunger:level', now)
        end
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    for id in pairs(level) do
        SetHudBar(id, 'hunger')
        SetPlayerSpeedScale(id, 1)
    end
end)
for _, id in ipairs(GetPlayers()) do start(id) end      -- after a restart, for everybody who is already here
