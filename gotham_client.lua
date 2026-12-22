---@meta
-- Tells code editors about the functions of client scripts: Lua in the player's game. Not a script: nothing runs it.
-- For client scripts. https://trident40.github.io/gotham-Reborn-docs/guides/testing.html

---@class vector3
---@field x number
---@field y number
---@field z number
---@operator add(vector3): vector3
---@operator sub(vector3): vector3
---@operator mul(number): vector3
---@operator div(number): vector3
---@operator unm: vector3
---@operator len: number

---@param x number|table
---@param y? number
---@param z? number
---@return vector3
function vector3(x, y, z) end

---Pauses this thread; everything else goes on.
---@param milliseconds? number
function Wait(milliseconds) end

json = {}
---@return string
function json.encode(value) end
---@param text string
---@return any value, string? reason
function json.decode(text) end

---exports('name', function) offers a function; exports.resource:name(...) calls one.
---@type any
exports = {}

---@class promise
---@field resolve fun(self: promise, value: any)
---@field reject fun(self: promise, reason: any)
---@field next fun(self: promise, good: function, bad?: function): promise
promise = {}
---@return promise
function promise.new() end
Citizen = {}
---Waits until the promise has its value.
---@param p promise
---@return any
function Citizen.Await(p) end

---Values everybody sees; only the server sets them for the others.
---@type table<string, any>
GlobalState = {}
---@param id integer
---@return {state: table<string, any>}
function Player(id) end
---@param entity integer
---@return {state: table<string, any>}
function Entity(entity) end
---@type {state: table<string, any>}
LocalPlayer = {}

---Runs the function beside everything else. A loop with `Wait(0)` in it runs once per frame.
---@param run function
function CreateThread(run) end

---Runs the function once, later.
---@param milliseconds number
---@param run function
---@return number # number
function SetTimeout(milliseconds, run) end

---Runs the function again and again, with that pause between. It ends with ClearInterval or with an error.
---@param run function
---@param milliseconds number
---@return number # number
function SetInterval(run, milliseconds) end

---Ends a SetInterval.
---@param number any
function ClearInterval(number) end

---Takes back a SetTimeout that has not run yet.
---@param number any
function ClearTimeout(number) end

---A clock that only runs forward.
---@return integer # milliseconds
function GetGameTimer() end

---Allows the server to raise this event here, and adds the handler if one is given.
---@param event string
---@param handler? function
function RegisterNetEvent(event, handler) end

---Calls handler(...) every time the event happens: from the server (after RegisterNetEvent), from the game (list below) or from TriggerEvent.
---@param event string
---@param handler function
---@return number # number
function AddEventHandler(event, handler) end

---Takes back an AddEventHandler.
---@param number any
function RemoveEventHandler(number) end

---Runs every handler of the event in this player's game, now. false if one of them called CancelEvent().
---@param event string
---@param ... any
---@return boolean # boolean
function TriggerEvent(event, ...) end

---Raises the event on the server, in resources that called RegisterNetEvent for it. There `source` is this player. At most 32 KB, and 100 a second.
---@param event string
---@param ... any
---@return boolean # boolean
function TriggerServerEvent(event, ...) end

---The same as TriggerServerEvent, for scripts from elsewhere: big events are always sent in pieces, so the speed is not needed.
---@param event string
---@param bytesPerSecond any
---@param ... any
---@return boolean # boolean
function TriggerLatentServerEvent(event, bytesPerSecond, ...) end

---Inside a handler, before any Wait: tells whoever raised the event not to go on.
function CancelEvent() end

---Asks the server and waits for what the handler of RegisterServerCallback returns: `local price = TriggerServerCallback('shop:price', 'rope')`. nil after 15 seconds or if nobody answers. Use it in a thread or handler.
---@param name string
---@param ... any
---@return any # values
function TriggerServerCallback(name, ...) end

---Answers TriggerClientCallback(id, name, ...) of the server: handler(...) may wait, and what it returns goes back.
---@param name string
---@param handler function
function RegisterClientCallback(name, handler) end

---Adds /name in this player's chat box and name in their console (F8). handler(source, args, text): source is 0, args the list of words, text the whole line. It hides a command of the server with the same name.
---@param name string
---@param handler function
function RegisterCommand(name, handler) end

---Runs the command when the key goes down. device is 'keyboard'. With a command '+name' it runs at the press and '-name' at the release. Never while the player types. Players see the keys with /keys or in the pocket book's settings, and can pick others.
---@param command any
---@param description any
---@param device any
---@param key any
function RegisterKeyMapping(command, description, device, key) end

---The key the command is on for this player, such as 'E', to show it in a hint. nil if no script called RegisterKeyMapping for it.
---@param command any
---@return string # text
function GetKeyMapping(command) end

---Does what typing /text would do: a command of this side, or else one of the server.
---@param text string
---@return boolean # boolean
function ExecuteCommand(text) end

---Writes a line to this player's console (F8) and their gothamrp.log. ^1 to ^9 in the text change its colour: ^1 red, ^2 green, ^3 yellow, ^4 blue, ^5 light blue, ^6 purple, ^7 normal, ^8 orange, ^9 grey.
---@param ... any
function print(...) end

---Name of the resource this script belongs to.
---@return string # text
function GetCurrentResourceName() end

---Inside an export: the resource that called it. nil elsewhere.
---@return string # text
function GetInvokingResource() end

---A setting the server shares with players' scripts: setr NAME VALUE in server.cfg, or SetConvarReplicated.
---@param name string
---@param otherwise any
---@return string # text
function GetConvar(name, otherwise) end

---The same as a number.
---@param name string
---@param otherwise any
---@return number # number
function GetConvarNumber(name, otherwise) end

---Keeps a number, text, boolean or table on the player's PC, for this resource on this server, 64 KB in all: the place of a HUD, a volume. nil removes it. The player can read and change the file, so nothing that counts belongs here.
---@param name string
---@param value any
function SetResourceKvp(name, value) end

---Reads it, also after the game was closed. nil if nothing is there.
---@param name string
---@return any # value
function GetResourceKvp(name) end

---Removes it.
---@param name string
function DeleteResourceKvp(name) end

---Reads a file named in client_files of batmanifest.lua. nil if it is not there. LoadResourceFile(resource, path) reads one of another resource.
---@param path string
---@return string # text
function LoadResourceFile(path) end

---Runs another Lua file of this resource once and gives what it returns: `require 'modules.shop'` is modules/shop.lua, which client_files names.
---@param module any
---@return any # value
function require(module) end

---"started" or "missing", for the client side of resources.
---@param name string
---@return string # text
function GetResourceState(name) end

---true on the server, false here: for shared scripts.
---@return boolean # boolean
function IsDuplicityVersion() end

---This player's number, the same as on the server.
---@return number # number
function PlayerId() end

---The same number back; here so that scripts from elsewhere work.
---@param id integer|integer[]
---@return number # number
function GetPlayerServerId(id) end

---The name of a player in the city, or nil.
---@param id integer|integer[]
---@return string # text
function GetPlayerName(id) end

---The numbers of all players in the city, this one included.
---@return table[] # list
function GetPlayers() end

---Writes on the screen for one frame. x and y from 0 (left, top) to 1, size as a part of the screen's height (0.03), align 'left', 'center' or 'right', font 'body', 'title', 'caption' or 'type'.
---@param text string
---@param x number
---@param y number
---@param size? number
---@param color? any
---@param align? any
---@param font? any
function DrawText(text, x, y, size, color, align, font) end

---Draws a PNG picture of this resource for one frame: `DrawImage('img/badge.png', 0.9, 0.05, 0.05)`. client_files names it; '@other/img/badge.png' is one of another resource. Without a height it keeps its shape. color tints it, 0xFFFFFF80 is half see-through. Up to 2048 x 2048 points, not interlaced. Large pictures belong into a page.
---@param file any
---@param x number
---@param y number
---@param width number
---@param height? number
---@param color? any
---@param degrees? any
function DrawImage(file, x, y, width, height, color, degrees) end

---The size of such a picture in points.
---@param file any
---@return any # width
---@return any # height
function GetImageSize(file) end

---Fills a box for one frame; x and y are its top left corner, all from 0 to 1.
---@param x number
---@param y number
---@param width number
---@param height number
---@param color any
---@param rounding? number
function DrawRect(x, y, width, height, color, rounding) end

---Draws the outline of a box for one frame; thickness in pixels at 1080p.
---@param x number
---@param y number
---@param width number
---@param height number
---@param color any
---@param thickness? number
---@param rounding? number
function DrawBox(x, y, width, height, color, thickness, rounding) end

---Draws a line on the screen for one frame.
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param color any
---@param thickness? number
function DrawLine2D(x1, y1, x2, y2, color, thickness) end

---Draws a disc on the screen, or a ring with a thickness, for one frame. radius as a part of the screen's height.
---@param x number
---@param y number
---@param radius? number
---@param color any
---@param thickness? number
function DrawCircle2D(x, y, radius, color, thickness) end

---Draws a part of a ring for one frame, for round bars: from and to from 0 (top) to 1 (all the way round).
---@param x number
---@param y number
---@param radius? number
---@param from? integer
---@param to number
---@param color any
---@param thickness? number
function DrawArc(x, y, radius, from, to, color, thickness) end

---Draws a line between two places in the city for one frame. Walls don't hide it.
---@param from? integer
---@param to number
---@param color any
---@param thickness? number
function DrawLine(from, to, color, thickness) end

---Writes at a place in the city for one frame, always readable. Walls don't hide it.
---@param position any
---@param text string
---@param size? number
---@param color? any
function DrawText3D(position, text, size, color) end

---Draws a ring on the ground for one frame.
---@param position any
---@param radius? number
---@param color any
---@param thickness? number
function DrawMarker3D(position, radius, color, thickness) end

---How wide DrawText will be, from 0 to 1. A close guess before the text was drawn once.
---@param text string
---@param size? number
---@param font? any
---@return number # number
function GetTextWidth(text, size, font) end

---Sends data to this resource's page, as its 'message' event.
---@param data? string
---@return boolean # boolean
function SendNUIMessage(data) end

---Gives the page keyboard and mouse, or takes them back.
---@param focus any
---@param cursor any
function SetNuiFocus(focus, cursor) end

---With true the game gets the input too while the page has it.
---@param keep any
function SetNuiFocusKeepInput(keep) end

---Whether any page has the keyboard or the mouse.
---@return boolean # boolean
function IsNuiFocused() end

---Which page lies on top: -1000 to 1000, normally 0. Put a HUD at -1, so menus cover it.
---@param z any
function SetNuiZindex(z) end

---Shows a page of this resource, like 'ui/news.html' from files, on the video screens around the city and on televisions. nil gives them back. EXPERIMENTAL: not tried in the game yet.
---@param page any
function ShowPageOnCityScreens(page) end

---handler(data, cb) runs when the page calls fetch('https://RESOURCE/name', ...). Call cb(answer) within 15 seconds. It is asked before a server callback with the same name.
---@param name string
---@param handler function
function RegisterNUICallback(name, handler) end

---handler(bag, key, value) after a state changed. key and bag may be nil for all. Bags are 'global', 'player:ID' and 'entity:NUMBER'.
---@param key any
---@param bag any
---@param handler function
---@return number # number
function AddStateBagChangeHandler(key, bag, handler) end

---Takes it back.
---@param number any
function RemoveStateBagChangeHandler(number) end

---Moves the player to a place in the world.
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean done
function SetPlayerCoords(position, heading) end

---Asks the player's game where the character is at this moment.
---@return vector3? position
---@return number? heading
function GetPlayerCoordsNow() end

---Turns the player and the camera behind them.
---@param heading number degrees
---@return boolean done
function SetPlayerHeading(heading) end

---Holds the player where they are, or lets them go.
---@param frozen boolean boolean
---@return boolean done
function FreezePlayer(frozen) end

---Takes away or gives back control of the character; the camera can stay free.
---@param enabled boolean boolean
---@param keepCamera? boolean boolean
---@return boolean done
function SetPlayerControl(enabled, keepCamera) end

---Makes the player immune to damage from their own game.
---@param invincible boolean boolean
---@return boolean done
function SetPlayerInvincible(invincible) end

---Reads the character's health in the player's game.
---@return integer? health
---@return integer? maxHealth
function GetPlayerHealth() end

---Sets the character's health, from 1 up.
---@param health integer number
---@param maxHealth? integer number
---@return boolean done
function SetPlayerHealth(health, maxHealth) end

---Hurts the player through the game's own damage, with its reaction.
---@param amount integer number
---@return boolean done
function DamagePlayer(amount) end

---Knocks the player out. The game may show its own retry screen.
---@return boolean done
function KillPlayer() end

---Hides or shows the character on the player's own screen.
---@param visible boolean boolean
---@return boolean done
function SetPlayerVisible(visible) end

---Makes the character walk and run slower or faster, 0.1 to 5 (1 = normal).
---@param scale number number
---@return boolean done
function SetPlayerSpeedScale(scale) end

---Pushes the player; an upward push throws them into the air.
---@param velocity vector3 vector3, metres/s
---@return boolean done
function SetPlayerVelocity(velocity) end

---Makes the character fall limp for a while; 0 gets them up.
---@param seconds number seconds
---@return boolean done
function SetPlayerRagdoll(seconds) end

---Plays a loaded animation once or in a loop; GetPlayerAnims lists names such as Set:Anim.
---@param anim string text
---@param loop? boolean boolean
---@param speed? number number
---@return boolean done
function PlayPlayerAnim(anim, loop, speed) end

---Ends the animation started by PlayPlayerAnim.
---@return boolean done
function StopPlayerAnim() end

---Gives or takes an ability, or all of them. Names and what is off at first: scripting.md, Batman's abilities.
---@param ability string text
---@param enabled boolean boolean
---@return boolean done
function SetPlayerAbility(ability, enabled) end

---Tells how the character moves right now: walking, falling, none and so on.
---@return string? movement
---@return number? speed
---@return boolean? inVehicle
---@return boolean? ragdoll
---@return boolean? dead
function GetPlayerState() end

---Changes how hard gravity pulls on the player when falling, 0 to 5 (1 = normal).
---@param scale number number
---@return boolean done
function SetPlayerGravity(scale) end

---Makes jumps lower or higher, 0 to 10 (1 = normal). Free jumps are rare here.
---@param scale number number
---@return boolean done
function SetPlayerJumpHeight(scale) end

---Lists loaded animations whose Set:Anim name contains a text, one per line, as many as fit.
---@param filter? string text
---@return string? names
function GetPlayerAnims(filter) end

---Tells what the middle of the player's screen points at.
---@param range? number metres
---@return boolean? hit
---@return vector3? position
---@return string? what
function GetPlayerAim(range) end

---Makes the character smaller or bigger on their own screen, 0.5 to 2, with the space they take up.
---@param scale number number
---@return boolean done
function SetPlayerScale(scale) end

---Tells the size set with SetPlayerScale; 1 is the usual size.
---@return number? scale
function GetPlayerScale() end

---Gives the game's own armour against blows or bullets: hits of the game's people take it away before the health.
---@param kind string text
---@param amount integer number
---@param most? integer number
---@return boolean done
function SetPlayerArmour(kind, amount, most) end

---Reads the armour against blows and against bullets, and the most of each.
---@return integer? blows
---@return integer? bullets
---@return integer? mostBlows
---@return integer? mostBullets
function GetPlayerArmour() end

---Makes the character turn their head to a place.
---@param position vector3 vector3
---@return boolean done
function PlayerLookAt(position) end

---Ends PlayerLookAt.
---@return boolean done
function PlayerStopLooking() end

---Tells where a player's body is on this screen; not found if they are too far to be shown.
---@param target integer id
---@return boolean? found
---@return vector3? position
---@return number? heading
---@return number? speed
function GetPlayerPosition(target) end

---Tells whether another player's body was drawn on this screen just now.
---@param target integer id
---@return boolean? visible
function IsPlayerVisible(target) end

---Lists the other players shown within a range, nearest first, as ids with commas between them.
---@param range? number metres
---@return string? ids
function GetPlayersNearby(range) end

---Tells foot, crouch, air, glide, grapple, climb, perch, fight, vehicle, scene or down, and the velocity.
---@return string? state
---@return vector3? velocity
---@return number? speed
---@return boolean? crouched
function GetPlayerMovement() end

---Makes the player take a blow from another player, 0 = nobody. Always leaves 1 health; use SetPlayerDowned to knock out.
---@param attacker integer id
---@param damage integer number
---@param heavy? boolean boolean
---@return integer? health
function HitPlayer(attacker, damage, heavy) end

---The player takes a bullet from another one, 0 = nobody. They flinch now and then. Always leaves 1 health.
---@param attacker integer id
---@param damage integer number
---@return integer? health
function ShootPlayer(attacker, damage) end

---Slows down or speeds up this player's whole game, 0.1 to 4 (1 = normal).
---@param speed number number
---@return boolean done
function SetGameSpeed(speed) end

---Shows or removes the game's own thugs and cars around the player.
---@param enabled boolean boolean
---@return boolean done
function SetCrowdEnabled(enabled) end

---Changes gravity for loose things and people, 0 to 5 (1 = normal).
---@param scale number number
---@return boolean done
function SetWorldGravity(scale) end

---Tells what a straight line hits first; target is player 3, npc 2, object 5, vehicle, person or world.
---@param from vector3 vector3
---@param to vector3 vector3
---@return boolean? hit
---@return vector3? position
---@return vector3? normal
---@return string? what
---@return string? target
function Raycast(from, to) end

---Finds the ground below a place that is loaded.
---@param position vector3 vector3
---@return boolean? found
---@return vector3? ground
function GetGroundZ(position) end

---Tells whether the city at a place is loaded, so somebody can stand there.
---@param position vector3 vector3
---@return boolean? loaded
function IsAreaLoaded(position) end

---Sets how much it rains: 0 is dry, 1 the game's own rain, 3 three times that.
---@param amount number number
---@return boolean done
function SetRain(amount) end

---Makes lightning flash over the city, where the player looks or at a heading.
---@param strength? number number
---@param heading? number degrees
---@return boolean done
function LightningStrike(strength, heading) end

---Tells the game's own name of the part of the map the player is in.
---@return string? area
function GetAreaName() end

---Stops or allows the lightning the game makes by itself.
---@param enabled boolean boolean
---@return boolean done
function SetLightningEnabled(enabled) end

---Shows an explosion with sound and shake; with damage it hurts what is in the radius.
---@param position vector3 vector3
---@param damage? integer number
---@param radius? number metres
---@return boolean done
function CreateExplosion(position, damage, radius) end

---Makes lightning strike at a place.
---@param position vector3 vector3
---@return boolean done
function LightningStrikeAt(position) end

---Tells whether rain falls on a place near the player, out of cover.
---@param position vector3 vector3
---@return boolean? raining
function IsRaining(position) end

---Lists doors near the player, one per line: x y z in metres, locked or unlocked, usable or off, opens or fixed.
---@param range? number metres
---@return string? doors
function ListDoors(range) end

---Locks or unlocks the door at a place; one that isn't loaded follows when it is.
---@param door vector3 vector3
---@param locked boolean boolean
---@return boolean? found
function SetDoorLocked(door, locked) end

---Decides whether the player is offered the door at a place at all.
---@param door vector3 vector3
---@param usable boolean boolean
---@return boolean? found
function SetDoorUsable(door, usable) end

---Swings a door open or shut; only those ListDoors calls opens can.
---@param door vector3 vector3
---@param open boolean boolean
---@return boolean? found
function SetDoorOpen(door, open) end

---Gives every door back the way the game had it.
---@return boolean done
function ResetDoors() end

---Fades the screen to black or another colour and keeps it there.
---@param seconds? number seconds
---@param color? integer 0xRRGGBBAA
---@return boolean done
function FadeScreenOut(seconds, color) end

---Brings the picture back after FadeScreenOut.
---@param seconds? number seconds
---@return boolean done
function FadeScreenIn(seconds) end

---Shakes the camera, strength 0 to 1.
---@param strength number number
---@param seconds? number seconds
---@return boolean done
function ShakeCamera(strength, seconds) end

---Changes how wide the camera looks, 10 to 150 degrees; 0 gives it back to the game.
---@param degrees number number
---@param seconds? number seconds
---@return boolean done
function SetCameraFov(degrees, seconds) end

---Puts the camera at a place looking at another; calling it again glides there.
---@param position vector3 vector3
---@param lookAt vector3 vector3
---@param degrees? number number
---@param blend? number seconds
---@return boolean done
function SetCamera(position, lookAt, degrees, blend) end

---Gives the camera back to the player.
---@param blend? number seconds
---@return boolean done
function ReleaseCamera(blend) end

---Follows another player who is close enough to be shown; 0 goes back.
---@param target integer id
---@return boolean done
function SpectatePlayer(target) end

---Tells where the camera is and which way it looks.
---@return vector3? position
---@return vector3? direction
---@return number? degrees
function GetCamera() end

---Lays a colour over the picture; its last two digits say how strongly. 0 removes it.
---@param color integer 0xRRGGBBAA
---@param seconds? number seconds
---@return boolean done
function SetScreenTint(color, seconds) end

---Switches an effect of the game on or off: sway (the drunken camera of the fear gas), detective or flash (once).
---@param effect string text
---@param on? boolean boolean
---@return boolean done
function SetScreenEffect(effect, on) end

---Slides cinema bars in or out at the top and bottom. Our HUD hides while they are in.
---@param on boolean boolean
---@return boolean done
function SetLetterbox(on) end

---Tells where the camera is, its angles (pitch above 0 is up) and how wide it sees.
---@return vector3? position
---@return number? heading
---@return number? pitch
---@return number? degrees
---@return vector3? direction
function GetCameraView() end

---Tells what is in the middle of the screen: player, npc, object, vehicle, person, world or nothing.
---@param distance? number metres
---@return boolean? hit
---@return vector3? position
---@return string? kind
---@return integer? id
---@return vector3? normal
function RaycastFromCamera(distance) end

---Tells where a place is on the screen, from 0 to 1; walls are not looked at.
---@param position vector3 vector3
---@return boolean? onScreen
---@return number? x
---@return number? y
---@return number? distance
function WorldToScreen(position) end

---Tells the size of the game's picture in pixels.
---@return integer? width
---@return integer? height
function GetScreenSize() end

---Tells how long the last frame took and how many there are in a second.
---@return number? seconds
---@return number? perSecond
function GetFrameTime() end

---Shows a short message at the top of the screen.
---@param text string text
---@param color? integer 0xRRGGBBAA
---@return boolean done
function ShowNotification(text, color) end

---Shows a hint such as "Press [E] to open"; without a time it stays until HideHelpText.
---@param text string text
---@param seconds? number seconds
---@return boolean done
function ShowHelpText(text, seconds) end

---Takes the hint away.
---@return boolean done
function HideHelpText() end

---Shows a line of speech at the bottom of the screen.
---@param text string text
---@param seconds? number seconds
---@param speaker? string text
---@return boolean done
function ShowSubtitle(text, seconds, speaker) end

---Shows a big title across the screen for a few seconds.
---@param title string text
---@param subtitle? string text
---@return boolean done
function ShowTitle(title, subtitle) end

---Runs a progress bar and answers at its end; false if the player gave up.
---@param label string text
---@param seconds number seconds
---@param canCancel? boolean boolean
---@return boolean? finished
function ShowProgress(label, seconds, canCancel) end

---Ends the progress bar early.
---@return boolean done
function StopProgress() end

---Opens a list, one option per line (a tab sets a price apart), and answers with the chosen line, 0 if closed.
---@param title string text
---@param options string|string[] text
---@param description? string text
---@return integer? choice
function ShowMenu(title, options, description) end

---Closes the open menu, question or text box as if the player had.
---@return boolean done
function CloseMenu() end

---Asks the player to type something.
---@param title string text
---@param default? string text
---@param maxLength? integer number
---@return string? text
---@return boolean? ok
function ShowInput(title, default, maxLength) end

---Asks a yes or no question; with seconds, no answer in time is a no.
---@param title string text
---@param text? string text
---@param yes? string text
---@param no? string text
---@param seconds? number seconds
---@return boolean? accepted
function ShowConfirm(title, text, yes, no, seconds) end

---Hangs a text in the world, shown when the player is near.
---@param position vector3 vector3
---@param text string text
---@param color? integer 0xRRGGBBAA
---@param range? number metres
---@return integer? label
function AddLabel(position, text, color, range) end

---Draws a circle on the ground and sends markerEnter and markerLeave events.
---@param position vector3 vector3
---@param radius number metres
---@param color? integer 0xRRGGBBAA
---@param range? number metres
---@return integer? marker
function AddMarker(position, radius, color, range) end

---Shows a place with its distance on screen from anywhere.
---@param position vector3 vector3
---@param text string text
---@param color? integer 0xRRGGBBAA
---@return integer? blip
function AddBlip(position, text, color) end

---Changes the text of a label, marker or blip.
---@param item integer handle
---@param text string text
---@return boolean done
function SetMarkerText(item, text) end

---Moves a label, marker or blip.
---@param item integer handle
---@param position vector3 vector3
---@return boolean done
function MoveMarker(item, position) end

---Removes a label, marker or blip; 0 removes all of them.
---@param item integer handle
---@return boolean done
function RemoveMarker(item) end

---Hides or shows our HUD (money, job, names); what scripts put on screen stays.
---@param visible boolean boolean
---@return boolean done
function SetHudVisible(visible) end

---Hides or shows the game's own HUD.
---@param visible boolean boolean
---@return boolean done
function SetGameHudVisible(visible) end

---Keeps a text on screen at x and y from 0 (left, top) to 1 (right, bottom); no text removes it.
---@param slot string text
---@param text? string text
---@param x? number number
---@param y? number number
---@param color? integer 0xRRGGBBAA
---@param size? number number
---@return boolean done
function SetHudText(slot, text, x, y, color, size) end

---Keeps a small bar such as hunger on screen, value 0 to 1; no value removes it.
---@param slot string text
---@param value? number number
---@param label? string text
---@param color? integer 0xRRGGBBAA
---@return boolean done
function SetHudBar(slot, value, label, color) end

---Shows a clock running down; 0 removes it. Sends countdownEnd.
---@param seconds number seconds
---@param label? string text
---@return boolean done
function ShowCountdown(seconds, label) end

---Shows what a player says above their head here; 0 is the player themselves.
---@param target integer id
---@param text string text
---@param seconds? number seconds
---@return boolean done
function ShowPlayerSpeech(target, text, seconds) end

---Puts a small line above another player's name, such as a rank; without a text it goes.
---@param target integer id
---@param text? string text
---@return boolean done
function SetPlayerPlate(target, text) end

---Hides or shows the name above another player, for masks.
---@param target integer id
---@param visible boolean boolean
---@return boolean done
function SetPlayerPlateVisible(target, visible) end

---Tells which key the player uses for an action of RegisterKey; empty if there is none.
---@param action string text
---@return string? key
function GetRegisteredKey(action) end

---Tells the voice mode (empty = off), how far it carries (0 = radio), and whom the player hears, one id per line.
---@return string? mode
---@return boolean? talking
---@return number? metres
---@return boolean? muted
---@return string? speaking
function GetVoiceState() end

---Makes one person's voice quieter or louder for this player, 0 to 2; 1 is normal again. Ends when either leaves.
---@param player integer number
---@param volume number number
---@return boolean done
function SetPlayerVoiceVolume(player, volume) end

---Asks the player to move to another server, always showing its address, and takes them there on a yes.
---@param address string text
---@param name? string text
---@param text? string text
---@param seconds? number seconds
---@return boolean? accepted
function OfferServer(address, name, text, seconds) end

---Reports a key such as E, F6 or MOUSE4 with keyPressed. The player may pick another; [key:ACTION] in a text shows it.
---@param action string text
---@param key string text
---@param alsoUp? boolean boolean
---@param about? string text
---@return boolean done
function RegisterKey(action, key, alsoUp, about) end

---Stops reporting a key.
---@param action string text
---@return boolean done
function UnregisterKey(action) end

---Tells whether the player holds a key right now; never while they are typing.
---@param key string text
---@return boolean? down
function IsKeyDown(key) end

---Tells whether a key went down in this frame. Ask every frame; the first answer is always no.
---@param key string text
---@return boolean? pressed
function IsKeyPressed(key) end

---Tells how far the mouse and its wheel moved in this frame; nothing while a menu or page has it.
---@return number? x
---@return number? y
---@return number? wheel
function GetMouseMove() end

---Stops move, look, buttons, attack or all for a fifth of a second; call it every frame to go on.
---@param action string text
---@return boolean done
function BlockAction(action) end

---Gives a blip a picture such as car, bank or skull (ListIcons names them); without one it is a diamond again.
---@param blip integer handle
---@param icon? string text
---@return boolean done
function SetBlipIcon(blip, icon) end

---Changes the colour, size (0.3 to 4, 1 = normal) and opacity (0 to 1) of a blip, label, marker or shape.
---@param item integer handle
---@param color? integer 0xRRGGBBAA
---@param size? number number
---@param opacity? number number
---@return boolean done
function SetMarkerStyle(item, color, size, opacity) end

---Makes a blip, label, marker or shape pulse, or stops that.
---@param item integer handle
---@param flashing boolean boolean
---@return boolean done
function SetMarkerFlashing(item, flashing) end

---Shows a blip only when the player is this near; without a range, from anywhere.
---@param blip integer handle
---@param range? number metres
---@return boolean done
function SetBlipRange(blip, range) end

---Shows a blip on the screen, on the compass, or both.
---@param blip integer handle
---@param where string text
---@return boolean done
function SetBlipDisplay(blip, where) end

---Draws a ring round a blip that is filled from 0 to 1, for a capture or a hack; no value removes it.
---@param blip integer handle
---@param value? number number
---@return boolean done
function SetBlipProgress(blip, value) end

---Hides or shows one blip, label, marker, shape or prompt without removing it.
---@param item integer handle
---@param visible boolean boolean
---@return boolean done
function SetMarkerVisible(item, visible) end

---Puts a blip or marker into a group with a name of your choice, for SetCategoryVisible.
---@param item integer handle
---@param category? string text
---@return boolean done
function SetMarkerCategory(item, category) end

---Hides or shows everything in a group at once, such as all shops.
---@param category string text
---@param visible boolean boolean
---@return boolean done
function SetCategoryVisible(category, visible) end

---Makes a blip, marker or prompt move along with a player (0 = this one), npc or object; kind none lets it go.
---@param item integer handle
---@param kind string text
---@param target? integer number
---@param offset? vector3 vector3
---@return boolean done
function AttachMarker(item, kind, target, offset) end

---Guides the player straight to a place with an arrow and the distance, until 5 metres from it (or clearAt).
---@param position vector3 vector3
---@param text? string text
---@param color? integer 0xRRGGBBAA
---@param clearAt? number metres
---@return boolean done
function SetRoute(position, text, color, clearAt) end

---Ends the guide of SetRoute.
---@return boolean done
function ClearRoute() end

---Tells where the guide of SetRoute leads and how far it still is.
---@return boolean? active
---@return vector3? position
---@return number? distance
function GetRoute() end

---Draws a cylinder, ring, arrow, chevron, beam (of light), box, cone or sphere in the world; it shows through walls.
---@param position vector3 vector3
---@param shape string text
---@param radius? number metres
---@param height? number metres
---@param color? integer 0xRRGGBBAA
---@param range? number metres
---@return integer? shape
function AddShape(position, shape, radius, height, color, range) end

---Lets a shape float up and down, turn, face the camera, or point in a direction.
---@param shape integer handle
---@param bob? boolean boolean
---@param spin? boolean boolean
---@param faceCamera? boolean boolean
---@param heading? number degrees
---@return boolean done
function SetShapeMotion(shape, bob, spin, faceCamera, heading) end

---Hangs a key with a text in the world; the nearest one in range sends promptUsed when pressed, or held that long.
---@param position vector3 vector3
---@param key string text
---@param text string text
---@param range? number metres
---@param hold? number seconds
---@return integer? prompt
function AddPrompt(position, key, text, range, hold) end

---Keeps a bar such as health above a player, npc or object, value 0 to 1; no value removes it.
---@param kind string text
---@param target integer number
---@param value? number number
---@param color? integer 0xRRGGBBAA
---@return boolean done
function SetHeadBar(kind, target, value, color) end

---Keeps a badge such as shield, mic or skull above a player, npc or object; no icon removes it.
---@param kind string text
---@param target integer number
---@param icon? string text
---@param color? integer 0xRRGGBBAA
---@return boolean done
function SetHeadIcon(kind, target, icon, color) end

---Lists the pictures that blips, lists, badges and messages can use, one per line.
---@return string? names
function ListIcons() end

---Colours the name above another player and their point on the compass, for teams; without a colour it is as before.
---@param target integer id
---@param color? integer 0xRRGGBBAA
---@return boolean done
function SetPlayerNameColor(target, color) end

---Shows names above heads only within this distance, never farther than the player set; without a range, as they set it.
---@param range? number metres
---@return boolean done
function SetNameRange(range) end

---Opens a list with icons, lists inside lists, ticks, sliders and choices; choice 0 if closed. See scripting.md.
---@param title string text
---@param options string|string[] text
---@param description? string text
---@param selected? integer number
---@param more? string|string[] text
---@return integer? choice
---@return string? values
function ShowList(title, options, description, selected, more) end

---Rewrites one line of the open ShowList without closing it.
---@param line integer number
---@param option string text
---@return boolean done
function UpdateListRow(line, option) end

---Asks for several things at once, one field per line, and answers one line per field. See scripting.md.
---@param title string text
---@param fields string|string[] text
---@param description? string text
---@param button? string text
---@return string? values
---@return boolean? ok
function ShowForm(title, fields, description, button) end

---Lets somebody talk to the player, typed out, with up to 12 answers to pick from; 0 if the player walks away.
---@param speaker string text
---@param text string text
---@param answers? string|string[] text
---@param icon? string text
---@return integer? choice
function ShowDialogue(speaker, text, answers, icon) end

---Shows a letter, telegram, newspaper or note to read, and answers when it is put away.
---@param title string text
---@param text string text
---@param signature? string text
---@param look? string text
---@return boolean? read
function ShowLetter(title, text, signature, look) end

---Lets the player mix a colour.
---@param title string text
---@param color? integer 0xRRGGBBAA
---@return integer? color
---@return boolean? ok
function ShowColorPicker(title, color) end

---Shows a table such as a scoreboard until HideBoard: one row per line, tabs between the cells. See scripting.md.
---@param title string text
---@param columns string text
---@param rows? string|string[] text
---@param more? string|string[] text
---@param footer? string text
---@return boolean done
function ShowBoard(title, columns, rows, more, footer) end

---Takes the table of ShowBoard away.
---@return boolean done
function HideBoard() end

---Tells which window of a script is open: menu, input, confirm, list, form, dialogue, letter, colour, cursor, or nothing.
---@return string? window
function GetOpenWindow() end

---Shows a paper slip with a picture, a heading and several lines at the right for a few seconds.
---@param title string text
---@param text? string text
---@param icon? string text
---@param color? integer 0xRRGGBBAA
---@param seconds? number seconds
---@return boolean done
function ShowFeed(title, text, icon, color, seconds) end

---Keeps a job with a heading, lines and a progress bar from 0 to 1 at the right; no title removes it.
---@param slot string text
---@param title? string text
---@param text? string text
---@param value? number number
---@param icon? string text
---@return boolean done
function SetTask(slot, title, text, value, icon) end

---Shows what keys do at the bottom, one per line: key, tab, text, tab, controller button; nothing removes the row.
---@param keys? string|string[] text
---@return boolean done
function ShowKeyRow(keys) end

---Shows a big message across the screen that looks like info, success, fail or alert.
---@param title string text
---@param text? string text
---@param look? string text
---@param seconds? number seconds
---@return boolean done
function ShowBigMessage(title, text, look, seconds) end

---Lights up the edges of the screen, red if you don't say, at most three times a second.
---@param color? integer 0xRRGGBBAA
---@param seconds? number seconds
---@param times? integer number
---@return boolean done
function FlashScreenEdge(color, seconds, times) end

---Keeps the edges of the screen coloured, for danger or low health; 0 ends it.
---@param strength number number
---@param color? integer 0xRRGGBBAA
---@return boolean done
function SetScreenEdge(strength, color) end

---Says a line of speech after the ones before it are over.
---@param text string text
---@param seconds? number seconds
---@param speaker? string text
---@return boolean done
function QueueSubtitle(text, seconds, speaker) end

---Ends the line of speech on screen and all that wait.
---@return boolean done
function ClearSubtitles() end

---Types a text on the screen letter by letter, such as a place and a date, and keeps it for some seconds.
---@param text string text
---@param seconds? number seconds
---@param x? number number
---@param y? number number
---@param size? number number
---@return boolean done
function ShowTypedText(text, seconds, x, y, size) end

---Keeps a round gauge with a picture on screen at x and y from 0 to 1, value 0 to 1; no value removes it.
---@param slot string text
---@param value? number number
---@param icon? string text
---@param color? integer 0xRRGGBBAA
---@param x? number number
---@param y? number number
---@param size? number number
---@return boolean done
function SetHudRing(slot, value, icon, color, x, y, size) end

---Like ShowProgress, but a circle in the middle of the screen; StopProgress ends it too.
---@param label string text
---@param seconds number seconds
---@param canCancel? boolean boolean
---@return boolean? finished
function ShowProgressCircle(label, seconds, canCancel) end

---Tests the player: press the key while the hand is in the marked part (zone 0.03 to 0.6 of the circle), for each round.
---@param zone? number number
---@param turn? number seconds
---@param rounds? integer number
---@param key? string text
---@param label? string text
---@return boolean? passed
---@return integer? hits
function ShowSkillCheck(zone, turn, rounds, key, label) end

---Tests the player: press the key about so many times before the time is up; it slowly runs back.
---@param seconds number seconds
---@param presses? integer number
---@param key? string text
---@param label? string text
---@return boolean? passed
---@return integer? presses
function ShowKeyMash(seconds, presses, key, label) end

---Hides or shows one part of our HUD: money (with job and wanted level), compass, names, chat, voice or car.
---@param part string text
---@param visible boolean boolean
---@return boolean done
function SetHudPartVisible(part, visible) end

---Shows a message in the game's own style, where it announces objectives; plain Latin letters only.
---@param title string text
---@param text? string text
---@param seconds? number seconds
---@return boolean done
function ShowGameMessage(title, text, seconds) end

---Shows a short warning in the game's own style, like the one for low armour in the Batmobile; plain Latin letters only.
---@param text string text
---@return boolean done
function ShowGameWarning(text) end

---Tells whether the player is in the game's pause menu.
---@return boolean? open
function IsPauseMenuOpen() end

---Keeps the game's pause menu and mission wheel from opening, during a race or scene; our own menus still open.
---@param blocked boolean boolean
---@return boolean done
function SetPauseMenuBlocked(blocked) end

---Tells how long a key has been held, 0 if it isn't. Ask every frame; counting starts with the first question.
---@param key string text
---@return number? seconds
function GetKeyHeldTime(key) end

---Tells whether a controller button is held: A, B, X, Y, LB, RB, LT, RT, L3, R3, START, BACK, UP, DOWN, LEFT or RIGHT.
---@param button string text
---@return boolean? down
function IsPadDown(button) end

---Tells how far the controller's sticks are pushed, -1 to 1; up and right are above 0.
---@return number? leftX
---@return number? leftY
---@return number? rightX
---@return number? rightY
function GetPadSticks() end

---Tells whether the player used a controller last, to name the right buttons.
---@return boolean? pad
function IsUsingPad() end

---Tells which way the player wants to walk, with keys or stick, -1 to 1, also when the character can't move.
---@return number? right
---@return number? forward
function GetMoveInput() end

---Makes the controller rumble, strength 0 to 1, up to 5 seconds; right sets the lighter motor apart.
---@param seconds number seconds
---@param strength? number number
---@param right? number number
---@return boolean done
function ShakeController(seconds, strength, right) end

---Shows the mouse pointer and keeps mouse and keys from the game, for a screen your script draws; ESC ends it too.
---@param visible boolean boolean
---@return boolean done
function SetCursorVisible(visible) end

---Tells where the pointer of SetCursorVisible is, 0 to 1, and which mouse buttons are down.
---@return boolean? visible
---@return number? x
---@return number? y
---@return boolean? left
---@return boolean? right
function GetCursor() end

---Puts a person in this player's game, standing still, and returns their number.
---@param position vector3 vector3
---@param heading? number degrees
---@param look? string text
---@return integer? npc
function CreateNpc(position, heading, look) end

---Removes a person made by CreateNpc.
---@param npc integer handle
---@return boolean done
function DeleteNpc(npc) end

---Removes every person scripts made in this player's game.
---@return boolean done
function DeleteAllNpcs() end

---Moves a person to another place at once.
---@param npc integer handle
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean done
function SetNpcCoords(npc, position, heading) end

---Tells where a person is.
---@param npc integer handle
---@return vector3? position
---@return number? heading
function GetNpcCoords(npc) end

---Walks a person in a straight line to a place and answers when they are there or stuck.
---@param npc integer handle
---@param position vector3 vector3
---@param run? boolean boolean
---@param timeout? number seconds
---@return boolean? arrived
function NpcWalkTo(npc, position, run, timeout) end

---Makes a walking person stand still.
---@param npc integer handle
---@return boolean done
function NpcStop(npc) end

---Turns a person to the player, once or all the time.
---@param npc integer handle
---@param keep? boolean boolean
---@return boolean done
function NpcFacePlayer(npc, keep) end

---Turns a person.
---@param npc integer handle
---@param heading number degrees
---@return boolean done
function SetNpcHeading(npc, heading) end

---Hides or shows a person.
---@param npc integer handle
---@param visible boolean boolean
---@return boolean done
function SetNpcVisible(npc, visible) end

---Decides whether the player bumps into a person or walks through them.
---@param npc integer handle
---@param solid boolean boolean
---@return boolean done
function SetNpcSolid(npc, solid) end

---Decides whether a person can be hurt. New people can't be.
---@param npc integer handle
---@param invincible boolean boolean
---@return boolean done
function SetNpcInvincible(npc, invincible) end

---Gives a person the game's own thug behaviour, so they attack, or takes it away.
---@param npc integer handle
---@param hostile boolean boolean
---@return boolean done
function SetNpcHostile(npc, hostile) end

---Makes a person fall limp for a while; 0 gets them up, below 0 leaves them down.
---@param npc integer handle
---@param seconds number seconds
---@return boolean done
function SetNpcRagdoll(npc, seconds) end

---Plays an animation the game has loaded for this person.
---@param npc integer handle
---@param anim string text
---@param loop? boolean boolean
---@param speed? number number
---@return boolean done
function PlayNpcAnim(npc, anim, loop, speed) end

---Ends the animation started by PlayNpcAnim.
---@param npc integer handle
---@return boolean done
function StopNpcAnim(npc) end

---Shows a name above a person, or takes it away.
---@param npc integer handle
---@param name? string text
---@return boolean done
function SetNpcName(npc, name) end

---Shows what a person says above their head for a while.
---@param npc integer handle
---@param text string text
---@param seconds? number seconds
---@return boolean done
function NpcSay(npc, text, seconds) end

---Reads a person's health.
---@param npc integer handle
---@return integer? health
---@return boolean? alive
function GetNpcHealth(npc) end

---Tells whether a person is still in the player's game.
---@param npc integer handle
---@return boolean? exists
function NpcExists(npc) end

---Makes a person smaller or bigger, 0.2 to 5, with the space they take up.
---@param npc integer handle
---@param scale number number
---@return boolean done
function SetNpcScale(npc, scale) end

---Sets a person's health, from 1 up; it can be more than they started with.
---@param npc integer handle
---@param health integer number
---@return boolean done
function SetNpcHealth(npc, health) end

---Makes a person look at a place, or follow the player with their eyes without one.
---@param npc integer handle
---@param position? vector3 vector3
---@return boolean done
function NpcLookAt(npc, position) end

---Ends NpcLookAt.
---@param npc integer handle
---@return boolean done
function NpcStopLooking(npc) end

---Keeps the player crouched until it is called again with false.
---@param crouching boolean boolean
---@return boolean done
function SetPlayerCrouching(crouching) end

---Tells the game's own names of the character's pose, such as Standing and Relaxed.
---@return string? movement
---@return string? weapon
function GetPlayerStance() end

---Tells where a part of a player's body is on this screen, such as head or right hand; 0 is the player here.
---@param target integer id
---@param bone? string text
---@return vector3? position
function GetPlayerBoneCoords(target, bone) end

---Lets the character's health grow back by itself, or stops it; delay counts from the last blow.
---@param enabled boolean boolean
---@param perSecond? number number
---@param delay? number seconds
---@return boolean done
function SetPlayerHealthRegen(enabled, perSecond, delay) end

---Switches off the game's warning and heavy landing after a very deep fall, or gives them back.
---@param enabled boolean boolean
---@return boolean done
function SetPlayerHardLanding(enabled) end

---Plays an animation once over the standing pose, like a scratch or a wave; walking ends it.
---@param anim string text
---@return boolean done
function PlayPlayerGesture(anim) end

---Ends PlayPlayerGesture smoothly.
---@return boolean done
function StopPlayerGesture() end

---Tells whether the character is in a single animation or gesture right now; a loop does not count.
---@return boolean? playing
function IsPlayerInAnim() end

---Tells how long a loaded animation lasts at normal speed; write it as Set:Anim.
---@param anim string text
---@return number? seconds
function GetAnimDuration(anim) end

---Makes everything the character does slower or faster, 0.1 to 5 (1 = normal).
---@param speed number number
---@return boolean done
function SetPlayerAnimSpeed(speed) end

---Tells what hurt the player last: player, npc, person, vehicle, object, world or nothing, and how.
---@return string? kind
---@return integer? id
---@return string? how
---@return string? type
function GetPlayerLastDamage() end

---Knocks the player off their feet in a direction, limp for a while (2 seconds if not said).
---@param velocity vector3 vector3, metres/s
---@param seconds? number seconds
---@return boolean done
function PushPlayerRagdoll(velocity, seconds) end

---Makes the game's own thugs take no notice of the player, or of anything else.
---@param ignore boolean boolean
---@return boolean done
function SetThugsIgnorePlayer(ignore) end

---Tells whether the game sees the player in a fight, and whether somebody shoots at them.
---@return boolean? inFight
---@return boolean? underFire
function GetPlayerDanger() end

---Makes the character groan or laugh in their own voice: Laugh, Fear, Hurt_Light, Roar and others.
---@param sound string text
---@return boolean done
function PlayPlayerVoice(sound) end

---Sends a person to a place around walls, pace 0 slow to 3 sprint, and answers when it ends and why.
---@param npc integer handle
---@param position vector3 vector3
---@param pace? integer number
---@param stopAt? number metres
---@param timeout? number seconds
---@return boolean? arrived
---@return string? why
function NpcGoTo(npc, position, pace, stopAt, timeout) end

---Makes a person follow a player around corners until NpcStop; without a pace they run when far behind.
---@param npc integer handle
---@param target? integer id
---@param distance? number metres
---@param pace? integer number
---@return boolean done
function NpcFollowPlayer(npc, target, distance, pace) end

---Makes a person sprint away from a place, and answers when they are far enough or can't get away.
---@param npc integer handle
---@param danger vector3 vector3
---@param distance? number metres
---@return boolean? arrived
---@return string? why
function NpcFleeFrom(npc, danger, distance) end

---Makes a person stroll about around a place, with pauses, until NpcStop.
---@param npc integer handle
---@param center? vector3 vector3
---@param radius? number metres
---@return boolean done
function NpcWander(npc, center, radius) end

---Tells what a person is busy with: go, follow, flee, wander, walk, fight or none.
---@param npc integer handle
---@return string? task
function GetNpcTask(npc) end

---Turns a person smoothly, with their feet; SetNpcHeading does it at once.
---@param npc integer handle
---@param heading number degrees
---@return boolean done
function NpcTurnTo(npc, heading) end

---Gives a person a pose such as crouching, combat, terrified or cowering; not every body knows all.
---@param npc integer handle
---@param stance string text
---@param weapon? string text
---@return boolean done
function SetNpcStance(npc, stance, weapon) end

---Tells the game's own names of a person's pose.
---@param npc integer handle
---@return string? movement
---@return string? weapon
function GetNpcStance(npc) end

---Plays an animation once over a person's standing pose.
---@param npc integer handle
---@param anim string text
---@return boolean done
function PlayNpcGesture(npc, anim) end

---Ends PlayNpcGesture smoothly.
---@param npc integer handle
---@return boolean done
function StopNpcGesture(npc) end

---Tells whether a person is in a single animation or gesture right now; a loop does not count.
---@param npc integer handle
---@return boolean? playing
function IsNpcInAnim(npc) end

---Makes everything a person does slower or faster, 0 to 5; 0 holds them still like a statue.
---@param npc integer handle
---@param speed number number
---@return boolean done
function SetNpcAnimSpeed(npc, speed) end

---Tells where a part of a person's body is, with the names of GetPlayerBoneCoords.
---@param npc integer handle
---@param bone? string text
---@return vector3? position
function GetNpcBoneCoords(npc, bone) end

---Tells who hurt a person last and how, like GetPlayerLastDamage.
---@param npc integer handle
---@return string? kind
---@return integer? id
---@return string? how
---@return string? type
function GetNpcLastDamage(npc) end

---Throws a person off their feet in a direction; they get up after 2 seconds if not said, 0 leaves them down.
---@param npc integer handle
---@param velocity vector3 vector3, metres/s
---@param seconds? number seconds
---@return boolean done
function PushNpcRagdoll(npc, velocity, seconds) end

---Tells whether a person has a player in view by the game's own rules: where they look, walls and smoke.
---@param npc integer handle
---@param target? integer id
---@return boolean? sees
function CanNpcSeePlayer(npc, target) end

---Tells whether a person has a place in view.
---@param npc integer handle
---@param position vector3 vector3
---@return boolean? sees
function CanNpcSeePosition(npc, position) end

---Finds the nearest person made by scripts to a place or the player; 0 if there is none.
---@param position? vector3 vector3
---@param range? number metres
---@return integer? npc
---@return number? distance
function GetNearestNpc(position, range) end

---Tells how a person moves: stand, walk, run, air, down or dead.
---@param npc integer handle
---@return string? state
---@return number? speed
---@return boolean? hostile
function GetNpcMovement(npc) end

---Lets a person say one of the game's own lines, such as taunt, afraid or spotted; they may stay silent.
---@param npc integer handle
---@param line string text
---@return boolean done
function NpcSpeak(npc, line) end

---Makes a person groan or laugh, with the names of PlayPlayerVoice.
---@param npc integer handle
---@param sound string text
---@return boolean done
function PlayNpcVoice(npc, sound) end

---Changes a person's face with one of the game's face registers, 0 to 1; E_KO is the face of someone knocked out.
---@param npc integer handle
---@param register string text
---@param amount number number
---@param blend? number seconds
---@return boolean done
function SetNpcFace(npc, register, amount, blend) end

---Makes a person see-through, 0 to 1, if their materials can do it.
---@param npc integer handle
---@param opacity number number
---@return boolean done
function SetNpcOpacity(npc, opacity) end

---Changes a number in the materials of a person, such as Explosion_Dmg_Lvl (burnt, 0 to 1) or Wet_Dirt.
---@param npc integer handle
---@param parameter string text
---@param value number number
---@return boolean done
function SetNpcMaterialValue(npc, parameter, value) end

---Puts the game's own glow around a person: positive, negative or off.
---@param npc integer handle
---@param highlight? string text
---@return boolean done
function SetNpcHighlight(npc, highlight) end

---Covers a person with the ice of the freeze blast, or breaks it off; it does not hold them.
---@param npc integer handle
---@param iced boolean boolean
---@return boolean done
function SetNpcIced(npc, iced) end

---Lists the game's own people near the player, nearest first, one per line.
---@param range? number metres
---@return string? people
function ListGamePeople(range) end

---Switches the mind of one of the game's own people off or on; numbers come from ListGamePeople.
---@param person integer handle
---@param frozen boolean boolean
---@return boolean done
function FreezeGamePerson(person, frozen) end

---Turns one of the game's own thugs into a person of the script, so every NPC function works on them.
---@param person integer handle
---@return integer? npc
function TakeGamePerson(person) end

---Takes one of the game's own thugs away.
---@param person integer handle
---@return boolean done
function RemoveGamePerson(person) end

---Decides whether the game's thugs may strike in a fight; they still circle the player.
---@param allowed boolean boolean
---@return boolean done
function SetThugsCanAttack(allowed) end

---Limits how many of the game's thugs join a fight at the same time; without a number as the game had it.
---@param most? integer number
---@return boolean done
function SetThugsFightingAtOnce(most) end

---Puts a loaded mesh in the world; a loose one falls and can be knocked about.
---@param mesh string text
---@param position vector3 vector3
---@param heading? number degrees
---@param scale? number number
---@param solid? boolean boolean
---@param loose? boolean boolean
---@return integer? object
function CreateObject(mesh, position, heading, scale, solid, loose) end

---Removes an object, light or effect; 0 removes all of them.
---@param object integer handle
---@return boolean done
function DeleteObject(object) end

---Moves an object, light or effect.
---@param object integer handle
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean done
function SetObjectCoords(object, position, heading) end

---Moves an object, light or effect smoothly to a place, for doors, lifts and carts.
---@param object integer handle
---@param position vector3 vector3
---@param seconds number seconds
---@param heading? number degrees
---@return boolean done
function GlideObject(object, position, seconds, heading) end

---Lists loaded meshes whose name contains a text, one per line, as many as fit.
---@param filter string text
---@return string? names
function ListObjectModels(filter) end

---Plays a particle effect the player's game has loaded.
---@param effect string text
---@param position vector3 vector3
---@param scale? number number
---@return integer? effect
function PlayEffect(effect, position, scale) end

---Lists loaded particle effects whose name contains a text.
---@param filter string text
---@return string? names
function ListEffects(filter) end

---Puts a light in the world.
---@param position vector3 vector3
---@param color integer 0xRRGGBBAA
---@param radius? number metres
---@param brightness? number number
---@return integer? light
function CreateLight(position, color, radius, brightness) end

---Puts an object in a player's hand or on their body; 0 is the player themselves.
---@param object integer handle
---@param target integer id
---@param place? string text
---@param offset? vector3 direction
---@param rotation? vector3 direction
---@return boolean done
function AttachObjectToPlayer(object, target, place, offset, rotation) end

---Puts an object in the hand or on the body of a person made by CreateNpc.
---@param object integer handle
---@param npc integer handle
---@param place? string text
---@param offset? vector3 direction
---@param rotation? vector3 direction
---@return boolean done
function AttachObjectToNpc(object, npc, place, offset, rotation) end

---Lets go of an object; it stays in the air where it was.
---@param object integer handle
---@return boolean done
function DetachObject(object) end

---Hides or shows an object, light or effect.
---@param object integer handle
---@param visible boolean boolean
---@return boolean done
function SetObjectVisible(object, visible) end

---Turns an object: up and down, heading, and to the side.
---@param object integer handle
---@param degrees vector3 direction
---@return boolean done
function SetObjectRotation(object, degrees) end

---Tells where an object is, also a loose one that rolled away.
---@param object integer handle
---@return vector3? position
---@return vector3? degrees
function GetObjectCoords(object) end

---Lights the bat signal in the clouds above a place; DeleteObject puts it out.
---@param position vector3 vector3
---@return integer? signal
function CreateBatSignal(position) end

---Plays one of the game's own sounds by its event name, on the player or at a place.
---@param event string text
---@param position? vector3 vector3
---@return boolean done
function PlaySound(event, position) end

---Stops the sounds started by PlaySound.
---@return boolean done
function StopSounds() end

---Plays one of our own short sounds.
---@param sound string text
---@return boolean done
function PlayUiSound(sound) end

---Lists the game's loaded sounds whose name contains a text.
---@param filter string text
---@return string? names
function ListSounds(filter) end

---Puts the Batmobile at a place on a road in this player's game.
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean done
function SummonBatmobile(position, heading) end

---Tells about the vehicle the player is in.
---@return boolean? inVehicle
---@return vector3? position
---@return number? speed
function GetVehicle() end

---Moves the vehicle the player is in.
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean done
function SetVehicleCoords(position, heading) end

---Gives the Batmobile its full armour back.
---@return boolean done
function RepairBatmobile() end

---Makes the player get out of the vehicle the way the game does it.
---@return boolean done
function LeaveVehicle() end

---Tells where the Batmobile stands in this player's game.
---@return boolean? exists
---@return vector3? position
---@return number? heading
---@return integer? health
function GetBatmobile() end

---Opens or closes the roof of the Batmobile.
---@param open boolean boolean
---@return boolean done
function SetBatmobileCockpit(open) end

---Gives the Batmobile endless power for its boost and weapons, or takes it away.
---@param endless boolean boolean
---@return boolean done
function SetBatmobilePower(endless) end

---Sets the wind: where it blows to, how fast, and how strong the gusts are.
---@param heading number degrees
---@param speed number metres/s
---@param gusts? number metres/s
---@return boolean done
function SetWind(heading, speed, gusts) end

---Gives the wind back to the game.
---@return boolean done
function ResetWind() end

---Gets the wind at a place.
---@param position vector3 vector3
---@return vector3? velocity
function GetWind(position) end

---Changes the fog; GetFog tells what the game uses at this place.
---@param density number number
---@param color? integer 0xRRGGBBAA
---@param start? number metres
---@param end_? number metres
---@param blend? number seconds
---@return boolean done
function SetFog(density, color, start, end_, blend) end

---Gives the fog back to the game.
---@param blend? number seconds
---@return boolean done
function ResetFog(blend) end

---Gets the fog that shows now.
---@return number? density
---@return integer? color
---@return number? start
---@return number? end
function GetFog() end

---Tells if no wall or floor is between two places.
---@param from vector3 vector3
---@param to vector3 vector3
---@return boolean? clear
function HasLineOfSight(from, to) end

---Moves a box along a line and gets the first thing it touches.
---@param from vector3 vector3
---@param to vector3 vector3
---@param radius number metres
---@return boolean? hit
---@return vector3? position
---@return vector3? normal
---@return string? kind
---@return integer? id
function SweepTrace(from, to, radius) end

---Finds a place near a position where the player can stand.
---@param position vector3 vector3
---@param range? number metres
---@return boolean? found
---@return vector3? place
function FindSafePlace(position, range) end

---Tells how open, how rainy and how wet a place is.
---@param position vector3 vector3
---@return number? outside
---@return number? rain
---@return number? wetness
function GetSurroundings(position) end

---Gets the part of the map a place is in, and if it is loaded.
---@param position vector3 vector3
---@return string? name
---@return boolean? loaded
---@return boolean? streets
function GetAreaAt(position) end

---Tells if the player is in an area that the game treats as indoors.
---@return boolean? inside
function IsInterior() end

---Tells if the game is loading a part of the map now.
---@return boolean? loading
function IsWorldLoading() end

---Lists the game's own ladders, switches, mines and so on, one per line: x y z distance.
---@param kind string text
---@param range? number metres
---@return string? list
function ListGameObjects(kind, range) end

---Turns the lights of the city near a place off, or on again.
---@param position vector3 vector3
---@param range number metres
---@param enabled boolean boolean
---@return integer? count
function SetLampsEnabled(position, range, enabled) end

---Puts the camera at a place with a pitch, yaw and roll in degrees.
---@param position vector3 vector3
---@param angles vector3 direction
---@param degrees? number number
---@param blend? number seconds
---@return boolean done
function SetCameraAngles(position, angles, degrees, blend) end

---Adds a point to the camera path; seconds is the time it takes to get there.
---@param position vector3 vector3
---@param lookAt vector3 vector3
---@param seconds? number seconds
---@param degrees? number number
---@return integer? count
function AddCameraPoint(position, lookAt, seconds, degrees) end

---Moves the camera along the points of AddCameraPoint without corners.
---@param loop? boolean boolean
---@return boolean done
function PlayCameraPath(loop) end

---Stops the camera path and forgets its points.
---@return boolean done
function ClearCameraPath() end

---Tells if the camera path is playing, and how far it is, from 0 to 1.
---@return boolean? playing
---@return number? progress
---@return integer? points
function GetCameraPath() end

---Fixes the camera to a player; both places are metres forward, right and up.
---@param player integer id
---@param offset vector3 direction
---@param lookAt vector3 direction
---@param degrees? number number
---@return boolean done
function AttachCameraToPlayer(player, offset, lookAt, degrees) end

---Fixes the camera to a person made by a script; both places are metres forward, right and up.
---@param npc integer handle
---@param offset vector3 direction
---@param lookAt vector3 direction
---@param degrees? number number
---@return boolean done
function AttachCameraToNpc(npc, offset, lookAt, degrees) end

---Fixes the camera to an object; both places are metres forward, right and up.
---@param object integer handle
---@param offset vector3 direction
---@param lookAt vector3 direction
---@param degrees? number number
---@return boolean done
function AttachCameraToObject(object, offset, lookAt, degrees) end

---Keeps the camera turned to a player from the place it is at.
---@param player integer id
---@param offset? vector3 direction
---@return boolean done
function PointCameraAtPlayer(player, offset) end

---Keeps the camera turned to a person made by a script from the place it is at.
---@param npc integer handle
---@param offset? vector3 direction
---@return boolean done
function PointCameraAtNpc(npc, offset) end

---Keeps the camera turned to an object from the place it is at.
---@param object integer handle
---@param offset? vector3 direction
---@return boolean done
function PointCameraAtObject(object, offset) end

---Ends AttachCameraTo and PointCameraAt; the camera stays where it is.
---@return boolean done
function StopPointingCamera() end

---Shakes the camera until StopCameraShake: hand, engine, quake or blast.
---@param kind string text
---@param strength? number number
---@return boolean done
function StartCameraShake(kind, strength) end

---Ends the shaking of StartCameraShake.
---@return boolean done
function StopCameraShake() end

---Shakes the camera less the farther it is from a place.
---@param position vector3 vector3
---@param strength? number number
---@param range? number metres
---@param seconds? number seconds
---@return boolean done
function ShakeCameraAt(position, strength, range, seconds) end

---Makes things sharp at one distance and blurred elsewhere; 0 turns it off.
---@param distance number metres
---@param strength? number number
---@param blend? number seconds
---@return boolean done
function SetCameraFocus(distance, strength, blend) end

---Sets how much fast movement blurs; a negative amount gives it back to the game.
---@param amount number number
---@param blend? number seconds
---@return boolean done
function SetMotionBlur(amount, blend) end

---Changes one setting of the picture: saturation, grain or exposure.
---@param setting string text
---@param value number number
---@param blend? number seconds
---@return boolean done
function SetPicture(setting, value, blend) end

---Tints the whole picture with a colour.
---@param color integer 0xRRGGBBAA
---@param strength? number number
---@param blend? number seconds
---@return boolean done
function SetPictureColor(color, strength, blend) end

---Gives the picture a look: noir, sepia, faded, warm, cold, night, toxic, blood or vivid.
---@param style string text
---@param strength? number number
---@param blend? number seconds
---@return boolean done
function SetPictureStyle(style, strength, blend) end

---Uses one of the filters of the game's photo mode, 1 to 10; 0 is none.
---@param filter integer number
---@param blend? number seconds
---@return boolean done
function SetPictureFilter(filter, blend) end

---Ends SetPicture, SetPictureColor, SetPictureStyle and SetPictureFilter.
---@param blend? number seconds
---@return boolean done
function ResetPicture(blend) end

---Tells if an object, light or effect made by a script is still there.
---@param object integer handle
---@return boolean? exists
function ObjectExists(object) end

---Gives an object another mesh.
---@param object integer handle
---@param mesh string text
---@return boolean done
function SetObjectModel(object, mesh) end

---Makes an object larger or smaller, by its own x, y and z.
---@param object integer handle
---@param scale vector3 direction
---@return boolean done
function SetObjectScale(object, scale) end

---Sets if things bump into an object or go through it.
---@param object integer handle
---@param solid boolean boolean
---@return boolean done
function SetObjectSolid(object, solid) end

---Gets the size of the box around an object, and its middle.
---@param object integer handle
---@return vector3? size
---@return vector3? center
function GetObjectSize(object) end

---Turns an object all the time, in degrees of pitch, yaw and roll per second; 0 stops it.
---@param object integer handle
---@param degrees vector3 direction
---@return boolean done
function SpinObject(object, degrees) end

---Hangs an object, light or effect on another object; DetachObject lets go.
---@param object integer handle
---@param parent integer handle
---@param offset vector3 direction
---@param angles? vector3 direction
---@return boolean done
function AttachObjectToObject(object, parent, offset, angles) end

---Adds speed to a loose object.
---@param object integer handle
---@param velocity vector3 vector3, metres/s
---@return boolean done
function PushObject(object, velocity) end

---Gets how fast a loose object moves.
---@param object integer handle
---@return vector3? velocity
function GetObjectVelocity(object) end

---Holds a loose object where it is, or lets it move again.
---@param object integer handle
---@param frozen boolean boolean
---@return boolean done
function FreezeObject(object, frozen) end

---Gives an object another material.
---@param object integer handle
---@param material string text
---@param slot? integer number
---@return boolean done
function SetObjectMaterial(object, material, slot) end

---Lists the materials that are loaded now.
---@param filter? string text
---@param base? boolean boolean
---@return string? list
function ListMaterials(filter, base) end

---Sets a number in the material of one object.
---@param object integer handle
---@param name string text
---@param value number number
---@param slot? integer number
---@return boolean done
function SetObjectMaterialValue(object, name, value, slot) end

---Sets a colour in the material of one object.
---@param object integer handle
---@param name string text
---@param color integer 0xRRGGBBAA
---@param power? number number
---@param slot? integer number
---@return boolean done
function SetObjectMaterialColor(object, name, color, power, slot) end

---Gives an object the materials of its mesh again.
---@param object integer handle
---@return boolean done
function ResetObjectMaterials(object) end

---Makes a light that shines in one direction.
---@param position vector3 vector3
---@param lookAt vector3 vector3
---@param color integer 0xRRGGBBAA
---@param radius? number metres
---@param degrees? number number
---@param brightness? number number
---@return integer? light
function CreateSpotlight(position, lookAt, color, radius, degrees, brightness) end

---Changes the colour, brightness and reach of a light.
---@param light integer handle
---@param color? integer 0xRRGGBBAA
---@param brightness? number number
---@param radius? number metres
---@return boolean done
function SetLight(light, color, brightness, radius) end

---Makes a light flicker; amount is 0 to 1, and 0 stops it.
---@param light integer handle
---@param amount number number
---@param speed? number number
---@return boolean done
function FlickerLight(light, amount, speed) end

---Stops an effect or starts it again.
---@param effect integer handle
---@param active boolean boolean
---@return boolean done
function SetEffectActive(effect, active) end

---Sets a number that an effect asks for by name.
---@param effect integer handle
---@param name string text
---@param value number number
---@return boolean done
function SetEffectValue(effect, name, value) end

---Sets a colour that an effect asks for by name.
---@param effect integer handle
---@param name string text
---@param color integer 0xRRGGBBAA
---@return boolean done
function SetEffectColor(effect, name, color) end

---Sets both ends of a beam effect, such as a laser or lightning.
---@param effect integer handle
---@param from vector3 vector3
---@param to vector3 vector3
---@return boolean done
function SetEffectBeam(effect, from, to) end

---Puts a mark on the wall or floor that is in a direction from a place.
---@param material string text
---@param position vector3 vector3
---@param direction vector3 direction
---@param size? number metres
---@param turn? number degrees
---@param seconds? number seconds
---@return integer? decal
function CreateDecal(material, position, direction, size, turn, seconds) end

---Takes away a mark of CreateDecal; 0 takes away all.
---@param decal integer handle
---@return boolean done
function DeleteDecal(decal) end

---Plays a sound that can be stopped and changed; without a place it is heard everywhere.
---@param event string text
---@param position? vector3 vector3
---@param loop? boolean boolean
---@return integer? sound
function StartSound(event, position, loop) end

---Plays a sound that moves along with a player.
---@param event string text
---@param player integer id
---@param loop? boolean boolean
---@return integer? sound
function StartSoundOnPlayer(event, player, loop) end

---Plays a sound that moves along with a person made by a script.
---@param event string text
---@param npc integer handle
---@param loop? boolean boolean
---@return integer? sound
function StartSoundOnNpc(event, npc, loop) end

---Plays a sound that moves along with an object.
---@param event string text
---@param object integer handle
---@param loop? boolean boolean
---@return integer? sound
function StartSoundOnObject(event, object, loop) end

---Stops a sound of StartSound; 0 stops all of them.
---@param sound integer handle
---@return boolean done
function StopSound(sound) end

---Moves a sound that was started at a place.
---@param sound integer handle
---@param position vector3 vector3
---@return boolean done
function SetSoundCoords(sound, position) end

---Jumps to a time in a sound.
---@param sound integer handle
---@param seconds number seconds
---@return boolean done
function SeekSound(sound, seconds) end

---Sets one of the game's sound values for one sound only.
---@param sound integer handle
---@param name string text
---@param value number number
---@return boolean done
function SetSoundValue(sound, name, value) end

---Sets one of the game's sound switches for one sound only.
---@param sound integer handle
---@param name string text
---@return boolean done
function SetSoundSwitch(sound, name) end

---Sets one of the game's sound values for all sounds; without a value it is reset.
---@param name string text
---@param value? number number
---@return boolean done
function SetGlobalSoundValue(name, value) end

---Turns one of the game's sound states on or off, such as those of the music.
---@param name string text
---@param on? boolean boolean
---@return boolean done
function SetSoundState(name, on) end

---Turns one of the game's sound mixes on or off, such as MIX_Water.
---@param name string text
---@param on? boolean boolean
---@return boolean done
function SetSoundMix(name, on) end

---Lists the loaded sound names of a kind: value, state, switch or mix.
---@param kind string text
---@param filter? string text
---@return string? list
function ListSoundControls(kind, filter) end

---Fades out the sound of the whole game, or brings it back.
---@param muted boolean boolean
---@return boolean done
function SetGameSoundMuted(muted) end
