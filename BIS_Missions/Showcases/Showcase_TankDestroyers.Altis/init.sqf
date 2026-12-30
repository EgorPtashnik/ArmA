#include "initBriefing.inc"
//set player group callsign
player setGroupID [Localize "STR_A3_radio_v","GroupColor0"];

//Disable sounds and radio protocol
0 fadeSound 0;
0 fadeMusic 0;
enableRadio false;
enableSentences false;
enableEnvironment false;

//Initial showcase video
["a3\missions_f_tank\video\TANKS_DESTROYERS.ogv",Localize "STR_A3_TA_SHOWCASE_TANKDESTROYERS_TITLECARD"] spawn BIS_fnc_titlecard;
waitUntil { !isNil { BIS_fnc_titlecard_finished } };

//Establishing shot
private _colorWest = WEST call BIS_fnc_sideColor;
_colorWest set [3, 0.73];

[
	markerPos "BIS_markerShot",									// Target position
	localize "STR_A3_TA_Showcase_TankDestroyers_SITREP_text",	// SITREP text
	450,														//  altitude
	300,														//  radius
	270,														// 0 degrees viewing angle
	1,															// Clockwise movement

	[
		["\a3\ui_f\data\map\markers\nato\b_service.paa", _colorWest, markerPos "BIS_OS_workshop", 1, 1, 0, "", 0],
		["\a3\ui_f\data\map\markers\nato\b_air.paa", _colorWest, markerPos "BIS_OS_Air", 1, 1, 0, "", 0],
		["\a3\ui_f\data\map\markers\nato\b_art.paa", _colorWest, markerPos "BIS_OS_Artillery", 1, 1, 0, "", 0]
	]

] spawn BIS_fnc_establishingShot;

waitUntil { !isNil { BIS_missionStarted } };

//Play music and fade in screen, music and sound
3 fadeSound 1;
10 fadeMusic 0.2;
enableRadio true;
enableSentences true;
enableEnvironment true;

//tank commander is walking towards engineer
BIS_tdzulu_fake move getMarkerPos "BIS_ZuluWP";

/*==============================
		CANCEL ALL TASKS
==============================*/
BIS_fnc_TA_failUnfinishedTasks =
{
	{
 		private _state = [_x] call BIS_fnc_taskState;
		if ((_state == "CREATED" || _state == "ASSIGNED")) then
		{
   			[_x, "CANCELED", true] call BIS_fnc_taskSetState;
  		};
 	} forEach _this;
};

/*==============================
		ADD EVENT HANDLER TO COUNT TANKS AND KILL CREW IF THEY ARE UNEFFECTIVE
==============================*/
BIS_fnc_TA_eventHandlerCount =
{
	{
		_x addEventHandler
		[
			 "Hit",
			{
				private _whoWasHit = _this select 0;
				private _whoHit = _this select 1;
				//reset ammount of players shots
				BIS_ammountOfPlayerShots = 0;

				//vehicle can't fire, kill crew
				if (!canFire _whoWasHit) exitWith
				{
					_whoWasHit removeAllEventHandlers "hit";
					{_x setDamage 1} forEach crew _whoWasHit;
					if (_whoHit == vehicle player) then {BIS_tankScore = BIS_tankScore + 1};
				};

				//vehicle can't move, kill driver and with later also rest of the crew
				if (!canMove _whoWasHit) exitWith
				{
					_whoWasHit removeAllEventHandlers "hit";
					driver _whoWasHit setDamage 1;
					if (_whoHit == vehicle player) then {BIS_tankScore = BIS_tankScore + 1};
					[_whoWasHit] spawn
					{
						sleep 40;
						{_x setDamage 1} forEach [_this select 0];
					};
				}
			}
		];
	} forEach _this;
};

/*==============================
		ADD EVENT HANDLER TO DESTROY TIGRIS WHEN IS HIT BY PLAYER
==============================*/

BIS_Tigris addEventHandler
[
	 "Hit",
	{
		private _whoHit = _this select 1;

		If (_whoHit == vehicle player) then {BIS_Tigris setDamage 1};

		BIS_Tigris removeAllEventHandlers "Hit";
	}
];

/*==============================
		ADD EVENT HANDLER TO REPEAT ANIMATIONS
==============================*/

BIS_worker addEventHandler
[
	 "animDone",
    {
    	private _worker = _this select 0;
		if (alive _worker) then
		{
			private _workingSound = selectRandom ["repair","engineerWork"];
			_worker switchMove "HubFixingVehicleProne_idle1";
			_worker say3D [_workingSound,40];
		};
	}
];

BIS_talker addEventHandler
[
	 "animDone",
    {
    	private _talker = _this select 0;
		if (alive _talker) then {_talker switchMove "HubStanding_idle2"};
	}
];

// EH if player hit ammo box
BIS_hmgStatic addEventHandler
[
	 "hit",
    {
		BIS_hmgStatic removeAllEventHandlers "Hit";
		[] spawn
		{
			_n = [BIS_hmgStatic,"grenadeHand",10,0.20,0,0,{BIS_countIt < 8},"BIS_countIt"] execVM "BIS_artilleryStrike.sqf";
			sleep 8;
			_n = [BIS_hmgStatic,"Sh_82mm_AMOS",5,0.55,0,0,{BIS_countItHard < 1},"BIS_countItHard"] execVM "BIS_artilleryStrike.sqf";
		};
	}
];

//EH civilian is killed by player
BIS_listOfCivilians = [BIS_Civ01,BIS_Civ02];
{
	_x addEventHandler
	[
		"Killed",
		{
			private _whoKillCiv = _this select 1;
			{_x removeAllEventHandlers "killed"} forEach BIS_listOfCivilians;
			if (_whoKillCiv == vehicle player) then
			{
				["WarCrime",false,true,false] call BIS_fnc_endMission;
			}
		}
	];
} forEach BIS_listOfCivilians;
// ambient sound from radio
[] spawn
{
	while {vehicle player != BIS_AFV} do
	{
			private _talkToPlay = selectRandom ["ambientRadio02","ambientRadio05","ambientRadio06","ambientRadio08","ambientRadio09","ambientRadio10","ambientRadio11","ambientRadio12","ambientRadio13","ambientRadio14","ambientRadio15","ambientRadio16","ambientRadio17","ambientRadio18","ambientRadio20"];
			BIS_fieldRadio say3d [_talkToPlay,80];
			sleep (10 + random 3);
	};
};

// ambient sound engine fail
[] spawn
{
	while {vehicle player != BIS_AFV} do
	{
		sleep (5 + random 5);
		private _engineFailToPlay = selectRandom ["enginStartFail01","enginStartFail02","enginStartFail03","enginStartFail04"];
		BIS_brokenMarshall say3d [_engineFailToPlay,500];
	};
};