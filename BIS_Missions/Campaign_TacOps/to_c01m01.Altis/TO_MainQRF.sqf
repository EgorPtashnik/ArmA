/* TODO: MOVE TO SCRIPT FILE*/

_pos = [markerpos "BIS_Attack_point", random 300, random 360] call BIS_fnc_relPos;
_pos set [2, (150 + random 100)];
["RED", _pos, (10 + random 5), false] spawn BIS_fnc_EXP_m04_flareCreate;
//["Orino ALERTED, reinforcement will arrive very soon.!"] call BIS_fnc_TO_DevNote;

sleep 5;
_pos = [markerpos "BIS_Attack_point", random 300, random 360] call BIS_fnc_relPos;
_pos set [2, (100 + random 200)];
["RED", _pos, (10 + random 5), false] spawn BIS_fnc_EXP_m04_flareCreate;

sleep 5;

["eve_enemy_qrf"] spawn BIS_fnc_missionConversations;

sleep (115 + random 60);
// CREATE AND SEND QRF
BIS_QRF1_vhcl = [selectrandom [getpos QRF_SPAWN], 180, "I_MRAP_03_HMG_F", resistance] call BIS_fnc_spawnVehicle;
/*(BIS_QRF1_vhcl select 0) addEventHandler
[
	"hit",
	{
		if (!canmove (_this select 0) || damage (_this select 0) > 0.8 || !(canfire (_this select 0)) || count (crew (_this select 0))  == 0) then {TOLH_VhlcDestroyed = true};
	}
];*/

_wp0A = (BIS_QRF1_vhcl select 2) addwaypoint [getmarkerpos "mrk_Defend_1",0];
_wp1A = (BIS_QRF1_vhcl select 2) addwaypoint [getmarkerpos "mrk_Defend_0",0];
_wp2A = (BIS_QRF1_vhcl select 2) addwaypoint [getmarkerpos "mrk_Defend_3" ,0];
_wp3A = (BIS_QRF1_vhcl select 2) addwaypoint [getmarkerpos "mrk_Defend_0" ,0];
_wpCA = (BIS_QRF1_vhcl select 2) addwaypoint [waypointposition _wp1A,0];
_wpCA setwaypointtype "CYCLE";

_QRF2_vhcl = [selectrandom [getpos QRF_SPAWN_1], 180, "I_TRUCK_02_COVERED_F", resistance] call BIS_fnc_spawnVehicle;

// FILL THE TRUCK WITH SOLDIERS
BIS_QRFPatrol = createGroup resistance;
for "_i" from 1 to 9 do
{
	_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
	_patrolMember = BIS_QRFPatrol createUnit [_typeI, getpos QRF_SPAWN, [], 0, "FORM"];
	"patrolmember created" call bis_fnc_log;
	_patrolMember setskill ["aimingShake",0.3];
	_patrolMember setskill ["aimingAccuracy",0.3];
	_patrolMember moveincargo (_QRF2_vhcl select 0);
	[_patrolMember] OrderGetIn TRUE;
	sleep 0.2;
};

BIS_QRF_SPAWNED = TRUE;

[(_QRF2_vhcl select 1) select 0] joinsilent BIS_QRFPatrol;

_wp01B = BIS_QRFPatrol addwaypoint [getmarkerpos "tank_pos_11",0];
_wp01B setwaypointtype "GETOUT";
_wp02B = BIS_QRFPatrol addwaypoint [getmarkerpos "BIS_Attack_point",0];
_wp02B setwaypointtype "MOVE";
_wp03B = BIS_QRFPatrol addwaypoint [getmarkerpos "BIS_Attack_point",0];
_wp03B setwaypointtype "SAD";

{
	_x setBehaviour "AWARE";
	_x disableAI "AUTOCOMBAT";
	_x allowfleeing 0;
	_x setspeedmode "FULL";
} foreach units BIS_QRFPatrol;


if (canmove BIS_vehicle2) then
{
	while {(count (waypoints BIS_dieGrupe2)) > 0} do
	{
		deleteWaypoint ((waypoints BIS_dieGrupe2) select 0);
	};
	sleep 5;
	//if mortarsite is not secured send it to Mortar site
	if (isnil "BIS_MORTARS_SECURED") then
	{
		_wp0A = BIS_dieGrupe2 addwaypoint [getmarkerpos "Bis_Mortars_mrk",0];
		_wp0A setwaypointtype "GUARD";
	} else
	{
		_wp0A = BIS_dieGrupe2 addwaypoint [getmarkerpos "mrk_Assault_6",0];
		_wp0A setwaypointtype "GUARD";
	};
	/*_wp1A = BIS_dieGrupe2 addwaypoint [getmarkerpos "mrk_Assault_1",0];
	_wp2A = BIS_dieGrupe2 addwaypoint [getmarkerpos "mrk_Assault_2" ,0];
	_wpCA = BIS_dieGrupe2 addwaypoint [waypointposition _wp1A,0];*/
};
waituntil
{
	sleep 1;
	count (crew (BIS_QRF1_vhcl select 0) select {alive _x}) == 0
};
sleep 5;
TOLH_VhlcDestroyed = TRUE;


/*
waituntil
{
	sleep 0.1;
	(_QRF2_vhcl select 0) distance WP_QRF_1 < 200
};

sleep 30;
BIS_REVEAL_ENEMIES = TRUE;
// reveal all QRF to friendlies
{
	private _unit = _x;
	{
		_unit reveal [_x,4];
	} forEach list BIS_ORINO_TRIG;
} foreach list BIS_ATTACKERS_TRIG;

//fnc_MainQRFSpawn = {};
*/