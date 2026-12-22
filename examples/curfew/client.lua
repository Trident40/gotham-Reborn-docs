AddStateBagChangeHandler('curfew', 'global', function(_, _, left)
    if not left then ShowTitle('The streets are yours again') end
end)

CreateThread(function()
    while true do
        local left = GlobalState.curfew
        if left then
            Wait(0)
            local color = (left > 30 or GetGameTimer() % 1000 < 500) and 0xE8604EFF or 0xE8604E60     -- blinks at the end
            DrawText(Config.title, 0.5, 0.055, 0.016, 0xE8DCC0FF, 'center', 'caption')
            DrawText(('%d:%02d'):format(left // 60, left % 60), 0.5, 0.075, 0.034, color, 'center', 'type')
        else
            Wait(500)
        end
    end
end)
