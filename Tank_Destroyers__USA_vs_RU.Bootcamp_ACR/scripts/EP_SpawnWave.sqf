params [
    ["_infGroupsCount", 3],
    "_vehClasses"
];

if (isNil "EP_WaveVehicles") then {
    EP_WaveVehicles = [];
};

private _infClasses = [
	"Aegis_O_R_Conscript_SL_F", 
	"Aegis_O_R_Conscript_GL_F", 
	"Aegis_O_R_Conscript_AT_F", 
	"Aegis_O_R_Conscript_M_F", 
	"Aegis_O_R_Conscript_TL_F", 
	"Aegis_O_R_Conscript_AR_F", 
	"Aegis_O_R_Conscript_F", 
	"Aegis_O_R_Conscript_Medic_F"
];

// Spawn Infantry
private _infSpawnPos = ["EP_InfSpawn_1", "EP_InfSpawn_2", "EP_InfSpawn_3"] call BIS_fnc_arrayShuffle;
for "_i" from 0 to (_infGroupsCount - 1) do {
    // Create group
	private _group = createGroup OPFOR;
    _group deleteGroupWhenEmpty true;

    // Get spawn pos
	private _pos = markerPos (_infSpawnPos select _i);

	// Create units
	{_group createUnit [_x,  _pos, [], 10, "NONE"]} forEach _infClasses;

	// Add waypoint
	private _wp = _group addWaypoint [markerPos "EP_Airport", 10];
	_wp setWaypointType "SAD";
	_wp setWaypointCombatMode "RED";
	_wp setWaypointSpeed "FULL";
};

// Spawn Vehicles
private _vehSpawnPos = ["EP_VehSpawn_1", "EP_VehSpawn_2", "EP_VehSpawn_3"] call BIS_fnc_arrayShuffle;
{
    // Create group
	private _group = createGroup OPFOR;
    _group deleteGroupWhenEmpty true;

    // Get spawn pos
	private _pos = markerPos (_vehSpawnPos select _forEachIndex);

	// Create vehicle
	private _veh = _x createVehicle _pos;
	_veh limitSpeed 30;
	_group addVehicle _veh;

	// Create crew
	private _commander  = _group createUnit ["O_R_crew_F", _pos, [], 10, "NONE"];
	private _driver     = _group createUnit ["O_R_crew_F", _pos, [], 10, "NONE"];
	private _gunner     = _group createUnit ["O_R_crew_F", _pos, [], 10, "NONE"];

	_commander assignAsCommander _veh;
	_commander moveInCommander _veh;

	_driver assignAsDriver _veh;
	_driver moveInDriver _veh;
	
	_gunner assignAsGunner _veh;
	_gunner moveInGunner _veh;

	// Add waypoint
	private _wp = _group addWaypoint [markerPos "EP_Airport", 10];
	_wp setWaypointType "SAD";
	_wp setWaypointCombatMode "RED";
	_wp setWaypointBehaviour "COMBAT";

    EP_WaveVehicles pushBack _veh;
} forEach _vehClasses;