local ends                                   -- os.time() when it is over, nil without a curfew

local function stop()
    ends = nil
    GlobalState.curfew = nil
end

RegisterCommand('curfew', function(id, args)
    if args[1] == 'off' then return stop() end
    local minutes = math.tointeger(tonumber(args[1]))
    if not minutes or minutes < 1 or minutes > Config.longest then
        return NotifyPlayer(id, '/curfew 1 to ' .. Config.longest .. ', or /curfew off')
    end
    ends = os.time() + minutes * 60
    PlayUiSound(-1, 'bell')
    SendChatMessage(-1, 'announcement', 'City Hall', 'Stay inside for the next ' .. minutes .. ' minutes.')
end, {role = 'staff', group = 'Staff', help = '/curfew MINUTES|off'})

-- One value for everybody, once a second. Players' clocks may be wrong, so they get the seconds that are left.
CreateThread(function()
    while true do
        Wait(1000)
        if ends then
            local left = ends - os.time()
            if left > 0 then GlobalState.curfew = left else stop() end
        end
    end
end)
