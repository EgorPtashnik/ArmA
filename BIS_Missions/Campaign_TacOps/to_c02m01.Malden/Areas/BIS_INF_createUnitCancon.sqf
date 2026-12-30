BIS_CSAT_InfantrySquad15 = [getMarkerPos "BIS_CSAT_InfantryInfantry15", east, ["O_A_soldier_SL_F","O_A_soldier_AR_F","O_A_medic_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad15;

	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry15",75]]] call BIS_fnc_randomPos;
 	_wp1 = BIS_CSAT_InfantrySquad15 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry15",75]]] call BIS_fnc_randomPos;
 	_wp2 = BIS_CSAT_InfantrySquad15 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry15",75]]] call BIS_fnc_randomPos;
 	_wp3 = BIS_CSAT_InfantrySquad15 addwaypoint [_poz,0];
 	_wpC = BIS_CSAT_InfantrySquad15 addwaypoint [waypointposition _wp3,0];
 	_wpC setwaypointtype "cycle";
sleep 1;

BIS_CSAT_InfantrySquad16 = [getMarkerPos "BIS_CSAT_InfantryInfantry16", east, ["O_A_soldier_LAT_F"]] call BIS_fnc_spawnGroup;
_wp1 = BIS_CSAT_InfantrySquad16 addwaypoint [getMarkerPos "BIS_CSAT_InfantryInfantry16",0];
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad16;
_wp1 setWaypointType "HOLD";
sleep 1;

BIS_CSAT_InfantrySquad17 = [getMarkerPos "BIS_CSAT_InfantryInfantry17", east, ["O_A_soldier_SL_F","O_A_soldier_GL_F","O_A_soldier_F","O_A_soldier_F","O_A_soldier_F"," O_A_soldier_AA_F "]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad17;
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry17",100]]] call BIS_fnc_randomPos;
 	_wp1 = BIS_CSAT_InfantrySquad17 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry17",100]]] call BIS_fnc_randomPos;
 	_wp2 = BIS_CSAT_InfantrySquad17 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry17",100]]] call BIS_fnc_randomPos;
 	_wp3 = BIS_CSAT_InfantrySquad17 addwaypoint [_poz,0];
 	_wpC = BIS_CSAT_InfantrySquad17 addwaypoint [waypointposition _wp3,0];
 	_wpC setwaypointtype "cycle";
sleep 1;

BIS_CSAT_InfantrySquad18 = [getMarkerPos "BIS_CSAT_InfantryInfantry18", east, ["O_A_soldier_SL_F","O_A_soldier_LAT_F","O_A_soldier_F","O_A_soldier_M_F","O_A_soldier_F"," O_A_soldier_AA_F "]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad18;
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry18",100]]] call BIS_fnc_randomPos;
 	_wp1 = BIS_CSAT_InfantrySquad18 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry18",100]]] call BIS_fnc_randomPos;
 	_wp2 = BIS_CSAT_InfantrySquad18 addwaypoint [_poz,0];
	_poz = [[[getMarkerPos "BIS_CSAT_InfantryInfantry18",100]]] call BIS_fnc_randomPos;
 	_wp3 = BIS_CSAT_InfantrySquad18 addwaypoint [_poz,0];
 	_wpC = BIS_CSAT_InfantrySquad18 addwaypoint [waypointposition _wp3,0];
 	_wpC setwaypointtype "cycle";
sleep 1;

BIS_CSAT_InfantrySquad19 = [getMarkerPos "BIS_CSAT_InfantryInfantry19", east, ["O_A_soldier_LAT_F","O_A_soldier_LAT_F"]] call BIS_fnc_spawnGroup;
_wp1 = BIS_CSAT_InfantrySquad19 addwaypoint [getMarkerPos "BIS_CSAT_InfantryInfantry19",0];
_wp1 setWaypointType "HOLD";
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad19;

BIS_CSAT_InfantrySquad20 = [getMarkerPos "BIS_CSAT_InfantryInfantry20", east, ["O_A_soldier_LAT_F","O_A_soldier_AR_F","O_A_soldier_GL_F"]] call BIS_fnc_spawnGroup;
_wp1 = BIS_CSAT_InfantrySquad20 addwaypoint [getMarkerPos "BIS_CSAT_InfantryInfantry20",0];
_wp2 = BIS_CSAT_InfantrySquad20 addwaypoint [getMarkerPos "BIS_CSAT_InfantrySquad20WP01",0];
_wp3 = BIS_CSAT_InfantrySquad20 addwaypoint [getMarkerPos "BIS_CSAT_InfantrySquad20WP02",0];
_wpC = BIS_CSAT_InfantrySquad20 addwaypoint [getMarkerPos "BIS_CSAT_InfantryInfantry20",0];
_wpC setWaypointType "CYCLE";
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_InfantrySquad20;
sleep 1;

[allUnits - [player]] call BIS_fnc_to_removeSmokes;
