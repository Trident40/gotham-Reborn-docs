local SECONDS, PAUSE, REACH = 12, 20 * 60, 4
local GUARDS = 'Detective'         -- the job title that hears the alarm. Yours to choose
local safe                 -- its number in "world"
local readyAt = 0
local running = {}         -- player -> {place, money}

local function guards(id)
    local job, onDuty = GetPlayerJob(id)
    return job == GUARDS and onDuty
end

local function putUp()
    if safe then exports.world:remove(safe) safe = nil end
    local at = GetResourceKvp('safe')
    if at then safe = exports.world:addPoint({coords = at, use = 'Crack the safe', reach = REACH}) end
end

RegisterCommand('setsafe', function(id)
    local at = GetPlayerCoords(id)
    if not at then return NotifyPlayer(id, "The server doesn't know where you are yet.") end
    SetResourceKvp('safe', at)
    putUp()
    NotifyPlayer(id, 'The safe stands here now.')
end, {role = 'staff', group = 'Staff', help = '/setsafe where you stand'})

-- Staff mark the places to run to: /getaway The docks
RegisterCommand('getaway', function(id, args, text)
    local at = GetPlayerCoords(id)
    if not at or text == '' then return NotifyPlayer(id, '/getaway NAME, where you stand') end
    if SetPlace(text, at) then NotifyPlayer(id, 'Marked: ' .. text) end
end, {role = 'staff', group = 'Staff', help = '/getaway NAME'})

local function getaway(id)
    local far = {}
    for _, place in ipairs(GetPlaces()) do
        if (GetPlayerDistance(id, place.coords) or 0) > 200 then far[#far + 1] = place end
    end
    return #far > 0 and far[math.random(#far)] or nil
end

AddEventHandler('worldUsed', function(id, thing)
    if thing ~= safe or running[id] then return end
    if guards(id) then return NotifyPlayer(id, 'You are supposed to guard this.') end
    if GetGameTimer() < readyAt then return NotifyPlayer(id, 'It is empty. Somebody was faster.') end
    local place = getaway(id)
    if not place then return NotifyPlayer(id, 'No getaway: staff need to mark places first.') end
    readyAt = GetGameTimer() + PAUSE * 1000

    local at = GetResourceKvp('safe')
    if not ShowProgress(id, 'Listening to the tumblers', SECONDS, true) then
        return NotifyPlayer(id, 'You lose your nerve.')
    end
    -- The bar runs on the player's PC. Look at the server's own numbers before anything is handed out.
    if (GetPlayerDistance(id, at) or 999) > REACH * 3 then return end

    running[id] = {place = place.name, money = math.random(400, 700)}
    SetPlayerWanted(id, math.min(5, (GetPlayerWanted(id) or 0) + 2))
    SetPlayerWaypoint(id, place.coords, place.name, 10)
    ShowTitle(id, 'It clicks open', 'Get to ' .. place.name)
    PlayUiSound(id, 'bell')
    for _, officer in ipairs(GetPlayers()) do
        if guards(officer) then
            SendChatMessage(officer, 'emergency', 'Dispatch', 'Silent alarm. A safe has been opened.')
            SetPlayerWaypoint(officer, at, 'Alarm', 10)
        end
    end
end)

AddEventHandler('playerReachedWaypoint', function(id, label)
    local job = running[id]
    if not job or job.place ~= label then return end
    running[id] = nil
    AddPlayerMoney(id, 'cash', job.money, 'cracked a safe')
    NotifyPlayer(id, 'Clean getaway: ' .. FormatMoney(job.money), 'gain')
end)
local function lose(id)
    if not running[id] then return end
    running[id] = nil
    ClearPlayerWaypoint(id)
    if DoesPlayerExist(id) then NotifyPlayer(id, 'The loot is gone.', 'loss') end
end
AddEventHandler('playerDied', lose)
AddEventHandler('playerDropped', function(id) running[id] = nil end)
AddEventHandler('onResourceStart', function(name) if name == 'world' then safe = nil putUp() end end)
putUp()
