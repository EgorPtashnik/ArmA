// main defence of city
BIS_CSAT_InfantrySquad10 = [getMarkerPos "BIS_CSAT_InfantryInfantry10", east, ["O_A_soldier_TL_F","O_A_soldier_AR_F","O_A_soldier_F","O_A_soldier_GL_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad10;
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry10",150]]] call BIS_fnc_randomPos;
 	_wp1 = BIS_CSAT_InfantrySquad10 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry10",150]]] call BIS_fnc_randomPos;
 	_wp2 = BIS_CSAT_InfantrySquad10 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry10",150]]] call BIS_fnc_randomPos;
 	_wp3 = BIS_CSAT_InfantrySquad10 addwaypoint [_poz,0];
 	_wpC = BIS_CSAT_InfantrySquad10 addwaypoint [waypointposition _wp3,0];
 	_wpC setwaypointtype "cycle";
sleep 1;

BIS_CSAT_InfantrySquad11 = [getMarkerPos "BIS_CSAT_InfantryInfantry11", east, ["O_A_soldier_TL_F","O_A_soldier_AA_F","O_A_medic_F","O_A_soldier_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad11;
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry11",150]]] call BIS_fnc_randomPos;
 	_wp1 = BIS_CSAT_InfantrySquad11 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry11",150]]] call BIS_fnc_randomPos;
 	_wp2 = BIS_CSAT_InfantrySquad11 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry11",150]]] call BIS_fnc_randomPos;
 	_wp3 = BIS_CSAT_InfantrySquad11 addwaypoint [_poz,0];
 	_wpC = BIS_CSAT_InfantrySquad11 addwaypoint [waypointposition _wp3,0];
 	_wpC setwaypointtype "cycle";
sleep 1;

BIS_CSAT_InfantrySquad12 = [getMarkerPos "BIS_CSAT_InfantryInfantry12", east, ["O_A_soldier_TL_F","O_A_soldier_AR_F","O_A_soldier_F","O_A_soldier_GL_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad12;
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry12",150]]] call BIS_fnc_randomPos;
 	_wp1 = BIS_CSAT_InfantrySquad12 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry12",150]]] call BIS_fnc_randomPos;
 	_wp2 = BIS_CSAT_InfantrySquad12 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry12",150]]] call BIS_fnc_randomPos;
 	_wp3 = BIS_CSAT_InfantrySquad12 addwaypoint [_poz,0];
 	_wpC = BIS_CSAT_InfantrySquad12 addwaypoint [waypointposition _wp3,0];
 	_wpC setwaypointtype "cycle";
sleep 1;

BIS_CSAT_InfantrySquad13 = [getMarkerPos "BIS_CSAT_InfantryInfantry13", east, ["O_A_soldier_TL_F","O_A_soldier_AA_F","O_A_medic_F","O_A_soldier_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad13;
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry13",150]]] call BIS_fnc_randomPos;
 	_wp1 = BIS_CSAT_InfantrySquad13 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry13",150]]] call BIS_fnc_randomPos;
 	_wp2 = BIS_CSAT_InfantrySquad13 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry13",150]]] call BIS_fnc_randomPos;
 	_wp3 = BIS_CSAT_InfantrySquad13 addwaypoint [_poz,0];
 	_wpC = BIS_CSAT_InfantrySquad13 addwaypoint [waypointposition _wp3,0];
 	_wpC setwaypointtype "cycle";
sleep 1;

_Marid01 = [getMarkerPos "BIS_CSAT_Marid", 86, "O_APC_Wheeled_02_rcws_F", east] call BIS_fnc_spawnVehicle;
BIS_Marid01 = _Marid01 select 0;
BIS_Marid01 setBehaviour "STEALTH";
BIS_Marid01 allowCrewInImmobile true;
_wp1 = group BIS_Marid01 addwaypoint [getMarkerPos "BIS_CSAT_Marid",0];
_wp1 setWaypointType "HOLD";

BIS_checkChapoi = true;
[allUnits - [player]] call BIS_fnc_to_removeSmokes;