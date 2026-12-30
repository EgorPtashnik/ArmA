// [] execVM "Checkpoint_QRF.sqf";

//======================= ==================
//				PANDUR + STRIDER
//=========================================
_dasAuto = [getmarkerpos "BIS_mrk_CheckSpawn_1", 316, "I_APC_Wheeled_03_cannon_F",resistance] call BIS_fnc_spawnVehicle;
_dieGrupe = _dasAuto select 2;
_vehicle = _dasAuto select 0;
_vehicle addEventHandler
[
	"killed",
	{
		if (_this select 1 == player ||  _this select 1 == vehicle player) then
		{
			_ranSentence = selectrandom ["eve_mechanized_aiming_remark_a","eve_mechanized_aiming_remark_b","eve_mechanized_strider_player"];
			[_ranSentence] spawn BIS_fnc_missionConversations;
		};
	}
];
gunner (_dasAuto select 0) setskill 0.5;
gunner (_dasAuto select 0) setskill ["aimingShake",0.3];
BIS_Checkpoint_vehicles append [(_dasAuto select 0)];
_vehicle removeWeaponTurret ["SmokeLauncher",[0,0]];
BIS_Checkpoint_rf append (units (_dasAuto select 2));

	_groupI = creategroup RESISTANCE;
	for "_i" from 1 to 8 do
	{
		_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
		_patrolMember = _dieGrupe createUnit [_typeI, getMarkerPos "BIS_mrk_CheckSpawn_1", [], 0, "FORM"];
		_patrolMember allowFleeing 0;
		_patrolMember disableAI "AUTOCOMBAT";
		_patrolMember moveincargo _vehicle;
		BIS_Checkpoint_rf pushback _patrolMember;
		[_patrolMember] OrderGetIn TRUE;
	};

[_vehicle] spawn fn_reveal;
_dieGrupe setbehaviour "COMBAT";
_wp1 = _dieGrupe addwaypoint [getmarkerpos "BIS_mrk_CheckMove",0];
_wp1 setwaypointtype "UNLOAD";
_wp2 = _dieGrupe addwaypoint [getmarkerpos "BIS_mrk_CheckMove_5",0];
_wp2 setwaypointtype "MOVE";
_wp3 = _dieGrupe addwaypoint [getmarkerpos "BIS_mrk_CheckMove_6",0];
_wp3 setwaypointtype "MOVE";
_wp4 = _dieGrupe addwaypoint [waypointPosition _wp2,0];
_wp3 setwaypointtype "CYCLE";


_QRFG_vhcl = [getmarkerpos "BIS_mrk_CheckSpawn_2", 145, "I_MRAP_03_GMG_F", resistance] call BIS_fnc_spawnVehicle;
(_QRFG_vhcl select 0) addEventHandler
[
	"killed",
	{
		if (_this select 1 == player ||  _this select 1 == vehicle player) then
		{
			_ranSentence = selectrandom ["eve_mechanized_aiming_remark_a","eve_mechanized_aiming_remark_b","eve_mechanized_strider_player"];
			[_ranSentence] spawn BIS_fnc_missionConversations;
		};
	}
];
BIS_Checkpoint_vehicles append [(_QRFG_vhcl select 0)];
BIS_Checkpoint_rf append (units (_QRFG_vhcl select 2));
gunner (_QRFG_vhcl select 0) setskill 0.5;
gunner (_QRFG_vhcl select 0) setskill ["aimingShake",0.3];

_vehicle2 = _QRFG_vhcl select 0;
[_vehicle2] spawn fn_reveal;

_wp3 = (_QRFG_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_1",0];
_wp3 setwaypointtype "MOVE";
_wp4 = (_QRFG_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_5",0];
_wp4 setwaypointtype "MOVE";
_wp5 = (_QRFG_vhcl select 2) addwaypoint [waypointposition _wp3,0];
_wp5 setwaypointtype "CYCLE";
//_wp3 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];

//=========================================
//				TWO INFANTRY GROUPS
//========================================= {deletevehicle _x} foreach allunits - [player];
sleep 10;

//_QRF2_vhcl = [getmarkerpos "BIS_mrk_CheckSpawn_3", 180, "I_TRUCK_02_COVERED_F", resistance] call BIS_fnc_spawnVehicle;
//BIS_Checkpoint_rf append (units (_QRF2_vhcl select 2));

_caGroupA = createGroup resistance;
for "_i" from 1 to 7 do
{
	_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F","I_Soldier_LAT_F","I_Soldier_AT_F"];
	_patrolMember = _caGroupA createUnit [_typeI,  getMarkerPos "BIS_mrk_CheckSpawn_6", [], 0, "FORM"];
	_patrolMember allowFleeing 0;
	_patrolMember disableAI "AUTOCOMBAT";
	//BIS_Checkpoint_rf pushback _patrolMember;
	sleep 0.2;
};
BIS_Checkpoint_rf append units _caGroupA;
_caGroupA setspeedmode "FULL";
_wp1 = _caGroupA addwaypoint [getmarkerpos "BIS_mrk_CheckMove_5",0];
_wp1 setwaypointtype "MOVE";
_wp2 = _caGroupA addwaypoint [getmarkerpos "BIS_mrk_CheckMove_7",0];
_wp2 setwaypointtype "MOVE";
_wp2 setWaypointStatements  ["true","[group this,group player,35,100,nil,nil] spawn BIS_fnc_stalk;"];

//_QRF3_vhcl = [getmarkerpos "BIS_mrk_CheckSpawn_2", 180, "I_TRUCK_02_COVERED_F",resistance] call BIS_fnc_spawnVehicle;
_caGroupB = createGroup resistance;
for "_i" from 1 to 7 do
{
	_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F","I_Soldier_LAT_F","I_Soldier_AT_F"];
	_patrolMember = _caGroupB createUnit [_typeI,  getMarkerPos selectrandom ["BIS_mrk_CheckSpawn_5","BIS_mrk_CheckSpawn_7"], [], 0, "FORM"];
	_patrolMember allowFleeing 0;
	_patrolMember disableAI "AUTOCOMBAT";
	//BIS_Checkpoint_rf pushback _patrolMember;
	sleep 0.2;
};
BIS_Checkpoint_rf append units _caGroupB;
_caGroupB setspeedmode "FULL";
//_wp1 = _caGroupB addwaypoint [getmarkerpos "BIS_mrk_CheckMove_5",0];
//_wp1 setwaypointtype "MOVE";
_wp3 = _caGroupB addwaypoint [getmarkerpos "BIS_mrk_CheckMove_7",0];
_wp3 setwaypointtype "MOVE";
_wp3 setWaypointStatements  ["true","[group this,group player,35,100,nil,nil] spawn BIS_fnc_stalk;"];

sleep 50;
//=========================================
//				ANOTHER STRIDER
//=========================================I_MBT_03_cannon_F
_QRFG_vhcl_b = [getmarkerpos "BIS_mrk_CheckSpawn_4", 145, "I_APC_tracked_03_cannon_F", resistance] call BIS_fnc_spawnVehicle;
(_QRFG_vhcl_b select 0) addEventHandler
[
	"killed",
	{
		if (_this select 1 == player ||  _this select 1 == vehicle player) then
		{
			_ranSentence = selectrandom ["eve_mechanized_aiming_remark_a","eve_mechanized_aiming_remark_b","eve_mechanized_strider_player"];
			[_ranSentence] spawn BIS_fnc_missionConversations;
		};
	}
];
BIS_Checkpoint_vehicles append [(_QRFG_vhcl_b select 0)];
BIS_Checkpoint_rf append (units (_QRFG_vhcl_b select 2));
gunner (_QRFG_vhcl_b select 0) setskill 0.5;
gunner (_QRFG_vhcl_b select 0) setskill ["aimingShake",0.3];
_vehicle2 = _QRFG_vhcl_b select 0;
_vehicle2 removeWeaponTurret ["SmokeLauncher",[0,0]];
[_vehicle2] spawn fn_reveal;

_wp3 = (_QRFG_vhcl_b select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_6",0];
_wp3 setwaypointtype "MOVE";
_wp4 = (_QRFG_vhcl_b select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_5",0];
_wp4 setwaypointtype "MOVE";
_wp5 = (_QRFG_vhcl_b select 2) addwaypoint [waypointposition _wp3,0];
_wp5 setwaypointtype "CYCLE";
sleep 70;
//=========================================
//				TWO MORAs OR WHAT IS IT
//=========================================

_QRF4_vhcl = [getmarkerpos "BIS_mrk_CheckSpawn_4", 180, "I_APC_Wheeled_03_cannon_F", resistance] call BIS_fnc_spawnVehicle;
(_QRF4_vhcl select 0) addEventHandler
[
	"killed",
	{
		if (_this select 1 == player ||  _this select 1 == vehicle player) then
		{
			_ranSentence = selectrandom ["eve_mechanized_aiming_remark_a","eve_mechanized_aiming_remark_b","eve_mechanized_strider_player"];
			[_ranSentence] spawn BIS_fnc_missionConversations;
		};
	}
];
BIS_Checkpoint_vehicles append [(_QRF4_vhcl select 0)];
[_QRF4_vhcl select 0] spawn fn_reveal;
gunner (_QRF4_vhcl select 0) setskill 0.5;
gunner (_QRF4_vhcl select 0) setskill ["aimingShake",0.3];
(_QRF4_vhcl select 0) removeWeaponTurret ["SmokeLauncher",[0,0]];
(_QRF4_vhcl select 2) setbehaviour "COMBAT";
(_QRF4_vhcl select 2) allowfleeing 0;
BIS_Checkpoint_rf append (units (_QRF4_vhcl select 2));
_wp2 = (_QRF4_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_4",0];
_wp2 setwaypointtype "MOVE";
_wp3 = (_QRF4_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_6",0];
_wp3 setwaypointtype "MOVE";
_wp4 = (_QRF4_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_5",0];
_wp4 setwaypointtype "MOVE";
_wp4 = (_QRF4_vhcl select 2) addwaypoint [waypointposition _WP3,0];
_wp4 setwaypointtype "Cycle";
/*
_wp3 setwaypointtype "GUARD";
_wp3 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];*/

_QRF5_vhcl = [getmarkerpos "BIS_mrk_CheckSpawn_1", 180, "I_APC_tracked_03_cannon_F", resistance] call BIS_fnc_spawnVehicle;
BIS_Checkpoint_vehicles append [(_QRF5_vhcl select 0)];
(_QRF5_vhcl select 0) addEventHandler
[
	"killed",
	{
		if (_this select 1 == player ||  _this select 1 == vehicle player) then
		{
			_ranSentence = selectrandom ["eve_mechanized_aiming_remark_a","eve_mechanized_aiming_remark_b","eve_mechanized_strider_player"];
			[_ranSentence] spawn BIS_fnc_missionConversations;
		};
	}
];
[_QRF5_vhcl select 0] spawn fn_reveal;
gunner (_QRF5_vhcl select 0) setskill 0.5;
gunner (_QRF5_vhcl select 0) setskill ["aimingShake",0.3];
(_QRF5_vhcl select 0) removeWeaponTurret ["SmokeLauncher",[0,0]];
(_QRF5_vhcl select 2)  setbehaviour "COMBAT";
(_QRF5_vhcl select 2) allowfleeing 0;
BIS_Checkpoint_rf append (units (_QRF5_vhcl select 2));
_wp2 = (_QRF5_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_5",0];
_wp2 setwaypointtype "MOVE";
_wp3 = (_QRF5_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_CheckMove_1",0];
_wp3 setwaypointtype "SAD";
_wp3 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];

sleep 2;

waituntil
{
	sleep 1;
	count (BIS_Checkpoint_vehicles select {!(alive _x) || !(canmove _x) || !(canfire _X)}) == 5
};
sleep 5;

BIS_RfWave = TRUE;

// [["Tactics","Annoucning"]] call bis_fnc_advHint;