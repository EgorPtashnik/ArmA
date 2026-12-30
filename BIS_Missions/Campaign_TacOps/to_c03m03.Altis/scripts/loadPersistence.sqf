sleep 1;

if (isNil "BIS_to_playerInventory") exitWith {
	["Persistence failed!"] call BIS_fnc_error;
	BIS_to_m3_nDead_NATO = 69;
	BIS_to_m3_nDead_CSAT = 0;
	BIS_to_m3_nDead_AAF = 108;

	BIS_to_medicAlive = false;
	BIS_to_pilotAlive = false;
	BIS_to_nInjured = 6;
	BIS_to_nInjured_2 = 1;
	BIS_to_injuredCaptured = true;
	BIS_to_nSurvivors_2 = 12;
};

BIS_to_m3_nDead_NATO = BIS_to_m2_nDead_NATO;
BIS_to_m3_nDead_CSAT = BIS_to_m2_nDead_CSAT;
BIS_to_m3_nDead_AAF = BIS_to_m2_nDead_AAF;

addMissionEventHandler ["EntityKilled",{
	switch (side group (_this select 0)) do {
		case WEST: {BIS_to_m3_nDead_NATO = BIS_to_m3_nDead_NATO + 1};
		case EAST: {BIS_to_m3_nDead_CSAT = BIS_to_m3_nDead_CSAT + 1};
		case RESISTANCE: {BIS_to_m3_nDead_AAF = BIS_to_m3_nDead_AAF + 1};
	};
}];

//
// General persistence variables
//

// Calculate losses
private _attackGroups = [BIS_groupAlpha,BIS_groupBravo,BIS_groupCharlie];
private _deleteQueue = [];
// have last soldier who is not player part of this 
for "_i" from 1 to 5 do {
	{
		private _unit = (units _x) select (count units _x - _i); 
		_deleteQueue pushBack _unit;
	} forEach _attackGroups;
};

// According to killed units and other factors, find how many soldiers to delete
private _maxDead = 8;
private _numDead = round (BIS_to_nSurvivors_2 / 2);

if (_numDead > _maxDead) then {_numDead = _maxDead};
for "_i" from 0 to (_numDead - 1) do {
	deleteVehicle (_deleteQueue select _i);
};

// Player inventory
player setUnitLoadout BIS_to_playerInventory_2;

// Mission date
BIS_to_missionDate_2 set [4, (BIS_to_missionDate_2 select 4) + 20];
setDate BIS_to_missionDate_2;

// MortarSaved?
if (!BIS_to_mortarSaved) then {
	{
		deleteVehicle _x;
	} forEach (getMissionLayerEntities "Mortar" select 0);
} else {
	{_x setDamage 1} forEach [BIS_s_1,BIS_s_2,BIS_s_3,BIS_s_4];
};

//
// Mission 2 specific persistence variables
//

// Load correct APC
/*
private _pos = getPos BIS_apc;
private _dir = getDir BIS_apc;
deleteVehicle BIS_apc;

if (_vehicle == typeOf player) then {
	// Give player Strider APC if he arrived to the LZ on foot.
	_vehicle = "I_MRAP_03_hmg_F";
};

BIS_apc = createVehicle [_vehicle, _pos, [], 0, "NONE"];
BIS_apc setDir _dir;
*/
/*
BIS_to_apcState_2 params ["_vehicle", "_damage"];
BIS_apc setDamage _damage;
*/

//





// Debug
private _loadedVars = [
	"BIS_to_m2_nDead_NATO",
	"BIS_to_m2_nDead_AAF",
	"BIS_to_m2_nDead_CSAT",
	"BIS_to_nSurvivors_2",
	"BIS_to_nInjured_2",
	"BIS_to_missionDate_2",
	"BIS_to_medicAlive_2",
	"BIS_to_pilotAlive_2",
	"BIS_to_oscarAlive_2",
	"BIS_to_injuredCaptured",
	"BIS_to_mortarSaved_2",
	"BIS_to_apcState_2",
	"BIS_to_playerInventory_2"
];
private _debugString = "DEBUG HINT: \n";
{
	private _str = format ["%1: %2\n",_x, missionNamespace getVariable _x];
	_debugString = _debugString + _str;
} forEach _loadedVars; 

// Debug hint + debugLog
//hint _debugString;
debugLog _debugString;
