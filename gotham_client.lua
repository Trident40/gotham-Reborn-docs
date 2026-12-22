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

---Adds /name in this player's chat box. handler(source, args, text): source is 0, args the list of words, text the whole line. It hides a command of the server with the same name.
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

---Lists doors near the player, one per line: x y z, locked or unlocked, usable or off, opens or fixed.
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

---Asks a yes or no question.
---@param title string text
---@param text? string text
---@param yes? string text
---@param no? string text
---@return boolean? accepted
function ShowConfirm(title, text, yes, no) end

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
