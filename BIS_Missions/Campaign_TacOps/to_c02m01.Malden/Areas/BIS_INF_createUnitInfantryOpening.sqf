//CSAT CSAT CSAT CSAT CSAT
//Infantry
_BIS_CSAT_InfantrySquad01 = [getMarkerPos "BIS_CSAT_InfantryInfantry01", east, ["O_A_soldier_TL_F","O_A_soldier_AR_F","O_A_soldier_AT_F","O_A_soldier_LAT_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_CSAT_InfantrySquad01;
{_x allowFleeing 0} forEach units _BIS_CSAT_InfantrySquad01;
_wp1 = _BIS_CSAT_InfantrySquad01 addwaypoint [getMarkerPos "BIS_CSAT_InfantryInfantry01",0];
_wp1 setWaypointType "HOLD";
sleep 1;

_BIS_CSAT_InfantrySquad03 = [getMarkerPos "BIS_CSAT_InfantryInfantry03", east, ["O_A_soldier_TL_F","O_A_soldier_GL_F","O_A_medic_F","O_A_soldier_LAT_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_CSAT_InfantrySquad03;
{_x allowFleeing 0} forEach units _BIS_CSAT_InfantrySquad03;
_wp1 = _BIS_CSAT_InfantrySquad03 addwaypoint [getMarkerPos "BIS_CSAT_InfantryInfantry03",0];
_wp1 setWaypointType "HOLD";
sleep 1;

_BIS_CSAT_InfantrySquad04 = [getMarkerPos "BIS_CSAT_InfantryInfantry04", east, ["O_A_soldier_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_CSAT_InfantrySquad04;
BIS_CSAT_InfantrySquad04 = units _BIS_CSAT_InfantrySquad04 select 0;
BIS_CSAT_InfantrySquad04 setUnitPos "UP";
{_x allowFleeing 0} forEach units _BIS_CSAT_InfantrySquad04;
sleep 1;

_BIS_CSAT_InfantrySquad05 = [getMarkerPos "BIS_CSAT_InfantryInfantry05", east, ["O_A_soldier_M_F"]] call BIS_fnc_spawnGroup;
{_x allowFleeing 0} forEach units _BIS_CSAT_InfantrySquad05;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_CSAT_InfantrySquad05;
sleep 1;

_BIS_CSAT_InfantrySquad06 = [getMarkerPos "BIS_CSAT_InfantryInfantry06", east, ["O_A_soldier_GL_F","O_A_soldier_M_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units _BIS_CSAT_InfantrySquad06;
{_x allowFleeing 0} forEach units _BIS_CSAT_InfantrySquad06;
_wp1 = _BIS_CSAT_InfantrySquad06 addwaypoint [getMarkerPos "BIS_CSAT_WP03",0];
_wp1 setWaypointType "HOLD";
sleep 1;

//NATO tanks
_Slammer01 = [getMarkerPos "BIS_NATO_Slammer01", 272, "B_MBT_01_cannon_F", west] call BIS_fnc_spawnVehicle;
BIS_Slammer01 = _Slammer01 select 0;
sleep 1;

_Slammer02 = [getMarkerPos "BIS_NATO_Slammer02", 272, "B_MBT_01_cannon_F", west] call BIS_fnc_spawnVehicle;
BIS_Slammer02 = _Slammer02 select 0;
sleep 1;

//NATO Panther
_Panther01 = [getMarkerPos "BIS_NATO_Panther", 272, "B_APC_Tracked_01_rcws_F", west] call BIS_fnc_spawnVehicle;
BIS_Panther01 = _Panther01 select 0;
sleep 1;

_Slammer03 = [getMarkerPos "BIS_NATO_Slammer03", 272, "B_MBT_01_cannon_F", west] call BIS_fnc_spawnVehicle;
BIS_Slammer03 = _Slammer03 select 0;

sleep 20;

//randomly select defend MG or Qilin
randomDefend = selectrandom ["Qilin","HMG"];
switch (randomDefend) do
{
  case "Qilin":
  {

  	BIS_Qilin01 = "O_LSV_02_armed_F" createVehicle getMarkerPos "BIS_CSAT_InfantryIfrit01";
  	BIS_Qilin01 setDir 80;
  	BIS_CSAT_Qcrew = [getMarkerPos "BIS_CSAT_InfantryIfrit01", east, ["O_A_soldier_F","O_A_soldier_F"]] call BIS_fnc_spawnGroup;
    {_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_Qcrew;
  	units BIS_CSAT_Qcrew select 0 assignAsDriver BIS_Qilin01;
  	units BIS_CSAT_Qcrew select 1 assignAsGunner BIS_Qilin01;
  	units BIS_CSAT_Qcrew orderGetIn true;
  	_wp1 = BIS_CSAT_Qcrew addwaypoint [getMarkerPos "BIS_CSAT_WP01",0];
  	BIS_CSAT_Qcrew setbehaviour "COMBAT";
  	clearWeaponCargo BIS_Qilin01;
  	clearMagazineCargo BIS_Qilin01;

	deleteVehicle BIS_CSAT_MG;

	//trigger qilin gunner dead
	_trg = createTrigger ["EmptyDetector", getPos player];
	_trg setTriggerArea [0, 0, 0, false];
	_trg setTriggerActivation ["NONE", "PRESENT", true];
	_trg setTriggerStatements ["!alive gunner BIS_Qilin01","driver BIS_Qilin01 leaveVehicle BIS_Qilin01", ""];

  };
  case "HMG":
  {
    BIS_CSAT_MGgunner = [getMarkerPos "BIS_CSAT_InfantryInfantry06", east, ["O_A_soldier_F"]] call BIS_fnc_spawnGroup;
    {_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_MGgunner;
	_Mgg = units BIS_CSAT_MGgunner select 0;
	_Mgg moveInGunner BIS_CSAT_MG;
	_Mgg setSkill ["aimingShake",0.1];
  };
};

sleep 20;

//NATO planes
_Plane01 = [getMarkerPos "BIS_NATO_Plane01", 272, "B_Plane_Fighter_01_F", west] call BIS_fnc_spawnVehicle;
BIS_Plane01 = _Plane01 select 0;

//trigger destroyTank
_trg = createTrigger ["EmptyDetector", getPos player];
_trg setTriggerArea [0, 0, 0, false];
_trg setTriggerActivation ["NONE", "PRESENT", false];
_trg setTriggerStatements ["BIS_Plane01 distance BIS_Marid01 < 500", "BIS_Marid01 setDamage 1", ""];

//trigger deleteJet01
_trg = createTrigger ["EmptyDetector", getPos player];
_trg setTriggerArea [0, 0, 0, false];
_trg setTriggerActivation ["NONE", "PRESENT", false];
_trg setTriggerStatements ["!alive BIS_Marid01 && BIS_plane01 distance BIS_marid01 > 2500", "deleteVehicle driver BIS_Plane01 ; deleteVehicle BIS_Plane01", ""];

_Plane02 = [getMarkerPos "BIS_NATO_Plane02", 272, "B_Plane_Fighter_01_F", west] call BIS_fnc_spawnVehicle;
BIS_Plane02 = _Plane02 select 0;


//trigger destroyTank
_trg = createTrigger ["EmptyDetector", getPos player];
_trg setTriggerArea [0, 0, 0, false];
_trg setTriggerActivation ["NONE", "PRESENT", false];
_trg setTriggerStatements ["BIS_Plane02 distance BIS_Varsuk < 500", "BIS_Varsuk setDamage 1", ""];

//trigger deleteJet02
_trg = createTrigger ["EmptyDetector", getPos player];
_trg setTriggerArea [0, 0, 0, false];
_trg setTriggerActivation ["NONE", "PRESENT", false];
_trg setTriggerStatements ["!alive BIS_Varsuk && BIS_plane02 distance BIS_Varsuk > 2500", "deleteVehicle driver BIS_Plane02, deleteVehicle BIS_Plane02", ""];

 If (BIS_Infantry) then
 {
  //both tanks destroyed for communication
  _trg = createTrigger ["EmptyDetector", getPos player];
  _trg setTriggerArea [0, 0, 0, false];
  _trg setTriggerActivation ["NONE", "PRESENT", false];
  _trg setTriggerStatements ["!alive BIS_Varsuk and !alive BIS_Marid01", "['01_Inf_CASTanksGone'] spawn BIS_fnc_missionConversations", ""];

  //point Mitchell seized for communication
  _trg = createTrigger ["EmptyDetector", getMarkerPos "BIS_i_mitchell"];
  _trg setTriggerArea [150, 150, 0, false];
  _trg setTriggerActivation ["EAST", "NOT PRESENT", false];
  _trg setTriggerStatements ["this", "['06_Inf_PozTakenBravo'] spawn BIS_fnc_missionConversations", ""];
};

//A10 same as in infantry part
_nic = execVM "Jetspaths\jetPath01.sqf";
_nic = execVM "Jetspaths\jetPath02.sqf";

{_x move getMarkerPos "BIS_NATO_PlanesWP"} forEach [BIS_Plane01,BIS_Plane02];
[allUnits - [player]] call BIS_fnc_to_removeSmokes;
