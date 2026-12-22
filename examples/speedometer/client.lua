local miles = GetResourceKvp('miles') == true
RegisterCommand('units', function()
    miles = not miles
    SetResourceKvp('miles', miles)           -- kept on this PC, also after the game was closed
end)
RegisterKeyMapping('units', 'Miles or kilometres', 'keyboard', 'F10')

local FROM, TO = 0.62, 1.38                  -- the scale runs from the lower left over the top to the lower right
local needle = 0

-- DrawArc goes from 0 to 1, both at the top. What crosses the top is drawn in two pieces.
local function arc(to, color)
    DrawArc(Dial.x, Dial.y, Dial.radius, FROM, math.min(to, 1), color, 5)
    if to > 1 then DrawArc(Dial.x, Dial.y, Dial.radius, 0, to - 1, color, 5) end
end

CreateThread(function()
    while true do
        local driving, _, speed = GetVehicle()
        if driving then
            Wait(0)                          -- every frame while there is something to show
            local kmh = speed * 3.6
            needle = needle + (kmh - needle) * 0.15                    -- glides instead of jumping
            local part = math.min(needle / Dial.most, 1)
            local d = Dial
            DrawCircle2D(d.x, d.y, d.radius * 1.2, d.back)
            arc(TO, 0xFFFFFF30)
            arc(FROM + (TO - FROM) * part, part > 0.8 and d.red or d.brass)
            DrawText(('%d'):format(miles and needle / 1.609 or needle), d.x, d.y - 0.022, 0.04, 0xE8DCC0FF, 'center', 'title')
            DrawText(miles and 'MPH' or 'KM/H', d.x, d.y + 0.022, 0.014, 0xC4B08AFF, 'center', 'caption')
        else
            needle = 0
            Wait(500)                        -- on foot there is nothing to draw
        end
    end
end)
