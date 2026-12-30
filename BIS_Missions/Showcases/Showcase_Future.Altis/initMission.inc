0 fadeSound 0;

// Custom Effects

_vfx = [] execVM "scripts\effects.sqf";

// Fail Safes
       
{
	
	_x allowFleeing 0;
	
} forEach allUnits;

// Start on Black Screen

[format ["%1_blackScreen", missionName], false] call BIS_fnc_blackOut; 

// Disable Heli Simulation

BIS_heli enableSimulation false;

enableSentences false;

enableTeamSwitch false;

player enableSimulation false;

// Preload Captured Data

// introOffroadMovement = call compile preprocessFileLineNumbers "scripts\capturedData\introOffroadMovement.sqf";
// introTruckMovement = call compile preprocessFileLineNumbers "scripts\capturedData\introTruckMovement.sqf";
flight01 = call compile preprocessFileLineNumbers "scripts\capturedData\flight01.sqf";
flight02 = call compile preprocessFileLineNumbers "scripts\capturedData\flight02.sqf";
flight03 = call compile preprocessFileLineNumbers "scripts\capturedData\flight03.sqf";
flight04 = call compile preprocessFileLineNumbers "scripts\capturedData\flight04.sqf";
flight05 = call compile preprocessFileLineNumbers "scripts\capturedData\flight05.sqf";
flight06 = call compile preprocessFileLineNumbers "scripts\capturedData\flight06.sqf";
flight07 = call compile preprocessFileLineNumbers "scripts\capturedData\flight07.sqf";
flight08 = call compile preprocessFileLineNumbers "scripts\capturedData\flight08.sqf";
flight09 = call compile preprocessFileLineNumbers "scripts\capturedData\flight09.sqf";
uavFlight01 = call compile preprocessFileLineNumbers "scripts\capturedData\uavMovement01.sqf";
uavFlight02 = call compile preprocessFileLineNumbers "scripts\capturedData\uavMovement02.sqf";
boatMovement01 = call compile preprocessFileLineNumbers "scripts\capturedData\boatMovement01.sqf";
boatMovement02 = call compile preprocessFileLineNumbers "scripts\capturedData\boatMovement02.sqf";
boatMovement03 = call compile preprocessFileLineNumbers "scripts\capturedData\boatMovement03.sqf";
convoyMovement = call compile preprocessFileLineNumbers "scripts\capturedData\convoyMovement.sqf";
truckMovement01 = call compile preprocessFileLineNumbers "scripts\capturedData\truckMovement01.sqf";
tankMovement = call compile preprocessFileLineNumbers "scripts\capturedData\tankMovement.sqf";

// Variables

_heli = BIS_heli;

// Wind

setWind [1, -1, true];

// Titlecard

[
	"a3\Missions_F_AoW\Video\SHOWCASE_FUTURE.ogv",
	"STR_A3_Showcase_Future_Titlecard_Showcase_Title"
	
] spawn BIS_fnc_titlecard;

waitUntil {
	
	!isNil {BIS_fnc_titlecard_finished}
	
};

{

	_x enableSimulation false;

} forEach [

	BIS_introJet1,
	BIS_introJet2

];

// Show Establishing Shot

private _colourWest = WEST call BIS_fnc_sideColor;
private _colourIndep = INDEPENDENT call BIS_fnc_sideColor;

{
	
	_x set [3, 0.75]
	
} forEach [

	_colourWest, 
	_colourIndep
	
];
		
_introShot = [
	[25697.545, 21348.215, 0],				// Target object
	localize "STR_A3_Showcase_Future_Establishing_Shot_Description",							// SITREP text
	400,									// 400m altitude
	200,									// 200m radius
	0,										// 0 degrees viewing angle
	1,										// Clockwise movement
	[
		["\a3\ui_f\data\map\markers\nato\b_inf.paa", _colourWest, getMarkerPos "BIS_mrk_FIAPosition1", 1, 1, 0, "", 0],
		["\a3\ui_f\data\map\markers\nato\b_unknown.paa", _colourIndep, getMarkerPos "BIS_mrk_AAFPosition1", 1, 1, 0, "", 0],
		["\a3\ui_f\data\map\markers\nato\b_unknown.paa", _colourIndep, getMarkerPos "BIS_mrk_AAFPosition2", 1, 1, 0, "", 0],
		["\a3\ui_f_orange\data\cfgmarkers\culturalproperty_ca.paa", [1,1,1,1], getMarkerPos "BIS_mrk_culturalPropertyIntro", 1,1,0, "",0]
	],
	0,
	true
		
] spawn BIS_fnc_establishingShot;

// Intro

BIS_farmCompositionHandle = [] execVM "scripts\compositions\farmComposition.sqf";
BIS_campCompositionHandle = [] execVM "scripts\compositions\campComposition.sqf";

// Prisoner Composition

_introPrisoners = execVM "scripts\introPrisoners.sqf";

// Artwork Discovery Markers

_flagMarkers = execVM "scripts\markers\markerFlags.sqf";

BIS_heli enableSimulation true;

// Disable FFV

{
	
	BIS_heli enablePersonTurret [[_x], false];
	
} forEach [0, 1, 2, 3, 4, 5];

// Lock Helicopter

_heli lock true;

// Allow Player Movement

player enableSimulation true;

// Player EventHandlers

player addEventHandler ["Killed", {

	if (isTouchingGround player) then {

		_disableSimulation = [] spawn {

			// Camera Shake

			addcamshake [3,2,30]; 

			// Short Pause

			sleep 1; 

			// Stop Rag Doll Tremble

			player enableSimulation false}

	}

}];

player addEventHandler ["Fired", {

	if (alive BIS_sniper1 && BIS_sniper1 knowsAbout player < 3) then {

		// Reveal Player

		BIS_sniper1 reveal [player, 4];

	}

}];

// Starting Animations

BIS_specialist switchMove "Acts_HeliCargoTalking_loop";
BIS_specialist setAnimSpeedCoef 2;

// Unjoin Player from Dummy Group

{
	deleteVehicle _x
} forEach [

	BIS_squadLeaderDummy,
	BIS_marksmanDummy,
	BIS_autoriflemanDummy,
	BIS_specialistDummy
];

// Jet Flyover

[BIS_introJet1_timeline] call BIS_fnc_timeline_play;
[BIS_introJet2_timeline] call BIS_fnc_timeline_play;

_jetSFX = [] spawn {

	sleep 2;

	playSound3D ["a3\Sounds_F_AoW\SFX\Showcase_Future\Planes_PassBy.wss", BIS_jetSound, false, getPosASL BIS_jetSound, 10, 1, 1000];

};

// Short Pause 

sleep 2;

// Wait Until Establishing Shot is Over

waitUntil {
	
	scriptDone _introShot;
	
};

{

	deleteVehicle _x;
	_x deleteVehicleCrew driver _x;

} forEach [

	BIS_introJet1,
	BIS_introJet2

];

deleteVehicle BIS_jetSound;

// Offroad

_offroadMovement = [] spawn {

	sleep 47;

	execVM "scripts\capturedData\introOffroadMovement.sqf";

	sleep 1;

	execVM "scripts\capturedData\introTruckMovement.sqf";

};

// Helicopter Flight

_introFlight = [BIS_heli, flight01, [],true,nil,nil,55] spawn BIS_fnc_unitPlay;

0 fadeSound 0;

// Short Pause

sleep 0.5;

// Fade In

[format ["%1_blackScreen", missionName], true, 2] call BIS_fnc_blackIn;

2 fadeSound 0.2;

// Snakes and Rabbits - Be Gone!

{

	if (
	
		agent _x isKindOf "Rabbit_F" OR agent _x isKindOf "Snake_random_F"
		
	) then {
			
		deleteVehicle agent _x;
	
	};
	
} forEach agents;
	
addMissionEventHandler ["LOADED", {

	{
	
		if (
	
			agent _x isKindOf "Rabbit_F" OR agent _x isKindOf "Snake_random_F"
		
		) then {
			
			deleteVehicle agent _x;
	
		};
	
	} forEach agents;

}];

// Tank Column Movement

_tankMovement = [] spawn {

	execVM "scripts\capturedData\tankMovement.sqf";

};

// Short Pause 

sleep 5;

// Briefing Dialogue

["int_helicopter_insertion","showcase_future", ["showcase_future_001_int_helicopter_insertion_PILOT_0", "showcase_future_001_int_helicopter_insertion_SQUADLEADER_11"], "SIDE", {}, nil, 0.2] spawn BIS_fnc_kbTell;

// FIA Honking Horns

_truckHorn = [] spawn {

	waitUntil {

		sleep 0.5;

		player distance BIS_introTruck < 55

	}; 

	sleep 0.25;

	playSound3D ["a3\sounds_f\weapons\horns\truck_horn_2.wss", player, false, getPosASL BIS_introtruck, 2, 1, 0]; 
	
	sleep 1; 

	playSound3D ["a3\sounds_f\weapons\horns\truck_horn_2.wss", player, false, getPosASL BIS_introtruck, 2, 1, 0]; 

	sleep 0.15;  playSound3D ["a3\sounds_f\weapons\horns\truck_horn_2.wss", player, false, getPosASL BIS_introtruck, 2, 1, 0];

};

_pilotLanding = [] spawn {

	waitUntil {

		BIS_heli distance BIS_marksmanPosStart < 40;

	};

	["int_helicopter_insertion","showcase_future", ["showcase_future_001_int_helicopter_insertion_PILOT_3", "showcase_future_001_int_helicopter_insertion_PILOT_3"], "SIDE", {}, nil, 0.2] spawn BIS_fnc_kbTell;

};

// Short Pause

sleep 40;

if !(BIS_cheatActive) then {

	// Landing Zone Compositions and Movement

	{

		_x hideObject false;

	} forEach (getMissionLayerEntities "Landing_Zone" select 0);

	_guerrillaComposition = [] execVM "scripts\compositions\guerrillaComposition.sqf";
	_ugvComposition = [] execVM "scripts\compositions\ugvComposition.sqf";

	waitUntil {

		isTouchingGround _heli;

	};

	// Cam Shake

	addCamShake [5,2,100];

	// Landing Zone Animations

	_LZ = [] execVM "scripts\firstLZ.sqf";

	3 fadeSound 1;

};

_hiddenArtworks = [] execVM "scripts\artworkHunt.sqf";

{

	deleteVehicle _x;

} forEach (getMissionLayerEntities "Forward_Line_Composition" select 0) + (getMissionLayerEntities "Crash_Site_Composition" select 0) + (getMissionLayerEntities "FIA_Vehicles" select 0);