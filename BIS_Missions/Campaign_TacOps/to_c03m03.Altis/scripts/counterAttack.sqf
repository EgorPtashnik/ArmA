// Create enemy forces to reinforce

BIS_r1 = createGroup resistance;
BIS_r2 = createGroup resistance;
BIS_r3 = createGroup resistance;
BIS_r4 = createGroup resistance;
BIS_reinforcementGroups = [BIS_r1, BIS_r2, BIS_r3, BIS_r4];

[getPos BIS_spawn_2, 180, "I_APC_tracked_03_cannon_F", BIS_r1] call bis_fnc_spawnvehicle;
sleep 1;
[getPos BIS_spawn_3, 180, "I_APC_tracked_03_cannon_F", BIS_r2] call bis_fnc_spawnvehicle;
sleep 1;
[getPos BIS_spawn_4, 180, "I_APC_tracked_03_cannon_F", BIS_r3] call bis_fnc_spawnvehicle;
sleep 1;
[getPos BIS_spawn_1, 180, "I_MBT_03_cannon_F", BIS_r4] call bis_fnc_spawnvehicle;
sleep 1;

private _spawnedGroups = [];
for "_i" from 0 to 2 do {
	private _group = [getPos BIS_spawn_5, resistance, configfile >> "CfgGroups" >> "Indep" >> "IND_F" >> "Infantry" >> "HAF_InfTeam"] call BIS_fnc_spawnGroup;
	sleep 1;
	_spawnedGroups pushBack _group;	
};

{
	private _APCgroup = BIS_reinforcementGroups select _forEachIndex;
	private _assignedVehicle = vehicle leader _APCgroup;
	{
		_x assignAsCargo _assignedVehicle;
		_x moveInCargo _assignedVehicle;
	} forEach units _x;
	(units _x) join _APCgroup;
} forEach _spawnedGroups;

sleep 1;

// Set skill and behavior
{
	{
		_x disableAI "autocombat";
		_x setSkill 0.4;
		_x setSkill ["aimingAccuracy",0.1];
	} forEach (units _x);

	[units _x] call BIS_fnc_to_removeSmokes;

	// Group behavior
	_x setSpeedMode "NORMAL";
	_x setBehaviour "CARELESS";
} forEach BIS_reinforcementGroups;

// Give orders
private _wp = BIS_r1 addWaypoint [getMarkerPos "mrk_phoenix_11", 0]; 
_wp setWaypointType "TR UNLOAD";
_wp = BIS_r1 addWaypoint [getMarkerPos "mrk_phoenix_6", 1];
_wp setWaypointType "GUARD";

_wp = BIS_r2 addWaypoint [getMarkerPos "mrk_phoenix_4", 0]; 
_wp setWaypointType "TR UNLOAD";
_wp = BIS_r2 addWaypoint [getMarkerPos "mrk_phoenix_4", 1]; 
_wp setWaypointType "MOVE";

_wp = BIS_r3 addWaypoint [getMarkerPos "mrk_town", 0]; 
_wp setWaypointType "TR UNLOAD";
_wp = BIS_r3 addWaypoint [getMarkerPos "marker_2", 1]; 
_wp setWaypointType "GUARD";

_wp = BIS_r4 addWaypoint [getMarkerPos "mrk_nashville", 0]; 
_wp setWaypointType "MOVE";
_wp = BIS_r4 addWaypoint [getMarkerPos "mrk_nashville", 1]; 
_wp setWaypointType "MOVE";

BIS_reinforcements = units BIS_r1, units BIS_r2, units BIS_r3;
BIS_reinforcementsVehicles = [vehicle leader BIS_r1, vehicle leader BIS_r2, vehicle leader BIS_r3, vehicle leader BIS_r4];

{
	_x allowCrewInImmobile true;
	_x removeWeaponTurret ["SmokeLauncher",[0,0]];
} forEach BIS_reinforcementsVehicles;

sleep 40;
{
	_x setBehaviour "AWARE";
} forEach BIS_reinforcementGroups;