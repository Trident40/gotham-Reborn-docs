local GOODS = {
    {item = 'coffee', price = 4},
    {item = 'sandwich', price = 10},
    {item = 'cigar', price = 18},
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
    for i, g in ipairs(GOODS) do options[i] = exports.items:label(g.item) .. '\t' .. FormatMoney(g.price) end
    local choice = ShowMenu(id, 'Lefty', options, 'Psst. Over here.')
    busy[id] = nil

    local g = choice and GOODS[choice]
    if not g then return end
    if not RemovePlayerMoney(id, 'cash', g.price, 'bought ' .. g.item .. ' from Lefty') then
        return ShowSubtitle(id, 'Come back when you have money.', 3, 'Lefty')
    end
    if not exports.items:add(id, g.item) then
        AddPlayerMoney(id, 'cash', g.price, 'could not carry ' .. g.item)
        return ShowSubtitle(id, 'Your pockets are full, friend.', 3, 'Lefty')
    end
    PlayUiSound(id, 'cash')
    ShowSubtitle(id, 'You never saw me.', 3, 'Lefty')
end)

AddEventHandler('playerDropped', function(id) busy[id] = nil end)
AddEventHandler('onResourceStart', function(name)       -- "world" was restarted: put him up again
    if name == 'world' then vendor = nil putUp() end
end)
putUp()
