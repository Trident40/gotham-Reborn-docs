local GUN = 'range_rifle'
RegisterWeapon(GUN, {label = 'Range rifle', damage = 1, magazine = 20, maxAmmo = Config.rounds, automatic = false, shotsPerMinute = 200})

local dummies, spots = {}, {}
local shooter, score = nil, 0

local function place(at)
    local dummy = CreateWorldNpc(at, 0)
    if not dummy then return end
    SetEntityName(dummy, 'Dummy')
    SetEntityInvincible(dummy, false)
    dummies[dummy] = true
end
for i, s in ipairs(GetResourceKvp('spots') or {}) do
    spots[i] = s
    place(vector3(s[1], s[2], s[3]))
end

RegisterCommand('range', function(id, args)
    if args[1] == 'clear' then
        for dummy in pairs(dummies) do DeleteEntity(dummy) end
        dummies, spots = {}, {}
        DeleteResourceKvp('spots')
        return NotifyPlayer(id, 'All dummies are gone.')
    end
    local at = GetPlayerCoords(id)
    if args[1] ~= 'dummy' or not at then return NotifyPlayer(id, '/range dummy where one should stand, or /range clear') end
    spots[#spots + 1] = {at.x, at.y, at.z}
    SetResourceKvp('spots', spots)
    place(at)
end, {role = 'staff', help = '/range dummy|clear'})

RegisterCommand('shoot', function(id)
    if shooter then return NotifyPlayer(id, 'Somebody is on the range. Wait your turn.') end
    if #spots == 0 then return NotifyPlayer(id, 'The range is closed.') end
    if not RemovePlayerMoney(id, 'cash', Config.price, 'shooting range') then
        return NotifyPlayer(id, 'One go is ' .. FormatMoney(Config.price) .. '.')
    end
    shooter, score = id, 0
    GiveWeapon(id, GUN, Config.rounds)
    SetCurrentWeapon(id, GUN)

    for left = Config.seconds, 1, -1 do
        SetHudText(id, 'range', ('%d hits   %d s'):format(score, left), 0.5, 0.08)
        Wait(1000)
        if shooter ~= id then return end          -- they left, see playerDropped
    end

    SetHudText(id, 'range')                       -- no text takes it away
    RemoveWeapon(id, GUN)
    shooter = nil
    local best = GetResourceKvp('best') or {name = 'nobody', score = 0}
    if score > best.score then
        SetResourceKvp('best', {name = GetPlayerName(id), score = score})
        SendChatMessage(-1, 'announcement', 'Shooting range', ('%s set a new record: %d hits.'):format(GetPlayerName(id), score))
    else
        NotifyPlayer(id, ('%d hits. The record is %d, by %s.'):format(score, best.score, best.name))
    end
end, {help = '/shoot'})

AddEventHandler('playerShotEntity', function(id, entity, weapon, damage, headshot)
    if not dummies[entity] then return end
    CancelEvent()                                 -- a dummy never falls over
    if id == shooter and weapon == GUN then score = score + (headshot and 2 or 1) end
end)

-- The range gun stays on the range.
AddEventHandler('playerShotPlayer', function(id, target, weapon) if weapon == GUN then CancelEvent() end end)
AddEventHandler('playerDropped', function(id) if id == shooter then shooter = nil end end)
AddEventHandler('onResourceStop', function(name) if name == GetCurrentResourceName() then UnregisterWeapon(GUN) end end)
