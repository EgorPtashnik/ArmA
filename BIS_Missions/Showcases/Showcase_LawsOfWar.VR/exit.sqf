BIS_exit = true;
2 fadeSpeech 0;
enableRadio false;
clearRadio;
hint "";
"" call BIS_fnc_showSubtitle;

//Cancel remaining active tasks
{
	if ([_x] call BIS_fnc_taskExists) then 
	{
		if !([_x] call BIS_fnc_taskCompleted) then 
		{
			[_x, "CANCELED"] call BIS_fnc_missionTasks;
		};
	};
} forEach ["BIS_intro", "BIS_explore", "BIS_sim1", "BIS_sim2", "BIS_sim3"];

if ((["BIS_sim1"] call BIS_fnc_taskState) == "SUCCEEDED") then {BIS_player addRating 500;};
if (BIS_noCollateralSim1) then {BIS_player addRating 500;};
if ((["BIS_sim2"] call BIS_fnc_taskState) == "SUCCEEDED") then {BIS_player addRating 500;};
if (BIS_noCollateralSim2) then {BIS_player addRating 500;};
if ((["BIS_sim3"] call BIS_fnc_taskState) == "SUCCEEDED") then {BIS_player addRating 500;};
if (BIS_noCollateralSim3) then {BIS_player addRating 500;};
if ((["BIS_explore"] call BIS_fnc_taskState) == "SUCCEEDED") then {BIS_player addRating 450;};

//We'd like to use our own music
["End1", nil, nil, false] call BIS_fnc_endMission;
playMusic "EventTrack02_F_Orange";

true