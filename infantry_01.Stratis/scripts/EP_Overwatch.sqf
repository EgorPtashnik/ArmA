sleep 5;

EP_t4_Assign = true;

private _enemyUnits = getMissionLayerEntities "Units_Camp_2_EAST" # 0;
waitUntil {sleep 1; _enemyUnits findIf {behaviour _x == "COMBAT"} != -1 };

{_x call EP_fnc_activateUnits} forEach getMissionLayerEntities "Units_Camp_2_WEST" # 0;