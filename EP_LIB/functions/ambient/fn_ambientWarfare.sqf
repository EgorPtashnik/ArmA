/* ----------------------------------------------------------------------------
Function: EP_fnc_ambientWarfare

Description:
	Loops around the player, playing randomized distant battle sounds
	(firefights, explosions, helicopters, jets) at random intervals, distances,
	and directions until the given condition returns false.

Optional:
	1. ({true}) Condition to keep running: <CODE>, must return <BOOL>
	2. (true) Play firefight sounds: <BOOL>
	3. (true) Play explosion sounds: <BOOL>
	4. (false) Play helicopter sounds: <BOOL>
	5. (false) Play plane/jet sounds: <BOOL>

Returns:
	<SCRIPT> : Spawned script handle (also stored in EP_AmbientWarfareHandle)

Example:
	// Run indefinitely with firefights, explosions, and helicopters
	[{ true }, true, true, true, false] call EP_fnc_ambientWarfare;

	// Run while a mission variable is true
	[{ missionNamespace getVariable ["EP_BattleActive", true] }, true, true, false, true] call EP_fnc_ambientWarfare;

Author:
	EP
---------------------------------------------------------------------------- */
if (!isNil "EP_AmbientWarfareHandle" && {!scriptDone EP_AmbientWarfareHandle}) exitWith {
	EP_AmbientWarfareHandle
};

params [
	["_condition", { true }, [{}]],
	["_firefight", true, [true]],
	["_explosions", true, [true]],
	["_helis", false, [true]],
	["_jets", false, [true]]
];

private _soundsFF = [
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight1.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight2.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight3.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight4.wss"
];
private _soundsExpl = [
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions1.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions2.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions3.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions4.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions5.wss"
];
private _soundsHeli = [
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_Heli1.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_Heli2.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_Heli3.wss"
];
private _soundsJet = [
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_Jet1.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_Jet2.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_Jet3.wss"
];

private _soundList = [];
if (_firefight)  then { _soundList append _soundsFF };
if (_explosions) then { _soundList append _soundsExpl };
if (_helis)      then { _soundList append _soundsHeli };
if (_jets)       then { _soundList append _soundsJet };

if (count _soundList == 0) exitWith {
	systemChat format ["[LOG] %1(%2): %3", __FILE__, __LINE__, "EP_fnc_ambientWarfare: At least one sound flag must be true!"];
	scriptNull
};

private _handle = [_soundList, _condition] spawn {
	params ["_soundList", "_condition"];

	private _volume = 3;
	private _soundPitch = 1;
	private _maxAudibleDist = 1500;
	private _minDistance = 350;
	private _midDistance = 500;
	private _maxDistance = 800;

	while { call _condition } do {
		private _dir = random 360;
		private _dis = random [_minDistance, _midDistance, _maxDistance];
		private _soundPosASL = AGLToASL (player getPos [_dis, _dir]);
		private _sound = selectRandom _soundList;

		// Use objNull so sound originates from _soundPosASL rather than sticking to player
		playSound3D [_sound, objNull, false, _soundPosASL, _volume, _soundPitch, _maxAudibleDist];

		sleep (random [8, 22, 45]);
	};
};

missionNamespace setVariable ["EP_AmbientWarfareHandle", _handle];
_handle
