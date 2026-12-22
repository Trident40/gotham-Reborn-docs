local STAFF = {role = 'staff', help = '/watch at each corner, then /watch go. /watch off sends him home'}
local corners = {}          -- the round that is being marked now
local watchman, warned = nil, {}

local function start(round)
    if watchman then DeleteEntity(watchman) end
    watchman = CreateWorldNpc(round[1], 0)
    if not watchman then return end
    SetEntityName(watchman, 'Night watchman')
    SetEntityInvincible(watchman, false)
    SetEntityRoute(watchman, round, 1.4, true)
end

-- The corners are saved as plain numbers and become vectors again here.
local function load()
    local round = {}
    for i, c in ipairs(GetResourceKvp('round') or {}) do round[i] = vector3(c[1], c[2], c[3]) end
    if #round >= 2 then start(round) end
end
load()

RegisterCommand('watch', function(id, args)
    if args[1] == 'off' then
        if watchman then DeleteEntity(watchman) end
        watchman, corners = nil, {}
        DeleteResourceKvp('round')
        return NotifyPlayer(id, 'He has gone home.')
    end
    if args[1] ~= 'go' then
        local at = GetPlayerCoords(id)
        if not at then return NotifyPlayer(id, "The server doesn't know where you are yet.") end
        corners[#corners + 1] = at
        return NotifyPlayer(id, ('Corner %d. /watch go when you are done.'):format(#corners))
    end
    if #corners < 2 then return NotifyPlayer(id, 'Mark at least two corners first.', 'warn') end
    local plain = {}
    for i, c in ipairs(corners) do plain[i] = {c.x, c.y, c.z} end
    SetResourceKvp('round', plain)
    corners = {}
    load()
    NotifyPlayer(id, 'He is on his way.')
end, STAFF)

-- He speaks to whoever comes near, once a minute for each of them.
CreateThread(function()
    while true do
        Wait(1000)
        local at = watchman and GetEntityHealth(watchman) > 0 and GetEntityCoords(watchman)
        for _, id in ipairs(at and GetPlayers() or {}) do
            local far = GetPlayerDistance(id, at)
            if far and far < 4 and GetGameTimer() > (warned[id] or 0) then
                warned[id] = GetGameTimer() + 60000
                EntitySay(watchman, 'Bit late for a stroll, ' .. GetPlayerName(id) .. '.', 4)
            end
        end
    end
end)
AddEventHandler('playerDropped', function(id) warned[id] = nil end)

AddEventHandler('entityDamaged', function(entity)
    if entity == watchman then EntitySay(watchman, 'Police! POLICE!', 3) end
end)

AddEventHandler('entityDied', function(entity, id)
    if entity ~= watchman then return end
    if id then
        SetPlayerWanted(id, math.max(2, GetPlayerWanted(id) or 0))
        SendChatMessage(exports.jobs:getOnDuty('gcpd'), 'radio', 'radio dispatch', 'Watchman down. Suspect on foot.')
    end
    Wait(60000)
    if DoesEntityExist(entity) then SetEntityHealth(entity, 100) end
end)
