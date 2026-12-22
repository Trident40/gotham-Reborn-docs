local PRICE, DAYS = 2, 7

DbExecute([[CREATE TABLE IF NOT EXISTS notices(
    id INTEGER PRIMARY KEY, character INTEGER, author TEXT, body TEXT, at INTEGER)]])
DbExecute('DELETE FROM notices WHERE at < ?', {os.time() - DAYS * 24 * 3600})

RegisterCommand('notice', function(id)
    if IsPlayerMuted(id) then return NotifyPlayer(id, "You can't do that while muted.") end
    local text, ok = ShowInput(id, 'Your notice', '', 120)
    if not ok or not text or not text:find('%S') then return end
    if not ShowConfirm(id, 'Pin it up?', ('It costs %s and hangs for %d days.'):format(FormatMoney(PRICE), DAYS), 'Pin it', 'Tear it up') then return end
    if not RemovePlayerMoney(id, 'cash', PRICE, 'notice') then return NotifyPlayer(id, "You can't afford a pin.") end

    local done, why = DbExecute('INSERT INTO notices(character, author, body, at) VALUES(?, ?, ?, ?)',
        {GetPlayerCharacter(id), GetPlayerName(id), text, os.time()})
    if not done then
        AddPlayerMoney(id, 'cash', PRICE, 'notice failed')
        return print('notice: ' .. why)
    end
    PlayUiSound(id, 'stamp')
    NotifyPlayer(id, 'Your notice is up.', 'gain')
end, {group = 'Life', speech = true, help = '/notice pin a note'})

RegisterCommand('notices', function(id)
    local rows, why = DbQuery('SELECT id, author, body FROM notices ORDER BY at DESC LIMIT 15')
    if not rows then return print('notices: ' .. why) end
    if #rows == 0 then return NotifyPlayer(id, 'The board is empty. /notice pins something.') end

    local options = {}
    for i, n in ipairs(rows) do options[i] = n.body:sub(1, 45):gsub('%c', ' ') .. '\t' .. n.author end
    local choice = ShowMenu(id, 'Notice board', options)
    local n = choice and rows[choice]
    if not n then return end

    NotifyPlayer(id, ('%s wrote: %s'):format(n.author, n.body))
    if HasPlayerRole(id, 'staff') and ShowConfirm(id, 'Take it down?', n.body, 'Take it down', 'Leave it') then
        DbExecute('DELETE FROM notices WHERE id = ?', {n.id})
        AddStaffLog(id, 'removed the notice of ' .. n.author)
    end
end, {group = 'Life', help = '/notices read the board'})
