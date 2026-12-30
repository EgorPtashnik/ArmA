titleCut ["", "BLACK FADED", 10e10];
enableSentences false;

0 setfog [0.35,0.05,92];
//0 setfog [0.4,0.08,100];
//800 setfog 0.02;
if (viewdistance > 1950) then {setViewDistance 1950};
enableEnvironment [false, false];
skiptime -13.5;
0 fadesound 0;
clearradio;
enableRadio false;

BIS_SURVIVOR_HEALED = FALSE;
BIS_MORTARS_SECURED = FALSE;
ORIONO_ATTACKED 	= FALSE;
ARMORED_ATTACK 		= FALSE;
BIS_WEST_DISTRACTED = FALSE;
MORTAR_ATTACKED 	= FALSE;
BIS_ORINO_SECURED	= FALSE;
//BIS_ARTILLERY_FIRED = FALSE;
BIS_PANDUR_TEST 	= FALSE;
BIS_QRF_SPAWNED		= FALSE;
BIS_QRF_DEFEATED	= FALSE;
BIS_REVEAL_ENEMIES 	= FALSE;
//BIS_RESCUE_MISSION	= FALSE;
BIS_ARTILERY_HIT	= FALSE;

BIS_CIVILIANS_KILLED = 0;
BIS_Hades_Untided	= 0;
BIS_Orino_Pool		= 30;
BIS_Attackers_Pool	= 30;
BIS_RevealedPoints	= 0;
BIS_Ach_ToForwardObserver 			= 0;

BIS_Mavros setVariable ["BIS_ArtTarget",0];
BIS_grp_Jolie = creategroup WEST;
BIS_grp_Angelina = creategroup WEST;
BIS_grp_ChasePlr = creategroup resistance;

// ==============================================================================
// 				LAYERS ID
// ==============================================================================

BIS_MortarSite_A = (getMissionLayerEntities "MortarSite_A") select 0;
BIS_MortarSite_B = (getMissionLayerEntities "MortarSite_B") select 0;
BIS_MortarSite_C = (getMissionLayerEntities "MortarSite_C") select 0;

BIS_DefPos_1 = (getMissionLayerEntities "DefPos_1") select 0;
BIS_DefPos_2 = (getMissionLayerEntities "DefPos_2") select 0;
BIS_DefPos_3 = (getMissionLayerEntities "DefPos_3") select 0;

BIS_DefPos_4 = (getMissionLayerEntities "DefPos_4") select 0;
BIS_DefPos_5 = (getMissionLayerEntities "DefPos_5") select 0;
BIS_DefPos_6 = (getMissionLayerEntities "DefPos_6") select 0;

BIS_Agio_HUB = (getMissionLayerEntities "Agios_HUB") select 0;

// ==============================================================================
// 				FRIENDLY FIRE MODULE
// ==============================================================================
_ret = [ "Init", [] ] call BIS_fnc_moduleFriendlyFire;

//{_x addEventHandler  ["hit", {_this execVM "Revive.sqf";}];} foreach units group BIS_Mavros - [BIS_Mavros];

// Create FAKE markers for mission objects (building) //Not actually working due to marker alpha 0 (what was the intention?)
{
	{_x call bis_fnc_boundingBoxMarker} foreach (allMissionObjects _x)
} foreach
[
	"Land_d_Stone_HouseSmall_V1_F",
	"Land_d_House_Small_02_V1_F",
	"Land_d_House_Small_01_V1_F",
	"Land_d_Stone_HouseBig_V1_F",
	"Land_i_Stone_HouseBig_V1_F",
	"Land_Unfinished_Building_02_F",
	"Land_Slum_House02_F",
	"Land_u_Shed_Ind_F"
];
// Open doors in shelter
private _BIS_Shelter01 = nearestObject [[9628.28,17031.6,0.000915527],"Land_i_stone_shed_V1_F"];
_BIS_Shelter01 animate ["door_1_rot",1];


// ==============================================================================
// Functions
// ==============================================================================
fnc_handleTechnical =
{
	params ["_technical"];
	private _gunner = gunner _technical;
	private _driver = driver _technical;

	private _crew = [_gunner, _driver];
	private _group = group _gunner;

	waitUntil
	{
		// Crew was engaged
		{!(alive _x) || behaviour _x == "COMBAT"} count _crew > 0
		||
		// Technical can't shoot
		!(canFire _technical)
		||
		// Technical can't move
		!(canMove _technical)
	};

	// Defend position
	private _wp = _group addWaypoint [position _technical, 0];
	_wp setWaypointType "SAD";
	_group setCurrentWaypoint _wp;

	waitUntil
	{
		sleep 1;
		// Gunner was killed
		!(alive _gunner)
		||
		// Technical can't shoot
		!(canFire _technical)
		||
		// Technical can't move
		!(canMove _technical)
	};

	if (canFire _technical && { canMove _technical && { alive _driver } }) then
	{
		// Remove gunner from group
		[_gunner] joinSilent grpNull;

		// Make driver switch to gunner seat
		_driver assignAsGunner _technical;
		[_driver] orderGetIn true;
	};

	true
};
/*==============================
		MORTAR FIRE
==============================*/
fnc_MortarFire =
{
    _location 	= _this select 0;
    _radius 	= _this select 1;
    _safe		= _this select 2;
    _count 		= _this select 3;

    // Mortars stars fire to Agios Dyonisos
    sleep 3;
    _array = [BIS_mor_A1,BIS_mor_A2,BIS_mor_A3,BIS_mor_B1,BIS_mor_B2,BIS_mor_B3,BIS_mor_C1,BIS_mor_C2];
    {if (isnull _x || !alive _x) then {_array = _array - [_x]}} foreach _array;

    if
    (
        BIS_MORTARS_SECURED
        ||
        mortar_attacked
        ||
        count (_array select {alive _x}) == 0
    ) exitWith {};

    if
    (
        _location distance BIS_Orino_spawn < 200
        ||
        _location distance getpos selectrandom _Array < 200
    ) then
    {
    	_location = BIS_Agios;
    };

    if (_location == BIS_Agios && isnil "BIS_firstMortarsShots") then
    {
    	BIS_firstMortarsShots = TRUE;
    	[] spawn
    	{
    		_array = [BIS_mor_A1,BIS_mor_A2,BIS_mor_A3,BIS_mor_B1,BIS_mor_B2,BIS_mor_B3,BIS_mor_C1,BIS_mor_C2];
    		{if (isnull _x || !alive _x) then {_array = _array - [_x]}} foreach _array;
    		_BIS_ETA = (_array select 0) getArtilleryETA [getpos BIS_Agios, getArtilleryAmmo [(_array select 0)] select 0];
    		sleep (_BIS_ETA + Random 5);
    		if !(BIS_MORTARS_SECURED) then
    		{
    			["ta_mortar_fired_d"] spawn BIS_fnc_missionConversations;
    			//["30_MortarFired"] spawn BIS_fnc_missionConversations;
    		};
    		//if !(["BIS_Task_04"] call BIS_fnc_taskState == "CREATED") then{
				sleep 10;
				[
					WEST,
					"BIS_Task_04",
					[
						format [localize "STR_A3_to_c01m01_Task_04_Description","</marker>","<marker name = 'BIS_Mortars_mrk'>"],
						localize "STR_A3_to_c01m01_Task_04_Title",
						nil
					],
					getmarkerpos "BIS_Mortars_mrk",
					false,
					nil,
					true,
					"DEFEND",
					false
				] call BIS_fnc_taskCreate;
    		//};
    	};
	};

    if (count _array > 0) then
    {
        _correctMortar = selectrandom _array;
        [_correctMortar,_location,"8Rnd_82mm_Mo_shells",_radius,_count,[5,10],{mortar_attacked},_safe] spawn BIS_fnc_fireSupport;
     };
     if (!isnil "BIS_playerMF" && !isnil "BIS_phobosMF") exitwith {};
    _Eta = (_array select 0) getArtilleryETA [getpos _location, getArtilleryAmmo [(_array select 0)] select 0];
    switch (_location) do
    {
    	case player:
    	{
    		sleep _eta + (5 + random 3);
    		if (isnil "BIS_playerMF") then
    		{
    			[] spawn
    			{
    			    ["eve_mortar_fired_c"] spawn BIS_fnc_missionConversations;
    			    sleep 7;
    			    ["eve_mortar_fired_c_out"] spawn BIS_fnc_missionConversations;
    			};
    		};
    		BIS_playerMF = TRUE;
    	};

    	case (Leader Bis_grp_Jolie):
    	{
    		sleep _eta + (2 +random 5);
    		if (isnil "BIS_phobosMF") then
    		{
    			[] spawn
    			{
    				["eve_mortar_fired_a"] spawn BIS_fnc_missionConversations;
    				sleep 7;
    				["eve_mortar_fired_end_a"] spawn BIS_fnc_missionConversations;
    			};
    		};
    		BIS_phobosMF = TRUE;
    	};
    };
};
/*==============================
		ARTILLERY TARGETS
==============================*/

fn_ArtilleryTargets =
{
	if (count (_this select 0) != 3) exitwith {};
	if (BIS_Mavros getvariable "BIS_ArtTarget" == 3) then {BIS_Mavros setVariable ["BIS_ArtTarget",0];BIS_All3 = TRUE;};
	BIS_Mavros setvariable ["BIS_ArtTarget",(BIS_Mavros getvariable "BIS_ArtTarget") + 1];
	//hint format ["position %1 restored",BIS_Mavros getvariable "BIS_ArtTarget"];
	if (isnil "BIS_All3") then
	{
		_mrk = createMarker [format (["ArtMarker_%1",BIS_Mavros getvariable "BIS_ArtTarget"]), _this select 0];
		_mrk setmarkershape "ELLIPSE";
		_mrk setmarkersize [30,30];
		_mrk setMarkerColor "ColorRed";
		_mrk setMarkerAlpha 0.3;
		_mrk2 = createMarker [format (["ArtMarker_%1b",BIS_Mavros getvariable "BIS_ArtTarget"]), _this select 0];
		_mrk2 setmarkersize [1,1];
		_mrk2 setmarkertype "mil_destroy";
		_mrk2 setMarkerText (localize "STR_A3_TO_C01_Marker_Artillery");
	} else {
		format (["ArtMarker_%1",BIS_Mavros getvariable "BIS_ArtTarget"]) setmarkerpos (_this select 0);
		format (["ArtMarker_%1",BIS_Mavros getvariable "BIS_ArtTarget"]) setMarkerAlpha 0.3;
		format (["ArtMarker_%1b",BIS_Mavros getvariable "BIS_ArtTarget"]) setmarkerpos (_this select 0);
		//format (["ArtMarker_%1b",BIS_Mavros getvariable "BIS_ArtTarget"]) setMarkerAlpha 1;
	};

	BIS_Mavros setvariable [(format ["BIS_ExactTarget_%1",BIS_Mavros getvariable "BIS_ArtTarget"]),_this select 0];
	private _sentence = selectRandom ["su_coordinates_a","su_coordinates_b","su_coordinates_c"];
	[_sentence]  spawn BIS_fnc_missionConversations;
};
/*==============================
		ARTILLERY FIRE
==============================*/
fn_ArtilleryStarts =
{
	//NO COORDINATES
	if (BIS_Mavros getvariable "BIS_ArtTarget" == 0) exitwith
	{
		["su_no_coordinates"] spawn BIS_fnc_missionConversations;
	};
	// START ARTILLERY
	//["artillery fire has started"] call BIS_fnc_TO_DevNote;
	[] spawn
	{
		["su_artillery_support","to_c01_m01",["to_c01_m01_084_su_artillery_support_MAVROS_0",("to_c01_m01_084_su_artillery_support_FALCON_0")],"SIDE"] call BIS_fnc_kbTell;
		sleep 6;
		["su_artillery_support","to_c01_m01",["to_c01_m01_084_su_artillery_support_FALCON_1",("to_c01_m01_084_su_artillery_support_FALCON_2")],"SIDE"] call BIS_fnc_kbTell;

	};
	//["su_artillery_support"] spawn BIS_fnc_missionConversations;
	[BIS_Mavros,supportArt] call BIS_fnc_removeCommMenuItem;
	[BIS_Mavros,supportTar] call BIS_fnc_removeCommMenuItem;

	if (!isnil "BIS_All3") then {MarkersNumber = 3} else {MarkersNumber = (BIS_Mavros getvariable "BIS_ArtTarget")};
	for "_i" from 1 to MarkersNumber do
	{
		BIS_Artilery doArtilleryFire [markerPos (format ["ArtMarker_%1",_i]), "12Rnd_230mm_rockets",  3 + selectrandom [1,2]];
		(format ["ArtMarker_%1",_i]) setMarkerAlpha 0;
		(format ["ArtMarker_%1b",_i]) setMarkerAlpha 0;
		//sleep 10;
		waituntil {unitready BIS_Artilery};
	};
};
/*==============================
		SNEAKY DEFENDERS
==============================*/
fnc_StaticDefenders =
{
	// deleteAI which would affect negativly FPS and they are not involved in fighting
	// static guys
	bis_uselesPatrols = (getmissionlayerentities "RandomPatrols" select 0);
	_volunteers = (bis_uselesPatrols select {_x iskindof "MAN" && player distance _x > 400});
	_numberOfVolunteers = count _volunteers;
	{deletevehicle _x} foreach _volunteers;
	{deletevehicle _x} foreach [BIS_civilian_01a,BIS_civilian_01];
	BIS_Orino_Pool = BIS_Orino_Pool + _numberOfVolunteers;

	for "_i" from 0 to 5 do
	{
		_newStaticGroup = createGroup resistance;
		_positionInHouse = [[10437.4,17225.9,84.9021],[10430.7,17227.9,83.0812],[10435.2,17251.6,85.2855],[10450.1,17242.5,88.5921],[10412.9,17212.7,85.8598]];
		_typeI = selectrandom ["I_G_Soldier_Officer_F","I_G_Soldier_M_F","I_G_Soldier_GL_F","I_G_Medic_F","I_G_Soldier_AR_F","I_G_Soldier_TL_F","I_G_Soldier_Lite_F"];
		_defendMember = _newStaticGroup createUnit [_typeI, (_positionInHouse select 0), [], 0, "FORM"];
		_defendMember setposasl (_positionInHouse select _i);
		_defendMember dowatch BIS_task1;
		_defendMember setunitpos "UP";
		_defendMember setskill ["aimingShake",0.3];
		_defendMember setskill ["aimingAccuracy",0.3];
		_defendMember forceAddUniform selectrandom ["U_I_CombatUniform_shortsleeve","U_I_CombatUniform"];
		BIS_Orino_Pool = BIS_Orino_Pool - 1;
		sleep 0.2;
	};
	// moving patrol

	_newMovingGroup = createGroup resistance;
	//_spawnPoint = selectrandom ["civilian_spawner_1","civilian_spawner_2","civilian_spawner_3","civilian_spawner_4"];

	for "_i" from 0 to 4 do
	{
		_typeI = selectrandom ["I_G_Soldier_Officer_F","I_G_Soldier_M_F","I_G_Soldier_GL_F","I_G_Medic_F","I_G_Soldier_AR_F","I_G_Soldier_TL_F","I_G_Soldier_Lite_F"];
		_defendMovingMember = _newMovingGroup createUnit [_typeI, getpos civilian_spawner_3, [], 0, "FORM"];
		_defendMovingMember forceAddUniform selectrandom ["U_I_CombatUniform_shortsleeve","U_I_CombatUniform"];
		_defendMovingMember setskill ["aimingShake",0.3];
		_defendMovingMember setskill ["aimingAccuracy",0.3];
		BIS_Orino_Pool = BIS_Orino_Pool - 1;
		sleep 0.2;
	};
	_newMovingGroup setspeedmode "LIMITED";
	_newMovingGroup setbehaviour "SAFE";
	_wp0A = _newMovingGroup addwaypoint [getmarkerpos "BIS_patrolPoint_0",0];
	_wp1A = _newMovingGroup addwaypoint [getmarkerpos "BIS_patrolPoint_1",0];
	_wpCA = _newMovingGroup addwaypoint [waypointposition _wp0A,0];
	_wpCA setwaypointtype "CYCLE";
};
/*==============================
		ADD ACHIEVEMENT
==============================*/
fnc_addAchievement =
{
	//achievement = TRUE;
	if (getStatValue "ToForwardObserver" == 0) then
	{
		setStatValue ["ToForwardObserver", 1];
		"Achievement successfully unlocked (ToForwardObserver)" call BIS_fnc_log;
	}
	else
	{
		"Achievement (ToForwardObserver) already unlocked" call BIS_fnc_log;
	};
};
/*==============================
		CANCEL ALL TASKS
==============================*/
BIS_fnc_TO_failUnfinishedTasks =
{
	{
 		private _state = [_x] call BIS_fnc_taskState;
		if ((_state == "CREATED" || _state == "ASSIGNED")) then
		{
   			[_x, "CANCELED", false] call BIS_fnc_taskSetState;
  		};
 	} forEach _this;
};

// ==============================================================================
// ==============================================================================

{
	_x spawn fnc_handleTechnical
} forEach
[
	[BIS_PatrolOffroad]
];

// Remove countermeassures from APCs  (FPS)
{_x removeWeaponTurret ["SmokeLauncher",[0,0]];} foreach [BIS_apc1,BIS_apc2];
// Hide friendly reinforcement
/*
{
	_x setcaptive true;
	_x hideObject true
} foreach [BIS_FIA_ZAMAK];*/

{_x setcombatmode "WHITE"} foreach units group BIS_Mavros - [BIS_Mavros];
// Lower skill of enemies
{
	_x setskill ["aimingShake",0.3];
	_x setskill ["aimingAccuracy",0.3];
} foreach (Allunits select {side group _x == resistance});

// ==============================================================================
// Set DEFEND positions for enemy APCs
// ==============================================================================

_Apc_pos1 = (selectrandom ["tank_pos_1","tank_pos_2","tank_pos_3"]);

switch (_Apc_pos1) do
{
	case "tank_pos_1":
	{
		{deletevehicle _x} foreach BIS_DefPos_2;
		{deletevehicle _x} foreach BIS_DefPos_3;
		BIS_APC1 setpos getmarkerpos "tank_pos_1";
	};
	case "tank_pos_2":
	{
		{deletevehicle _x} foreach BIS_DefPos_1;
		{deletevehicle _x} foreach BIS_DefPos_3;
		BIS_APC1 setpos getmarkerpos "tank_pos_2";
	};
	case "tank_pos_3":
	{
		{deletevehicle _x} foreach BIS_DefPos_1;
		{deletevehicle _x} foreach BIS_DefPos_2;
		BIS_APC1 setpos getmarkerpos "tank_pos_3";
	};
};

_Apc_pos2 = (selectrandom ["tank_pos_4","tank_pos_5","tank_pos_6"]);

switch (_Apc_pos2) do
{
	case "tank_pos_4":
	{
		{deletevehicle _x} foreach BIS_DefPos_5;
		{deletevehicle _x} foreach BIS_DefPos_6;
		BIS_APC2 setpos getmarkerpos "tank_pos_4";
	};
	case "tank_pos_5":
	{
		{deletevehicle _x} foreach BIS_DefPos_4;
		{deletevehicle _x} foreach BIS_DefPos_6;
		BIS_APC2 setpos getmarkerpos "tank_pos_5";
	};
	case "tank_pos_6":
	{
		{deletevehicle _x} foreach BIS_DefPos_4;
		{deletevehicle _x} foreach BIS_DefPos_5;
		BIS_APC2 setpos getmarkerpos "tank_pos_6";
	};
};

_Apc_pos3 = (selectrandom ["tank_pos_7","tank_pos_8","tank_pos_9"]);

switch (_Apc_pos3) do
{
	case "tank_pos_7":
	{
		BIS_APC3 setpos getmarkerpos "tank_pos_7";
		BIS_APC3C setpos  [(getmarkerpos "tank_pos_7" select 0) + random 20,(getmarkerpos "tank_pos_7" select 1) + random 20,0];
		BIS_APC3D setpos  [(getmarkerpos "tank_pos_7" select 0) + random 20,(getmarkerpos "tank_pos_7" select 1) + random 20,0];

		for "_i" from 1 to (count units BIS_E_APC3) do
		{
			_crew = (units BIS_E_APC3) select (_i-1);
			_crew setpos  [(getmarkerpos "tank_pos_7" select 0) + random 20,(getmarkerpos "tank_pos_7" select 1) + random 20,0];
		};
	};
	case "tank_pos_8":
	{
		BIS_APC3 setpos getmarkerpos "tank_pos_8";
		BIS_APC3D setpos  [(getmarkerpos "tank_pos_8" select 0) + random 20,(getmarkerpos "tank_pos_8" select 1) + random 20,0];
		for "_i" from 1 to (count units BIS_E_APC3) do
		{
			_crew = (units BIS_E_APC3) select (_i-1);
			_crew setpos  [(getmarkerpos "tank_pos_8" select 0) + random 20,(getmarkerpos "tank_pos_8" select 1) + random 20,0];
		};
	};
	case "tank_pos_9":
	{
		BIS_APC3 setpos getmarkerpos "tank_pos_9";
		BIS_APC3D setpos  [(getmarkerpos "tank_pos_9" select 0) + random 20,(getmarkerpos "tank_pos_9" select 1) + random 20,0];
		for "_i" from 1 to (count units BIS_E_APC3) do
		{
			_crew = (units BIS_E_APC3) select (_i-1);
			_crew setpos  [(getmarkerpos "tank_pos_9" select 0) + random 20,(getmarkerpos "tank_pos_9" select 1) + random 20,0];
		};
	};
};
// ==============================================================================
// 				BRIEFING
// ==============================================================================
// Set Identity for characters
BIS_Mavros setidentity "TO_apID";
// Signals
BIS_Mavros createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Signal_title",
		format [localize "STR_A3_to_c01m01_Diary_Signals","</marker>","<marker name = 'BIS_Lion_mrk'>","<marker name = 'BIS_Heron_mrk'>","<marker name = 'BIS_Tiger_mrk'>","<marker name = 'BIS_playerCircle'>","<marker name = 'BIS_Olympus_mrk'>","<marker name = 'BIS_Falcon_mrk1'>"]
	]
];

// Execution
BIS_Mavros createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Execution_title",
		format [localize "STR_A3_to_c01m01_Diary_Execution","</marker>","<marker name = 'BIS_Heron_mrk'>","<marker name = 'BIS_Eagle_mrk1'>","<marker name = 'BIS_Attack_point'>"]
	]
];

// Mission
BIS_Mavros createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Mission_title",
		format [localize "STR_A3_to_c01m01_Diary_Mission","</marker>"," <marker name = 'BIS_Attack_point'>","<marker name = 'BIS_Olympus_mrk'>"]

	]
];

// Situation
BIS_Mavros createDiaryRecord
[
	"Diary",
	[
		localize "STR_A3_Diary_Situation_title",
		format [localize "STR_A3_to_c01m01_Diary_Situation","</marker>","<marker name = 'BIS_heron_mrk'>"]
	]
];

BIS_Mavros createDiaryRecord
[
	"diary",
	[
		localize "STR_A3_to_c01m01_Diary_Attachments",
		localize "STR_A3_to_c01m01_Diary_Attachments_Description"
	]
];

BIS_Mavros createDiaryRecord
[
	"diary",
	[
		localize "STR_A3_to_c01m01_Diary_Support",
		localize "STR_A3_to_c01m01_Diary_Support_Description"
	]
];

// ==============================================================================
//			INITIAL TASKS
// ==============================================================================
enableRadio true;
[] execVM "Cutscene.sqf";
//#include "AnimBriefing\initBriefing.sqf"

5 fadesound 1;
enableEnvironment [false, true];

[
	BIS_Mavros,
	"BIS_Task_A0",
	[
		localize "STR_A3_to_c01m01_Task_A0_Description",
		localize "STR_A3_to_c01m01_Task_A0_Title",
		nil
	],
	[nil,false],
	false,
	nil,
	true,
	"Scout",
	false
] call BIS_fnc_taskCreate;

//LOST SQUAD
[
	BIS_Mavros,
	["BIS_Task_00","BIS_Task_A0"],
	[
		format
		[
			localize "STR_A3_to_c01m01_Task_00_Description" + "<br/>",
			"</marker>",
			"<marker name = 'MRK_WP_0'>",
			"<marker name = 'MRK_WP_1'>",
			"<marker name = 'MRK_WP_2'>",
			"<marker name = 'MRK_WP_3'>",
			"<marker name = 'MRK_WP_4'>",
			"<marker name = 'MRK_WP_5'>",
			"<marker name = 'BIS_Olympus_mrk'>"
		],

		localize "STR_A3_to_c01m01_Task_00_Title",
		nil
	],
	[nil,false],
	true,
	nil,
	true,
	"Search",
	false
] call BIS_fnc_taskCreate;

BIS_APC1 addEventHandler
[
	"killed",
	 {
	 	if (_this select 1 == player || _this select 1 == BIS_Artilery) then
	 	{
	 		["BIS_AT_0", "Succeeded"] call BIS_fnc_taskSetState;
	 	} else {
	 		["BIS_AT_0", "Succeeded",false] call BIS_fnc_taskSetState;
	 	};

	 	if (_this select 1 == player) then {["ta_ifv_destroyed_a"] spawn BIS_fnc_missionConversations;};
	 	if (_this select 1 == BIS_Artilery) then
	 	{
	 		["ta_ifv_destroyed_artillery_a"] spawn BIS_fnc_missionConversations;
	 		BIS_Ach_ToForwardObserver = BIS_Ach_ToForwardObserver + 1;
	 		if (BIS_Ach_ToForwardObserver == 3) then
	 		{
	 			[] call fnc_addAchievement;
	 		};
	 	};
	 }
];

BIS_APC2 addEventHandler
[
	"killed",
	 {
	 	if (_this select 1 == player || _this select 1 == BIS_Artilery) then
	 	{
	 		["BIS_AT_1", "Succeeded"] call BIS_fnc_taskSetState;
	 	} else {
	 		["BIS_AT_1", "Succeeded",false] call BIS_fnc_taskSetState;
	 	};
	 	if (_this select 1 == player) then {["ta_ifv_destroyed_b"] spawn BIS_fnc_missionConversations;};
	 	if (_this select 1 == BIS_Artilery) then
	 	{
	 		["ta_ifv_destroyed_artillery_b"] spawn BIS_fnc_missionConversations;
	 		BIS_Ach_ToForwardObserver = BIS_Ach_ToForwardObserver + 1;
	 		if (BIS_Ach_ToForwardObserver == 3) then
	 		{
		 		[] call fnc_addAchievement;
	 		};
	 	};
	 }
];

BIS_APC3 addEventHandler
[
	"killed",
	 {
	 	if (_this select 1 == player || _this select 1 == BIS_Artilery) then
	 	{
	 		["BIS_AT_2", "Succeeded"] call BIS_fnc_taskSetState;
	 	} else {
	 		["BIS_AT_2", "Succeeded",false] call BIS_fnc_taskSetState;
	 	};
	 	if (_this select 1 == BIS_Artilery) then
	 	{
	 		["ta_apc_destroyed_artillery"] spawn BIS_fnc_missionConversations;
	 		BIS_Ach_ToForwardObserver = BIS_Ach_ToForwardObserver + 1;
	 		if (BIS_Ach_ToForwardObserver == 3) then
	 		{
		 		[] call fnc_addAchievement;
	 		};
	 	};
	 }
];

BIS_APC1 addEventHandler
[
	"Hit",
	 {
	 	if (!(canmove BIS_APC1) || !(alive BIS_APC1) || !(canfire BIS_APC1)) then
	 	{
	 		//if (["BIS_AT_0"] call BIS_fnc_taskState == "CREATED") then
	 		//{
	 			["BIS_AT_0", "Succeeded",!ARMORED_ATTACK] call BIS_fnc_taskSetState;
	 			crew (vehicle BIS_APC1) ordergetin FALSE;
	 		//};
	 	};
	 }
];

BIS_APC2 addEventHandler
[
	"Hit",
	 {
	 	if (!(canmove BIS_APC2) || !(alive BIS_APC2) || !(canfire BIS_APC2)) then
	 	{
	 		//if (["BIS_AT_1"] call BIS_fnc_taskState == "CREATED") then
	 		//{
	 			["BIS_AT_1", "Succeeded",!ARMORED_ATTACK] call BIS_fnc_taskSetState;
	 			crew (vehicle BIS_APC2) ordergetin FALSE;
	 		//};
	 	};
	 }
];

BIS_APC3 addEventHandler
[
	"Hit",
	 {
	 	if (!(canmove BIS_APC3) || !(alive BIS_APC3) || !(canfire BIS_APC3)) then
	 	{
	 		//if (["BIS_AT_2"] call BIS_fnc_taskState == "CREATED") then
	 		//{
	 			["BIS_AT_2", "Succeeded",!ARMORED_ATTACK] call BIS_fnc_taskSetState;
	 			crew (vehicle BIS_APC3) ordergetin FALSE;
	 		//};
	 	},
	 }
];

BIS_APC3 addEventHandler
[
	"GetIn",
	 {
	 	if (vehicle player == BIS_APC3 && (["BIS_AT_2"] call BIS_fnc_taskState == "CREATED")) then
	 	{
	 		["BIS_AT_2", "Canceled",false] call BIS_fnc_taskSetState;
	 		BIS_APC3 removeEventHandler ["fired", _thisEventHandler];
	 		0 = ["eve_stolen_apc"] spawn BIS_fnc_missionConversations;
	 	};

	 }
];
/*
BIS_Mavros addEventHandler
[
  "Fired",
	{
		if (BIS_mavros ammo primaryWeapon BIS_mavros == 0) then
		{
			0 = ["EVE_DEAD_MANS_CLICK"] spawn BIS_fnc_missionConversations;
			player removeEventHandler ["fired", _thisEventHandler];
		};
	}
];*/

{[_x] execVM "captive.sqf"} foreach [BIS_Rescue,BIS_Rescue_2,BIS_Rescue_3,BIS_captive];
execFSM "handleTasks.fsm";
execFSM "mortarsTarget.fsm";
execFSM "RecceAPC.fsm";

/*
if (count list BIS_ORINO_TRIG> 10) then
{
	_ChasingGroup = creategroup resistance;
	for "_i" from 0 to 4 do
	{
		_volunteer = (list BIS_ORINO_TRIG) select _i;
		[_volunteer] joinSilent _ChasingGroup;
	};
	[_ChasingGroup,group player,20,100,{player distance markerpos "BIS_tiger_mrk" < 500},BIS_Orino_spawn] spawn BIS_fnc_stalk;
};*/
