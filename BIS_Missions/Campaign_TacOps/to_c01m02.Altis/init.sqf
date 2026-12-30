MISSION_INICIALIZED = TRUE;

SNIPER_MISSION 		= FALSE;
INFANTRY_MISSION 	= FALSE;
MECHANIZED_MISSION 	= FALSE;
ATTACK_STARTED		= FALSE;
GALATI_ATACKED 		= FALSE;
CONVOY_ATTACKED		= FALSE;
CONVOY_SECURED 		= FALSE;
BIS_TIGER_GALATI 	= FALSE;
BIS_HOUSE_SECURED 	= FALSE;
BIS_Healing 		= FALSE;
BIS_rearm_info		= FALSE;
BIS_VehicleDestroyed= FALSE;

BIS_Ngo_Destroyed = 0;
BIS_CIVILIANS_KILLED = 0;
BIS_Checkpoint_vehicles = [];
BIS_Syrta_vehicles = [];
BIS_Syrta_RF = [];
BIS_Checkpoint_RF = [];
BIS_grp_Bonus = creategroup WEST;
TigerInfantry = creategroup WEST;
BIS_ConvoyDefenders = creategroup WEST;
Galati_DefGroup = createGroup resistance;
GalatiPool = 40;

BIS_Mavros setvariable ["BIS_ArtTarget",0];
BIS_hideout = [0,0,0];

titleCut ["", "BLACK FADED", 10e10];
enableSentences false;
0 fadesound 0;

// ====================================
// 				FRIENDLY FIRE
// ====================================

_ret = [ "Init", [] ] call BIS_fnc_moduleFriendlyFire;

// ====================================
// 				BRIEFING
// ====================================
// Signals
player createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Signal_title",
		format [localize "STR_A3_to_c01m02_Diary_Signals","</marker> ","<marker name = 'BIS_Lion_mrk'>","<marker name = 'BIS_Cobra_mrk'>","<marker name = 'BIS_Tiger_mrk'>","<marker name = 'BIS_Wolf_mrk'>","<marker name = 'marker_162'>","<marker name = 'BIS_Olympus_mrk'>"]
	]
];
// IDENTITY FOR CHARACTERS
Player setidentity "TO_apID";
// Execution
player createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Execution_title",
		format [localize "STR_A3_to_c01m02_Diary_Execution","</marker>"," <marker name = 'BIS_Wolf_mrk'>","<marker name = 'BIS_Outpost_mrk'>","<marker name = 'BIS_Galati_mrk'>"," <marker name = 'BIS_Cobra_mrk'>","<marker name = 'BIS_Lion_mrk'>","<marker name = 'BIS_convoy_mrk'>","<marker name = 'BIS_Tiger_mrk'>","<marker name = 'BIS_mrk_CheckSpawn_8'>"]
	]
];

// Mission
player createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Mission_title",
		format [localize "STR_A3_to_c01m02_Diary_Mission","</marker>","<marker name = 'BIS_convoy_mrk'>","<marker name = 'BIS_Abdera_mrk'>"]
	]
];

// Situation
player createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Situation_title",
		format [localize "STR_A3_to_c01m02_Diary_Situation","</marker>","<marker name = 'BIS_convoy_mrk'>","<marker name = 'BIS_Galati_mrk'>","<marker name = 'BIS_Galati_mrk'>"]
	]
];

// ====================================
// 				Functions
// ====================================
BIS_fnc_unitList = {
	private _unitList = [];
	private _arg = _this;
	if (typeName _this != "ARRAY") then {
		_arg = [_this];
	};

	{
		switch (typeName _x) do {
			case "ARRAY": {
				{
					if (typeName _x == "OBJECT") then {
						_unitList pushBackUnique _x;
					} else {
						private _unitArray = [_x] call BIS_fnc_unitList;
						{
							_unitList pushBackUnique _x;
						} forEach _unitArray;
					};
				} forEach _x;
			};
			case "GROUP": {
				{
					_unitList pushBackUnique _x;
				} forEach units _x;
			};
			case "OBJECT": {
				_unitList pushBackUnique _x;
			};
			default {
				["Wrong type in unit list for conversion"] call BIS_fnc_error;
			};
		};
	} forEach _arg;

	// validate array
	private _valid = [];
	{
		_valid pushBack (typeName _x);
	} forEach _unitList;
	debugLog str _valid;

	_unitList
};

BIS_fnc_deactivateUnits = {
	private _units = _this call BIS_fnc_unitList;
	{
		_x enableSimulationGlobal false;
		_x hideObjectGlobal true;
	} forEach _units;
};

BIS_fnc_activateUnits = {
	private _units = _this call BIS_fnc_unitList;
	{
		_x enableSimulationGlobal true;
		_x hideObjectGlobal false;
	} forEach _units;
};

/*==============================
		HOPLITE REINFORCEMENT
==============================*/

fnc_reinforcement =
{
	_poziceN = getmarkerpos "BIS_Lion_mrk";
	// === SAPWNING DURING COVOY FIGHT
	while {!CONVOY_SECURED} do
	{
		if (count units BIS_Lion < 6) then
		{
			for "_i" from 1 to 8 do
			{
				_typeI = selectrandom ["B_G_Soldier_A_F","B_G_Soldier_AR_F","B_G_Soldier_SL_F","B_G_Soldier_F","B_G_Soldier_A_F","B_G_Medic_F","B_G_Soldier_M_F","B_G_Soldier_GL_F","B_G_Sharpshooter_F"];
				_patrolMember = BIS_Lion createUnit [_typeI, _poziceN, [], 0, "FORM"];
				_patrolMember setskill 1;
				_patrolMember allowfleeing 0;
				_patrolMember disableAI "AUTOCOMBAT";
				[_patrolMember] allowGetIn false;
				[_patrolMember] ordergetin false;
			};
		};

		sleep 10;
	};
	// === SPAWNING AFTER CONVOY FIGHT
	// REFIL HOPLITE TO LUCKY 13
	for "_i" from 1 to (13 - count (units BIS_Lion select {alive _X})) do
	{
		_spawnPos = ["mrk_convoy_spawn_0","mrk_convoy_spawn_1","mrk_convoy_spawn_2","mrk_convoy_spawn_3","mrk_convoy_spawn_4","mrk_convoy_spawn_5","mrk_convoy_spawn_6","mrk_convoy_spawn_7"];
		_safeSpawn =  _spawnPos select {player distance markerpos _X > 50};
		_typeI = selectrandom ["B_G_Soldier_A_F","B_G_Soldier_AR_F","B_G_Soldier_SL_F","B_G_Soldier_F","B_G_Soldier_A_F","B_G_Medic_F","B_G_Soldier_M_F","B_G_Soldier_GL_F","B_G_Sharpshooter_F"];
		_patrolMember = BIS_Lion createUnit [_typeI, getmarkerpos selectrandom _spawnPos, [], 0, "FORM"];
		_patrolMember setskill 1;
		_patrolMember allowfleeing 0;
		_patrolMember disableAI "AUTOCOMBAT";
		_patrolMember disableAI "AUTOTARGET";
		[_patrolMember] allowGetIn false;
		[_patrolMember] ordergetin false;
	};
	// TEST: ADD UNITS TO PLAYER IF HE RESCUED CAPTIVES IN FIRST MISSION
	if (profileNamespace getvariable "TO_Captives") then
	{
		0 = [] spawn
		{
			for "_i" from 1 to 4 do
			{
				_spawnPos = ["mrk_convoy_spawn_0","mrk_convoy_spawn_1","mrk_convoy_spawn_2","mrk_convoy_spawn_3","mrk_convoy_spawn_4","mrk_convoy_spawn_5","mrk_convoy_spawn_6","mrk_convoy_spawn_7"];
				_safeSpawn =  _spawnPos select {player distance markerpos _X > 50};
				_typeI = selectrandom ["B_G_Soldier_A_F","B_G_Soldier_AR_F","B_G_Soldier_SL_F","B_G_Soldier_F","B_G_Soldier_A_F","B_G_Medic_F","B_G_Soldier_M_F","B_G_Soldier_GL_F","B_G_Sharpshooter_F"];
				_patrolMember = BIS_grp_Bonus createUnit [_typeI, getmarkerpos selectrandom _spawnPos, [], 0, "FORM"];
				_patrolMember setskill 1;
				_patrolMember allowfleeing 0;
				_patrolMember disableAI "AUTOCOMBAT";
				_patrolMember disableAI "AUTOTARGET";
				[_patrolMember] allowGetIn false;
				[_patrolMember] ordergetin false;
			};
			waituntil {!isnil "BIS_addBonus"};
			sleep 10;
			0=["ta_infantry_briefing"] spawn BIS_fnc_missionConversations;
			sleep 15;
			units BIS_grp_Bonus joinsilent player;
		};
	};
	// IF PLAYER PLAYS AS SNIPER
	if (isnil "BIS_INFANTRY_MISSION") then
	{
		// === REDUCE DEFENDERS OF GALATI
		_numberOfDefenders = count (BIS_unitsGalati select {_x iskindof "man"});
		for "_i" from 1 to (_numberOfDefenders)*2/3 do
		{
			_luckyGuy = selectrandom (BIS_unitsGalati select {_x iskindof "man"});
			deletevehicle _luckyGuy;
		};
		// === CREATE DEFENDERS
		//BIS_ConvoyDefenders = creategroup WEST;

		for "_i" from 1 to 8 do
		{
			_typeI = selectrandom ["B_G_Soldier_LAT_F","B_G_Soldier_A_F","B_G_Soldier_AR_F","B_G_Soldier_SL_F","B_G_Soldier_F","B_G_Soldier_A_F","B_G_Medic_F","B_G_Soldier_M_F","B_G_Soldier_GL_F","B_G_Sharpshooter_F","B_G_Soldier_LAT_F","B_G_Soldier_LAT_F"];
			_patrolMember = BIS_ConvoyDefenders createUnit [_typeI, _poziceN, [], 10, "FORM"];
			_patrolMember setskill 1;
			_patrolMember allowfleeing 0;
			_patrolMember disableAI "AUTOCOMBAT";
			[_patrolMember] allowGetIn false;
			[_patrolMember] ordergetin false;
		};
		BIS_DefSpawned = TRUE;
		BIS_ConvoyDefenders setspeedmode "FULL";

		_wp = BIS_ConvoyDefenders addwaypoint [getmarkerpos "BIS_defend_mrk",0];
		_wp setwaypointtype "MOVE";
		_wp setWaypointStatements
		[
			"true",
			 "
			 	BIS_ConvoyDefenders setbehaviour 'STEALTH';
				BIS_ConvoyDefenders setformation 'LINE';
				BIS_ConvoyDefenders setFormDir 270;
			 "
		];
		_wp1 = BIS_ConvoyDefenders addwaypoint [getmarkerpos "BIS_defend_mrk_1",0];
		_wp1 setwaypointtype "GUARD";
	};
};
/*==============================
		REVEAL FOR GORGONS
==============================*/

fn_reveal =
{
	_attacker = _this select 0;
	waituntil
	{
		_attacker distance BIS_position_4 < 300
	};

	{_x reveal [_attacker,4]} foreach ((units group BIS_panduro_3) + (units group BIS_panduro_4) + (units group player - [player]));
};
/*==============================
		MORTAR FIRE
==============================*/
fnc_MortarSupport =
{
	// create Marker
	BIS_Mavros setvariable ["BIS_ArtTarget",(BIS_Mavros getvariable "BIS_ArtTarget") + 1];
	_mrk = createMarker [format (["ArtMarker_%1",BIS_Mavros getvariable "BIS_ArtTarget"]), _this select 0];
	_mrk setmarkershape "ELLIPSE";
	_mrk setmarkersize [30,30];
	_mrk setMarkerColor "ColorRed";
	_mrk setMarkerAlpha 0.3;
	_mrk2 = createMarker [format (["ArtMarker_%1b",BIS_Mavros getvariable "BIS_ArtTarget"]), _this select 0];
	_mrk2 setmarkersize [1,1];
	_mrk2 setmarkertype "mil_destroy";
	_mrk2 setMarkerText (localize "STR_A3_TO_C01_Marker_Artillery");

	// say random request
	private _sentence = selectRandom ["su_sniper_mechanized_artillery_request_a","su_sniper_mechanized_artillery_request_b","su_sniper_mechanized_artillery_request_c"];
	[_sentence] spawn BIS_fnc_missionConversations;

	// cache current markers
	_x1 = (format ["ArtMarker_%1",BIS_Mavros getvariable "BIS_ArtTarget"]);
	_x2 = (format ["ArtMarker_%1b",BIS_Mavros getvariable "BIS_ArtTarget"]);

	sleep 15;
	// say random answere
	private _sentence2 = selectRandom ["su_sniper_mechanized_artillery_fired_a","su_sniper_mechanized_artillery_fired_b","su_sniper_mechanized_artillery_fired_c"];
	[_sentence2] spawn BIS_fnc_missionConversations;

	waituntil {unitready BIS_MortarSupport};
	// Mortar fires
	BIS_MortarSupport doArtilleryFire [_this select 0, "8Rnd_82mm_Mo_shells",8];
	// Caltulate the ETA
	_eta = BIS_MortarSupport getArtilleryETA [_this select 0, getArtilleryAmmo [BIS_MortarSupport] select 0];
	// Handle deleting of the marker separately
	[_x1,_x2,_eta] spawn
	{
		params ["_firstMarker","_secondMarker","_eta"];
		sleep _eta;
		_firstMarker setMarkerAlpha 0;
		_secondMarker setMarkerAlpha 0;
	};
};
/*==============================
		START OPERATION
==============================*/

fnc_StartOperation =
{
	["BIS_m01_Task_00", "Succeeded"] call BIS_fnc_taskSetState;
	TOLH_PlayerSignal = TRUE;
	["ta_attack_started_d_a"] spawn BIS_fnc_missionConversations;
	waituntil {!isnil "tolh_testTimer"};
	{
		player removeAllEventHandlers "fired";
		//["ta_attack_started_d_a"] spawn BIS_fnc_missionConversations;
		_x hideobject false;
		_x enableAI "ALL";
		_x setCombatMode "YELLOW";
		_x setunitpos "AUTO";
		_x allowFleeing 0;
		_x stop false;
		_x setskill 1;
		_x disableAI "AUTOCOMBAT";
	} foreach units BIS_Lion;

	{
		_x setCombatMode "YELLOW";
		_x stop false;
	} foreach [BIS_Cobra_D,BIS_Cobra_A,BIS_Cobra_B, BIS_Cobra_C];
	{BIS_Cobra_D reveal [_x,4]} forEach list BIS_Convoy_trig;
	{BIS_Cobra_A reveal [_x,4]} forEach list BIS_Convoy_trig;
	BIS_Called = TRUE;
	ATTACK_STARTED = TRUE;
};
/*==============================
	ACHIEVEMENT CAMPAIGN
==============================*/
fnc_ToBeyondHope =
{
	If (isKeyActive "BIS_TO_1_to_c01m01_Infantry") then
	{
		if (getStatValue "ToBeyondHope" == 0) then
		{
			setStatValue ["ToBeyondHope", 1];
			"Achievement successfully unlocked (ToBeyondHope)" call BIS_fnc_log;
		}
		else
		{
			"Achievement (ToBeyondHope) already unlocked" call BIS_fnc_log;
		};
	};
};
/*==============================
	ACHIEVEMENT EACH ROLE
==============================*/
fnc_ToDifferentPerspective =
{
	if
	(
		profileNamespace getVariable "TO_SniperBranch" &&
		profileNamespace getVariable "TO_InfantryBranch" &&
		profileNamespace getVariable "TO_MecahnizedBranch"
	) then
	{
		if (getStatValue "ToDifferentPerspective" == 0) then
		{
			setStatValue ["ToDifferentPerspective", 1];
			"Achievement successfully unlocked (ToDifferentPerspective)" call BIS_fnc_log;
		}
		else
		{
			"Achievement (ToDifferentPerspective) already unlocked" call BIS_fnc_log;
		};
	};
};
// ====================================
// 			SCENE INICIALIZATION
// ====================================

player playaction "stand";
//player enablesimulation false;

if (viewDistance > 2400) then {setviewdistance 2400};
//skiptime -2.5;
0 setfog 0.1;

//["am_briefing"] spawn BIS_fnc_missionConversations;
enableRadio true;
[] execVM "Cutscene.sqf";
//#include "AnimBriefing\initBriefing.sqf";

{_x setmarkeralpha 0} foreach ["mrk_House_A","mrk_House_B","mrk_House_C","mrk_House_D","mrk_House_E","mrk_House_F","mrk_House_G","mrk_House_VIP"];


enableEnvironment [false, true];

// WILL BE REPLACED BY WARKA MODULE
//{_x hideObjectglobal TRUE} foreach (nearestTerrainObjects [[10352.2,17249.5,0.00157928],["WALL"],100]);
//{_x hideObjectglobal TRUE} foreach (nearestTerrainObjects [[10430,17125,0.00138855],["WALL"],100]);

//Ambient smoke
_smokeEffect = "test_EmptyObjectForSmoke" createVehicle [4967.898,5899.229,0.000];
_smokeEffect attachto [BIS_mora, [0,0,0]];
_smokeEffect2 = "test_EmptyObjectForSmoke" createVehicle getmarkerpos "BIS_outpost_mrk";

//TASK CHOOSE THE MISSION
[
	WEST,
	"BIS_task_m00",
	[
		localize "STR_A3_to_c01m02_Task_ChooseMission_Description",
		localize "STR_A3_to_c01m02_Task_ChooseMission_Title",
		nil
	],
	[nil,false],
	true,
	nil,
	true,
	"danger",
	true
] call BIS_fnc_taskCreate;
//COBRA MISSION TASK
[
	WEST,
	["BIS_task_m01","BIS_task_m00"],
	[
		localize "STR_A3_to_c01m02_Task_JoinSniper_Description",
		localize "STR_A3_to_c01m02_Task_JoinSniper_Title",
		nil
	],
	(getpos bis_cobra_mission),
	false,
	nil,
	true,
	"Kill",
	true
] call BIS_fnc_taskCreate;
// TIGER MISSION TASK
[
	WEST,
	["BIS_task_m02","BIS_task_m00"],
	[
		localize "STR_A3_to_c01m02_Task_JoinMechanized_Description",
		localize "STR_A3_to_c01m02_Task_JoinMechanized_Title",
		nil
	],
	(getpos bis_tiger_mission),
	false,
	nil,
	true,
	"attack",
	true
] call BIS_fnc_taskCreate;
//LION MISSION TASK
[
	WEST,
	["BIS_task_m03","BIS_task_m00"],
	[
		localize "STR_A3_to_c01m02_Task_JoinInfantry_Description",
		localize "STR_A3_to_c01m02_Task_JoinInfantry_Title",
		nil
	],
	(getpos bis_lion_mission),
	false,
	nil,
	true,
	"meet",
	true
] call BIS_fnc_taskCreate;

//titleCut ["","BLACK IN", 5];
