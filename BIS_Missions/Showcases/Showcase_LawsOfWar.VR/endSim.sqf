private _sim = (_this select 3) param [0, 0, [0]]; //TODO: convert to normal params now addAction is not needed?
private _aborted = (_this select 3) param [1, false, [false]];

BIS_startedSim = -1;

"BIS_RscVRMeta" cutText ["", "PLAIN"];

BIS_player enableSimulation true;

switch _sim do 
{
	case 1: 
	{
		[BIS_player] joinSilent grpNull;
		[BIS_player, 0] call BIS_fnc_traceBullets;
	};
	case 2: 
	{

	};
	case 3: 
	{
		BIS_req synchronizeObjectsRemove [BIS_player];
		BIS_player synchronizeObjectsRemove [BIS_req];
	};
};

//Restore potential captive state and renegade mechanic rating
BIS_player setCaptive false;
BIS_player addRating (50 - (rating BIS_player));

if (BIS_endedSim == 1) then 
{
	//Death
	//TODO: Should be possible to merge with respawn script instead?	
	"BIS_Fades" cutText ["", "BLACK OUT", 0.1];
	private _effectID = 1 + (floor (random 3));
	private _videoFile = "A3\Missions_F_Bootcamp\video\VR_GenericTransition_" + (str _effectID) + ".ogv";
	playSound "Simulation_Fatal";
	1 fadeSound 0;
	sleep 0.1;
	
	private _VOLine = selectRandom BIS_respawnVOPool;
	BIS_respawnVOPool = BIS_respawnVOPool - [_VOLine];
	if ((count BIS_respawnVOPool) == 0) then {BIS_respawnVOPool = +BIS_respawnVO;}; //Here there is a chance to have 2 in a row, but no big deal
	private _handle = ["vr_feedback", "showcase_lawsofwar", [_VOLine, true], "SIDE"] spawn BIS_fnc_kbTell;
	
	sleep 0.3;
	
	private _video = [_videoFile] spawn BIS_fnc_playVideo;
	
	sleep 0.6;
	
	0 = [localize "STR_A3_Orange_Showcase_LawsOfWar_died", 0, 0.4, 5, 0.5, 0, 1000] spawn BIS_fnc_dynamicText;

	BIS_respawning = true; //To disable ambient chatter while in queue
	
	waitUntil {scriptDone _handle};
	sleep 1;
	
	BIS_respawning = false;
} 
else 
{
	if (BIS_endedSim == 2) then 
	{
		private _handle = ["vr_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_012_vr_feedback_GUIDE_3", "showcase_lawsofwar_012_vr_feedback_GUIDE_4", "showcase_lawsofwar_012_vr_feedback_GUIDE_5"], true], "SIDE"] spawn BIS_fnc_kbTell;
		waitUntil {scriptDone _handle};
		sleep 1;
		playSound "Simulation_Fatal";
	} 
	else 
	{
		if (BIS_endedSim == 3) then 
		{
			private _handle = ["vr_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_012_vr_feedback_GUIDE_11", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
			sleep 1;
			playSound "Simulation_Fatal";
		} 
		else 
		{	
			BIS_endedSim = if (_aborted) then {4} else {0};
			playSound "Topic_Done";
		};
	};

	"BIS_Fades" cutText ["", "BLACK OUT", 1];
	1 fadeSound 0;
	sleep 1;
};

2 fadeSpeech 0;
enableRadio false;
clearRadio;

hint "";
"" call BIS_fnc_showSubtitle;

BIS_player setUnitLoadOut BIS_playerLoadout;
BIS_player setDamage 0;
BIS_player allowDamage false;
BIS_player setFatigue 0;

setDate [2035, 9, 25, 17, 39]; //TODO: Handle performance issue better?
0 setFog [0, 0, 0];
0 setOvercast 0;
sleep 1;

private _marker = ("BIS_marker_simReturn" + (str _sim));
BIS_player setPos (markerPos _marker); //TODO: safety?
BIS_player setDir (markerDir _marker);

sleep 1;

//Ensure the player is aware of all interactable entities after the teleport
{
	BIS_player reveal _x;
} forEach [BIS_recruit1, BIS_recruit2, BIS_recruit3, BIS_monitor1, BIS_monitor2, BIS_monitor3, BIS_exit1, BIS_exit2];

deleteVehicle BIS_instructorPlatform;

0 call BIS_ambientSFX;
enableEnvironment [false, false];

selectNoPlayer; //Reset view
selectPlayer BIS_player;

"BIS_Fades" cutText ["", "BLACK IN", 4];
4 fadeSound 1;
4 fadeSpeech 1;

switch (BIS_endedSim) do 
{
	case 0: {["BIS_sim" + (str _sim), "SUCCEEDED"] call BIS_fnc_missionTasks;};
	case 4: {["BIS_sim" + (str _sim), "CANCELED"] call BIS_fnc_missionTasks;};
	default {["BIS_sim" + (str _sim), "FAILED"] call BIS_fnc_missionTasks;};
};

missionNamespace setVariable ["BIS_completedSim" + (str _sim), true];

_handle = [] execVM "ambient.sqf";

true