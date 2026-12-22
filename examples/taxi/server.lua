-- Staff mark the stops: /taxistop The docks
RegisterCommand('taxistop', function(id, args, text)
    local at = GetPlayerCoords(id)
    if not at or text == '' then return NotifyPlayer(id, '/taxistop NAME, where the taxi should stop') end
    if SetPlace(text, at) then NotifyPlayer(id, 'The taxi stops here now: ' .. text) end
end, {role = 'staff', group = 'Staff', help = '/taxistop NAME'})

local nextRide = {}      -- player -> when they may ride again

local function fare(id, coords)
    local metres = GetPlayerDistance(id, coords)
    return metres and math.floor(Config.base + metres / 1000 * Config.perKilometre)
end

RegisterCommand('taxi', function(id)
    if GetGameTimer() < (nextRide[id] or 0) then return NotifyPlayer(id, 'No taxi in sight. Try again in a moment.') end
    if not GetPlayerCoords(id) then return NotifyPlayer(id, "The server doesn't know where you are yet.") end
    if (GetPlayerWanted(id) or 0) > 0 then return NotifyPlayer(id, 'The driver sees your face and speeds up.', 'warn') end

    local places, options = GetPlaces(), {}
    if #places == 0 then return NotifyPlayer(id, 'There are no taxi stops yet.') end
    for i, place in ipairs(places) do
        options[i] = place.name .. '\t' .. FormatMoney(fare(id, place.coords))     -- the tab puts the price at the right
    end

    local choice = ShowMenu(id, 'Gotham Cabs', options, 'Where to?')
    local place = choice and places[choice]       -- 0 (closed) and nil (gone) both find nothing
    if not place then return end

    local price = fare(id, place.coords)          -- they may have walked while choosing
    if not price or not RemovePlayerMoney(id, 'cash', price, 'taxi to ' .. place.name) then
        return NotifyPlayer(id, "You can't afford the ride.")
    end
    nextRide[id] = GetGameTimer() + Config.pause * 1000

    FadeScreenOut(id, 0.6)
    Wait(700)
    SetPlayerCoords(id, place.coords)
    local tries = 0
    while tries < 20 and DoesPlayerExist(id) and not IsAreaLoaded(id, place.coords) do   -- let the streets appear
        tries = tries + 1
        Wait(250)
    end
    FadeScreenIn(id, 0.8)
    ShowTitle(id, place.name, 'Fare: ' .. FormatMoney(price))
end, {group = 'Life', help = '/taxi'})

AddEventHandler('playerDropped', function(id) nextRide[id] = nil end)
