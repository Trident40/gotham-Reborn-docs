local function send(id)
    if not DoesPlayerExist(id) or GetPlayerCharacter(id) == 0 then return end
    local title, onDuty = GetPlayerJob(id)
    SendNUIMessage(id, {
        action = 'hud',
        name = GetPlayerName(id),
        cash = GetPlayerMoney(id, 'cash'), bank = GetPlayerMoney(id, 'bank'),
        job = title, onDuty = onDuty,
        stars = GetPlayerWanted(id),
    })
end
local function start(id)
    SetHudVisible(id, false)       -- hide the built-in one
    send(id)
end

AddEventHandler('playerJoined', start)
AddEventHandler('playerMoneyChanged', send)
AddEventHandler('playerJobChanged', send)
AddEventHandler('playerDutyChanged', send)
AddEventHandler('playerWantedChanged', send)

AddEventHandler('onResourceStop', function(name)
    if name == GetCurrentResourceName() then SetHudVisible(-1, true) end
end)
for _, id in ipairs(GetPlayers()) do start(id) end
