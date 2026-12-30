// [] execVM "Syrta_QRF.sqf";
sleep 40;

leader BIS_ConvoyDefenders setbehaviour "COMBAT";
{_x enableAI "AUTOCOMBAT"} foreach units BIS_ConvoyDefenders;


//=========================================
//				TWO TRUCKS
//=========================================

_QRF2_vhcl = [getmarkerpos "BIS_mrk_SyrSpawn_3", 180, "I_TRUCK_02_COVERED_F", resistance] call BIS_fnc_spawnVehicle;
BIS_Syrta_rf append (units (_QRF2_vhcl select 2));
for "_i" from 1 to 9 do
{
	_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
	_patrolMember = (_QRF2_vhcl select 2) createUnit [_typeI,  getMarkerPos "BIS_mrk_SyrSpawn_3", [], 0, "FORM"];
	"patrolmember created" call bis_fnc_log;
	_patrolMember allowFleeing 0;
	_patrolMember disableAI "AUTOCOMBAT";
	_patrolMember moveincargo (_QRF2_vhcl select 0);
	BIS_Syrta_rf pushback _patrolMember;
	[_patrolMember] OrderGetIn TRUE;
	sleep 0.2;
};
//(_QRF2_vhcl select 0) move getmarkerpos "BIS_mrk_SyrRFMove_4";
_wp1 = (_QRF2_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_4",0];
_wp1 setwaypointtype "GETOUT";
_wp2 = (_QRF2_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_3",0];
_wp2 setwaypointtype "MOVE";
_wp3 = (_QRF2_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_3",0];
_wp3 setwaypointtype "MOVE";
_wp3 setWaypointStatements  ["true","[group this,group player,35,100,nil,nil] spawn BIS_fnc_stalk;"];

_QRF3_vhcl = [getmarkerpos "BIS_mrk_SyrSpawn_2", 180, "I_TRUCK_02_COVERED_F",resistance] call BIS_fnc_spawnVehicle;
for "_i" from 1 to 9 do
{
	_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
	_patrolMember = (_QRF3_vhcl select 2) createUnit [_typeI,  getMarkerPos "BIS_mrk_SyrSpawn_4", [], 0, "FORM"];
	"patrolmember created" call bis_fnc_log;
	_patrolMember allowFleeing 0;
	_patrolMember disableAI "AUTOCOMBAT";
	_patrolMember moveincargo (_QRF3_vhcl select 0);
	BIS_Syrta_rf pushback _patrolMember;
	[_patrolMember] OrderGetIn TRUE;
	sleep 0.2;
};
//(_QRF3_vhcl select 0) move getmarkerpos "BIS_mrk_SyrRFMove_5";
_wp1 = (_QRF3_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_5",0];
_wp1 setwaypointtype "GETOUT";
_wp2 = (_QRF3_vhcl select 2) addwaypoint [getmarkerpos "mrk_convoy_spawn_6",0];
_wp2 setwaypointtype "MOVE";
_wp3 = (_QRF3_vhcl select 2) addwaypoint [getmarkerpos "mrk_convoy_spawn_6",0];
_wp3 setwaypointtype "MOVE";
_wp3 setWaypointStatements  ["true","[group this,group player,35,100,nil,nil] spawn BIS_fnc_stalk;"];

{BIS_Cobra_A reveal [_x,4]} forEach BIS_Syrta_RF;
{BIS_Cobra_B reveal [_x,4]} forEach BIS_Syrta_RF;
{BIS_Cobra_C reveal [_x,4]} forEach BIS_Syrta_RF;
{BIS_Cobra_D reveal [_x,4]} forEach BIS_Syrta_RF;

["eve_sniper_reinforcements_moving"] spawn BIS_fnc_missionConversations;

sleep 90;
playmusic "EventTrack03b_F_Tacops";
sleep 10;

//=========================================
//				PANDUR
//=========================================
BIS_AAF_APC1 = [getmarkerpos "BIS_mrk_SyrSpawn_1", 316, "I_APC_Wheeled_03_cannon_F",resistance] call BIS_fnc_spawnVehicle;
_dieGrupe = BIS_AAF_APC1 select 2;
_vehicle = BIS_AAF_APC1 select 0;

// make Mavros happy if he destroys this apc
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
//gunner (_dasAuto select 0) setskill 0.5;
gunner (BIS_AAF_APC1 select 0) setskill ["aimingShake",0.25];

BIS_Syrta_rf append (units (BIS_AAF_APC1 select 2));
BIS_Syrta_vehicles append [(BIS_AAF_APC1 select 0)];

	_groupI = creategroup RESISTANCE;
	for "_i" from 1 to 8 do
	{
		_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
		_patrolMember = _dieGrupe createUnit [_typeI, getMarkerPos "BIS_mrk_SyrSpawn_2", [], 0, "FORM"];
		_patrolMember allowFleeing 0;
		_patrolMember disableAI "AUTOCOMBAT";
		"patrolmember created" call bis_fnc_log;
		_patrolMember moveincargo _vehicle;
		BIS_Syrta_rf pushback _patrolMember;
		[_patrolMember] OrderGetIn TRUE;
	};

_dieGrupe setbehaviour "AWARE";
_wp1 = _dieGrupe addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_1",0];
_wp1 setwaypointtype "UNLOAD";
_wp2 = _dieGrupe addwaypoint [getmarkerpos "BIS_defend_mrk_1",0];
_wp2 setwaypointtype "MOVE";
_wp2 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];

{BIS_ConvoyDefenders reveal [_x,4]} forEach BIS_Syrta_RF;
//=========================================
//				STRIDER
//=========================================
sleep 80;
BIS_AAF_APC2 = [getmarkerpos "BIS_mrk_SyrSpawn_2", 180, "I_MRAP_03_HMG_F", resistance] call BIS_fnc_spawnVehicle;
//make Mavros happy if he destroys ifrit
(BIS_AAF_APC2 select 0) addEventHandler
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
BIS_Syrta_vehicles append [(BIS_AAF_APC2 select 0)];

//gunner (_QRF4_vhcl select 0) setskill 0.5;
gunner (BIS_AAF_APC2 select 0) setskill ["aimingShake",0.25];
_wp2 = (BIS_AAF_APC2 select 2) addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_1",0];
_wp2 setwaypointtype "MOVE";
_wp3 = (BIS_AAF_APC2 select 2) addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_1",0];
_wp3 setwaypointtype "MOVE";
_wp3 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];

BIS_RfWave = TRUE;

//=========================================
//				OFROADS
//=========================================
/*
_QRF5_vhcl = [getmarkerpos "BIS_mrk_SyrSpawn_1", 180, "I_G_Offroad_01_armed_F", resistance] call BIS_fnc_spawnVehicle;
BIS_Syrta_vehicles append [(_QRF5_vhcl select 0)];
gunner (_QRF5_vhcl select 0) setskill ["aimingShake",0.25];
//_wp2 = (_QRF5_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_SyrRFMove_1",0];
//_wp2 setwaypointtype "MOVE";
//_wp2 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];
[(_QRF5_vhcl select 2),group player,35,100,nil,nil] spawn BIS_fnc_stalk;

_QRF6_vhcl = [getmarkerpos "BIS_mrk_SyrSpawn_2", 180, "I_G_Offroad_01_armed_F", resistance] call BIS_fnc_spawnVehicle;
BIS_Syrta_vehicles append [(_QRF6_vhcl select 0)];
gunner (_QRF6_vhcl select 0) setskill ["aimingShake",0.25];
[(_QRF6_vhcl select 2),group player,35,100,nil,nil] spawn BIS_fnc_stalk;*/

[] spawn
{
	waituntil
	{
		sleep 1;
		count (BIS_Syrta_vehicles select {(alive _x)|| (canmove _x)}) <1 ||
		(
			count (crew (bis_syrta_vehicles select 0) select {alive _x}) == 0 &&
			count (crew (bis_syrta_vehicles select 1) select {alive _x}) == 0
			//count (crew (bis_syrta_vehicles select 2) select {alive _x}) == 0 &&
			//count (crew (bis_syrta_vehicles select 3) select {alive _x}) == 0
		)
	};
	sleep 5;
	BIS_VehicleDestroyed = TRUE;
};

[] spawn
{
	BIS_timer = time + 500;
	waitUntil {time >= BIS_timer};
	BIS_SAFETIMER = TRUE;
	["Timeout run out"] call BIS_fnc_log;
};
