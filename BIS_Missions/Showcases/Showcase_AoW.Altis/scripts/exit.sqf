BIS_exit = true;
2 fadeSpeech 0;
enableRadio false;
clearRadio;
hint "";
"" call BIS_fnc_showSubtitle;

// Complete Task

["BIS_tskExplore", "SUCCEEDED"] call BIS_fnc_missionTasks;

// Complete Explore Task

["End1", true, 3, true, true] call BIS_fnc_endMission;