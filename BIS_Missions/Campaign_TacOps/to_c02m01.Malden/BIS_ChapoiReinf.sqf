_selectLocation = [1,2,3] selectRandomWeighted [1,1,0.3];
switch (_selectLocation) do
{
	//counter attack North
  case 1:
  {
  	sleep (60 + random 30);
	//Ifrit
	BIS_Ifrit02 = "O_MRAP_02_hmg_F" createVehicle getMarkerPos "BIS_CSAT_Chapoireinf";
	BIS_Ifrit02 setDir 166;
	_BIS_Ifrit02crew = [getMarkerPos "BIS_CSAT_Chapoireinf", east, ["O_A_soldier_F","O_A_soldier_F"]] call BIS_fnc_spawnGroup;
	{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_Ifrit02crew;
	units _BIS_Ifrit02crew select 0 assignAsDriver BIS_Ifrit02;
	units _BIS_Ifrit02crew select 1 assignAsGunner BIS_Ifrit02;
	units _BIS_Ifrit02crew orderGetIn true;
	_BIS_Ifrit02crew setSpeedMode "LIMITED";

	BIS_Ifrit02 move getMarkerPos "BIS_Ifrit02WP";

  };
	//counter attack West
  case 2:
  {
  	sleep (60 + random 30);
  	//truck
 	BIS_CSATtruck01 = "O_Truck_02_covered_F" createVehicle getMarkerPos "BIS_CSAT_Truck";
 	BIS_CSATtruck01 setDir 118;
 	_BIS_CSAT_InfantryReinf01 = [getMarkerPos "BIS_CSAT_Truck", east, ["O_A_soldier_F","O_A_soldier_F","O_A_soldier_F","O_A_soldier_AR_F","O_A_soldier_F"]] call BIS_fnc_spawnGroup;
 	{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_CSAT_InfantryReinf01;
 	_crew = units _BIS_CSAT_InfantryReinf01 select [1,4];
 	{_x assignAsCargo BIS_CSATtruck01} forEach _crew;
 	units _BIS_CSAT_InfantryReinf01 select 0 assignAsDriver BIS_CSATtruck01;
 	units _BIS_CSAT_InfantryReinf01 orderGetIn true;

	_wp1 = _BIS_CSAT_InfantryReinf01 addwaypoint [getMarkerPos "BIS_TruckWP01",0];
	_wp1 setWaypointType "MOVE";

	sleep 10;

	waitUntil {unitReady BIS_CSATtruck01};

	{_x leaveVehicle BIS_CSATtruck01} forEach crew BIS_CSATtruck01;
	[group BIS_CSATtruck01,group player] spawn BIS_fnc_stalk;
  };
	//none
  case 3:
  {

  };
};
