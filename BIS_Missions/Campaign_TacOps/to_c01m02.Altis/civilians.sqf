sleep 1;
BIS_CIVILIANS_KILLED = 0;
// #DEFINE ALL CIVILIAN UNIFORMS
_uniformy = ["U_C_Man_casual_2_F","U_C_Man_casual_3_F","U_C_Man_casual_1_F","U_C_Poloshirt_blue","U_C_Poloshirt_burgundy",
"U_C_Poloshirt_redwhite","U_C_Poloshirt_salmon","U_C_Poloshirt_stripped","U_C_Poloshirt_tricolour","U_OrestesBody","U_Marshal",
"U_C_Man_casual_6_F","U_C_Man_casual_4_F","U_C_Poor_1"];
//FIND IDEAL POSITION FOR SPAWN
_poziceZ = selectrandom [civilian_spawner_1,civilian_spawner_2,civilian_spawner_3,civilian_spawner_4];
_groupPosA = [position _poziceZ, 1, 10, 3, 0, 20, 0] call BIS_fnc_findSafePos;

//Create civilians
private "_nevinatko";
BIS_Civilisti = [];
for "_i" from 1 to 15 do {
		"Civilian created" call bis_fnc_log;
		_novaGrupa = createGroup CIVILIAN;
		_poziceN = selectrandom [civilian_spawner_1,civilian_spawner_2,civilian_spawner_3,civilian_spawner_4];
		_groupPos = [position _poziceN, 1, 10, 3, 0, 20, 0] call BIS_fnc_findSafePos;
		_nevinatko = _novaGrupa createUnit ["C_man_1", _groupPos, [], 0, "FORM"];
		_nevinatko forceadduniform selectrandom  _uniformy;
		_nevinatko addEventHandler
		[
		  "Killed",
			{
				//Player killed somehow civilian
				if ((_this select 1) == player) then
				{
					BIS_CIVILIANS_KILLED = BIS_CIVILIANS_KILLED + 1;
				};
				if (BIS_CIVILIANS_KILLED == 3 && side player != sideEnemy) then
				{
					setCustomMissionData ["Fail4", missionNamespace getVariable ["STAT_ROLE", "NoRole"]];
					["Fail4",false] call BIS_fnc_endMission;
				};
			}
		];

		BIS_Civilisti pushback _nevinatko;
		sleep 0.3;
};
// Hack civilian behaviour
{
	Removeallweapons _x;
	_x allowfleeing 0;
	removebackpack _x;
	_x setcaptive true;
	_x setspeedmode "FULL";
	_x setbehaviour "AWARE";
	_x disableConversation true;
	_x disableai "AUTOCOMBAT";
	_x disableai "AUTOTARGET";
	_x disableAI "TARGET"
} foreach BIS_Civilisti;

//Panic behavior
private _pohyb = ["ApanPknlMsprSnonWnonDf","apanppnemstpsnonwnondnon"];
{_x switchmove selectrandom _pohyb;} foreach BIS_Civilisti;

//Random Waypoints
[] spawn {
	private ["_groupPosA","_groupPosB","_groupPosC","_groupPosD"];

	// SET Waypoints
	while {true} do {
		_countCIV = count BIS_civilisti;
		for "_i" from 1 to _countCIV do {
		_positionX = selectrandom [civilian_spawner_1,civilian_spawner_2,civilian_spawner_3,civilian_spawner_4];
		_poziceN = [position _positionX, 1, 100, 3, 0, 20, 0] call BIS_fnc_findSafePos;
		_poutnik = selectrandom BIS_civilisti;
		_poutnik move _poziceN;
		};
		sleep 30;
	};
};

// Stop and dont kill me
[] spawn {
	while {true} do {
		if (Cursortarget distance player < 25 && cursortarget in BIS_Civilisti) then {
			//hint selectrandom ["Please DONT KILL me!","DONT shoot ! I have family!","AAAhhh no no no, please dont!","Let me go. Im innocent."];
				_civ_target = BIS_civilisti - (BIS_civilisti - [cursortarget]);
				(_civ_target select 0) stop true;
				sleep (2 + random 5);
				{_x stop false} foreach _civ_target;
				_civ_target = [];
		};
		sleep 1;
		};
};