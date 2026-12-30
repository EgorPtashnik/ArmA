waitUntil {unitReady BIS_Panther01};

// move NATO marker on actual position

"BIS_i_foraker" setMarkerColor "colorBLUFOR";
"BIS_i_bravo_final" setMarkerPos getMarkerPos "BIS_Bravo_NATO_Marker";
"BIS_i_charlie_final" setMarkerPos getMarkerPos "BIS_Charlie_NATO_Marker";

BIS_Charlie = [getMarkerPos "BIS_NATO_Base", WEST, ["B_medic_F","B_Soldier_F","B_soldier_AR_F","B_soldier_LAT_F","B_Soldier_F","B_Soldier_F","B_Soldier_F","B_Soldier_F"]] call BIS_fnc_spawnGroup;
{_x allowFleeing 0} forEach [BIS_Charlie];
{_x moveInCargo BIS_Panther01} forEach units BIS_Charlie;
{unassignVehicle _x} forEach units BIS_Charlie;

_wp1 = BIS_Charlie addwaypoint [getMarkerPos "BIS_NATO_CharlieWP01",0];
_wp1 setWaypointStatements ["opfor countSide list countTrigerReinf == 0", ""];
{_x setCombatMode "GREEN"} forEach [BIS_Charlie];
{_x disableAI "AUTOCOMBAT"} foreach units BIS_Charlie;
_wp2 = BIS_Charlie addwaypoint [getMarkerPos "BIS_NATO_CharlieWP02",0];
_wp2 setWaypointCombatMode "RED";
_wp3 = BIS_Charlie addwaypoint [getMarkerPos "BIS_NATO_CharlieWP03",0];
_wp3 setWaypointType "HOLD";

waitUntil {{vehicle _x != BIS_Panther01} foreach units BIS_Charlie};

BIS_Panther01 forceSpeed 4;
BIS_Panther01 setSpeedMode "LIMITED";
BIS_Panther01 setBehaviour "AWARE";

