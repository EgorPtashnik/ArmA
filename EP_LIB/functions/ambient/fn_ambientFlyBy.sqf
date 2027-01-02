/* ----------------------------------------------------------------------------
Function: EP_fnc_ambientFlyBy

Description:
	Spawns an ambient aircraft that flies from a start to an end position at a
	fixed height, ignoring its surroundings, and deletes itself (plus crew and group)
	upon arrival.

Parameters:
	1. ([0,0,0]) Spawn location: <POSITION>, <OBJECT>, or <STRING> (marker)
	2. ([100,100,100]) End location: <POSITION>, <OBJECT>, or <STRING> (marker)

Optional:
	3. (BLUFOR) Aircraft side: <SIDE>
	4. ("B_Heli_Light_01_F") Aircraft classname: <STRING>
	5. (100) Flying height in meters: <NUMBER>
	6. ("NORMAL") Waypoint speed mode ("LIMITED", "NORMAL", "FULL"): <STRING>

Returns:
	<OBJECT> : Spawned aircraft

Example:
	["mrk_flyStart", "mrk_flyEnd", west, "B_Plane_CAS_01_F", 300, "FULL"] call EP_fnc_ambientFlyBy;

	[[1000, 1000, 0], [5000, 5000, 0], east, "O_Heli_Light_02_unarmed_F", 80] call EP_fnc_ambientFlyBy;

Author:
	EP
---------------------------------------------------------------------------- */
params [
	["_start", [0, 0, 0], [[], objNull, ""]],
	["_end", [100, 100, 100], [[], objNull, ""]],
	["_side", west, [west]],
	["_class", "B_Heli_Light_01_F", [""]],
	["_height", 100, [0]],
	["_speed", "NORMAL", [""]]
];

// Resolve positions safely without mutating caller's input arrays
private _startPos = +(_start call BIS_fnc_position);
private _endPos = +(_end call BIS_fnc_position);
_startPos set [2, _height];
_endPos set [2, _height];

// Starting heading toward destination
private _direction = _startPos getDir _endPos;

// Spawn the aircraft, crew, and group
private _vehicleContainer = [_startPos, _direction, _class, _side] call BIS_fnc_spawnVehicle;
_vehicleContainer params ["_vehicle", "_vehicleCrew", "_vehicleGroup"];

if (isNull _vehicle) exitWith { objNull };

// Give fixed-wing aircraft initial forward airspeed so they don't stall on spawn
if (_vehicle isKindOf "Plane") then {
	_vehicle setVelocityModelSpace;
};

// Make aircraft and crew ignore combat/surroundings
_vehicle disableAI "TARGET";
_vehicle disableAI "AUTOTARGET";
_vehicle setCaptive true;
{
	_x disableAI "TARGET";
	_x disableAI "AUTOTARGET";
	_x setCaptive true;
} forEach _vehicleCrew;

_vehicleGroup allowFleeing 0;
_vehicle flyInHeight _height;

// Add fly-through waypoint and clean up aircraft, crew, and empty group on arrival
private _wp = _vehicleGroup addWaypoint [_endPos, 0];
_wp setWaypointType "MOVE";
_wp setWaypointBehaviour "CARELESS";
_wp setWaypointCombatMode "BLUE";
_wp setWaypointSpeed _speed;
_wp setWaypointStatements [
	"true",
	toString {
		private _group = group this;
		private _vehicle = vehicle this;
		if (!isNull _vehicle && {_vehicle != this}) then {
			deleteVehicleCrew _vehicle;
			deleteVehicle _vehicle;
		};
		{ deleteVehicle _x; } forEach thisList;
		deleteGroup _group;
	}
];

_vehicle
