scopeName "sim1_room_clear";

private _room = _this param [0, 1, [0]];
_room = str _room;

private _entities = missionNamespace getVariable ["BIS_sim1_room" + _room + "_entities", objNull];

private _sites = _entities getVariable ["sites", []];
private _quadrants = _entities getVariable ["quadrants", []];

private ["_handle"];

private _roomClear = "BIS_sim1_room" + _room + "_clear";

//Initiate status system per quadrant
{
	[_x, _sites select _forEachIndex, _roomClear] execVM "sim1_room_quadrant_clear.sqf";
} forEach _quadrants;

//Feedback room system
_roomClear spawn 
{
	scriptName "Sim 1 - Room search reminders";

	sleep 120;
	
	while {!(missionNamespace getVariable [_this, false]) && (BIS_startedSim == 1)} do 
	{
		_handle = ["sim1_room_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_010_sim1_room_feedback_GUIDE_0", "showcase_lawsofwar_010_sim1_room_feedback_GUIDE_1", "showcase_lawsofwar_010_sim1_room_feedback_GUIDE_2", "showcase_lawsofwar_010_sim1_room_feedback_GUIDE_3"], true], "SIDE"] spawn BIS_fnc_kbTell;
		
		sleep 90;
	};
};

//All hostiles dead and all sites visited?
waitUntil {((({((side _x) in [sideEnemy, east]) && (alive _x)} count ((list _entities) - [BIS_player])) == 0) && (({_x getVariable ["checked", false]} count _sites) == (count _sites))) || (BIS_startedSim != 1)};
if (BIS_startedSim != 1) exitWith {};

sleep 1;

//TODO: not random but one after the other?
_handle = ["sim1_room_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_010_sim1_room_feedback_GUIDE_4", "showcase_lawsofwar_010_sim1_room_feedback_GUIDE_5", "showcase_lawsofwar_010_sim1_room_feedback_GUIDE_6"], true], "SIDE"] spawn BIS_fnc_kbTell;

missionNamespace setVariable [_roomClear, true];

true