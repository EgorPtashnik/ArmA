//Move alpha into car
{[_x, "AnimExit"] call EF_fnc_ambientAnim; _x moveInAny EP_Car} forEach units group EP_Player;

// Waypoints
private _grp = group EP_Player;
private _wp = _grp addWaypoint [markerPos "wpInsertion", 0];
_wp = _grp addWaypoint [markerPos "wpInsertion", 0];
_wp setWaypointType "GETOUT";

//handle task arsenal
sleep 1;
if !("arsenal" call BIS_fnc_taskCompleted) then {["arsenal", "CANCELED"] call BIS_fnc_taskSetState};

playMusic "Track13_StageC_negative";

waitUntil {sleep 1; !(EP_Player in EP_Car) };

private _enemyUnits = getMissionLayerEntities "Units_Camp_1_EAST" # 0;
{_x call EP_fnc_activateUnits} forEach _enemyUnits;

sleep 1;

savegame;

EP_t2_Assign = true;
_wp = _grp addWaypoint [markerPos "camp", 0];
_wp setWaypointType "SAD";
_wp setWaypointCombatMode "RED";

sleep 2;

[[
    [[name leader EP_Player, leader EP_Player], "Приготовиться к бою, действуем быстро и без пауз. Вперед!", 4]
], false] call EP_fnc_comms;

waitUntil {sleep 1; _enemyUnits findIf {behaviour _x == "COMBAT"} != -1 };

{
	[_x, "AnimExit"] call EF_fnc_ambientAnim;
	[_x, markerPos "camp"] call CBA_fnc_taskAttack
} forEach _enemyUnits;
