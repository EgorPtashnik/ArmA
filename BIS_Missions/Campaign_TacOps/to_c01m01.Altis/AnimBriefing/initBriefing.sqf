//Disable player simulation during the briefing
player enableSimulation false;

//Wait 2 seconds. This is NEEDED else it won't work properly on restart (scripts take too much time to get initialized)
titlecut ["","BLACK FADED"];
waituntil {!isnil "bis_fnc_init"};

//include both briefings and tools
#include "AnimBrief_c01_m01.sqf";

// - First Briefing -

//get the border markers
private _borderMarkers = 
[
	"bis_fnc_moduleCoverMap_0",
	"bis_fnc_moduleCoverMap_dot_0",
	"bis_fnc_moduleCoverMap_90",
	"bis_fnc_moduleCoverMap_dot_90",
	"bis_fnc_moduleCoverMap_180",
	"bis_fnc_moduleCoverMap_dot_180",
	"bis_fnc_moduleCoverMap_270",
	"bis_fnc_moduleCoverMap_dot_270",
	"bis_fnc_moduleCoverMap_border"
];

//hide map controls (diary and so on)
[false] call BIS_fnc_TO_showMapControls;

[ _timelineA, 0, nil, allMapMarkers, ((getMissionLayerEntities "showAtEnd") select 1) + _borderMarkers, "BIS_mrkh_Zoom_0"] spawn BIS_fnc_animatedBriefing;

//Disable map textures
//ctrlActivate ( ( findDisplay 12 ) displayCtrl 107 );

//Wait for timeline to initialize and set eventTime_playing to true
Sleep 1;

//Wait until timeline is over 
waitUntil{!(missionNamespace getVariable ["BIS_fnc_eventTimeline_playing", true]);};

//show map controls (diary, etc...)
[true] call BIS_fnc_TO_showMapControls;

//enable player simulation
player enableSimulation true;

//Give the FSM time to teleport the player to its correct position
sleep 1;

