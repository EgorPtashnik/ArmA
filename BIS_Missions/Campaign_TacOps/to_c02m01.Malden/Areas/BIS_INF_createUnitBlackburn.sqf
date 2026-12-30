_BlackBurnPoz01 = (getMissionLayerEntities "CSAT_Blackburn01") select 0;
_BlackBurnPoz02 = (getMissionLayerEntities "CSAT_Blackburn02") select 0;

_BIS_CSAT_bakups = [getMarkerPos "BIS_CSAT_InfantryInfantry08", east, ["O_A_soldier_SL_F","O_A_soldier_M_F","O_A_soldier_AR_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_CSAT_bakups;
{_x allowFleeing 0} forEach units _BIS_CSAT_bakups;
BIS_CSAT_bakups = units _BIS_CSAT_bakups select 0;
[group BIS_CSAT_bakups,group player] spawn BIS_fnc_stalk;
sleep 1;

BIS_CSAT_InfantrySquad08 = [getMarkerPos "BIS_i_blackburn", east, ["O_A_soldier_TL_F","O_A_soldier_GL_F","O_A_soldier_AT_F","O_A_medic_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad08;

BIS_CSAT_InfantrySquad08 allowFleeing 0;
_poz = [[[getMarkerPos "BIS_i_blackburn",120]]] call BIS_fnc_randomPos;
_wp1 = BIS_CSAT_InfantrySquad08 addwaypoint [_poz,0];
_poz = [[[getMarkerPos "BIS_i_blackburn",120]]] call BIS_fnc_randomPos;
_wp2 = BIS_CSAT_InfantrySquad08 addwaypoint [_poz,0];
_poz = [[[getMarkerPos "BIS_i_blackburn",120]]] call BIS_fnc_randomPos;
_wp3 = BIS_CSAT_InfantrySquad08 addwaypoint [_poz,0];
_wpC = BIS_CSAT_InfantrySquad08 addwaypoint [waypointposition _wp3,0];
_wpC setwaypointtype "cycle";

BIS_CSAT_InfantrySquad08b = [getMarkerPos "BIS_i_blackburn", east, ["O_A_soldier_SL_F","O_A_soldier_F"]] call BIS_fnc_spawnGroup;
BIS_CSAT_InfantrySquad08b allowFleeing 0;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad08b;
_poz = [[[getMarkerPos "BIS_i_blackburn",30]]] call BIS_fnc_randomPos;
_wp1 = BIS_CSAT_InfantrySquad08b addwaypoint [_poz,0];
_poz = [[[getMarkerPos "BIS_i_blackburn",30]]] call BIS_fnc_randomPos;
_wp2 = BIS_CSAT_InfantrySquad08b addwaypoint [_poz,0];
_poz = [[[getMarkerPos "BIS_i_blackburn",30]]] call BIS_fnc_randomPos;
_wp3 = BIS_CSAT_InfantrySquad08b addwaypoint [_poz,0];
_wpC = BIS_CSAT_InfantrySquad08b addwaypoint [waypointposition _wp3,0];
_wpC setwaypointtype "cycle";

[allUnits - [player]] call BIS_fnc_to_removeSmokes;