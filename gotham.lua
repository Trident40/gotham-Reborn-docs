---@meta
-- Tells code editors about the functions of a Gotham Reborn server. Not a script: nothing runs it.
-- Put it anywhere and add its folder to "workspace.library" in .luarc.json. https://trident40.github.io/gotham-Reborn-docs/guides/testing.html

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
---Inside a handler of RegisterNetEvent: the player who raised the event.
---@type integer
source = 0

---Everyone who is in the city, guests included. Ids are the numbers shown as #3.
---@return integer[] # list of ids
function GetPlayers() end

---Whether this player is still in the city.
---@param id integer|integer[]
---@return boolean # boolean
function DoesPlayerExist(id) end

---Character name, or the name a guest picked.
---@param id integer|integer[]
---@return string # text
function GetPlayerName(id) end

---Account name. nil for guests.
---@param id integer|integer[]
---@return string # text
function GetPlayerAccount(id) end

---Number of the character in the database. It never changes, so use it as a key when saving something. 0 for guests.
---@param id integer|integer[]
---@return number # number
function GetPlayerCharacter(id) end

---"player", "staff" or "admin".
---@param id integer|integer[]
---@return string # text
function GetPlayerRole(id) end

---Whether the player has this role or a higher one.
---@param id integer|integer[]
---@param role any
---@return boolean # boolean
function HasPlayerRole(id, role) end

---Last position the player's game reported, in metres. nil until the first report. It comes from the player's PC, so don't base large payments on it alone.
---@param id integer|integer[]
---@return vector3? # vector3
function GetPlayerCoords(id) end

---Distance to another player (id) or to a vector3. nil if a position is unknown, or the other player is in another bucket.
---@param id integer|integer[]
---@param other any
---@return number? # metres
function GetPlayerDistance(id, other) end

---Round trip time of the connection.
---@param id integer|integer[]
---@return integer # milliseconds
function GetPlayerPing(id) end

---Time since the player last moved a few steps or typed.
---@param id integer|integer[]
---@return number? # seconds
function GetPlayerIdleTime(id) end

---Time this character has spent in the city, all visits together.
---@param id integer|integer[]
---@return number? # seconds
function GetPlayerPlayTime(id) end

---Whether staff muted the player.
---@param id integer|integer[]
---@return boolean # boolean
function IsPlayerMuted(id) end

---Finds a player from what somebody typed: #3, 3, or the start of a first or last name. If that doesn't work, tells the asker (an id, may be nil) why and returns nil. The asker is only found with allowSelf = true. within is optional: the asker must be that close, in metres.
---@param who any
---@param asker any
---@param allowSelf? boolean
---@param within? number
---@return integer? # id
function FindPlayer(who, asker, allowSelf, within) end

---Disconnects the player and shows them the reason.
---@param id integer|integer[]
---@param reason? string
---@return boolean # boolean
function KickPlayer(id, reason) end

---Changes how the player looks until they leave; their saved look stays. Names as in /look list, head is optional. With `sv_player_looks` on "thugs", normal players can only get thug looks, not Batman or named characters.
---@param id integer|integer[]
---@param look string
---@param head? string
---@return boolean # boolean
---@return string? # reason
function SetPlayerLook(id, look, head) end

---What scripts saved about this character under that name. All resources share the names. nil if nothing is there.
---@param id integer|integer[]
---@param name string
---@return any # value
function GetPlayerData(id, name) end

---Saves a number, text, boolean or table with the character, for good. nil removes it. Saved together with money changed in the same moment. Up to 64 KB per character. A table must be set again after you change it.
---@param id integer|integer[]
---@param name string
---@param value any
---@return boolean # boolean
---@return string? # reason
function SetPlayerData(id, name, value) end

---A value this resource saved. Not tied to a player; survives restarts.
---@param key any
---@return any # value
function GetResourceKvp(key) end

---Saves a value for this resource, up to 1 MB each. nil removes it.
---@param key any
---@param value any
function SetResourceKvp(key, value) end

---Removes a saved value.
---@param key any
function DeleteResourceKvp(key) end

---The keys this resource has saved that start with prefix.
---@param prefix? string
---@return string[] # list of texts
function GetResourceKvpKeys(prefix) end

---Reads a file from this resource's folder. nil if it is not there. LoadResourceFile(resource, path) reads one of another resource.
---@param path string
---@return string # text
function LoadResourceFile(path) end

---Writes a file into this resource's folder (the subfolder must exist). Not for scripts: names ending in .lua are refused.
---@param path string
---@param text string
---@return boolean # boolean
function SaveResourceFile(path, text) end

---Shows a line in the chat box. kind "gain", "loss" or "warn" also shows it at the top of the screen; "info" (the default) does not. id can be -1 for everyone or a list of ids.
---@param id integer|integer[]
---@param text string
---@param kind? string
function NotifyPlayer(id, text, kind) end

---Sends a chat line in the colour of the channel: say, action, whisper, shout, looc, ooc, radio, crew, private, staff, announcement or emergency. The last two also show at the top of the screen. id can be -1 for everyone or a list of ids; from is the id of the player who speaks, if there is one. color, such as 0xFFCC00FF, replaces that of the channel.
---@param id integer|integer[]
---@param channel any
---@param name string
---@param text string
---@param from? integer
---@param color any
function SendChatMessage(id, channel, name, text, from, color) end

---Sends a chat line to the player and everyone within that distance. Returns how many others heard it.
---@param id integer|integer[]
---@param channel any
---@param name string
---@param text string
---@param metres any
---@return number # number
function SendChatNearby(id, channel, name, text, metres) end

---Shows a marker on the player's HUD, one at a time. With a radius (metres) the marker clears itself on arrival and the event playerReachedWaypoint(id, label) follows.
---@param id integer|integer[]
---@param coords vector3
---@param label any
---@param radius? number
---@return boolean # boolean
function SetPlayerWaypoint(id, coords, label, radius) end

---Removes the marker.
---@param id integer|integer[]
function ClearPlayerWaypoint(id) end

---The named places a script marked in the city with SetPlace.
---@return table[] # list of {name, coords}
function GetPlaces() end

---Finds a place by its name or the start of it, upper or lower case. nil if there is none.
---@param name string
---@return string? # name
---@return vector3? # coords
function GetPlace(name) end

---Marks a place, or moves it. Saved for good. Names have up to 31 characters.
---@param name string
---@param coords vector3
---@return boolean # boolean
function SetPlace(name, coords) end

---Forgets a place.
---@param name string
---@return boolean # boolean
function RemovePlace(name) end

---Adds /name. handler(id, args, text): args is the list of words, text everything after the command. options is a table, all of it optional: help (the text for /commands, and what the player's chat box suggests while they type; "/pay WHO AMOUNT" is a good form), group (heading there), role ("staff" or "admin"; everyone else is told the command does not exist), permission (a name for HasPlayerPermission, in place of role), guests (true = also without a character), speech (true = refused while muted), visible (function(id) -> boolean, whether /commands lists it), chatMode (the command becomes a way to talk the player picks in the chat box with TAB: a name such as "Whisper", or {label = "Whisper", icon = "lips", color = 0xA8A8A8FF}). true instead of a table means role = "staff".
---@param name string
---@param handler function
---@param options table|boolean|nil
function RegisterCommand(name, handler, options) end

---Calls handler every time the event happens. See the list of events below; resources can also make up their own.
---@param event string
---@param handler function
---@return number # number
function AddEventHandler(event, handler) end

---Takes back an AddEventHandler.
---@param number any
function RemoveEventHandler(number) end

---Runs every handler of the event in all resources, now. Values are copied; functions can't be passed on. false if one of them called CancelEvent().
---@param event string
---@param ... any
---@return boolean # boolean
function TriggerEvent(event, ...) end

---Inside a handler, before any Wait: tells whoever raised the event not to go on. The server listens to this for chatMessage and characterCreating. reason is optional: a sentence for the player, shown for characterCreating.
---@param reason? string
function CancelEvent(reason) end

---Whether an earlier handler cancelled the event that is being handled.
---@return boolean # boolean
function WasEventCanceled() end

---Sends a table to this resource's page, where it arrives as a message event. It waits if the page is still loading. id can be -1 or a list.
---@param id integer|integer[]
---@param table any
---@return boolean # boolean
function SendNUIMessage(id, table) end

---Gives the page keyboard and mouse, or takes them back. The player can always take them back by holding ESC; then the event nuiClosed follows.
---@param id integer|integer[]
---@param focus any
---@param cursor any
---@param keepInput? boolean
---@return boolean # boolean
function SetNuiFocus(id, focus, cursor, keepInput) end

---handler(id, data, cb) runs when the page calls fetch('https://RESOURCE/name', ...). Call cb(answer) within 15 seconds. Players can send anything they like as data: check it.
---@param name string
---@param handler function
function RegisterNUICallback(name, handler) end

---While the page has the input: whether the game gets it as well, for walking with a menu open. false if the page doesn't have the input.
---@param id integer|integer[]
---@param keep any
---@return boolean # boolean
function SetNuiFocusKeepInput(id, keep) end

---Whether any page has the player's keyboard or mouse.
---@param id integer|integer[]
---@return boolean # boolean
function IsNuiFocused(id) end

---The resource whose page has the input, then whether it has the keyboard, the mouse pointer, and whether the game gets the input too. nil if no page has it.
---@param id integer|integer[]
---@return string # text
---@return boolean # boolean
---@return boolean # boolean
---@return boolean # boolean
function GetNuiFocus(id) end

---Whether the page is loaded in that player's game. Without resource: this resource's page. Messages wait for the page by themselves, so this is only for things like starting a scene.
---@param id integer|integer[]
---@param resource any
---@return boolean # boolean
function IsNuiReady(id, resource) end

---"loading", "ready", "failed" (files missing, or the page hung again and again) or "off" (no browser in that game, or the player typed /nui off). nil if the resource has no page. Without resource: this resource's page.
---@param id integer|integer[]
---@param resource any
---@return string # text
function GetNuiState(id, resource) end

---Which page lies on top: -1000 to 1000, normally 0. With the same number, the page that took the input last is on top. Put a HUD at -1, so menus cover it.
---@param id integer|integer[]
---@param z any
---@return boolean # boolean
function SetNuiZindex(id, z) end

---Shows a page of this resource on the video screens around the city and on televisions, like 'ui/news.html' from files. It gets the same messages as the resource's own page. nil gives the screens back. false if files doesn't have the page. EXPERIMENTAL: not tried in the game yet.
---@param id integer|integer[]
---@param page any
---@return boolean # boolean
function ShowPageOnCityScreens(id, page) end

---FiveM's other spelling of SendNUIMessage: takes finished JSON text instead of a table.
---@param id integer|integer[]
---@param json any
---@return boolean # boolean
function SendNuiMessage(id, json) end

---FiveM's other spelling of RegisterNUICallback.
---@param name string
---@param handler function
function RegisterNuiCallback(name, handler) end

---Calls a game native and waits until the player's game has done it, also for natives that return nothing. true and the results, or false and the reason. For tests and for things that must have worked before you go on.
---@param id integer|integer[]
---@param name string
---@param ... any
---@return boolean # boolean
---@return any # results
function TryNative(id, name, ...) end

---Runs the function beside everything else, starting in the next moment. Loops in it need a Wait.
---@param run function
function CreateThread(run) end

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

---Runs handler() at fixed times of the server's clock: minute, hour, day, month, weekday (0 is Sunday). '0 4 * * *' is every day at 4:00, '*/15 * * * *' every quarter of an hour, '0 20 * * 5,6' Friday and Saturday at 20:00.
---@param when any
---@param handler function
---@return number # number
function AddCronJob(when, handler) end

---Takes it back.
---@param number any
function RemoveCronJob(number) end

---Runs the function once, later.
---@param milliseconds number
---@param run function
---@return number # number
function SetTimeout(milliseconds, run) end

---A clock that only runs forward. For the date use os.time and os.date.
---@return integer # milliseconds
function GetGameTimer() end

---A setting from server.cfg (set NAME VALUE) or the command line.
---@param name string
---@param otherwise any
---@return string # text
function GetConvar(name, otherwise) end

---The same as a number. yes, on and true are 1; no, off and false are 0.
---@param name string
---@param otherwise any
---@return number # number
function GetConvarNumber(name, otherwise) end

---Name of the resource this script belongs to.
---@return string # text
function GetCurrentResourceName() end

---Inside an export: the resource that called it. nil elsewhere.
---@return string # text
function GetInvokingResource() end

---"started", "stopped" or "missing".
---@param name string
---@return string # text
function GetResourceState(name) end

---Writes a line to the staff log in the database, in the name of that player.
---@param id integer|integer[]
---@param text string
function AddStaffLog(id, text) end

---Reads from this resource's own SQLite database. Each row is a table with the column names. values fills the ? (a list) or the :names (a table) in sql: never glue text from players into sql. nil and the reason if it fails. At most 10,000 rows and 5 seconds.
---@param sql string
---@param values? table
---@return table<string, any>[]? # list of rows
---@return string? # reason
function DbQuery(sql, values) end

---Changes this resource's own database: CREATE TABLE IF NOT EXISTS, INSERT, UPDATE, DELETE. nil and the reason if it fails. Calls run in the order they were made.
---@param sql string
---@param values? table
---@return integer? # number changed
---@return integer|string # last id
function DbExecute(sql, values) end

---Runs several changes together: either all of them happen or none. changes is a list of {sql, values}.
---@param changes table
---@return boolean # boolean
---@return string? # reason
function DbTransaction(changes) end

---Whether the player may do this. Admins may do everything; others get permissions in server.cfg or with /allow. Any name you like, for example "garage.refund". Commands take one as the option permission.
---@param id integer|integer[]
---@param permission string
---@return boolean # boolean
function HasPlayerPermission(id, permission) end

---Gives an account a permission for good, or takes it back. Works for people who are away too. "garage.*" stands for everything that starts with garage.
---@param account string
---@param permission string
---@param allowed boolean
---@return boolean # boolean
function SetAccountPermission(account, permission, allowed) end

---The permissions given to this account itself, not those of its role.
---@param account string
---@return string[] # list of texts
function GetAccountPermissions(account) end

---Puts a person in the city that everybody nearby sees in the same place, also players who come later. look is a name of the /look list, optional. They stand still and can't be hurt until you say otherwise.
---@param coords vector3
---@param heading any
---@param look string
---@return any # entity
function CreateWorldNpc(coords, heading, look) end

---Puts a mesh in the city for everybody. It only shows in games that have the mesh loaded; see ListObjectModels.
---@param mesh any
---@param coords vector3
---@param heading any
---@param scale any
---@param solid any
---@return any # entity
function CreateWorldObject(mesh, coords, heading, scale, solid) end

---Puts a light in the city for everybody. The radius is in metres.
---@param coords vector3
---@param color any
---@param radius? number
---@param brightness any
---@return any # entity
function CreateWorldLight(coords, color, radius, brightness) end

---Plays a particle effect for everybody nearby, and again for each player who comes near later. See ListEffects.
---@param effect any
---@param coords vector3
---@param scale any
---@return any # entity
function CreateWorldEffect(effect, coords, scale) end

---Hangs a text in the city for everybody.
---@param coords vector3
---@param text string
---@param color any
---@param range any
---@return any # entity
function CreateWorldLabel(coords, text, color, range) end

---Draws a circle on the ground for everybody. entityEntered and entityLeft tell who walks in and out; the server works that out itself, so it can't be faked by a script on a player's PC.
---@param coords vector3
---@param radius? number
---@param color any
---@param range any
---@return any # entity
function CreateWorldMarker(coords, radius, color, range) end

---A place nobody sees: only the events entityEntered and entityLeft, worked out by the server. height is up and down from the coords, 3 metres if you don't say. Counts as a marker.
---@param coords vector3
---@param radius? number
---@param height number
---@return any # entity
function CreateWorldZone(coords, radius, height) end

---Shows a place on everybody's screen, with its distance, from anywhere.
---@param coords vector3
---@param text string
---@param color any
---@return any # entity
function CreateWorldBlip(coords, text, color) end

---Removes it for everybody. When a resource stops, everything it made goes by itself.
---@param entity integer
---@return boolean # boolean
function DeleteEntity(entity) end

---Whether it is still there.
---@param entity integer
---@return boolean # boolean
function DoesEntityExist(entity) end

---npc, object, light, effect, label, marker or blip.
---@param entity integer
---@return string # text
function GetEntityType(entity) end

---Where it is now, also on its way.
---@param entity integer
---@return vector3? # coords
---@return any # heading
function GetEntityCoords(entity) end

---Moves it at once and ends its route.
---@param entity integer
---@param coords vector3
---@param heading any
---@return boolean # boolean
function SetEntityCoords(entity, coords, heading) end

---Turns a person or an object.
---@param entity integer
---@param heading any
---@return boolean # boolean
function SetEntityHeading(entity, heading) end

---A person walks there in a straight line (1.4 metres a second if you don't say; from 2.3 they run), an object, light or effect glides. entityArrived follows.
---@param entity integer
---@param coords vector3
---@param speed any
---@return boolean # boolean
function MoveEntityTo(entity, coords, speed) end

---Goes from point to point; with loop true round and round, for patrols and carts. points is a list of coords.
---@param entity integer
---@param points any
---@param speed any
---@param loop any
---@return boolean # boolean
function SetEntityRoute(entity, points, speed, loop) end

---A person keeps that close to a player (2 metres if you don't say), walks or runs behind them in straight lines, and is put next to them when left far behind. For bodyguards, hostages and guides. MoveEntityTo, SetEntityRoute and StopEntity end it.
---@param entity integer
---@param id integer|integer[]
---@param metres any
---@return boolean # boolean
function FollowPlayer(entity, id, metres) end

---Ends its way where it is now.
---@param entity integer
---@return boolean # boolean
function StopEntity(entity) end

---Whether it is on its way.
---@param entity integer
---@return boolean # boolean
function IsEntityMoving(entity) end

---The name above a person, or the text of a label or blip. nil takes a person's name away.
---@param entity integer
---@param text string
---@return boolean # boolean
function SetEntityName(entity, text) end

---What a person says, above their head, for everybody near them. 6 seconds if you don't say.
---@param entity integer
---@param text string
---@param seconds any
---@return boolean # boolean
function EntitySay(entity, text, seconds) end

---Hides or shows a person.
---@param entity integer
---@param visible any
---@return boolean # boolean
function SetEntityVisible(entity, visible) end

---Whether players bump into a person.
---@param entity integer
---@param solid any
---@return boolean # boolean
function SetEntitySolid(entity, solid) end

---Makes a person smaller or bigger, 0.2 to 5.
---@param entity integer
---@param scale any
---@return boolean # boolean
function SetEntityScale(entity, scale) end

---The person looks at the player: in everybody's own game at them. Good for shopkeepers.
---@param entity integer
---@param on any
---@return boolean # boolean
function FaceEntityToPlayers(entity, on) end

---Plays an animation of the game on a person. A looping one goes on for players who come later.
---@param entity integer
---@param anim any
---@param loop any
---@param speed any
---@return boolean # boolean
function PlayEntityAnim(entity, anim, loop, speed) end

---Ends the animation.
---@param entity integer
---@return boolean # boolean
function StopEntityAnim(entity) end

---Whether players can hurt a person. New ones can't be hurt. The server checks every blow and keeps the health.
---@param entity integer
---@param invincible any
---@return boolean # boolean
function SetEntityInvincible(entity, invincible) end

---A person's health; they start with 100. 0 = knocked out.
---@param entity integer
---@return number # number
function GetEntityHealth(entity) end

---0 knocks a person out for everybody; above 0 brings a knocked-out person back on their feet.
---@param entity integer
---@param health any
---@return boolean # boolean
function SetEntityHealth(entity, health) end

---Puts a shared object in a player's hand or on their body, for everybody. place: right hand (if you don't say), left hand, head, chest, back, hips, right foot, left foot, or a bone of the game. offset is in metres, rotation in degrees (pitch, yaw, roll); both optional. The object is deleted when the player leaves.
---@param entity integer
---@param id integer|integer[]
---@param place any
---@param offset any
---@param rotation any
---@return boolean # boolean
function AttachEntityToPlayer(entity, id, place, offset, rotation) end

---Puts a shared object in the hand of a shared person. It goes when the person is deleted.
---@param entity integer
---@param npc any
---@param place any
---@param offset any
---@param rotation any
---@return boolean # boolean
function AttachEntityToEntity(entity, npc, place, offset, rotation) end

---Lets go of a held object. It stays where the holder is.
---@param entity integer
---@return boolean # boolean
function DetachEntity(entity) end

---From how far it is there. 0 = everywhere. Usual: people 120, objects 150, lights and effects 80, labels and circles 60, blips everywhere.
---@param entity integer
---@param metres any
---@return boolean # boolean
function SetEntityRange(entity, metres) end

---Only these players see it: an id or a list. nil or -1 = everybody.
---@param entity integer
---@param ids any
---@return boolean # boolean
function SetEntityPlayers(entity, ids) end

---All of them, or all of one type.
---@param type any
---@return table[] # list of entities
function GetEntities(type) end

---The ones within that distance, nearest first.
---@param coords vector3
---@param metres any
---@param type any
---@return table[] # list of entities
function GetEntitiesNear(coords, metres, type) end

---The resource that made it.
---@param entity integer
---@return string # text
function GetEntityOwner(entity) end

---The player's character plays an animation of the game, and everybody sees it. It ends when they walk off. GetPlayerAnims lists the names.
---@param id integer|integer[]
---@param anim any
---@param loop any
---@param speed any
---@return boolean # boolean
function PlayEmote(id, anim, loop, speed) end

---Ends it.
---@param id integer|integer[]
---@return boolean # boolean
function StopEmote(id) end

---Shows a text above the player's head for everybody within that distance (20 metres if you don't say), such as an action or something said. 6 seconds if you don't say.
---@param id integer|integer[]
---@param text string
---@param seconds any
---@param metres any
---@return boolean # boolean
function PlayerSay(id, text, seconds, metres) end

---A small line above the player's name that everybody sees, such as a rank. nil takes it away.
---@param id integer|integer[]
---@param text string
---@return boolean # boolean
function SetPlayerTag(id, text) end

---Hides the name above a player from everybody, for masks. Chat and the player list still show it.
---@param id integer|integer[]
---@param hidden any
---@return boolean # boolean
function SetPlayerNameHidden(id, hidden) end

---An explosion for everybody near. Every player within the radius (5 metres if you don't say) is hurt by their own game, and shared people who can be hurt by the server. No damage if you don't say any.
---@param coords vector3
---@param damage any
---@param radius? number
---@param bucket integer
---@return boolean # boolean
function CreateWorldExplosion(coords, damage, radius, bucket) end

---Lightning strikes a place, for everybody within 500 metres.
---@param coords vector3
---@param bucket integer
---@return boolean # boolean
function CreateWorldLightning(coords, bucket) end

---Plays one of the game's own sounds at a place for everybody within that distance, 50 metres if you don't say. See ListSounds.
---@param event string
---@param coords vector3
---@param metres any
---@param bucket integer
---@return boolean # boolean
function PlayWorldSound(event, coords, metres, bucket) end

---The players within that distance, nearest first. Without a bucket those of all buckets.
---@param coords vector3
---@param metres any
---@param bucket integer
---@return integer[] # list of ids
function GetPlayersNear(coords, metres, bucket) end

---The others don't see the player's body or name and don't hear their voice, for staff who watch. The player sees everybody. What they write in the chat still arrives.
---@param id integer|integer[]
---@param invisible any
---@return boolean # boolean
function SetPlayerInvisible(id, invisible) end

---The rain for everybody, also for who joins later: 0 none, 1 as the game has it, up to 3. nil gives it back to the game for who joins from now on.
---@param amount integer
---@return boolean # boolean
function SetCityRain(amount) end

---Whether lightning flashes now and then, for everybody.
---@param on any
---@return boolean # boolean
function SetCityLightning(on) end

---Whether the game's own thugs are in the streets, for everybody. Each player's game has its own.
---@param on any
---@return boolean # boolean
function SetCityCrowd(on) end

---Knocks a player out for everybody: they fall and can't move, the others see them lying there, and nobody can hurt them. 0 gets them up. The game's retry screen does not come.
---@param id integer|integer[]
---@param seconds any
---@return boolean # boolean
function SetPlayerDowned(id, seconds) end

---Whether SetPlayerDowned holds the player down now.
---@param id integer|integer[]
---@return boolean # boolean
function IsPlayerDowned(id) end

---Every vehicle there is: {model, label, kind, seats, colours}. kind: car, truck, armour, tank or flyer. colours: the ones the game has for it, empty if only one; SetVehicleColour takes any other too.
---@return table[] # list
function GetVehicleModels() end

---Whether CreateVehicle knows that name.
---@param model any
---@return boolean # boolean
function DoesVehicleModelExist(model) end

---Puts a vehicle into the city, for everybody. Players get in with F and drive it; no vehicle has a boost or weapons. It goes when it is deleted or your resource stops. nil and a reason if it can't be made.
---@param model any
---@param coords vector3
---@param heading any
---@return any # vehicle
function CreateVehicle(model, coords, heading) end

---Removes it. Whoever sits in it stands in the street.
---@param vehicle any
---@return boolean # boolean
function DeleteVehicle(vehicle) end

---Whether it is still there.
---@param vehicle any
---@return boolean # boolean
function DoesVehicleExist(vehicle) end

---The vehicles of every resource.
---@return table[] # list of vehicles
function GetAllVehicles() end

---The ones within that distance, nearest first.
---@param coords vector3
---@param metres any
---@return table[] # list of vehicles
function GetVehiclesNear(coords, metres) end

---The nearest one within that distance (default 10), or nil.
---@param coords vector3
---@param metres any
---@return any # vehicle
function GetClosestVehicle(coords, metres) end

---The name CreateVehicle was given.
---@param vehicle any
---@return string # text
function GetVehicleModel(vehicle) end

---The resource that made it.
---@param vehicle any
---@return string # text
function GetVehicleOwner(vehicle) end

---Where it is.
---@param vehicle any
---@return vector3? # vector3
function GetVehicleCoords(vehicle) end

---Puts it somewhere else, on its wheels, with everybody in it.
---@param vehicle any
---@param coords vector3
---@param heading any
---@return boolean # boolean
function SetVehiclePosition(vehicle, coords, heading) end

---Degrees, 0 to 360.
---@param vehicle any
---@return number # number
function GetVehicleHeading(vehicle) end

---Turns it on the spot.
---@param vehicle any
---@param degrees any
---@return boolean # boolean
function SetVehicleHeading(vehicle, degrees) end

---Metres per second.
---@param vehicle any
---@return vector3? # vector3
function GetVehicleVelocity(vehicle) end

---km/h.
---@param vehicle any
---@return number # number
function GetVehicleSpeed(vehicle) end

---The vehicle the player sits in and the seat (0 drives), or nil.
---@param id integer|integer[]
---@return any # vehicle
---@return any # seat
function GetPlayerVehicle(id) end

---The player at the wheel, or nil.
---@param vehicle any
---@return integer? # id
function GetVehicleDriver(vehicle) end

---Who sits in it: {id, seat}.
---@param vehicle any
---@return table[] # list
function GetVehicleOccupants(vehicle) end

---Seats a player, from anywhere and also when it is locked. Without a seat: the first free one; 0 drives. false and a reason if there is no room.
---@param id integer|integer[]
---@param vehicle any
---@param seat any
---@return boolean # boolean
function PutPlayerInVehicle(id, vehicle, seat) end

---Makes the player get out.
---@param id integer|integer[]
---@return boolean # boolean
function RemovePlayerFromVehicle(id) end

---Locked: nobody can get in by themselves. Getting out always works.
---@param vehicle any
---@param locked any
---@return boolean # boolean
function SetVehicleLocked(vehicle, locked) end

---Whether SetVehicleLocked locked it.
---@param vehicle any
---@return boolean # boolean
function IsVehicleLocked(vehicle) end

---Only these players can get in by themselves: a player number or a list. nil gives it back to everybody.
---@param vehicle any
---@param players any
---@return boolean # boolean
function SetVehicleKeys(vehicle, players) end

---Off: it does not drive.
---@param vehicle any
---@param on any
---@return boolean # boolean
function SetVehicleEngineOn(vehicle, on) end

---Whether the engine is on.
---@param vehicle any
---@return boolean # boolean
function IsVehicleEngineOn(vehicle) end

---Headlights.
---@param vehicle any
---@param on any
---@return boolean # boolean
function SetVehicleLights(vehicle, on) end

---The lights on the roof, on vehicles that have them.
---@param vehicle any
---@param on any
---@return boolean # boolean
function SetVehicleSiren(vehicle, on) end

---The light inside.
---@param vehicle any
---@param on any
---@return boolean # boolean
function SetVehicleInteriorLight(vehicle, on) end

---Frozen: it stays where it is, also with a driver.
---@param vehicle any
---@param frozen any
---@return boolean # boolean
function SetVehicleFrozen(vehicle, frozen) end

---0 to 1000. At 0 it is a wreck and does not drive.
---@param vehicle any
---@return number # number
function GetVehicleHealth(vehicle) end

---0 to 1000. 0 wrecks it.
---@param vehicle any
---@param health any
---@return boolean # boolean
function SetVehicleHealth(vehicle, health) end

---Full health again, it drives, and dents and missing parts are gone.
---@param vehicle any
---@return boolean # boolean
function RepairVehicle(vehicle) end

---Crashes no longer cost health.
---@param vehicle any
---@param on any
---@return boolean # boolean
function SetVehicleInvincible(vehicle, on) end

---The fastest it goes. 0 = as the game made it, about 100 for cars.
---@param vehicle any
---@param kmh any
---@return boolean # boolean
function SetVehicleMaxSpeed(vehicle, kmh) end

---How hard it pulls away: 1 as the game made it, 0.1 to 3.
---@param vehicle any
---@param times any
---@return boolean # boolean
function SetVehiclePower(vehicle, times) end

---Whether that seat exists and nobody sits on it. 0 drives.
---@param vehicle any
---@param seat any
---@return boolean # boolean
function IsVehicleSeatFree(vehicle, seat) end

---Repaints it: a colour like 0xFFCC00FF, or nil for the one it comes with. The cars, the pickup, the taxis and the small van take any colour; on the others it may not show.
---@param vehicle any
---@param color any
---@return boolean # boolean
function SetVehicleColour(vehicle, color) end

---Its colour, or nil if it has the one it comes with.
---@param vehicle any
---@return number # number
function GetVehicleColour(vehicle) end

---0 to 100, shown to who sits in it. At 0 it does not drive. Your script counts it down. nil: no fuel gauge, and it always drives.
---@param vehicle any
---@param percent any
---@return boolean # boolean
function SetVehicleFuel(vehicle, percent) end

---Whole percent, or nil if no script set it.
---@param vehicle any
---@return number # number
function GetVehicleFuel(vehicle) end

---Its number, up to 10 letters. Players read it when they stand next to it.
---@param vehicle any
---@param text string
---@return boolean # boolean
function SetVehiclePlate(vehicle, text) end

---Empty if it has none.
---@param vehicle any
---@return string # text
function GetVehiclePlate(vehicle) end

---Everything worth saving: model, colour, health, fuel, plate, maxSpeed, reverseSpeed, power, missing parts, locked, coords and heading.
---@param vehicle any
---@return any # table
function GetVehicleProperties(vehicle) end

---Gives a vehicle what GetVehicleProperties returned: colour, health, fuel, plate, maxSpeed, reverseSpeed, power, missing parts and locked, as far as they are in the table. It does not move it.
---@param vehicle any
---@param properties any
---@return boolean # boolean
function SetVehicleProperties(vehicle, properties) end

---Which players can see it: those in the same routing bucket. New ones are in 0; -1 = all buckets. Who sits in it keeps it.
---@param vehicle any
---@param bucket integer
---@return boolean # boolean
function SetVehicleRoutingBucket(vehicle, bucket) end

---The bucket it is in.
---@param vehicle any
---@return number # number
function GetVehicleRoutingBucket(vehicle) end

---The fastest it goes backwards, up to 180. 0 = as the game made it.
---@param vehicle any
---@param kmh any
---@return boolean # boolean
function SetVehicleReverseSpeed(vehicle, kmh) end

---km/h, as SetVehicleMaxSpeed set it; 0 = as the game made it.
---@param vehicle any
---@return number # number
function GetVehicleMaxSpeed(vehicle) end

---As SetVehiclePower set it; 1 = as the game made it.
---@param vehicle any
---@return number # number
function GetVehiclePower(vehicle) end

---Sounds its horn once, for everybody near. Drivers do it with H, which triggers vehicleHorn. The game has horns for cars; false if it has just sounded.
---@param vehicle any
---@return boolean # boolean
function SoundVehicleHorn(vehicle) end

---Takes a part off until RepairVehicle: door_front_left, door_front_right, door_rear_left, door_rear_right, bonnet, boot, bumper_front, bumper_rear, wheels_front, wheels_rear or windows. A vehicle without that part stays as it is.
---@param vehicle any
---@param part any
---@return boolean # boolean
function BreakVehiclePart(vehicle, part) end

---Whether BreakVehiclePart took it off. Parts lost in a crash are not known here.
---@param vehicle any
---@param part any
---@return boolean # boolean
function IsVehiclePartMissing(vehicle, part) end

---The names of the parts BreakVehiclePart took off.
---@param vehicle any
---@return table[] # list
function GetVehicleMissingParts(vehicle) end

---A dent and scratches that cost no health, for the players who are near now. ahead: 1 = the front, -1 = the back; right: 1 = the right side, -1 = the left; strength 0 to 1 (default 0.5).
---@param vehicle any
---@param ahead any
---@param right any
---@param strength any
---@return boolean # boolean
function DentVehicle(vehicle, ahead, right, strength) end

---Pushes it: metres per second as a vector3. Works with and without a driver; without one it rolls to a stop. false and a reason if it is towed, frozen, on a route, or no player is near.
---@param vehicle any
---@param velocity any
---@return boolean # boolean
function SetVehicleVelocity(vehicle, velocity) end

---Hitches a vehicle up behind another one; it follows until ReleaseTowedVehicle. Within 50 m, one behind each, nobody at its wheel. Riding along in it works. false and a reason if not.
---@param vehicle any
---@param by any
---@return boolean # boolean
function TowVehicle(vehicle, by) end

---Lets go of a towed vehicle where it is.
---@param vehicle any
---@return boolean # boolean
function ReleaseTowedVehicle(vehicle) end

---The one it hangs behind, or nil.
---@param vehicle any
---@return any # vehicle
function GetVehicleTowedBy(vehicle) end

---The one that hangs behind it, or nil.
---@param vehicle any
---@return any # vehicle
function GetVehicleTowing(vehicle) end

---The server drives it along up to 500 points, the same for every player: buses, taxis, convoys. Players can ride along. Take the points on the road, for example with GetVehicleCoords while driving; it does not steer around anything. vehicleArrived comes at the end; with loop it goes round until StopVehicleRoute.
---@param vehicle any
---@param points any
---@param kmh any
---@param loop any
---@return boolean # boolean
function SetVehicleRoute(vehicle, points, kmh, loop) end

---It stops where it is and players can drive it again.
---@param vehicle any
---@return boolean # boolean
function StopVehicleRoute(vehicle) end

---Whether SetVehicleRoute still drives it.
---@param vehicle any
---@return boolean # boolean
function IsVehicleOnRoute(vehicle) end

---Puts it on its wheels where it is.
---@param vehicle any
---@return boolean # boolean
function SetVehicleOnGround(vehicle) end

---Degrees, -180 to 180. Nose up and leaning to the right are positive.
---@param vehicle any
---@return any # pitch
---@return any # roll
---@return any # yaw
function GetVehicleRotation(vehicle) end

---false when it lies on its side or roof.
---@param vehicle any
---@return boolean # boolean
function IsVehicleUpright(vehicle) end

---Whether it stands still.
---@param vehicle any
---@return boolean # boolean
function IsVehicleStopped(vehicle) end

---What its driver does: -1 to 1 (right is positive), -1 to 1 (backwards is negative), 0 to 1.
---@param vehicle any
---@return any # steering
---@return any # throttle
---@return any # brake
function GetVehicleControls(vehicle) end

---The player who drives it or drove it last, or nil if they left or nobody did.
---@param vehicle any
---@return integer? # id
function GetVehicleLastDriver(vehicle) end

---Whether SetVehicleLights turned the headlights on.
---@param vehicle any
---@return boolean # boolean
function AreVehicleLightsOn(vehicle) end

---Whether SetVehicleSiren turned it on.
---@param vehicle any
---@return boolean # boolean
function IsVehicleSirenOn(vehicle) end

---Whether SetVehicleFrozen holds it.
---@param vehicle any
---@return boolean # boolean
function IsVehicleFrozen(vehicle) end

---Whether SetVehicleInvincible protects it.
---@param vehicle any
---@return boolean # boolean
function IsVehicleInvincible(vehicle) end

---Makes a kind of gun, or changes the one with this name for everybody at once. options, all optional: label, damage (20, of one pellet), headshot (1.5 times the damage), legshot (1 times), vehicleDamage (1 times), range (150 metres), falloff (0.5 = half the damage at the end of the range), shotsPerMinute (600), automatic (true), magazine (30), maxAmmo (180), ammo (a name such as '9mm': guns with the same one share their rounds outside the magazines), reload (2.2 seconds), spread (1 degree while aiming, hipSpread times that without), hipSpread (2.5), recoil (0; degrees the view goes up with each shot, experimental), silent (false), fromVehicle (true, where SetVehicleShooting allows it), pellets (1 to 12), model ('rifle', 'pistol', 'shotgun', 'sniper', or 'Package:Path.Of.Mesh'; experimental, a game that can't load it shows the rifle), scale (1), offset ({0, 0, 0}, moves the model in the hand: metres along the barrel, sideways, up), animations (true; false = the player's own character does not aim and reload with the thugs' movements, experimental). It stays when the resource stops.
---@param name string
---@param options table|boolean|nil
---@return boolean # boolean
function RegisterWeapon(name, options) end

---Removes a kind of gun and takes it from everybody.
---@param name string
---@return boolean # boolean
function UnregisterWeapon(name) end

---Every kind: {name, label, damage, headshot, legshot, vehicleDamage, range, falloff, shotsPerMinute, automatic, magazine, maxAmmo, ammo, reload, spread, hipSpread, recoil, pellets, silent, fromVehicle, model, scale, offset, animations}.
---@return table[] # list of weapons
function GetWeapons() end

---Gives a gun with this many rounds, first into the magazine (none = one full magazine). A player who has it already only gets the ammo. false if they carry 16 kinds. Not saved: they are gone when the player leaves, unless your script keeps them with SetPlayerData.
---@param id integer|integer[]
---@param weapon any
---@param ammo any
---@return boolean # boolean
function GiveWeapon(id, weapon, ammo) end

---Takes a gun and its ammo away, and what was on it. Rounds of a shared type of ammo stay with the player.
---@param id integer|integer[]
---@param weapon any
---@return boolean # boolean
function RemoveWeapon(id, weapon) end

---Takes every gun away.
---@param id integer|integer[]
---@return boolean # boolean
function RemoveAllWeapons(id) end

---Whether they carry it.
---@param id integer|integer[]
---@param weapon any
---@return boolean # boolean
function HasWeapon(id, weapon) end

---What they carry: {name, label, clip, ammo}. clip = rounds in the magazine, ammo = the rest. nil if the player has left.
---@param id integer|integer[]
---@return table[] # list of weapons
function GetPlayerWeapons(id) end

---The gun in their hand, nil if none.
---@param id integer|integer[]
---@return string? # name
function GetCurrentWeapon(id) end

---Puts a gun they carry into their hand; nil puts it away.
---@param id integer|integer[]
---@param weapon any
---@return boolean # boolean
function SetCurrentWeapon(id, weapon) end

---Rounds in the magazine and outside it. nil if they don't have the gun.
---@param id integer|integer[]
---@param weapon any
---@return any # clip
---@return any # ammo
function GetWeaponAmmo(id, weapon) end

---Sets the rounds outside the magazine and, if given, in it.
---@param id integer|integer[]
---@param weapon any
---@param ammo any
---@param clip any
---@return boolean # boolean
function SetWeaponAmmo(id, weapon, ammo, clip) end

---Adds rounds to a gun they carry, up to its maxAmmo.
---@param id integer|integer[]
---@param weapon any
---@param ammo any
---@return boolean # boolean
function AddWeaponAmmo(id, weapon, ammo) end

---false = the server refuses every shot of this player, for example in a safe zone. Lasts until they leave.
---@param id integer|integer[]
---@param allowed boolean
---@return boolean # boolean
function SetPlayerCanShoot(id, allowed) end

---What SetPlayerCanShoot was set to; true at first.
---@param id integer|integer[]
---@return boolean # boolean
function CanPlayerShoot(id) end

---Whether they aim a gun right now.
---@param id integer|integer[]
---@return boolean # boolean
function IsPlayerAiming(id) end

---Whether they reload right now.
---@param id integer|integer[]
---@return boolean # boolean
function IsPlayerReloading(id) end

---Makes them reload the gun in their hand. false if the magazine is full, there are no rounds, or they reload already.
---@param id integer|integer[]
---@return boolean # boolean
function ReloadPlayerWeapon(id) end

---Where a player who aims points the gun, in degrees; pitch above 0 is up. nil if they don't aim.
---@param id integer|integer[]
---@return any # yaw
---@return any # pitch
function GetPlayerAimAngles(id) end

---Who may shoot from vehicles on this server: 'off' (at first), 'passengers' or 'everyone'. server.cfg: gun_from_vehicles 0, 1 or 2. Experimental: others see the gun only while it is used.
---@param who any
---@return boolean # boolean
function SetVehicleShooting(who) end

---true = reloading costs them no rounds; with noReload the magazine never gets empty either. Lasts until they leave.
---@param id integer|integer[]
---@param on any
---@param noReload any
---@return boolean # boolean
function SetPlayerInfiniteAmmo(id, on, noReload) end

---Times the damage this player does with guns, 0 to 100. 1 = normal. Lasts until they leave.
---@param id integer|integer[]
---@param factor any
---@return boolean # boolean
function SetPlayerWeaponDamageModifier(id, factor) end

---Times the damage guns do to this player: 0.5 = half, for example with body armour. Lasts until they leave.
---@param id integer|integer[]
---@param factor any
---@return boolean # boolean
function SetPlayerWeaponDefenseModifier(id, factor) end

---Rounds of a shared type of ammo (RegisterWeapon: ammo) outside the magazines, also without a gun for them. nil if the player has left.
---@param id integer|integer[]
---@param ammo any
---@return number # number
function GetPlayerAmmo(id, ammo) end

---Sets them, up to the highest maxAmmo of the guns that use this type. false if no gun does.
---@param id integer|integer[]
---@param ammo any
---@param rounds any
---@return boolean # boolean
function SetPlayerAmmo(id, ammo, rounds) end

---Adds rounds of a shared type.
---@param id integer|integer[]
---@param ammo any
---@param rounds any
---@return boolean # boolean
function AddPlayerAmmo(id, ammo, rounds) end

---Makes something that can be put on a gun, or changes it for everybody who has it. options, all optional: label, weapons (a list of the guns it fits, none = all), silent (true = others don't hear the shots), and numbers that are times the gun's own: damage, range, spread, hipSpread, recoil, reload, magazine. It changes how the gun works, not how it looks: the game has no models for this.
---@param name string
---@param options table|boolean|nil
---@return boolean # boolean
function RegisterWeaponComponent(name, options) end

---Removes a component, also from every gun.
---@param name string
---@return boolean # boolean
function UnregisterWeaponComponent(name) end

---Every component: {name, label, weapons, silent, damage, range, spread, hipSpread, recoil, reload, magazine}.
---@return table[] # list of components
function GetWeaponComponents() end

---Puts a component on a gun they carry. false if they don't carry it, the component does not fit, or it is on already. Gone with the gun.
---@param id integer|integer[]
---@param weapon any
---@param component any
---@return boolean # boolean
function GiveWeaponComponent(id, weapon, component) end

---Takes it off.
---@param id integer|integer[]
---@param weapon any
---@param component any
---@return boolean # boolean
function RemoveWeaponComponent(id, weapon, component) end

---Whether it is on their gun.
---@param id integer|integer[]
---@param weapon any
---@param component any
---@return boolean # boolean
function HasWeaponComponent(id, weapon, component) end

---What is on their gun.
---@param id integer|integer[]
---@param weapon any
---@return table[] # list of names
function GetPlayerWeaponComponents(id, weapon) end

---Their gun with everything that is on it, as in GetWeapons.
---@param id integer|integer[]
---@param weapon any
---@return any # weapon
function GetPlayerWeaponStats(id, weapon) end

---What the server counted since they joined: {shots, hits, headshots, walls, disputed, refused}. walls = hits other players' games saw a wall in front of; disputed = only the one who was hit says so; refused = shots that could not be true. For staff to judge, not proof. nil if the player has left.
---@param id integer|integer[]
---@return any # table
function GetPlayerShotStats(id) end

---Asks a web service and calls callback(status, body, headers) when the answer is there; everything goes on meanwhile. method is "GET" if you don't say, data is text (json.encode a table), headers a table. status is the web server's number, 200 = fine; 0 means there was no answer, and body then says why. The names in headers are in lower case. https:// and http://, at most 30 seconds, 8 MB of answer, 1 MB sent and 64 waiting for each resource. Addresses inside your own network are refused unless server.cfg says set http_allow_private 1.
---@param url string
---@param callback? function
---@param method? string
---@param data? string
---@param headers? table<string, string>
function PerformHttpRequest(url, callback, method, data, headers) end

---The same, but waits here for the answer.
---@param url string
---@param method? string
---@param data? string
---@param headers? table<string, string>
---@return integer # status
---@return string # body
---@return table<string, string> # headers
function PerformHttpRequestAwait(url, method, data, headers) end

---The same as KickPlayer, under FiveM's name. Also works for a player who is held by playerConnecting.
---@param id integer|integer[]
---@param reason? string
---@return boolean # boolean
function DropPlayer(id, reason) end

---Who the player is, whatever character they use: {"account:NAME", "accountid:NUMBER"}. The number never changes. Empty for guests. There are no IP addresses here on purpose.
---@param id integer|integer[]
---@return string[] # list of texts
function GetPlayerIdentifiers(id) end

---Moves the player into another copy of the city, at once: for apartments, missions, a match of their own. Players only see, hear nearby, and fight those in the same bucket, and only meet shared entities in it. 0 is the normal city. Crew radio, private messages and /ooc still reach everybody. It goes back to 0 when they leave or change character.
---@param id integer|integer[]
---@param bucket integer
---@return boolean # boolean
function SetPlayerRoutingBucket(id, bucket) end

---The bucket the player is in, 0 for the normal city.
---@param id integer|integer[]
---@return integer # bucket
function GetPlayerRoutingBucket(id) end

---Moves a shared entity into a bucket: only players in it see it. New ones are in 0; -1 = all buckets.
---@param entity integer
---@param bucket integer
---@return boolean # boolean
function SetEntityRoutingBucket(entity, bucket) end

---The bucket a shared entity is in. nil if it does not exist.
---@param entity integer
---@return integer # bucket
function GetEntityRoutingBucket(entity) end

---Shows one of the ready-made values to players: "money" (cash and bank), "job" (job and duty), "wanted" (stars) or "crews" (crews and turf). All are off at the start, so a server without them shows nothing about them. The first change of such a value, AddPlayerMoney for example, switches its system on too. It goes off when no running resource uses it any more; the values stay saved.
---@param system any
function EnableSystem(system) end

---Whether a resource uses that system right now.
---@param system any
---@return boolean # boolean
function IsSystemEnabled(system) end

---Switches the system "crews" on and sets its rules. rules is a table: commands (true = the server's own /crew, /turf and /c; false = only your scripts change crews), maxMembers (1 to 200), foundCost (dollars from the founder's cash), captureSeconds (how long a crew has to stand in a zone to take it; 0 = that does nothing), lockSeconds (how long a zone is safe after that), turfPay (dollars into the vault for each zone), turfPayMinutes. What is left out: no commands, 16 members, everything else 0. Without the system "money" nothing costs or pays anything. The rules go back to that when no resource uses crews any more.
---@param rules any
function SetCrewRules(rules) end

---Raises the event in a player's game, in client scripts that called RegisterNetEvent for it. id can be -1 for everyone or a list. false if a player is not in the city.
---@param event string
---@param id integer|integer[]
---@param ... any
---@return boolean # boolean
function TriggerClientEvent(event, id, ...) end

---The same as TriggerClientEvent, for scripts from elsewhere: big events are always sent in pieces, so the speed is not needed.
---@param event string
---@param id integer|integer[]
---@param bytesPerSecond any
---@param ... any
---@return boolean # boolean
function TriggerLatentClientEvent(event, id, bytesPerSecond, ...) end

---Lets client scripts raise this event here with TriggerServerEvent, and adds the handler if one is given. In the handler the global `source` is the player's number: keep it in a local before any Wait. Check everything a player sends.
---@param event string
---@param handler? function
function RegisterNetEvent(event, handler) end

---The older name of RegisterNetEvent.
---@param event string
---@param handler? function
function RegisterServerEvent(event, handler) end

---true: this is the server. For scripts that run on both sides (shared_scripts).
---@return boolean # boolean
function IsDuplicityVersion() end

---handler(bag, key, value) after a state changed, a moment later. key and bag may be nil for all. Bags are 'global', 'player:ID' and 'entity:NUMBER'.
---@param key any
---@param bag any
---@param handler function
---@return number # number
function AddStateBagChangeHandler(key, bag, handler) end

---Takes it back.
---@param number any
function RemoveStateBagChangeHandler(number) end

---Runs another Lua file of this resource once and gives what it returns: `require 'modules.shop'` is modules/shop.lua. In client scripts the file has to be named in client_files.
---@param module any
---@return any # value
function require(module) end

---Answers TriggerServerCallback(name, ...) of client scripts: handler(id, ...) may wait, and what it returns goes back. Check what a player sends, as in any event.
---@param name string
---@param handler function
function RegisterServerCallback(name, handler) end

---Asks a player's game and waits for the answer of RegisterClientCallback there. nil after 15 seconds, if they left, or if nobody answers. The answer comes from the player's PC: don't trust it with money.
---@param id integer|integer[]
---@param name string
---@param ... any
---@return any # values
function TriggerClientCallback(id, name, ...) end

---Starts another resource, a moment later. false if there is none with this name.
---@param name string
---@return boolean # boolean
function StartResource(name) end

---Stops a resource, a moment later; also this one.
---@param name string
---@return boolean # boolean
function StopResource(name) end

---Stops and starts it again. If its files have a mistake, it keeps running as it was.
---@param name string
---@return boolean # boolean
function RestartResource(name) end

---Changes a setting while the server runs, for all resources. Not saved. false if the command line set it: that stays.
---@param name string
---@param value any
---@return boolean # boolean
function SetConvar(name, value) end

---The same, and the players' scripts can read it with GetConvar. In server.cfg: setr NAME VALUE.
---@param name string
---@param value any
---@return boolean # boolean
function SetConvarReplicated(name, value) end

---Runs a line as if it was typed into the server's console, such as "restart shops" or the name of a command from RegisterCommand (its handler gets the player number 0). false if nobody knows the command.
---@param line any
---@return boolean # boolean
function ExecuteCommand(line) end

---Every command of every resource: {name, resource, help, group, role, permission}.
---@return table[] # list of commands
function GetRegisteredCommands() end

---Every resource the server has found: {name, state, version, author, description}. state is as in GetResourceState.
---@return table[] # list of resources
function GetResources() end

---What a batmanifest.lua says after that word, your own words included: with `my_setting 'x'` in it, GetResourceMetadata(name, 'my_setting') is 'x'. index counts from 0 when there are several. nil if there is nothing.
---@param resource any
---@param word any
---@param index any
---@return string # text
function GetResourceMetadata(resource, word, index) end

---How many there are.
---@param resource any
---@param word any
---@return number # number
function GetNumResourceMetadata(resource, word) end

---How many players are in the city.
---@return number # number
function GetNumPlayers() end

---One of GetPlayerIdentifiers: type is "account" or "accountid". nil for guests.
---@param id integer|integer[]
---@param type any
---@return string # text
function GetPlayerIdentifierByType(id, type) end

---Everybody in that copy of the city.
---@param bucket integer
---@return integer[] # list of ids
function GetPlayersInBucket(bucket) end

---Bans an account and disconnects it, for good or for that many minutes. who is a player number or the name of an account, so it works for people who have left too. false for guests: use KickPlayer.
---@param who any
---@param reason? string
---@param minutes any
---@return boolean # boolean
function BanPlayer(who, reason, minutes) end

---The nearest other player in the same bucket and how far away they are. nil if nobody is within that distance.
---@param id integer|integer[]
---@param metres any
---@return integer? # id
---@return number? # metres
function GetClosestPlayer(id, metres) end

---Makes a text from which nobody gets the password back, to keep in a database: for lockers, phones, web logins. It takes the server some hundredths of a second, so not in loops.
---@param password any
---@return string # text
function GetPasswordHash(password) end

---Whether it is the password of a GetPasswordHash.
---@param password any
---@param hash any
---@return boolean # boolean
function VerifyPasswordHash(password, hash) end

---Lifts a ban, by the name of the account.
---@param account string
---@return boolean # boolean
function UnbanPlayer(account) end

---Neither typed nor spoken words of the player reach anybody for that long, up to 43200 minutes (30 days), and also after they come back. 0 ends it.
---@param id integer|integer[]
---@param minutes any
---@return boolean # boolean
function MutePlayer(id, minutes) end

---Answers requests from outside to http://SERVER:PORT/RESOURCE/..., for a website, a Discord bot or a payment service that calls back. handler(req, res): req has method, path (what follows the name of the resource, with its question mark part), headers (names in lower case), body and address; res.writeHead(status, headers) if you need it, then res.send(text), within 30 seconds. Off until server.cfg has set http_port NUMBER; the result is 0 then. Only this computer can reach it unless set http_public 1. One handler for each resource.
---@param run function
---@return any # port
function SetHttpHandler(run) end

---How far a player's voice carries when they "talk" (20 as built), "whisper" (4) or "shout" (50). 0 switches that mode off, nothing brings back the standard. id -1 = everyone, also those who join later.
---@param id integer|integer[]
---@param mode any
---@param metres any
---@return boolean # boolean
function SetVoiceRange(id, mode, metres) end

---The same for one player's normal talking: 60 for a megaphone, 2 for a gag. nil: as before.
---@param id integer|integer[]
---@param metres any
---@return boolean # boolean
function SetPlayerVoiceRange(id, metres) end

---How far this player's voice carries right now, as all resources together left it.
---@param id integer|integer[]
---@param mode any
---@return number? # metres
function GetVoiceRange(id, mode) end

---Nobody hears this player on voice chat, on no channel either. Typing still works; staff mute both with /mute.
---@param id integer|integer[]
---@param on any
---@return boolean # boolean
function SetPlayerVoiceMuted(id, on) end

---Whether any resource muted this player with SetPlayerVoiceMuted.
---@param id integer|integer[]
---@return boolean # boolean
function IsPlayerVoiceMuted(id) end

---This player hears nobody on voice chat: knocked out, in a sealed room.
---@param id integer|integer[]
---@param on any
---@return boolean # boolean
function SetPlayerDeafened(id, on) end

---With false the first player never hears the second, on any way. true takes it back.
---@param listener any
---@param speaker any
---@param hears any
---@return boolean # boolean
function SetPlayerHearsPlayer(listener, speaker, hears) end

---Tunes the player's radio (the radio mode of the voice key) to one channel, a text or a number of yours: everybody on it hears them, wherever they are. Replaces the one this resource set before and the radio of their crew. nil = off.
---@param id integer|integer[]
---@param channel any
---@return boolean # boolean
function SetPlayerRadioChannel(id, channel) end

---That channel, or nil.
---@param id integer|integer[]
---@return string # text
function GetPlayerRadioChannel(id) end

---Puts the player into a call, for phones, intercoms or conferences: all with the same call hear each other from anywhere, just by talking. nil hangs up.
---@param id integer|integer[]
---@param call any
---@return boolean # boolean
function SetPlayerVoiceCall(id, call) end

---That call, or nil.
---@param id integer|integer[]
---@return string # text
function GetPlayerVoiceCall(id) end

---The same with more to choose, and in several channels at once: scanners, dispatchers, loudspeakers. talk = false: only listens. always = true: everything they say goes there, not only the radio mode. sound = "radio" or "clear": how they hear it. label: what their badge says in radio mode.
---@param id integer|integer[]
---@param channel any
---@param _talk__always__sound__label_ any
function AddPlayerToVoiceChannel(id, channel, _talk__always__sound__label_) end

---Takes the player out of a channel this resource put them in; without a channel out of all of them. false = they were in none.
---@param id integer|integer[]
---@param channel any
---@return boolean # boolean
function RemovePlayerFromVoiceChannel(id, channel) end

---Everybody in a channel.
---@param channel any
---@return integer[] # list of ids
function GetVoiceChannelPlayers(channel) end

---The channels a player is in.
---@param id integer|integer[]
---@return table[] # list of names
function GetPlayerVoiceChannels(id) end

---Whether the player talks right now, and how: talk, whisper, shout or radio. See also the event playerStartedTalking.
---@param id integer|integer[]
---@return boolean # boolean
---@return any # mode
function IsPlayerTalking(id) end

---Name of the player's crew. nil without one.
---@param id integer|integer[]
---@return string # text
function GetPlayerCrew(id) end

---account is "cash" or "bank". nil for guests.
---@param id integer|integer[]
---@param account string
---@return integer? # dollars
function GetPlayerMoney(id, account) end

---Gives money. The reason is kept in the server's money log. Saved at once; everything a script changes without a Wait in between is saved together or not at all.
---@param id integer|integer[]
---@param account string
---@param amount integer
---@param reason? string
---@return boolean # boolean
function AddPlayerMoney(id, account, amount, reason) end

---Takes money. false, and nothing is taken, if the player has less than that: always check the result before handing something over.
---@param id integer|integer[]
---@param account string
---@param amount integer
---@param reason? string
---@return boolean # boolean
function RemovePlayerMoney(id, account, amount, reason) end

---Moves money between two players. false if it does not work out for both.
---@param from? integer
---@param to number
---@param account string
---@param amount integer
---@param reason? string
---@return boolean # boolean
function TransferPlayerMoney(from, to, account, amount, reason) end

---Reads an amount somebody typed: 250, $1,250, or "all" (gives the second argument). nil if it is not a whole number above zero.
---@param text string
---@param all any
---@return integer? # dollars
function ParseMoney(text, all) end

---1250 becomes $1,250.
---@param amount integer
---@return string # text
function FormatMoney(amount) end

---The job title shown on the HUD, and whether the player is on duty. nil for guests.
---@param id integer|integer[]
---@return string? # title
---@return boolean? # onDuty
function GetPlayerJob(id) end

---Any title of up to 31 characters. What a title means and pays is up to your scripts.
---@param id integer|integer[]
---@param title string
---@return boolean # boolean
function SetPlayerJob(id, title) end

---Clocks the player in or out.
---@param id integer|integer[]
---@param onDuty any
---@return boolean # boolean
function SetPlayerDuty(id, onDuty) end

---Progress toward the next paycheck, saved with the character.
---@param id integer|integer[]
---@return number? # seconds
---@return integer? # dollars
function GetPlayerPay(id) end

---Sets that progress.
---@param id integer|integer[]
---@param seconds any
---@param dollars any
---@return boolean # boolean
function SetPlayerPay(id, seconds, dollars) end

---Wanted stars.
---@param id integer|integer[]
---@return integer? # 0 to 5
function GetPlayerWanted(id) end

---Sets the wanted stars, 0 to 5.
---@param id integer|integer[]
---@param stars integer
---@return boolean # boolean
function SetPlayerWanted(id, stars) end

---Adds a line to the character's criminal record. officer (an id) is optional.
---@param id integer|integer[]
---@param text string
---@param officer? integer
---@return boolean # boolean
function AddPlayerRecord(id, text, officer) end

---The last 8 lines of the record, newest first. Waits for the database, so other things can happen meanwhile.
---@param id integer|integer[]
---@return string[] # list of texts
function GetPlayerRecords(id) end

---Every crew: {crew, name, tag, vault, zones, members = {{character, name, rank, id}, ...}}. crew is its number; a member's id is only there while they are in the city.
---@return table[] # list of crews
function GetCrews() end

---The player's crew in the same form, and their rank: member, officer or boss. nil without a crew.
---@param id integer|integer[]
---@return table? # crew
---@return string? # rank
function GetPlayerCrewInfo(id) end

---Puts money into a crew's vault, or takes it with a negative amount. false if there is no such crew or not enough in it.
---@param crew any
---@param amount integer
---@return boolean # boolean
function AddCrewMoney(crew, amount) end

---Starts a crew with that player as its boss, free of charge. The name has 3 to 24 letters, the tag 2 to 4. nil and the reason if it can't be, for example because the name is taken.
---@param id integer|integer[]
---@param name string
---@param tag any
---@return table? # crew
---@return string? # reason
function CreateCrew(id, name, tag) end

---Ends a crew. Its turf is nobody's again and its vault is gone: pay it out first if somebody should have it.
---@param crew any
---@return boolean # boolean
function DisbandCrew(crew) end

---Gives a crew another name and tag.
---@param crew any
---@param name string
---@param tag any
---@return boolean # boolean
---@return string? # reason
function SetCrewName(crew, name, tag) end

---Puts a player into a crew without an invitation. rank is member (as when left out), officer or boss; a new boss makes the old one an officer. A character is in one crew at a time.
---@param crew any
---@param id integer|integer[]
---@param rank any
---@return boolean # boolean
---@return string? # reason
function AddCrewMember(crew, id, rank) end

---Takes a character out of a crew, also one who is away. character is the number from the crew's members. If it was the boss, the next in rank takes over; after the last member the crew ends.
---@param crew any
---@param character any
---@return boolean # boolean
function RemoveCrewMember(crew, character) end

---member, officer or boss. A crew always has one boss: to replace them, make somebody else boss.
---@param crew any
---@param character any
---@param rank any
---@return boolean # boolean
function SetCrewMemberRank(crew, character, rank) end

---Makes a zone crews can take, saved for good. radius is 10 to 500 metres; zones can't overlap.
---@param name string
---@param coords vector3
---@param radius? number
---@return any # zone
---@return string? # reason
function CreateTurf(name, coords, radius) end

---Takes a zone off the map for good.
---@param zone any
---@return boolean # boolean
function RemoveTurf(zone) end

---Gives a zone to a crew, or to nobody with nil. Doesn't raise turfTaken.
---@param zone any
---@param crew any
---@return boolean # boolean
function SetTurfOwner(zone, crew) end

---Every zone: {zone, name, coords, radius, crew}. crew is the number of the crew that holds it, if any.
---@return table[] # list of zones
function GetTurf() end

---Decides what the character creator asks and offers, all in one table: title, intro, fields, labels, steps, birthYears, height, backstory, faces, maxCharacters, crews, districts, trades. What you leave out stays as it is without scripts. The server enforces the rules too. They end when this resource stops. Every key is explained in [character-creator.md](character-creator.md).
---@param rules any
function SetCreatorRules(rules) end

---The rules in force right now, in the form SetCreatorRules takes, with everything filled in.
---@return any # table
function GetCreatorRules() end

---Back to the creator the server has without scripts.
function ResetCreatorRules() end

---Every look there is: {look, group, players, face}. players: whether normal players may wear it on this server. face: whether its head can be used for other looks.
---@return table[] # list of looks
function GetLooks() end

---true: after signing in, players see this resource's web page (ui_page) instead of our character list and creator. Fill it in the event characterSelect. Our own screens come back by themselves for a player whose game can't show the page, and for everybody when this resource stops. Signing in is never part of the page.
---@param on any
function SetCreatorPage(on) end

---The characters of a player who has signed in but is not in the city yet. Each one: {character, first, last, birth = {year, month, day}, height, hometown, backstory, district, districtName, trade, tradeName, look, head, cash, bank, job, created, lastPlayed}. nil for anybody else.
---@param id integer|integer[]
---@return table[] # list of characters
function GetPlayerCharacters(id) end

---The same for the character a player is in the city with: birth, height, hometown, backstory, district, trade. cash, bank and job are those from the moment they came in; use GetPlayerMoney and GetPlayerJob. nil for guests.
---@param id integer|integer[]
---@return any # character
function GetPlayerCharacterInfo(id) end

---Makes a character for a player who is at the character screen, by the same rules as the creator. character: {first, last, birth = '1950-12-31' or {year, month, day}, height, hometown, backstory, district, trade, look, head}, with the keys of the district and the trade. Gives the character's number, or nil and the reason. Waits for the database.
---@param id integer|integer[]
---@param character any
---@return number # number
---@return string? # reason
function CreateCharacter(id, character) end

---Sends a player from the character screen into the city as one of their own characters. The page is closed. Waits for the database.
---@param id integer|integer[]
---@param character any
---@return boolean # boolean
---@return string? # reason
function SelectCharacter(id, character) end

---Deletes one of the player's own characters, for good as far as the player can tell; the row stays in the database. Only while they are at the character screen. Waits for the database.
---@param id integer|integer[]
---@param character any
---@return boolean # boolean
---@return string? # reason
function DeleteCharacter(id, character) end

---Changes the saved look of one of the player's own characters, by the rules of the creator. Only while they are at the character screen; SetPlayerLook is for players in the city. Waits for the database.
---@param id integer|integer[]
---@param character any
---@param look string
---@param head? string
---@return boolean # boolean
---@return string? # reason
function SetCharacterLook(id, character, look, head) end

---Shows a look on the player's body while your page is up instead of the creator. Nothing is saved.
---@param id integer|integer[]
---@param look string
---@param head? string
---@return boolean # boolean
---@return string? # reason
function PreviewLook(id, look, head) end

---Hides, moves, resizes or fades one part of our HUD: status, wanted, compass, names, waypoint, notifications, title, phone, chat, voice, speakers, turf or joins (the chat lines about who comes and goes). x and y move it, in screen heights (0.1 = a tenth). What you leave out stays. id -1 = everyone, also those who join later. Guide: custom-hud.md.
---@param id integer|integer[]
---@param part any
---@param _visible__x__y__scale__opacity_ any
function SetHudPart(id, part, _visible__x__y__scale__opacity_) end

---Hides several parts: a list of names, or "all". Hidden phone: /phone raises the event hudPhone(id) instead, so you can open your own.
---@param id integer|integer[]
---@param parts any
function HideHudParts(id, parts) end

---Takes back what this resource did to our HUD; parts may be left out for all. Happens by itself when the resource stops.
---@param id integer|integer[]
---@param parts any
function ResetHud(id, parts) end

---Every part as {name, about, visible, x, y, scale, opacity}, as all resources together left it for this player. Without an id: as built.
---@param id integer|integer[]
---@return table[] # list of parts
function GetHudParts(id) end

---Writes on our plate in the top right corner whatever your server is about: big = the large text ("$415", "82 HP"), side = beside it, line = under it, icon = a name from ui-kit.md, stars = 0 to 5 under the plate. All of it optional; each call replaces the one before. Without a table: no plate. Nobody has one until a script sets it. id -1 = everyone, also those who join later.
---@param id integer|integer[]
---@param _big__side__line__icon__stars_ any
function SetHudStatus(id, _big__side__line__icon__stars_) end

---Sends live values to this resource's page as window messages {type = "hud", cash, coords, players, ...}, straight from the player's game. on = true, false, or {rate = 1 to 30 a second, groups = {"money", "character", "position", "voice", "players", "waypoint", "turf"}}.
---@param id integer|integer[]
---@param on any
function SetHudFeed(id, on) end

---Does what typing the line would do, as this player: talk, or a command with their own rights. For a chat box of your own. false for commands of the player's own game such as /voice.
---@param id integer|integer[]
---@param line any
---@return boolean # boolean
function SubmitChatLine(id, line) end

---The page also gets where this place is on the player's screen, as points[name], to hang something there. range in metres, left out = from anywhere; no coords = take it away. Needs SetHudFeed.
---@param id integer|integer[]
---@param name string
---@param coords vector3
---@param range any
function SetHudPoint(id, name, coords, range) end

---Moves the player to a place in the world.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean sent
function SetPlayerCoords(id, position, heading) end

---Asks the player's game where the character is at this moment. Waits for the player's game.
---@param id integer
---@return vector3? position
---@return number? heading
function GetPlayerCoordsNow(id) end

---Turns the player and the camera behind them.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param heading number degrees
---@return boolean sent
function SetPlayerHeading(id, heading) end

---Holds the player where they are, or lets them go.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param frozen boolean boolean
---@return boolean sent
function FreezePlayer(id, frozen) end

---Takes away or gives back control of the character; the camera can stay free.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param enabled boolean boolean
---@param keepCamera? boolean boolean
---@return boolean sent
function SetPlayerControl(id, enabled, keepCamera) end

---Makes the player immune to damage from their own game.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param invincible boolean boolean
---@return boolean sent
function SetPlayerInvincible(id, invincible) end

---Reads the character's health in the player's game. Waits for the player's game.
---@param id integer
---@return integer? health
---@return integer? maxHealth
function GetPlayerHealth(id) end

---Sets the character's health, from 1 up.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param health integer number
---@param maxHealth? integer number
---@return boolean sent
function SetPlayerHealth(id, health, maxHealth) end

---Hurts the player through the game's own damage, with its reaction.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param amount integer number
---@return boolean sent
function DamagePlayer(id, amount) end

---Knocks the player out. The game may show its own retry screen.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function KillPlayer(id) end

---Hides or shows the character on the player's own screen.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param visible boolean boolean
---@return boolean sent
function SetPlayerVisible(id, visible) end

---Makes the character walk and run slower or faster, 0.1 to 5 (1 = normal).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param scale number number
---@return boolean sent
function SetPlayerSpeedScale(id, scale) end

---Pushes the player; an upward push throws them into the air.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param velocity vector3 vector3, metres/s
---@return boolean sent
function SetPlayerVelocity(id, velocity) end

---Makes the character fall limp for a while; 0 gets them up.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param seconds number seconds
---@return boolean sent
function SetPlayerRagdoll(id, seconds) end

---Plays a loaded animation once or in a loop; GetPlayerAnims lists names such as Set:Anim.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param anim string text
---@param loop? boolean boolean
---@param speed? number number
---@return boolean sent
function PlayPlayerAnim(id, anim, loop, speed) end

---Ends the animation started by PlayPlayerAnim.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function StopPlayerAnim(id) end

---Gives or takes an ability, or all of them. Names and what is off at first: scripting.md, Batman's abilities.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param ability string text
---@param enabled boolean boolean
---@return boolean sent
function SetPlayerAbility(id, ability, enabled) end

---Tells how the character moves right now: walking, falling, none and so on. Waits for the player's game.
---@param id integer
---@return string? movement
---@return number? speed
---@return boolean? inVehicle
---@return boolean? ragdoll
---@return boolean? dead
function GetPlayerState(id) end

---Changes how hard gravity pulls on the player when falling, 0 to 5 (1 = normal).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param scale number number
---@return boolean sent
function SetPlayerGravity(id, scale) end

---Makes jumps lower or higher, 0 to 10 (1 = normal). Free jumps are rare here.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param scale number number
---@return boolean sent
function SetPlayerJumpHeight(id, scale) end

---Lists loaded animations whose Set:Anim name contains a text, one per line, as many as fit. Waits for the player's game.
---@param id integer
---@param filter? string text
---@return string? names
function GetPlayerAnims(id, filter) end

---Tells what the middle of the player's screen points at. Waits for the player's game.
---@param id integer
---@param range? number metres
---@return boolean? hit
---@return vector3? position
---@return string? what
function GetPlayerAim(id, range) end

---Makes the character smaller or bigger on their own screen, 0.5 to 2, with the space they take up.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param scale number number
---@return boolean sent
function SetPlayerScale(id, scale) end

---Tells the size set with SetPlayerScale; 1 is the usual size. Waits for the player's game.
---@param id integer
---@return number? scale
function GetPlayerScale(id) end

---Gives the game's own armour against blows or bullets: hits of the game's people take it away before the health.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param kind string text
---@param amount integer number
---@param most? integer number
---@return boolean sent
function SetPlayerArmour(id, kind, amount, most) end

---Reads the armour against blows and against bullets, and the most of each. Waits for the player's game.
---@param id integer
---@return integer? blows
---@return integer? bullets
---@return integer? mostBlows
---@return integer? mostBullets
function GetPlayerArmour(id) end

---Makes the character turn their head to a place.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@return boolean sent
function PlayerLookAt(id, position) end

---Ends PlayerLookAt.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function PlayerStopLooking(id) end

---Tells where a player's body is on this screen; not found if they are too far to be shown. Waits for the player's game.
---@param id integer
---@param target integer id
---@return boolean? found
---@return vector3? position
---@return number? heading
---@return number? speed
function GetPlayerPosition(id, target) end

---Tells whether another player's body was drawn on this screen just now. Waits for the player's game.
---@param id integer
---@param target integer id
---@return boolean? visible
function IsPlayerVisible(id, target) end

---Lists the other players shown within a range, nearest first, as ids with commas between them. Waits for the player's game.
---@param id integer
---@param range? number metres
---@return string? ids
function GetPlayersNearby(id, range) end

---Tells foot, crouch, air, glide, grapple, climb, perch, fight, vehicle, scene or down, and the velocity. Waits for the player's game.
---@param id integer
---@return string? state
---@return vector3? velocity
---@return number? speed
---@return boolean? crouched
function GetPlayerMovement(id) end

---Makes the player take a blow from another player, 0 = nobody. Always leaves 1 health; use SetPlayerDowned to knock out. Waits for the player's game.
---@param id integer
---@param attacker integer id
---@param damage integer number
---@param heavy? boolean boolean
---@return integer? health
function HitPlayer(id, attacker, damage, heavy) end

---The player takes a bullet from another one, 0 = nobody. They flinch now and then. Always leaves 1 health. Waits for the player's game.
---@param id integer
---@param attacker integer id
---@param damage integer number
---@return integer? health
function ShootPlayer(id, attacker, damage) end

---Slows down or speeds up this player's whole game, 0.1 to 4 (1 = normal).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param speed number number
---@return boolean sent
function SetGameSpeed(id, speed) end

---Shows or removes the game's own thugs and cars around the player.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param enabled boolean boolean
---@return boolean sent
function SetCrowdEnabled(id, enabled) end

---Changes gravity for loose things and people, 0 to 5 (1 = normal).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param scale number number
---@return boolean sent
function SetWorldGravity(id, scale) end

---Tells what a straight line hits first; target is player 3, npc 2, object 5, vehicle, person or world. Waits for the player's game.
---@param id integer
---@param from vector3 vector3
---@param to vector3 vector3
---@return boolean? hit
---@return vector3? position
---@return vector3? normal
---@return string? what
---@return string? target
function Raycast(id, from, to) end

---Finds the ground below a place that is loaded. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return boolean? found
---@return vector3? ground
function GetGroundZ(id, position) end

---Tells whether the city at a place is loaded, so somebody can stand there. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return boolean? loaded
function IsAreaLoaded(id, position) end

---Sets how much it rains: 0 is dry, 1 the game's own rain, 3 three times that.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param amount number number
---@return boolean sent
function SetRain(id, amount) end

---Makes lightning flash over the city, where the player looks or at a heading.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param strength? number number
---@param heading? number degrees
---@return boolean sent
function LightningStrike(id, strength, heading) end

---Tells the game's own name of the part of the map the player is in. Waits for the player's game.
---@param id integer
---@return string? area
function GetAreaName(id) end

---Stops or allows the lightning the game makes by itself.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param enabled boolean boolean
---@return boolean sent
function SetLightningEnabled(id, enabled) end

---Shows an explosion with sound and shake; with damage it hurts what is in the radius.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param damage? integer number
---@param radius? number metres
---@return boolean sent
function CreateExplosion(id, position, damage, radius) end

---Makes lightning strike at a place.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@return boolean sent
function LightningStrikeAt(id, position) end

---Tells whether rain falls on a place near the player, out of cover. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return boolean? raining
function IsRaining(id, position) end

---Lists doors near the player, one per line: x y z in metres, locked or unlocked, usable or off, opens or fixed. Waits for the player's game.
---@param id integer
---@param range? number metres
---@return string? doors
function ListDoors(id, range) end

---Locks or unlocks the door at a place; one that isn't loaded follows when it is. Waits for the player's game.
---@param id integer
---@param door vector3 vector3
---@param locked boolean boolean
---@return boolean? found
function SetDoorLocked(id, door, locked) end

---Decides whether the player is offered the door at a place at all. Waits for the player's game.
---@param id integer
---@param door vector3 vector3
---@param usable boolean boolean
---@return boolean? found
function SetDoorUsable(id, door, usable) end

---Swings a door open or shut; only those ListDoors calls opens can. Waits for the player's game.
---@param id integer
---@param door vector3 vector3
---@param open boolean boolean
---@return boolean? found
function SetDoorOpen(id, door, open) end

---Gives every door back the way the game had it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function ResetDoors(id) end

---Fades the screen to black or another colour and keeps it there.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param seconds? number seconds
---@param color? integer 0xRRGGBBAA
---@return boolean sent
function FadeScreenOut(id, seconds, color) end

---Brings the picture back after FadeScreenOut.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param seconds? number seconds
---@return boolean sent
function FadeScreenIn(id, seconds) end

---Shakes the camera, strength 0 to 1.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param strength number number
---@param seconds? number seconds
---@return boolean sent
function ShakeCamera(id, strength, seconds) end

---Changes how wide the camera looks, 10 to 150 degrees; 0 gives it back to the game.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param degrees number number
---@param seconds? number seconds
---@return boolean sent
function SetCameraFov(id, degrees, seconds) end

---Puts the camera at a place looking at another; calling it again glides there.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param lookAt vector3 vector3
---@param degrees? number number
---@param blend? number seconds
---@return boolean sent
function SetCamera(id, position, lookAt, degrees, blend) end

---Gives the camera back to the player.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blend? number seconds
---@return boolean sent
function ReleaseCamera(id, blend) end

---Follows another player who is close enough to be shown; 0 goes back.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param target integer id
---@return boolean sent
function SpectatePlayer(id, target) end

---Tells where the camera is and which way it looks. Waits for the player's game.
---@param id integer
---@return vector3? position
---@return vector3? direction
---@return number? degrees
function GetCamera(id) end

---Lays a colour over the picture; its last two digits say how strongly. 0 removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param color integer 0xRRGGBBAA
---@param seconds? number seconds
---@return boolean sent
function SetScreenTint(id, color, seconds) end

---Switches an effect of the game on or off: sway (the drunken camera of the fear gas), detective or flash (once).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param effect string text
---@param on? boolean boolean
---@return boolean sent
function SetScreenEffect(id, effect, on) end

---Slides cinema bars in or out at the top and bottom. Our HUD hides while they are in.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param on boolean boolean
---@return boolean sent
function SetLetterbox(id, on) end

---Tells where the camera is, its angles (pitch above 0 is up) and how wide it sees. Waits for the player's game.
---@param id integer
---@return vector3? position
---@return number? heading
---@return number? pitch
---@return number? degrees
---@return vector3? direction
function GetCameraView(id) end

---Tells what is in the middle of the screen: player, npc, object, vehicle, person, world or nothing. Waits for the player's game.
---@param id integer
---@param distance? number metres
---@return boolean? hit
---@return vector3? position
---@return string? kind
---@return integer? id
---@return vector3? normal
function RaycastFromCamera(id, distance) end

---Tells where a place is on the screen, from 0 to 1; walls are not looked at. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return boolean? onScreen
---@return number? x
---@return number? y
---@return number? distance
function WorldToScreen(id, position) end

---Tells the size of the game's picture in pixels. Waits for the player's game.
---@param id integer
---@return integer? width
---@return integer? height
function GetScreenSize(id) end

---Tells how long the last frame took and how many there are in a second. Waits for the player's game.
---@param id integer
---@return number? seconds
---@return number? perSecond
function GetFrameTime(id) end

---Shows a short message at the top of the screen.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param text string text
---@param color? integer 0xRRGGBBAA
---@return boolean sent
function ShowNotification(id, text, color) end

---Shows a hint such as "Press [E] to open"; without a time it stays until HideHelpText.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param text string text
---@param seconds? number seconds
---@return boolean sent
function ShowHelpText(id, text, seconds) end

---Takes the hint away.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function HideHelpText(id) end

---Shows a line of speech at the bottom of the screen.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param text string text
---@param seconds? number seconds
---@param speaker? string text
---@return boolean sent
function ShowSubtitle(id, text, seconds, speaker) end

---Shows a big title across the screen for a few seconds.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param title string text
---@param subtitle? string text
---@return boolean sent
function ShowTitle(id, title, subtitle) end

---Runs a progress bar and answers at its end; false if the player gave up. Waits for the player's game.
---@param id integer
---@param label string text
---@param seconds number seconds
---@param canCancel? boolean boolean
---@return boolean? finished
function ShowProgress(id, label, seconds, canCancel) end

---Ends the progress bar early.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function StopProgress(id) end

---Opens a list, one option per line (a tab sets a price apart), and answers with the chosen line, 0 if closed. Waits for the player's game.
---@param id integer
---@param title string text
---@param options string|string[] text
---@param description? string text
---@return integer? choice
function ShowMenu(id, title, options, description) end

---Closes the open menu, question or text box as if the player had.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function CloseMenu(id) end

---Asks the player to type something. Waits for the player's game.
---@param id integer
---@param title string text
---@param default? string text
---@param maxLength? integer number
---@return string? text
---@return boolean? ok
function ShowInput(id, title, default, maxLength) end

---Asks a yes or no question; with seconds, no answer in time is a no. Waits for the player's game.
---@param id integer
---@param title string text
---@param text? string text
---@param yes? string text
---@param no? string text
---@param seconds? number seconds
---@return boolean? accepted
function ShowConfirm(id, title, text, yes, no, seconds) end

---Hangs a text in the world, shown when the player is near. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param text string text
---@param color? integer 0xRRGGBBAA
---@param range? number metres
---@return integer? label
function AddLabel(id, position, text, color, range) end

---Draws a circle on the ground and sends markerEnter and markerLeave events. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param radius number metres
---@param color? integer 0xRRGGBBAA
---@param range? number metres
---@return integer? marker
function AddMarker(id, position, radius, color, range) end

---Shows a place with its distance on screen from anywhere. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param text string text
---@param color? integer 0xRRGGBBAA
---@return integer? blip
function AddBlip(id, position, text, color) end

---Changes the text of a label, marker or blip.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@param text string text
---@return boolean sent
function SetMarkerText(id, item, text) end

---Moves a label, marker or blip.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@param position vector3 vector3
---@return boolean sent
function MoveMarker(id, item, position) end

---Removes a label, marker or blip; 0 removes all of them.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@return boolean sent
function RemoveMarker(id, item) end

---Hides or shows our HUD (money, job, names); what scripts put on screen stays.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param visible boolean boolean
---@return boolean sent
function SetHudVisible(id, visible) end

---Hides or shows the game's own HUD.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param visible boolean boolean
---@return boolean sent
function SetGameHudVisible(id, visible) end

---Keeps a text on screen at x and y from 0 (left, top) to 1 (right, bottom); no text removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param slot string text
---@param text? string text
---@param x? number number
---@param y? number number
---@param color? integer 0xRRGGBBAA
---@param size? number number
---@return boolean sent
function SetHudText(id, slot, text, x, y, color, size) end

---Keeps a small bar such as hunger on screen, value 0 to 1; no value removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param slot string text
---@param value? number number
---@param label? string text
---@param color? integer 0xRRGGBBAA
---@return boolean sent
function SetHudBar(id, slot, value, label, color) end

---Shows a clock running down; 0 removes it. Sends countdownEnd.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param seconds number seconds
---@param label? string text
---@return boolean sent
function ShowCountdown(id, seconds, label) end

---Shows what a player says above their head here; 0 is the player themselves.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param target integer id
---@param text string text
---@param seconds? number seconds
---@return boolean sent
function ShowPlayerSpeech(id, target, text, seconds) end

---Puts a small line above another player's name, such as a rank; without a text it goes.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param target integer id
---@param text? string text
---@return boolean sent
function SetPlayerPlate(id, target, text) end

---Hides or shows the name above another player, for masks.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param target integer id
---@param visible boolean boolean
---@return boolean sent
function SetPlayerPlateVisible(id, target, visible) end

---Tells which key the player uses for an action of RegisterKey; empty if there is none. Waits for the player's game.
---@param id integer
---@param action string text
---@return string? key
function GetRegisteredKey(id, action) end

---Tells the voice mode (empty = off), how far it carries (0 = radio), and whom the player hears, one id per line. Waits for the player's game.
---@param id integer
---@return string? mode
---@return boolean? talking
---@return number? metres
---@return boolean? muted
---@return string? speaking
function GetVoiceState(id) end

---Makes one person's voice quieter or louder for this player, 0 to 2; 1 is normal again. Ends when either leaves.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param player integer number
---@param volume number number
---@return boolean sent
function SetPlayerVoiceVolume(id, player, volume) end

---Asks the player to move to another server, always showing its address, and takes them there on a yes. Waits for the player's game.
---@param id integer
---@param address string text
---@param name? string text
---@param text? string text
---@param seconds? number seconds
---@return boolean? accepted
function OfferServer(id, address, name, text, seconds) end

---Reports a key such as E, F6 or MOUSE4 with keyPressed. The player may pick another; [key:ACTION] in a text shows it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param action string text
---@param key string text
---@param alsoUp? boolean boolean
---@param about? string text
---@return boolean sent
function RegisterKey(id, action, key, alsoUp, about) end

---Stops reporting a key.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param action string text
---@return boolean sent
function UnregisterKey(id, action) end

---Tells whether the player holds a key right now; never while they are typing. Waits for the player's game.
---@param id integer
---@param key string text
---@return boolean? down
function IsKeyDown(id, key) end

---Tells whether a key went down in this frame. Ask every frame; the first answer is always no. Waits for the player's game.
---@param id integer
---@param key string text
---@return boolean? pressed
function IsKeyPressed(id, key) end

---Tells how far the mouse and its wheel moved in this frame; nothing while a menu or page has it. Waits for the player's game.
---@param id integer
---@return number? x
---@return number? y
---@return number? wheel
function GetMouseMove(id) end

---Stops move, look, buttons, attack or all for a fifth of a second; call it every frame to go on.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param action string text
---@return boolean sent
function BlockAction(id, action) end

---Gives a blip a picture such as car, bank or skull (ListIcons names them); without one it is a diamond again.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blip integer handle
---@param icon? string text
---@return boolean sent
function SetBlipIcon(id, blip, icon) end

---Changes the colour, size (0.3 to 4, 1 = normal) and opacity (0 to 1) of a blip, label, marker or shape.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@param color? integer 0xRRGGBBAA
---@param size? number number
---@param opacity? number number
---@return boolean sent
function SetMarkerStyle(id, item, color, size, opacity) end

---Makes a blip, label, marker or shape pulse, or stops that.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@param flashing boolean boolean
---@return boolean sent
function SetMarkerFlashing(id, item, flashing) end

---Shows a blip only when the player is this near; without a range, from anywhere.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blip integer handle
---@param range? number metres
---@return boolean sent
function SetBlipRange(id, blip, range) end

---Shows a blip on the screen, on the compass, or both.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blip integer handle
---@param where string text
---@return boolean sent
function SetBlipDisplay(id, blip, where) end

---Draws a ring round a blip that is filled from 0 to 1, for a capture or a hack; no value removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blip integer handle
---@param value? number number
---@return boolean sent
function SetBlipProgress(id, blip, value) end

---Hides or shows one blip, label, marker, shape or prompt without removing it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@param visible boolean boolean
---@return boolean sent
function SetMarkerVisible(id, item, visible) end

---Puts a blip or marker into a group with a name of your choice, for SetCategoryVisible.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@param category? string text
---@return boolean sent
function SetMarkerCategory(id, item, category) end

---Hides or shows everything in a group at once, such as all shops.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param category string text
---@param visible boolean boolean
---@return boolean sent
function SetCategoryVisible(id, category, visible) end

---Makes a blip, marker or prompt move along with a player (0 = this one), npc or object; kind none lets it go.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param item integer handle
---@param kind string text
---@param target? integer number
---@param offset? vector3 vector3
---@return boolean sent
function AttachMarker(id, item, kind, target, offset) end

---Guides the player straight to a place with an arrow and the distance, until 5 metres from it (or clearAt).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param text? string text
---@param color? integer 0xRRGGBBAA
---@param clearAt? number metres
---@return boolean sent
function SetRoute(id, position, text, color, clearAt) end

---Ends the guide of SetRoute.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function ClearRoute(id) end

---Tells where the guide of SetRoute leads and how far it still is. Waits for the player's game.
---@param id integer
---@return boolean? active
---@return vector3? position
---@return number? distance
function GetRoute(id) end

---Draws a cylinder, ring, arrow, chevron, beam (of light), box, cone or sphere in the world; it shows through walls. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param shape string text
---@param radius? number metres
---@param height? number metres
---@param color? integer 0xRRGGBBAA
---@param range? number metres
---@return integer? shape
function AddShape(id, position, shape, radius, height, color, range) end

---Lets a shape float up and down, turn, face the camera, or point in a direction.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param shape integer handle
---@param bob? boolean boolean
---@param spin? boolean boolean
---@param faceCamera? boolean boolean
---@param heading? number degrees
---@return boolean sent
function SetShapeMotion(id, shape, bob, spin, faceCamera, heading) end

---Hangs a key with a text in the world; the nearest one in range sends promptUsed when pressed, or held that long. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param key string text
---@param text string text
---@param range? number metres
---@param hold? number seconds
---@return integer? prompt
function AddPrompt(id, position, key, text, range, hold) end

---Keeps a bar such as health above a player, npc or object, value 0 to 1; no value removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param kind string text
---@param target integer number
---@param value? number number
---@param color? integer 0xRRGGBBAA
---@return boolean sent
function SetHeadBar(id, kind, target, value, color) end

---Keeps a badge such as shield, mic or skull above a player, npc or object; no icon removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param kind string text
---@param target integer number
---@param icon? string text
---@param color? integer 0xRRGGBBAA
---@return boolean sent
function SetHeadIcon(id, kind, target, icon, color) end

---Lists the pictures that blips, lists, badges and messages can use, one per line. Waits for the player's game.
---@param id integer
---@return string? names
function ListIcons(id) end

---Colours the name above another player and their point on the compass, for teams; without a colour it is as before.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param target integer id
---@param color? integer 0xRRGGBBAA
---@return boolean sent
function SetPlayerNameColor(id, target, color) end

---Shows names above heads only within this distance, never farther than the player set; without a range, as they set it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param range? number metres
---@return boolean sent
function SetNameRange(id, range) end

---Opens a list with icons, lists inside lists, ticks, sliders and choices; choice 0 if closed. The guide "Menus, forms and talk" shows how. Waits for the player's game.
---@param id integer
---@param title string text
---@param options string|string[] text
---@param description? string text
---@param selected? integer number
---@param more? string|string[] text
---@return integer? choice
---@return string? values
function ShowList(id, title, options, description, selected, more) end

---Rewrites one line of the open ShowList without closing it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param line integer number
---@param option string text
---@return boolean sent
function UpdateListRow(id, line, option) end

---Asks for several things at once, one field per line, and answers one line per field. The guide "Menus, forms and talk" shows how. Waits for the player's game.
---@param id integer
---@param title string text
---@param fields string|string[] text
---@param description? string text
---@param button? string text
---@return string? values
---@return boolean? ok
function ShowForm(id, title, fields, description, button) end

---Lets somebody talk to the player, typed out, with up to 12 answers to pick from; 0 if the player walks away. Waits for the player's game.
---@param id integer
---@param speaker string text
---@param text string text
---@param answers? string|string[] text
---@param icon? string text
---@return integer? choice
function ShowDialogue(id, speaker, text, answers, icon) end

---Shows a letter, telegram, newspaper or note to read, and answers when it is put away. Waits for the player's game.
---@param id integer
---@param title string text
---@param text string text
---@param signature? string text
---@param look? string text
---@return boolean? read
function ShowLetter(id, title, text, signature, look) end

---Lets the player mix a colour. Waits for the player's game.
---@param id integer
---@param title string text
---@param color? integer 0xRRGGBBAA
---@return integer? color
---@return boolean? ok
function ShowColorPicker(id, title, color) end

---Shows a table such as a scoreboard until HideBoard: one row per line, tabs between the cells. The guide "Menus, forms and talk" shows how.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param title string text
---@param columns string text
---@param rows? string|string[] text
---@param more? string|string[] text
---@param footer? string text
---@return boolean sent
function ShowBoard(id, title, columns, rows, more, footer) end

---Takes the table of ShowBoard away.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function HideBoard(id) end

---Tells which window of a script is open: menu, input, confirm, list, form, dialogue, letter, colour, cursor, or nothing. Waits for the player's game.
---@param id integer
---@return string? window
function GetOpenWindow(id) end

---Shows a paper slip with a picture, a heading and several lines at the right for a few seconds.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param title string text
---@param text? string text
---@param icon? string text
---@param color? integer 0xRRGGBBAA
---@param seconds? number seconds
---@return boolean sent
function ShowFeed(id, title, text, icon, color, seconds) end

---Keeps a job with a heading, lines and a progress bar from 0 to 1 at the right; no title removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param slot string text
---@param title? string text
---@param text? string text
---@param value? number number
---@param icon? string text
---@return boolean sent
function SetTask(id, slot, title, text, value, icon) end

---Shows what keys do at the bottom, one per line: key, tab, text, tab, controller button; nothing removes the row.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param keys? string|string[] text
---@return boolean sent
function ShowKeyRow(id, keys) end

---Shows a big message across the screen that looks like info, success, fail or alert.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param title string text
---@param text? string text
---@param look? string text
---@param seconds? number seconds
---@return boolean sent
function ShowBigMessage(id, title, text, look, seconds) end

---Lights up the edges of the screen, red if you don't say, at most three times a second.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param color? integer 0xRRGGBBAA
---@param seconds? number seconds
---@param times? integer number
---@return boolean sent
function FlashScreenEdge(id, color, seconds, times) end

---Keeps the edges of the screen coloured, for danger or low health; 0 ends it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param strength number number
---@param color? integer 0xRRGGBBAA
---@return boolean sent
function SetScreenEdge(id, strength, color) end

---Says a line of speech after the ones before it are over.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param text string text
---@param seconds? number seconds
---@param speaker? string text
---@return boolean sent
function QueueSubtitle(id, text, seconds, speaker) end

---Ends the line of speech on screen and all that wait.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function ClearSubtitles(id) end

---Types a text on the screen letter by letter, such as a place and a date, and keeps it for some seconds.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param text string text
---@param seconds? number seconds
---@param x? number number
---@param y? number number
---@param size? number number
---@return boolean sent
function ShowTypedText(id, text, seconds, x, y, size) end

---Keeps a round gauge with a picture on screen at x and y from 0 to 1, value 0 to 1; no value removes it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param slot string text
---@param value? number number
---@param icon? string text
---@param color? integer 0xRRGGBBAA
---@param x? number number
---@param y? number number
---@param size? number number
---@return boolean sent
function SetHudRing(id, slot, value, icon, color, x, y, size) end

---Like ShowProgress, but a circle in the middle of the screen; StopProgress ends it too. Waits for the player's game.
---@param id integer
---@param label string text
---@param seconds number seconds
---@param canCancel? boolean boolean
---@return boolean? finished
function ShowProgressCircle(id, label, seconds, canCancel) end

---Tests the player: press the key while the hand is in the marked part (zone 0.03 to 0.6 of the circle), for each round. Waits for the player's game.
---@param id integer
---@param zone? number number
---@param turn? number seconds
---@param rounds? integer number
---@param key? string text
---@param label? string text
---@return boolean? passed
---@return integer? hits
function ShowSkillCheck(id, zone, turn, rounds, key, label) end

---Tests the player: press the key about so many times before the time is up; it slowly runs back. Waits for the player's game.
---@param id integer
---@param seconds number seconds
---@param presses? integer number
---@param key? string text
---@param label? string text
---@return boolean? passed
---@return integer? presses
function ShowKeyMash(id, seconds, presses, key, label) end

---Hides or shows one part of our HUD: money (with job and wanted level), compass, names, chat, voice or car.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param part string text
---@param visible boolean boolean
---@return boolean sent
function SetHudPartVisible(id, part, visible) end

---Shows a message in the game's own style, where it announces objectives; plain Latin letters only.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param title string text
---@param text? string text
---@param seconds? number seconds
---@return boolean sent
function ShowGameMessage(id, title, text, seconds) end

---Shows a short warning in the game's own style, like the one for low armour in the Batmobile; plain Latin letters only.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param text string text
---@return boolean sent
function ShowGameWarning(id, text) end

---Tells whether the player is in the game's pause menu. Waits for the player's game.
---@param id integer
---@return boolean? open
function IsPauseMenuOpen(id) end

---Keeps the game's pause menu and mission wheel from opening, during a race or scene; our own menus still open.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blocked boolean boolean
---@return boolean sent
function SetPauseMenuBlocked(id, blocked) end

---Tells how long a key has been held, 0 if it isn't. Ask every frame; counting starts with the first question. Waits for the player's game.
---@param id integer
---@param key string text
---@return number? seconds
function GetKeyHeldTime(id, key) end

---Tells whether a controller button is held: A, B, X, Y, LB, RB, LT, RT, L3, R3, START, BACK, UP, DOWN, LEFT or RIGHT. Waits for the player's game.
---@param id integer
---@param button string text
---@return boolean? down
function IsPadDown(id, button) end

---Tells how far the controller's sticks are pushed, -1 to 1; up and right are above 0. Waits for the player's game.
---@param id integer
---@return number? leftX
---@return number? leftY
---@return number? rightX
---@return number? rightY
function GetPadSticks(id) end

---Tells whether the player used a controller last, to name the right buttons. Waits for the player's game.
---@param id integer
---@return boolean? pad
function IsUsingPad(id) end

---Tells which way the player wants to walk, with keys or stick, -1 to 1, also when the character can't move. Waits for the player's game.
---@param id integer
---@return number? right
---@return number? forward
function GetMoveInput(id) end

---Makes the controller rumble, strength 0 to 1, up to 5 seconds; right sets the lighter motor apart.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param seconds number seconds
---@param strength? number number
---@param right? number number
---@return boolean sent
function ShakeController(id, seconds, strength, right) end

---Shows the mouse pointer and keeps mouse and keys from the game, for a screen your script draws; ESC ends it too.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param visible boolean boolean
---@return boolean sent
function SetCursorVisible(id, visible) end

---Tells where the pointer of SetCursorVisible is, 0 to 1, and which mouse buttons are down. Waits for the player's game.
---@param id integer
---@return boolean? visible
---@return number? x
---@return number? y
---@return boolean? left
---@return boolean? right
function GetCursor(id) end

---Puts a person in this player's game, standing still, and returns their number. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param heading? number degrees
---@param look? string text
---@return integer? npc
function CreateNpc(id, position, heading, look) end

---Removes a person made by CreateNpc.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@return boolean sent
function DeleteNpc(id, npc) end

---Removes every person scripts made in this player's game.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function DeleteAllNpcs(id) end

---Moves a person to another place at once.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean sent
function SetNpcCoords(id, npc, position, heading) end

---Tells where a person is. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return vector3? position
---@return number? heading
function GetNpcCoords(id, npc) end

---Walks a person in a straight line to a place and answers when they are there or stuck. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@param position vector3 vector3
---@param run? boolean boolean
---@param timeout? number seconds
---@return boolean? arrived
function NpcWalkTo(id, npc, position, run, timeout) end

---Makes a walking person stand still.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@return boolean sent
function NpcStop(id, npc) end

---Turns a person to the player, once or all the time.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param keep? boolean boolean
---@return boolean sent
function NpcFacePlayer(id, npc, keep) end

---Turns a person.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param heading number degrees
---@return boolean sent
function SetNpcHeading(id, npc, heading) end

---Hides or shows a person.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param visible boolean boolean
---@return boolean sent
function SetNpcVisible(id, npc, visible) end

---Decides whether the player bumps into a person or walks through them.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param solid boolean boolean
---@return boolean sent
function SetNpcSolid(id, npc, solid) end

---Decides whether a person can be hurt. New people can't be.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param invincible boolean boolean
---@return boolean sent
function SetNpcInvincible(id, npc, invincible) end

---Gives a person the game's own thug behaviour, so they attack, or takes it away.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param hostile boolean boolean
---@return boolean sent
function SetNpcHostile(id, npc, hostile) end

---Makes a person fall limp for a while; 0 gets them up, below 0 leaves them down.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param seconds number seconds
---@return boolean sent
function SetNpcRagdoll(id, npc, seconds) end

---Plays an animation the game has loaded for this person.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param anim string text
---@param loop? boolean boolean
---@param speed? number number
---@return boolean sent
function PlayNpcAnim(id, npc, anim, loop, speed) end

---Ends the animation started by PlayNpcAnim.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@return boolean sent
function StopNpcAnim(id, npc) end

---Shows a name above a person, or takes it away.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param name? string text
---@return boolean sent
function SetNpcName(id, npc, name) end

---Shows what a person says above their head for a while.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param text string text
---@param seconds? number seconds
---@return boolean sent
function NpcSay(id, npc, text, seconds) end

---Reads a person's health. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return integer? health
---@return boolean? alive
function GetNpcHealth(id, npc) end

---Tells whether a person is still in the player's game. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return boolean? exists
function NpcExists(id, npc) end

---Makes a person smaller or bigger, 0.2 to 5, with the space they take up.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param scale number number
---@return boolean sent
function SetNpcScale(id, npc, scale) end

---Sets a person's health, from 1 up; it can be more than they started with.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param health integer number
---@return boolean sent
function SetNpcHealth(id, npc, health) end

---Makes a person look at a place, or follow the player with their eyes without one.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param position? vector3 vector3
---@return boolean sent
function NpcLookAt(id, npc, position) end

---Ends NpcLookAt.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@return boolean sent
function NpcStopLooking(id, npc) end

---Keeps the player crouched until it is called again with false.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param crouching boolean boolean
---@return boolean sent
function SetPlayerCrouching(id, crouching) end

---Tells the game's own names of the character's pose, such as Standing and Relaxed. Waits for the player's game.
---@param id integer
---@return string? movement
---@return string? weapon
function GetPlayerStance(id) end

---Tells where a part of a player's body is on this screen, such as head or right hand; 0 is the player here. Waits for the player's game.
---@param id integer
---@param target integer id
---@param bone? string text
---@return vector3? position
function GetPlayerBoneCoords(id, target, bone) end

---Lets the character's health grow back by itself, or stops it; delay counts from the last blow.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param enabled boolean boolean
---@param perSecond? number number
---@param delay? number seconds
---@return boolean sent
function SetPlayerHealthRegen(id, enabled, perSecond, delay) end

---Switches off the game's warning and heavy landing after a very deep fall, or gives them back.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param enabled boolean boolean
---@return boolean sent
function SetPlayerHardLanding(id, enabled) end

---Plays an animation once over the standing pose, like a scratch or a wave; walking ends it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param anim string text
---@return boolean sent
function PlayPlayerGesture(id, anim) end

---Ends PlayPlayerGesture smoothly.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function StopPlayerGesture(id) end

---Tells whether the character is in a single animation or gesture right now; a loop does not count. Waits for the player's game.
---@param id integer
---@return boolean? playing
function IsPlayerInAnim(id) end

---Tells how long a loaded animation lasts at normal speed; write it as Set:Anim. Waits for the player's game.
---@param id integer
---@param anim string text
---@return number? seconds
function GetAnimDuration(id, anim) end

---Makes everything the character does slower or faster, 0.1 to 5 (1 = normal).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param speed number number
---@return boolean sent
function SetPlayerAnimSpeed(id, speed) end

---Tells what hurt the player last: player, npc, person, vehicle, object, world or nothing, and how. Waits for the player's game.
---@param id integer
---@return string? kind
---@return integer? id
---@return string? how
---@return string? type
function GetPlayerLastDamage(id) end

---Knocks the player off their feet in a direction, limp for a while (2 seconds if not said).
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param velocity vector3 vector3, metres/s
---@param seconds? number seconds
---@return boolean sent
function PushPlayerRagdoll(id, velocity, seconds) end

---Makes the game's own thugs take no notice of the player, or of anything else.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param ignore boolean boolean
---@return boolean sent
function SetThugsIgnorePlayer(id, ignore) end

---Tells whether the game sees the player in a fight, and whether somebody shoots at them. Waits for the player's game.
---@param id integer
---@return boolean? inFight
---@return boolean? underFire
function GetPlayerDanger(id) end

---Makes the character groan or laugh in their own voice: Laugh, Fear, Hurt_Light, Roar and others.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param sound string text
---@return boolean sent
function PlayPlayerVoice(id, sound) end

---Sends a person to a place around walls, pace 0 slow to 3 sprint, and answers when it ends and why. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@param position vector3 vector3
---@param pace? integer number
---@param stopAt? number metres
---@param timeout? number seconds
---@return boolean? arrived
---@return string? why
function NpcGoTo(id, npc, position, pace, stopAt, timeout) end

---Makes a person follow a player around corners until NpcStop; without a pace they run when far behind.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param target? integer id
---@param distance? number metres
---@param pace? integer number
---@return boolean sent
function NpcFollowPlayer(id, npc, target, distance, pace) end

---Makes a person sprint away from a place, and answers when they are far enough or can't get away. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@param danger vector3 vector3
---@param distance? number metres
---@return boolean? arrived
---@return string? why
function NpcFleeFrom(id, npc, danger, distance) end

---Makes a person stroll about around a place, with pauses, until NpcStop.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param center? vector3 vector3
---@param radius? number metres
---@return boolean sent
function NpcWander(id, npc, center, radius) end

---Tells what a person is busy with: go, follow, flee, wander, walk, fight or none. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return string? task
function GetNpcTask(id, npc) end

---Turns a person smoothly, with their feet; SetNpcHeading does it at once.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param heading number degrees
---@return boolean sent
function NpcTurnTo(id, npc, heading) end

---Gives a person a pose such as crouching, combat, terrified or cowering; not every body knows all.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param stance string text
---@param weapon? string text
---@return boolean sent
function SetNpcStance(id, npc, stance, weapon) end

---Tells the game's own names of a person's pose. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return string? movement
---@return string? weapon
function GetNpcStance(id, npc) end

---Plays an animation once over a person's standing pose.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param anim string text
---@return boolean sent
function PlayNpcGesture(id, npc, anim) end

---Ends PlayNpcGesture smoothly.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@return boolean sent
function StopNpcGesture(id, npc) end

---Tells whether a person is in a single animation or gesture right now; a loop does not count. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return boolean? playing
function IsNpcInAnim(id, npc) end

---Makes everything a person does slower or faster, 0 to 5; 0 holds them still like a statue.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param speed number number
---@return boolean sent
function SetNpcAnimSpeed(id, npc, speed) end

---Tells where a part of a person's body is, with the names of GetPlayerBoneCoords. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@param bone? string text
---@return vector3? position
function GetNpcBoneCoords(id, npc, bone) end

---Tells who hurt a person last and how, like GetPlayerLastDamage. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return string? kind
---@return integer? id
---@return string? how
---@return string? type
function GetNpcLastDamage(id, npc) end

---Throws a person off their feet in a direction; they get up after 2 seconds if not said, 0 leaves them down.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param velocity vector3 vector3, metres/s
---@param seconds? number seconds
---@return boolean sent
function PushNpcRagdoll(id, npc, velocity, seconds) end

---Tells whether a person has a player in view by the game's own rules: where they look, walls and smoke. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@param target? integer id
---@return boolean? sees
function CanNpcSeePlayer(id, npc, target) end

---Tells whether a person has a place in view. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@param position vector3 vector3
---@return boolean? sees
function CanNpcSeePosition(id, npc, position) end

---Finds the nearest person made by scripts to a place or the player; 0 if there is none. Waits for the player's game.
---@param id integer
---@param position? vector3 vector3
---@param range? number metres
---@return integer? npc
---@return number? distance
function GetNearestNpc(id, position, range) end

---Tells how a person moves: stand, walk, run, air, down or dead. Waits for the player's game.
---@param id integer
---@param npc integer handle
---@return string? state
---@return number? speed
---@return boolean? hostile
function GetNpcMovement(id, npc) end

---Lets a person say one of the game's own lines, such as taunt, afraid or spotted; they may stay silent.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param line string text
---@return boolean sent
function NpcSpeak(id, npc, line) end

---Makes a person groan or laugh, with the names of PlayPlayerVoice.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param sound string text
---@return boolean sent
function PlayNpcVoice(id, npc, sound) end

---Changes a person's face with one of the game's face registers, 0 to 1; E_KO is the face of someone knocked out.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param register string text
---@param amount number number
---@param blend? number seconds
---@return boolean sent
function SetNpcFace(id, npc, register, amount, blend) end

---Makes a person see-through, 0 to 1, if their materials can do it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param opacity number number
---@return boolean sent
function SetNpcOpacity(id, npc, opacity) end

---Changes a number in the materials of a person, such as Explosion_Dmg_Lvl (burnt, 0 to 1) or Wet_Dirt.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param parameter string text
---@param value number number
---@return boolean sent
function SetNpcMaterialValue(id, npc, parameter, value) end

---Puts the game's own glow around a person: positive, negative or off.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param highlight? string text
---@return boolean sent
function SetNpcHighlight(id, npc, highlight) end

---Covers a person with the ice of the freeze blast, or breaks it off; it does not hold them.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param iced boolean boolean
---@return boolean sent
function SetNpcIced(id, npc, iced) end

---Lists the game's own people near the player, nearest first, one per line. Waits for the player's game.
---@param id integer
---@param range? number metres
---@return string? people
function ListGamePeople(id, range) end

---Switches the mind of one of the game's own people off or on; numbers come from ListGamePeople.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param person integer handle
---@param frozen boolean boolean
---@return boolean sent
function FreezeGamePerson(id, person, frozen) end

---Turns one of the game's own thugs into a person of the script, so every NPC function works on them. Waits for the player's game.
---@param id integer
---@param person integer handle
---@return integer? npc
function TakeGamePerson(id, person) end

---Takes one of the game's own thugs away.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param person integer handle
---@return boolean sent
function RemoveGamePerson(id, person) end

---Decides whether the game's thugs may strike in a fight; they still circle the player.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param allowed boolean boolean
---@return boolean sent
function SetThugsCanAttack(id, allowed) end

---Limits how many of the game's thugs join a fight at the same time; without a number as the game had it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param most? integer number
---@return boolean sent
function SetThugsFightingAtOnce(id, most) end

---Puts a loaded mesh in the world; a loose one falls and can be knocked about. Waits for the player's game.
---@param id integer
---@param mesh string text
---@param position vector3 vector3
---@param heading? number degrees
---@param scale? number number
---@param solid? boolean boolean
---@param loose? boolean boolean
---@return integer? object
function CreateObject(id, mesh, position, heading, scale, solid, loose) end

---Removes an object, light or effect; 0 removes all of them.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@return boolean sent
function DeleteObject(id, object) end

---Moves an object, light or effect.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean sent
function SetObjectCoords(id, object, position, heading) end

---Moves an object, light or effect smoothly to a place, for doors, lifts and carts.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param position vector3 vector3
---@param seconds number seconds
---@param heading? number degrees
---@return boolean sent
function GlideObject(id, object, position, seconds, heading) end

---Lists loaded meshes whose name contains a text, one per line, as many as fit. Waits for the player's game.
---@param id integer
---@param filter string text
---@return string? names
function ListObjectModels(id, filter) end

---Plays a particle effect the player's game has loaded. Waits for the player's game.
---@param id integer
---@param effect string text
---@param position vector3 vector3
---@param scale? number number
---@return integer? effect
function PlayEffect(id, effect, position, scale) end

---Lists loaded particle effects whose name contains a text. Waits for the player's game.
---@param id integer
---@param filter string text
---@return string? names
function ListEffects(id, filter) end

---Puts a light in the world. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param color integer 0xRRGGBBAA
---@param radius? number metres
---@param brightness? number number
---@return integer? light
function CreateLight(id, position, color, radius, brightness) end

---Puts an object in a player's hand or on their body; 0 is the player themselves.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param target integer id
---@param place? string text
---@param offset? vector3 direction
---@param rotation? vector3 direction
---@return boolean sent
function AttachObjectToPlayer(id, object, target, place, offset, rotation) end

---Puts an object in the hand or on the body of a person made by CreateNpc.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param npc integer handle
---@param place? string text
---@param offset? vector3 direction
---@param rotation? vector3 direction
---@return boolean sent
function AttachObjectToNpc(id, object, npc, place, offset, rotation) end

---Lets go of an object; it stays in the air where it was.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@return boolean sent
function DetachObject(id, object) end

---Hides or shows an object, light or effect.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param visible boolean boolean
---@return boolean sent
function SetObjectVisible(id, object, visible) end

---Turns an object: up and down, heading, and to the side.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param degrees vector3 direction
---@return boolean sent
function SetObjectRotation(id, object, degrees) end

---Tells where an object is, also a loose one that rolled away. Waits for the player's game.
---@param id integer
---@param object integer handle
---@return vector3? position
---@return vector3? degrees
function GetObjectCoords(id, object) end

---Lights the bat signal in the clouds above a place; DeleteObject puts it out. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return integer? signal
function CreateBatSignal(id, position) end

---Plays one of the game's own sounds by its event name, on the player or at a place.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param event string text
---@param position? vector3 vector3
---@return boolean sent
function PlaySound(id, event, position) end

---Stops the sounds started by PlaySound.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function StopSounds(id) end

---Plays one of our own short sounds.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param sound string text
---@return boolean sent
function PlayUiSound(id, sound) end

---Lists the game's loaded sounds whose name contains a text. Waits for the player's game.
---@param id integer
---@param filter string text
---@return string? names
function ListSounds(id, filter) end

---Puts the Batmobile at a place on a road in this player's game.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean sent
function SummonBatmobile(id, position, heading) end

---Tells about the vehicle the player is in. Waits for the player's game.
---@param id integer
---@return boolean? inVehicle
---@return vector3? position
---@return number? speed
function GetVehicle(id) end

---Moves the vehicle the player is in.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param heading? number degrees
---@return boolean sent
function SetVehicleCoords(id, position, heading) end

---Gives the Batmobile its full armour back.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function RepairBatmobile(id) end

---Makes the player get out of the vehicle the way the game does it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function LeaveVehicle(id) end

---Tells where the Batmobile stands in this player's game. Waits for the player's game.
---@param id integer
---@return boolean? exists
---@return vector3? position
---@return number? heading
---@return integer? health
function GetBatmobile(id) end

---Opens or closes the roof of the Batmobile.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param open boolean boolean
---@return boolean sent
function SetBatmobileCockpit(id, open) end

---Gives the Batmobile endless power for its boost and weapons, or takes it away.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param endless boolean boolean
---@return boolean sent
function SetBatmobilePower(id, endless) end

---Sets the wind: where it blows to, how fast, and how strong the gusts are.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param heading number degrees
---@param speed number metres/s
---@param gusts? number metres/s
---@return boolean sent
function SetWind(id, heading, speed, gusts) end

---Gives the wind back to the game.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function ResetWind(id) end

---Gets the wind at a place. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return vector3? velocity
function GetWind(id, position) end

---Changes the fog; GetFog tells what the game uses at this place.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param density number number
---@param color? integer 0xRRGGBBAA
---@param start? number metres
---@param end_? number metres
---@param blend? number seconds
---@return boolean sent
function SetFog(id, density, color, start, end_, blend) end

---Gives the fog back to the game.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blend? number seconds
---@return boolean sent
function ResetFog(id, blend) end

---Gets the fog that shows now. Waits for the player's game.
---@param id integer
---@return number? density
---@return integer? color
---@return number? start
---@return number? end
function GetFog(id) end

---Tells if no wall or floor is between two places. Waits for the player's game.
---@param id integer
---@param from vector3 vector3
---@param to vector3 vector3
---@return boolean? clear
function HasLineOfSight(id, from, to) end

---Moves a box along a line and gets the first thing it touches. Waits for the player's game.
---@param id integer
---@param from vector3 vector3
---@param to vector3 vector3
---@param radius number metres
---@return boolean? hit
---@return vector3? position
---@return vector3? normal
---@return string? kind
---@return integer? id
function SweepTrace(id, from, to, radius) end

---Finds a place near a position where the player can stand. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param range? number metres
---@return boolean? found
---@return vector3? place
function FindSafePlace(id, position, range) end

---Tells how open, how rainy and how wet a place is. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return number? outside
---@return number? rain
---@return number? wetness
function GetSurroundings(id, position) end

---Gets the part of the map a place is in, and if it is loaded. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@return string? name
---@return boolean? loaded
---@return boolean? streets
function GetAreaAt(id, position) end

---Tells if the player is in an area that the game treats as indoors. Waits for the player's game.
---@param id integer
---@return boolean? inside
function IsInterior(id) end

---Tells if the game is loading a part of the map now. Waits for the player's game.
---@param id integer
---@return boolean? loading
function IsWorldLoading(id) end

---Lists the game's own ladders, switches, mines and so on, one per line: x y z distance. Waits for the player's game.
---@param id integer
---@param kind string text
---@param range? number metres
---@return string? list
function ListGameObjects(id, kind, range) end

---Turns the lights of the city near a place off, or on again. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param range number metres
---@param enabled boolean boolean
---@return integer? count
function SetLampsEnabled(id, position, range, enabled) end

---Puts the camera at a place with a pitch, yaw and roll in degrees.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param angles vector3 direction
---@param degrees? number number
---@param blend? number seconds
---@return boolean sent
function SetCameraAngles(id, position, angles, degrees, blend) end

---Adds a point to the camera path; seconds is the time it takes to get there. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param lookAt vector3 vector3
---@param seconds? number seconds
---@param degrees? number number
---@return integer? count
function AddCameraPoint(id, position, lookAt, seconds, degrees) end

---Moves the camera along the points of AddCameraPoint without corners.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param loop? boolean boolean
---@return boolean sent
function PlayCameraPath(id, loop) end

---Stops the camera path and forgets its points.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function ClearCameraPath(id) end

---Tells if the camera path is playing, and how far it is, from 0 to 1. Waits for the player's game.
---@param id integer
---@return boolean? playing
---@return number? progress
---@return integer? points
function GetCameraPath(id) end

---Fixes the camera to a player; both places are metres forward, right and up.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param player integer id
---@param offset vector3 direction
---@param lookAt vector3 direction
---@param degrees? number number
---@return boolean sent
function AttachCameraToPlayer(id, player, offset, lookAt, degrees) end

---Fixes the camera to a person made by a script; both places are metres forward, right and up.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param offset vector3 direction
---@param lookAt vector3 direction
---@param degrees? number number
---@return boolean sent
function AttachCameraToNpc(id, npc, offset, lookAt, degrees) end

---Fixes the camera to an object; both places are metres forward, right and up.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param offset vector3 direction
---@param lookAt vector3 direction
---@param degrees? number number
---@return boolean sent
function AttachCameraToObject(id, object, offset, lookAt, degrees) end

---Keeps the camera turned to a player from the place it is at.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param player integer id
---@param offset? vector3 direction
---@return boolean sent
function PointCameraAtPlayer(id, player, offset) end

---Keeps the camera turned to a person made by a script from the place it is at.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param npc integer handle
---@param offset? vector3 direction
---@return boolean sent
function PointCameraAtNpc(id, npc, offset) end

---Keeps the camera turned to an object from the place it is at.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param offset? vector3 direction
---@return boolean sent
function PointCameraAtObject(id, object, offset) end

---Ends AttachCameraTo and PointCameraAt; the camera stays where it is.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function StopPointingCamera(id) end

---Shakes the camera until StopCameraShake: hand, engine, quake or blast.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param kind string text
---@param strength? number number
---@return boolean sent
function StartCameraShake(id, kind, strength) end

---Ends the shaking of StartCameraShake.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@return boolean sent
function StopCameraShake(id) end

---Shakes the camera less the farther it is from a place.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param position vector3 vector3
---@param strength? number number
---@param range? number metres
---@param seconds? number seconds
---@return boolean sent
function ShakeCameraAt(id, position, strength, range, seconds) end

---Makes things sharp at one distance and blurred elsewhere; 0 turns it off.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param distance number metres
---@param strength? number number
---@param blend? number seconds
---@return boolean sent
function SetCameraFocus(id, distance, strength, blend) end

---Sets how much fast movement blurs; a negative amount gives it back to the game.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param amount number number
---@param blend? number seconds
---@return boolean sent
function SetMotionBlur(id, amount, blend) end

---Changes one setting of the picture: saturation, grain or exposure.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param setting string text
---@param value number number
---@param blend? number seconds
---@return boolean sent
function SetPicture(id, setting, value, blend) end

---Tints the whole picture with a colour.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param color integer 0xRRGGBBAA
---@param strength? number number
---@param blend? number seconds
---@return boolean sent
function SetPictureColor(id, color, strength, blend) end

---Gives the picture a look: noir, sepia, faded, warm, cold, night, toxic, blood or vivid.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param style string text
---@param strength? number number
---@param blend? number seconds
---@return boolean sent
function SetPictureStyle(id, style, strength, blend) end

---Uses one of the filters of the game's photo mode, 1 to 10; 0 is none.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param filter integer number
---@param blend? number seconds
---@return boolean sent
function SetPictureFilter(id, filter, blend) end

---Ends SetPicture, SetPictureColor, SetPictureStyle and SetPictureFilter.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param blend? number seconds
---@return boolean sent
function ResetPicture(id, blend) end

---Tells if an object, light or effect made by a script is still there. Waits for the player's game.
---@param id integer
---@param object integer handle
---@return boolean? exists
function ObjectExists(id, object) end

---Gives an object another mesh.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param mesh string text
---@return boolean sent
function SetObjectModel(id, object, mesh) end

---Makes an object larger or smaller, by its own x, y and z.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param scale vector3 direction
---@return boolean sent
function SetObjectScale(id, object, scale) end

---Sets if things bump into an object or go through it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param solid boolean boolean
---@return boolean sent
function SetObjectSolid(id, object, solid) end

---Gets the size of the box around an object, and its middle. Waits for the player's game.
---@param id integer
---@param object integer handle
---@return vector3? size
---@return vector3? center
function GetObjectSize(id, object) end

---Turns an object all the time, in degrees of pitch, yaw and roll per second; 0 stops it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param degrees vector3 direction
---@return boolean sent
function SpinObject(id, object, degrees) end

---Hangs an object, light or effect on another object; DetachObject lets go.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param parent integer handle
---@param offset vector3 direction
---@param angles? vector3 direction
---@return boolean sent
function AttachObjectToObject(id, object, parent, offset, angles) end

---Adds speed to a loose object.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param velocity vector3 vector3, metres/s
---@return boolean sent
function PushObject(id, object, velocity) end

---Gets how fast a loose object moves. Waits for the player's game.
---@param id integer
---@param object integer handle
---@return vector3? velocity
function GetObjectVelocity(id, object) end

---Holds a loose object where it is, or lets it move again.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param frozen boolean boolean
---@return boolean sent
function FreezeObject(id, object, frozen) end

---Gives an object another material.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param material string text
---@param slot? integer number
---@return boolean sent
function SetObjectMaterial(id, object, material, slot) end

---Lists the materials that are loaded now. Waits for the player's game.
---@param id integer
---@param filter? string text
---@param base? boolean boolean
---@return string? list
function ListMaterials(id, filter, base) end

---Sets a number in the material of one object.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param name string text
---@param value number number
---@param slot? integer number
---@return boolean sent
function SetObjectMaterialValue(id, object, name, value, slot) end

---Sets a colour in the material of one object.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@param name string text
---@param color integer 0xRRGGBBAA
---@param power? number number
---@param slot? integer number
---@return boolean sent
function SetObjectMaterialColor(id, object, name, color, power, slot) end

---Gives an object the materials of its mesh again.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param object integer handle
---@return boolean sent
function ResetObjectMaterials(id, object) end

---Makes a light that shines in one direction. Waits for the player's game.
---@param id integer
---@param position vector3 vector3
---@param lookAt vector3 vector3
---@param color integer 0xRRGGBBAA
---@param radius? number metres
---@param degrees? number number
---@param brightness? number number
---@return integer? light
function CreateSpotlight(id, position, lookAt, color, radius, degrees, brightness) end

---Changes the colour, brightness and reach of a light.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param light integer handle
---@param color? integer 0xRRGGBBAA
---@param brightness? number number
---@param radius? number metres
---@return boolean sent
function SetLight(id, light, color, brightness, radius) end

---Makes a light flicker; amount is 0 to 1, and 0 stops it.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param light integer handle
---@param amount number number
---@param speed? number number
---@return boolean sent
function FlickerLight(id, light, amount, speed) end

---Stops an effect or starts it again.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param effect integer handle
---@param active boolean boolean
---@return boolean sent
function SetEffectActive(id, effect, active) end

---Sets a number that an effect asks for by name.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param effect integer handle
---@param name string text
---@param value number number
---@return boolean sent
function SetEffectValue(id, effect, name, value) end

---Sets a colour that an effect asks for by name.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param effect integer handle
---@param name string text
---@param color integer 0xRRGGBBAA
---@return boolean sent
function SetEffectColor(id, effect, name, color) end

---Sets both ends of a beam effect, such as a laser or lightning.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param effect integer handle
---@param from vector3 vector3
---@param to vector3 vector3
---@return boolean sent
function SetEffectBeam(id, effect, from, to) end

---Puts a mark on the wall or floor that is in a direction from a place. Waits for the player's game.
---@param id integer
---@param material string text
---@param position vector3 vector3
---@param direction vector3 direction
---@param size? number metres
---@param turn? number degrees
---@param seconds? number seconds
---@return integer? decal
function CreateDecal(id, material, position, direction, size, turn, seconds) end

---Takes away a mark of CreateDecal; 0 takes away all.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param decal integer handle
---@return boolean sent
function DeleteDecal(id, decal) end

---Plays a sound that can be stopped and changed; without a place it is heard everywhere. Waits for the player's game.
---@param id integer
---@param event string text
---@param position? vector3 vector3
---@param loop? boolean boolean
---@return integer? sound
function StartSound(id, event, position, loop) end

---Plays a sound that moves along with a player. Waits for the player's game.
---@param id integer
---@param event string text
---@param player integer id
---@param loop? boolean boolean
---@return integer? sound
function StartSoundOnPlayer(id, event, player, loop) end

---Plays a sound that moves along with a person made by a script. Waits for the player's game.
---@param id integer
---@param event string text
---@param npc integer handle
---@param loop? boolean boolean
---@return integer? sound
function StartSoundOnNpc(id, event, npc, loop) end

---Plays a sound that moves along with an object. Waits for the player's game.
---@param id integer
---@param event string text
---@param object integer handle
---@param loop? boolean boolean
---@return integer? sound
function StartSoundOnObject(id, event, object, loop) end

---Stops a sound of StartSound; 0 stops all of them.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param sound integer handle
---@return boolean sent
function StopSound(id, sound) end

---Moves a sound that was started at a place.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param sound integer handle
---@param position vector3 vector3
---@return boolean sent
function SetSoundCoords(id, sound, position) end

---Jumps to a time in a sound.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param sound integer handle
---@param seconds number seconds
---@return boolean sent
function SeekSound(id, sound, seconds) end

---Sets one of the game's sound values for one sound only.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param sound integer handle
---@param name string text
---@param value number number
---@return boolean sent
function SetSoundValue(id, sound, name, value) end

---Sets one of the game's sound switches for one sound only.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param sound integer handle
---@param name string text
---@return boolean sent
function SetSoundSwitch(id, sound, name) end

---Sets one of the game's sound values for all sounds; without a value it is reset.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param name string text
---@param value? number number
---@return boolean sent
function SetGlobalSoundValue(id, name, value) end

---Turns one of the game's sound states on or off, such as those of the music.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param name string text
---@param on? boolean boolean
---@return boolean sent
function SetSoundState(id, name, on) end

---Turns one of the game's sound mixes on or off, such as MIX_Water.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param name string text
---@param on? boolean boolean
---@return boolean sent
function SetSoundMix(id, name, on) end

---Lists the loaded sound names of a kind: value, state, switch or mix. Waits for the player's game.
---@param id integer
---@param kind string text
---@param filter? string text
---@return string? list
function ListSoundControls(id, kind, filter) end

---Fades out the sound of the whole game, or brings it back.
---@param id integer|integer[] a player, -1 for everyone, or a list
---@param muted boolean boolean
---@return boolean sent
function SetGameSoundMuted(id, muted) end
