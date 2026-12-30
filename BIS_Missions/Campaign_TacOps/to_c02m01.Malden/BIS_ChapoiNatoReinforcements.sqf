_MarshalReinf = [getMarkerPos "BIS_NATO_Backups", 272, "B_APC_Wheeled_01_cannon_F", west] call BIS_fnc_spawnVehicle;
BIS_reinfMarshall = _MarshalReinf select 0;
_MarshalReinfInf = [getMarkerPos "BIS_NATO_Base", WEST, ["B_Soldier_TL_F","B_medic_F","B_Soldier_F","B_soldier_AR_F","B_soldier_LAT_F","B_Soldier_GL_F","B_Soldier_F"]] call BIS_fnc_spawnGroup;
{_x moveInCargo BIS_reinfMarshall} forEach units _MarshalReinfInf;
units _MarshalReinfInf join leader group BIS_reinfMarshall;

_wp1 = group BIS_reinfMarshall addwaypoint [getMarkerPos "BIS_PantherWP01",0];
_wp1 setWaypointType "UNLOAD";
_wp2 = group BIS_reinfMarshall addwaypoint [getMarkerPos "BIS_MarshallReinfWP01",0];
_wp2 setWaypointType "SAD";