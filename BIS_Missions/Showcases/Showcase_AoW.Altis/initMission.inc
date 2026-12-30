BIS_exit = false;
BIS_chatter = false;
BIS_introDone = false;
BIS_eastRoomVisited = false;
BIS_westRoomVisited = false;
BIS_labelRead = true;

// Label Array

BIS_labelArray = [];

// Miller Easter Egg

_miller = [] execVM "scripts\miller.sqf";

{

	_x enableMimics false;

} forEach allUnits;

enableSentences false;
enableTeamSwitch false;
enableEnvironment false;

{

	_x disableAI "RADIOPROTOCOL";

} forEach allUnits;

player enableSimulation false;

// Titlecard

[
	"a3\Missions_F_AoW\Video\SHOWCASE_AOW.ogv",
	"STR_A3_Showcase_AoW_Titlecard_Showcase_Title"
	
] spawn BIS_fnc_titlecard;

waitUntil {
	
	!isNil {BIS_fnc_titlecard_finished}
	
};

// Ambient Visitor (Walking)

BIS_ambientVisitor24 attachTo [BIS_walkerAttachment, [0,0,-0.09]]; 
BIS_ambientVisitor24 setDir 270; 
BIS_ambientVisitor25 attachTo [BIS_walkerAttachment, [-0.5,0.95,-0.09]]; 
BIS_ambientVisitor25 setDir 270; 

[BIS_timelineWalker] call BIS_fnc_timeline_play;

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

	BIS_camTarget, 
	localize "STR_A3_Showcase_AoW_Establishing_Shot_Desc", 
	3, 
	9, 
	45, 
	1, 
	[], 
	0, 
	true
	
] execVM "scripts\establishingShot.sqf";

waitUntil {

	scriptDone _introShot

};

// Player Animation

player switchMove "HubSpectator_walkU"; 
player enableSimulation true;

// Create Fake Map

_leafletMap = [] execVM "scripts\fakeMap.sqf";

// Assemble Displays

_assembleDisplays = [] execVM "scripts\displays.sqf";

// Mission Loaded EventHandler

addMissionEventHandler ["Loaded", {
	
	_leafletMap = [] execVM "scripts\fakeMap.sqf"

}];

// Add Inspectables

_labelInspections = [] execVM "scripts\inspectionLabels.sqf";

_labelCount = [] spawn {

	waitUntil {
	
		count BIS_labelArray == 20

	};

	// Check for Achievement

	// Only Award Achievement if Not Yet Unlocked

	if ((getStatValue "AoWConnoisseur") == 0) then {
	
		setStatValue ["AoWConnoisseur", 1];
	
	};
	
};

player setDir 180;

// Gallery Ambience 

_ambience = createSoundSource ["Ambient_Museum_Base_Loop_SFX", position player, [], 0];

// Ambient Sounds

_footsteps = [] execVM "scripts\ambientSounds\footsteps.sqf";
_voices = [] execVM "scripts\ambientSounds\voices.sqf";
_traffic = [] execVM "scripts\ambientSounds\traffic.sqf";
_powerTools = [] execVM "scripts\ambientSounds\powerTools.sqf";

// Send Plane

_ambientPlane = [] spawn {

	sleep 30;

	[BIS_timelinePlane] spawn BIS_fnc_timeline_play;
	BIS_plane enableSimulation true;

	// Clean-Up
	
	waitUntil {

		[BIS_timelinePlane] call BIS_fnc_timeline_isFinished;

	};

	{

		deleteVehicle _x

	} forEach [

		BIS_plane,
		BIS_planeD
	];

};

_galleryVisited = [] spawn {

	waitUntil {

		BIS_eastRoomVisited && BIS_westRoomVisited

	};

	// Check for Achievement

	// Only Award Achievement if Not Yet Unlocked

	if ((getStatValue "AoWArtandSoul") == 0) then {
	
		setStatValue ["AoWArtandSoul", 1];
	
	};
	
};

enableEnvironment false;

// Intro 

sleep 0.1;

playMusic "LeadTrack02_F_Bootcamp";
0 fadeMusic 0.25;

// Announcer Intro

_introAnnouncement = [] spawn {

sleep 2;

playSound3D [ "a3\dubbing_f_aow\showcase_aow\001_int_sala\showcase_aow_001_int_sala_ANNOUNCER_0.ogg", player];
[localize "STR_A3_Showcase_AoW_Announcer_Name", localize "STR_A3_showcase_aow_001_int_sala_ANNOUNCER_0"] call BIS_fnc_showSubtitle;

sleep 5;

playSound3D [ "a3\dubbing_f_aow\showcase_aow\001_int_sala\showcase_aow_001_int_sala_ANNOUNCER_1.ogg", player];
[localize "STR_A3_Showcase_AoW_Announcer_Name", localize "STR_A3_showcase_aow_001_int_sala_ANNOUNCER_1"] call BIS_fnc_showSubtitle;

sleep 8;

playSound3D [ "a3\dubbing_f_aow\showcase_aow\001_int_sala\showcase_aow_001_int_sala_ANNOUNCER_2.ogg", player];
[localize "STR_A3_Showcase_AoW_Announcer_Name", localize "STR_A3_showcase_aow_001_int_sala_ANNOUNCER_2"] call BIS_fnc_showSubtitle;

sleep 10;

playSound3D [ "a3\dubbing_f_aow\showcase_aow\001_int_sala\showcase_aow_001_int_sala_ANNOUNCER_3.ogg", player];
[localize "STR_A3_Showcase_AoW_Announcer_Name", localize "STR_A3_showcase_aow_001_int_sala_ANNOUNCER_3"] call BIS_fnc_showSubtitle;

};

sleep 30; 

player playMoveNow "HubSpectator_standU"; 

sleep 0.75; 

player playMoveNow "amovpercmstpsnonwnondnon";

sleep 2;

// Create Task

["BIS_tskExplore", "CREATED"] call BIS_fnc_missionTasks;

// Mission Exit

// Variables

private _pos1 = BIS_exitPoint;

// Hold Action SFX

BIS_holdActionSFX = (getArray (configFile >> "CfgSounds" >> "Orange_Action_Wheel" >> "sound")) param [0, ""]; 
BIS_holdActionSFX = BIS_holdActionSFX + ".wss";
BIS_holdActionProgress =  
 
{ 
 
	private _progressTick = _this select 4; 
  
	if ((_progressTick % 2) == 0) exitwith {};  
  
	private _coef = _progressTick / 24; 
  
	playSound3D [BIS_holdActionSFX, player, false, getPosASL player, 1, 0.9 + 0.2 * _coef]; 
 
};

[

	_pos1, 
	localize "STR_A3_Showcase_AoW_Hold_Action_Exit", 
	"\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_exit_ca", 
	"\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_exit_ca", 
	"(player distance BIS_exitPoint < 3) && [position player, getDir player, 90, position BIS_exitPoint] call BIS_fnc_inAngleSector", 
	"(player distance BIS_exitPoint < 3) && [position player, getDir player, 90, position BIS_exitPoint] call BIS_fnc_inAngleSector", 
	{}, 
	BIS_holdActionProgress, 
	{
		
		[] execVM "scripts\exit.sqf"
	
	}, 
	{}, 
	[], 
	2, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;

waitUntil {

	scriptDone _introAnnouncement

}; 

BIS_introDone = true;