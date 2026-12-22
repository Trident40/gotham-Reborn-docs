local GOODS = {
    {name = 'Coffee', price = 4, health = 10},
    {name = 'Sandwich', price = 10, health = 30},
    {name = 'A rumour', price = 25, says = 'Stay off the bridge tonight.'},
}
local vendor             -- his number in the resource "world"
local busy = {}          -- player -> true while the menu is open

local function putUp()
    local spot = GetResourceKvp('spot')
    if vendor then exports.world:remove(vendor) vendor = nil end
    if not spot then return end
    vendor = exports.world:addNpc({
        coords = spot.coords, heading = spot.heading, look = 'businessman', name = 'Lefty',
        facePlayer = true, use = "See what he's got",
    })
end

RegisterCommand('setvendor', function(id)
    local at, heading = GetPlayerCoordsNow(id)
    if not at then return NotifyPlayer(id, "The game didn't say where you are.") end
    SetResourceKvp('spot', {coords = at, heading = heading})
    putUp()
    NotifyPlayer(id, 'Lefty has a new corner.')
end, {role = 'staff', group = 'Staff', help = '/setvendor where you stand'})

AddEventHandler('worldUsed', function(id, thing)
    if thing ~= vendor or busy[id] then return end
    if GetPlayerCharacter(id) == 0 then return NotifyPlayer(id, 'Lefty does not deal with guests.') end
    busy[id] = true
    local options = {}
    for i, g in ipairs(GOODS) do options[i] = g.name .. '\t' .. FormatMoney(g.price) end
    local choice = ShowMenu(id, 'Lefty', options, 'Psst. Over here.')
    busy[id] = nil

    local g = choice and GOODS[choice]
    if not g then return end
    if not RemovePlayerMoney(id, 'cash', g.price, g.name .. ' from Lefty') then
        return ShowSubtitle(id, 'Come back when you have money.', 3, 'Lefty')
    end
    PlayUiSound(id, 'cash')
    if g.health then
        local now = GetPlayerHealth(id)
        if now then SetPlayerHealth(id, math.min(100, now + g.health)) end
    end
    ShowSubtitle(id, g.says or 'You never saw me.', 3, 'Lefty')
end)

AddEventHandler('playerDropped', function(id) busy[id] = nil end)
AddEventHandler('onResourceStart', function(name)       -- "world" was restarted: put him up again
    if name == 'world' then vendor = nil putUp() end
end)
putUp()
