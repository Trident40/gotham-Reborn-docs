local untilWhen          -- nil while the sky is quiet

local function begin(id) -- a player, or -1 for everyone
    SetRain(id, 3)
    SetScreenTint(id, 0x0A142850, 4)
    ShowTitle(id, 'Storm over Gotham', 'Stay off the rooftops')
end
local function calm()
    untilWhen = nil
    SetRain(-1, 1)
    SetScreenTint(-1, 0, 6)
    SendChatMessage(-1, 'announcement', 'GOTHAM RADIO', 'The storm has passed. Mind the broken glass.')
end

RegisterCommand('storm', function(id, args)
    if args[1] == 'off' then
        if untilWhen then calm() end
        return
    end
    local minutes = math.tointeger(tonumber(args[1] or 5))
    if not minutes or minutes < 1 or minutes > 60 then return NotifyPlayer(id, '/storm MINUTES(1-60), or /storm off') end
    if untilWhen then return NotifyPlayer(id, 'It is raining already.') end

    untilWhen = GetGameTimer() + minutes * 60000
    begin(-1)
    AddStaffLog(id, ('storm for %d minutes'):format(minutes))
    while untilWhen do
        Wait(math.random(4000, 15000))
        if not untilWhen then return end
        if GetGameTimer() >= untilWhen then return calm() end
        LightningStrike(-1, 1)
        Wait(math.random(500, 2500))                 -- the thunder takes its time
        ShakeCamera(-1, 0.15, 0.8)
    end
end, {role = 'staff', group = 'Staff', help = '/storm MINUTES'})

AddEventHandler('playerSpawned', function(id) if untilWhen then begin(id) end end)
AddEventHandler('onResourceStop', function(name) if name == GetCurrentResourceName() and untilWhen then calm() end end)
