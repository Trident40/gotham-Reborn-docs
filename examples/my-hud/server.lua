-- One switch, and the player's own game tells the page what changed. The server has nothing to do.
HideHudParts(-1, {'status', 'wanted'})                          -- ours takes the place of these two
SetHudFeed(-1, {rate = 5, groups = {'money', 'character'}})     -- -1: everybody, also those who join later

-- Stopping the resource brings the usual HUD back by itself.
