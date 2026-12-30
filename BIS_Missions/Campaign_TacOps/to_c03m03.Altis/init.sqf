BIS_fnc_to_tigrisMovement = {
	//Initialize movement
	private _wp = BIS_tigrisWP_10;
	private _lastWp = objNull;

	while {isNil "BIS_tigrisDestroyed"} do {
		debugLog "tasking";
		// Send vehicle on WP
		BIS_grpAA move getPos _wp;
		waitUntil {
			sleep 2;
			BIS_aa distance _wp < 10
		};

		sleep (selectRandom [0,0,0,5 + random 10]);

		// select new WP
		private _possibleWPs = synchronizedObjects _wp;
		if (count _possibleWPs > 1) then {
			_possibleWPs = _possibleWPs - [_lastWp];
		};
		_lastWp = _wp;
		_wp = selectRandom _possibleWPs;
	};
};

BIS_fnc_to_activateGarrison = {
	// deleteMortar and 
	{
		if (_x isKindOf "Man") then {
			deleteVehicle _x;
			sleep 0.02;
		};
	} forEach (["BLAZER","Backwaters"] call BIs_fnc_to_unitList);

	{
		[_x] call BIS_fnc_to_activateUnits;
		sleep 0.02;
	} forEach (["Garrison"] call BIs_fnc_to_unitList);
};

// Remove autocombat where it's good idea
BIS_defenders = ["Garrison"] call BIS_fnc_to_unitList;
player setIdentity "TO_C03_Barklem"; 

{
	_x disableAI "autocombat";
	_x disableAI "path";
	_x allowFleeing 0;
	_x setSkill 1;
	_x setSkill ["aimingAccuracy",0.3];
} forEach ([BIS_groupAlpha, BIS_groupBravo, BIS_groupCharlie] call BIS_fnc_TO_unitList);
["Air Support","Evac",BIS_groupBravo,BIS_groupCharlie,BIS_counterAttack,BIS_defenders] call BIS_fnc_to_deactivateUnits;
{_x setSkill 1} forEach units group player;

// Set up Persistence for the mission
//addMissionEventHandler ["Loaded",{[] execVM "scripts\loadPersistence.sqf"}];
[] execVM "scripts\loadPersistence.sqf";

// Set up APC
BIS_apc disableTIEquipment true;
BIS_apc disableNVGEquipment true;

player setvariable ["bis_fnc_kbTellLocal_name", localize "STR_A3_TO_C03_CfgIdentities_Barklem_nameShort"];

["Init", []] call BIS_fnc_moduleFriendlyFire;

BIS_aa allowCrewInImmobile true;

[allUnits - [player]] call BIS_fnc_to_removeSmokes;

// Exchange AT launcher for every AT Rifleman
{
	if (typeOf _x == "I_soldier_LAT_F") then {
		_x removeMagazines "NLAW_F";
		_x removeWeapon "launch_NLAW_F";
		private _randomAmmo = selectRandom ["RPG32_F","RPG32_F"];
		_x addMagazines [_randomAmmo,3];
		_x addWeapon "launch_RPG32_F";
	};

	if (vehicle _x != _x) then {
		_x setSkill ["aimingAccuracy",0];
		_x setSkill ["aimingShake",0];
		_x setSkill ["aimingSpeed",0];
		_x setSkill 0.2;
	} else {
		_x setSkill ["aimingAccuracy",0.2];
		_x setSkill 0.4;
	};
} forEach (allUnits select {side group _x != WEST});

private _handle = execVM "AnimBriefing\initBriefing.sqf";
waitUntil {scriptDone _handle};
openMap [false,false];

setGroupIconsVisible [true,false];
BIS_groupAlpha addGroupIcon ["b_inf",[0,0]];
BIS_groupBravo addGroupIcon ["b_inf",[0,0]];
BIS_groupCharlie addGroupIcon ["b_inf",[0,0]];
BIS_groupAlpha setGroupIconParams [[0,0.3,0.6,1],"Alpha",1,true];
BIS_groupBravo setGroupIconParams [[0,0.3,0.6,1],"Bravo",1,true];
BIS_groupCharlie setGroupIconParams [[0,0.3,0.6,1],"Charlie",1,true];

sleep 10;

// Basic Tasking
[
	TRUE,
	"tsk_support",
	[
		localize "STR_A3_TO_C03m03_tskSupportDesc",
		localize "STR_A3_TO_C03m03_tskSupportTitle",
		nil
	],
	[leader BIS_groupBravo,true],
	true,
	nil,
	true,
	"move",
	false
] call BIS_fnc_taskCreate;

// Launch mortars
[BIS_mortar, getMarkerPos "mrk_phoenix",6,15] execVM 
"scripts\artillery.sqf";
sleep 12;
[BIS_mortar, getMarkerPos "mrk_phoenix_4",6,15] execVM 
"scripts\artillery.sqf";

// Dialogue
[] spawn {
	waitUntil {sleep 1; !alive BIS_apc};
	sleep 5;
	["x30_LostAPC"] spawn BIS_fnc_missionConversations;
};

// EH for Tigris killing Charlie members
BIS_killed_handle = addMissionEventHandler ["EntityKilled",{
	params ["_killed","_killer"];
	if (_killer == BIS_aa && {group _killed == BIS_group_charlie}) then {
		["63_tigrisAttacking"] call BIS_fnc_missionConversations;
		removeMissionEventHandler ["EntityKilled", BIS_killed_handle];
	};
}];

[] spawn {
	// Spotter Tigris condition
	waitUntil {triggerActivated trg_tigris};

	[
		TRUE,
		"tsk_AA",
		[
			localize "STR_A3_TO_C03m03_tskAADesc",
			localize "STR_A3_TO_C03m03_tskAATitle",
			nil
		],
		nil,
		true,
		nil,
		true,
		"attack",
		false
	] call BIS_fnc_taskCreate;

	{
		_x removeMagazine "NLAW_F";
	} forEach ([BIS_groupAlpha, BIS_groupBravo, BIS_groupCharlie] call BIS_fnc_TO_unitList);

	["61_tigrisSpotted"] spawn BIS_fnc_missionConversations;

	[] spawn BIS_fnc_to_tigrisMovement;

	// Destroy Tigris condition 
	waitUntil {
		sleep 1;
		!alive BIS_AA || {side _x == EAST} count crew BIS_aa == 0
	};
	BIS_tigrisDestroyed = true;
	if (isNil "BIS_evacuate") then {
		["tsk_AA","SUCCEEDED"] call BIS_fnc_taskSetState;
		["65_tigrisDestroyed"] spawn BIS_fnc_missionConversations;
		sleep 10;
		saveGame;
	};
};

[] spawn {
	waitUntil {
		sleep 1;
		{side _x == EAST || side _x == RESISTANCE} count BIS_defenders <= 10
	};
	BIS_townCaptured = true;
};

// Procedural dialogues
{
	_x spawn {
		params ["_group", "_str1","_str2"];
		waitUntil {sleep 1; {alive _x} count units _group <= 4};
		[_str1] spawn BIS_fnc_missionConversations;

		if (_group == BIS_groupAlpha) then {
			waitUntil {sleep 1; {alive _x} count units _group <= 1};
			[_str2] spawn BIS_fnc_missionConversations;
		} else {
			waitUntil {sleep 1; {alive _x} count units _group == 0};
			[_str2] spawn BIS_fnc_missionConversations;
		};
	};
} forEach [[BIS_groupAlpha,"x01_alphaTroubles","x15_alphaLost"], [BIS_groupBravo,"x05_bravoTroubles","x20_bravoLost"], [BIS_groupCharlie,"x10_charlieTroubles","x25_charlieLost"]];