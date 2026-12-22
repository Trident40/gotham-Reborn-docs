local out = {}            -- player -> their car, while it is on the street

local labels = {}
for _, m in ipairs(GetVehicleModels()) do labels[m.model] = m.label end

local function offer(model)
    for _, car in ipairs(Cars) do if car.model == model then return car end end
end

-- Takes the car off the street and remembers how damaged it is.
local function park(id)
    local car = out[id]
    out[id] = nil
    if not car or not DoesVehicleExist(car) then return end
    local mine = GetPlayerData(id, 'dealer:car')
    if mine then
        SetPlayerData(id, 'dealer:car', GetVehicleProperties(car))   -- model, paint, damage, fuel, plate
    end
    DeleteVehicle(car)
end

RegisterCommand('dealer', function(id)
    if GetPlayerCharacter(id) == 0 then return NotifyPlayer(id, 'Guests own nothing.') end
    local lines = {}
    for i, car in ipairs(Cars) do lines[i] = (labels[car.model] or car.model) .. '\t' .. FormatMoney(car.price) end
    local choice = ShowMenu(id, 'Car dealer', lines, 'Your old car is taken in part payment.')
    local want = choice and Cars[choice]                       -- 0 is a closed menu, and Cars[0] is nil
    if not want then return end

    -- Look again after the menu: they may have sold the car or left in between.
    local mine = GetPlayerData(id, 'dealer:car')
    local old = mine and offer(mine.model)
    local price = want.price - (old and math.floor(old.price * SellBack) or 0)
    if price > 0 and not RemovePlayerMoney(id, 'cash', price, 'car dealer') then
        return NotifyPlayer(id, ('You need %s in cash.'):format(FormatMoney(price)), 'warn')
    end
    if price < 0 then AddPlayerMoney(id, 'cash', -price, 'car dealer') end
    if out[id] then DeleteVehicle(out[id]) out[id] = nil end
    SetPlayerData(id, 'dealer:car', {model = want.model, health = 1000})
    NotifyPlayer(id, 'Sign here. She is yours. /mycar brings her round.', 'gain')
end, {help = '/dealer'})

RegisterCommand('mycar', function(id)
    local mine, at = GetPlayerData(id, 'dealer:car'), GetPlayerCoords(id)
    if not mine then return NotifyPlayer(id, 'You own no car. See the /dealer.') end
    if not at then return end
    if out[id] and DoesVehicleExist(out[id]) then
        return SetPlayerWaypoint(id, GetVehicleCoords(out[id]), 'Your car')
    end
    local car, why = CreateVehicle(mine.model, at + vector3(4, 0, 0), 0)
    if not car then return NotifyPlayer(id, why, 'warn') end
    out[id] = car
    SetVehicleKeys(car, id)
    mine.health = math.max(100, mine.health or 1000)           -- a wreck comes back barely running
    SetVehicleProperties(car, mine)
end, {help = '/mycar'})

RegisterCommand('park', function(id)
    if not out[id] then return NotifyPlayer(id, 'Your car is not on the street.') end
    park(id)
    NotifyPlayer(id, 'Parked.')
end, {help = '/park'})

AddEventHandler('playerDropped', park)                         -- data can still be saved here
AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    for id in pairs(out) do park(id) end
end)
