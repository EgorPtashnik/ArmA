/*---------------------------------
			ARMORED units
----------------------------------*/

//Varsuk
_Varsuk01 = [getMarkerpos "BIS_CSAT_Varsuk01", 43, "O_MBT_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_Varsuk01 = _Varsuk01 select 0;

//Varsuk
_Varsuk02 = [getMarkerpos "BIS_CSAT_Varsuk02", 75, "O_MBT_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_Varsuk02 = _Varsuk02 select 0;

//cammo net on tank
[
	BIS_Varsuk01,
	["Hex",1],
	["showCamonetHull",1,"showCamonetTurret",1,"showCamonetCannon",1,"showLog",0]
] call BIS_fnc_initVehicle;

//Accuracy of tanks gunners
{
	gunner _x setskill ["aimingShake",0.1];
	gunner _x setskill ["aimingAccuracy",0.1];
	gunner _x setskill ["reloadSpeed",0.3];
	_x allowFleeing 0;
	_x setFuel 0.25;
} forEach [BIS_Varsuk01,BIS_Varsuk02];

//EH for counting destroyed tanks by player
[BIS_Varsuk01,BIS_Varsuk02] call BIS_fnc_TA_eventHandlerCount;

//Kamysh
_Kamysh01 = [getMarkerpos "BIS_CSAT_Kamysh01", 64, "O_APC_Tracked_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_Kamysh01 = _Kamysh01 select 0;

//Marid
_Marid01 = [getMarkerpos "BIS_CSAT_Marid01", 95, "O_APC_Wheeled_02_rcws_v2_F", east] call BIS_fnc_spawnVehicle;
BIS_Marid01 = _Marid01 select 0;

//Marid
_Marid02 = [getMarkerpos "BIS_CSAT_Marid02", 19, "O_APC_Wheeled_02_rcws_v2_F", east] call BIS_fnc_spawnVehicle;
BIS_Marid02 = _Marid02 select 0;

//Marid
_Marid03 = [getMarkerpos "BIS_CSAT_Marid03", 25, "O_APC_Wheeled_02_rcws_v2_F", east] call BIS_fnc_spawnVehicle;
BIS_Marid03 = _Marid03 select 0;

//Marid
_Marid04 = [getMarkerpos "BIS_CSAT_Marid04", 25, "O_APC_Wheeled_02_rcws_v2_F", east] call BIS_fnc_spawnVehicle;
BIS_MaridSof04 = _Marid04 select 0;

{
	_x allowCrewInImmobile true;
	_x removeMagazinesTurret ["96Rnd_40mm_G_belt", [0]];

} forEach [BIS_Marid01,BIS_Marid03,BIS_MaridSof04];

{_x setFuel 0.25} forEach [BIS_Marid01,BIS_Marid02,BIS_Marid03,BIS_MaridSof04,BIS_Kamysh01];

//setUp the thermal signature for those vehicles.
BIS_CSATValleyTanks = [BIS_Marid,BIS_Marid01,BIS_Marid02,BIS_Varsuk01,BIS_Varsuk02];
{
	_x engineOn true;
	_x allowCrewInImmobile true;
	_x setVehicleTIPars [0.3,0.3,0.3];
} forEach BIS_CSATValleyTanks;

// wait till Sofia task is assigned
waitUntil 
{ 	
	private _expr = ((BIS_AFV in list BIS_RedirectingPlayerTrigger) and ({((!canMove _x) or (!canFire _x))} count BIS_CSATValleyTanks) == 5) or (BIS_AFV distance getMarkerPos "BIS_Rooikat_task05Poz" < 200);
	!isNil "_expr" && { _expr } // loading from save undefined variable bug workaround
};

//Kamysh
_KamyshSof01 = [getMarkerpos "BIS_CSAT_Kamysh02", 64, "O_APC_Tracked_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_KamyshSof01 = _KamyshSof01 select 0;
BIS_KamyshSof01 move getMarkerPos "BIS_sofiaWP04";

//APCs-----------------------------------------
_KamyshSof02 = [getMarkerpos "BIS_CSAT_APCSof01", 64, "O_APC_Tracked_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_KamyshSof02 = _KamyshSof02 select 0;
BIS_KamyshSof02 move getMarkerPos "BIS_sofiaWP04";

_KamyshSof03 = [getMarkerpos "BIS_CSAT_APCSof02", 64, "O_APC_Tracked_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_KamyshSof03 = _KamyshSof03 select 0;
BIS_KamyshSof03 move getMarkerPos "BIS_sofiaWP05";

_MaridSof03 = [getMarkerpos "BIS_CSAT_APCSof03", 64, "O_APC_Tracked_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_MaridSof03 = _MaridSof03 select 0;
BIS_MaridSof03 move getMarkerPos "BIS_sofiaWP06";

waitUntil 
{
	private _expr = (BIS_redirectingPlayer and !(BIS_AFV in list BIS_RunSofiaAttack)) or (BIS_redirectingPlayer and BIS_TimeToStartSofiaAttack < time);
	!isNil "_expr" && { _expr }  // loading from save undefined variable bug workaround
};

//TANKs-------------------------------------------
//Angara
_AngaraSof01 = [getMarkerpos "BIS_CSAT_AngaraSof01", 49, "O_MBT_04_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_AngaraSof01 = _AngaraSof01 select 0;
BIS_AngaraSof01 move getMarkerPos "BIS_sofiaWP01";

//Varsuk
_VarsukSof01 = [getMarkerpos "BIS_CSAT_VarsukSof01", 49, "O_MBT_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_VarsukSof01 = _VarsukSof01 select 0;
BIS_VarsukSof01 move getMarkerPos "BIS_sofiaWP02";

//Varsuk
_VarsukSof02 = [getMarkerpos "BIS_CSAT_VarsukSof02", 49, "O_MBT_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_VarsukSof02 = _VarsukSof02 select 0;
BIS_VarsukSof02 move getMarkerPos "BIS_sofiaWP03";

//Varsuk
_VarsukSof03 = [getMarkerpos "BIS_CSAT_VarsukSof03", 49, "O_MBT_02_cannon_F", east] call BIS_fnc_spawnVehicle;
BIS_VarsukSof03 = _VarsukSof03 select 0;
BIS_VarsukSof03 move getMarkerPos "BIS_sofiaWP03";

// list of all CSAT vehicles in Sofia
BIS_CSATSofiaTanks = [BIS_AngaraSof01,BIS_VarsukSof01,BIS_VarsukSof02,BIS_VarsukSof03,BIS_KamyshSof01,BIS_KamyshSof02,BIS_KamyshSof03,BIS_MaridSof03];

//EH that will count destroyed tanks
[BIS_AngaraSof01,BIS_VarsukSof01,BIS_VarsukSof02,BIS_VarsukSof03] call BIS_fnc_TA_eventHandlerCount;

//BEHAVIOUR
{
	_x setBehaviour "COMBAT";
	_x setSpeedMode "LIMITED";
	_x allowCrewInImmobile true;
	_x setFuel 0.25;
	gunner _x setskill ["aimingShake",0.1];
	gunner _x setskill ["aimingAccuracy",0.1];
	gunner _x setskill ["reloadSpeed",0.3];
} forEach BIS_CSATSofiaTanks;

//lists of immortal tanks in Sofia
BIS_CSAT_tanksSof = [BIS_AngaraSof01, BIS_VarsukSof01, BIS_VarsukSof02, BIS_VarsukSof03];
BIS_NATO_tanksSof = [BIS_NATO_t1, BIS_NATO_t2, BIS_NATO_t3];

//Immortality of Sofia tanks
{_x allowDamage false} forEach BIS_CSAT_tanksSof + BIS_NATO_tanksSof;
BIS_immortalityTimeEnd = time + 360;

{
	private _CSAT_tanksSof = _x;
	{
		_CSAT_tanksSof reveal [_x,4];
		_CSAT_tanksSof addEventHandler
		[
		  "HitPart",
			 {
			 private _whoHitArray = _this select 0;
			 private _whoHit = _whoHitArray select 1;
			  if (_whoHit == vehicle player) then
				{
					BIS_isNotImmortal = true;
					{
						_x allowDamage true,
						_x removeAllEventHandlers "HitPart"
					} forEach BIS_CSAT_tanksSof + BIS_NATO_tanksSof;
				}
			 }
		]
	} foreach BIS_NATO_tanksSof
} forEach BIS_CSAT_tanksSof;

{
	private _NATO_tanksSof = _x;
		{
			_NATO_tanksSof reveal [_x,4];
			_NATO_tanksSof addEventHandler
			[
			  "HitPart",
				 {
				 private _whoHitArray = _this select 0;
				 private _whoHit = _whoHitArray select 1;
				  if (_whoHit == vehicle player) then
					{
						BIS_isNotImmortal = true;
						{
							_x allowDamage true,
							_x removeAllEventHandlers "HitPart"
						} forEach BIS_CSAT_tanksSof + BIS_NATO_tanksSof;
					}
				 }
			]
		} foreach BIS_CSAT_tanksSof
} forEach BIS_NATO_tanksSof;

sleep 120;
//blackfoot is flying into the area
_Blackfoot = [getMarkerpos "BIS_NATO_BlackFoot", 49, "B_Heli_Attack_01_dynamicLoadout_F", west] call BIS_fnc_spawnVehicle;
_Blackfoot select 0 flyinHeight 150;
_Blackfoot select 0 setVehicleReportOwnPosition true;
_module = ["AddUnits", [_Blackfoot select 1,true]] call BIS_fnc_moduleFriendlyFire;
BIS_Blackfoot = _Blackfoot select 2;
{_x setCaptive true} forEach units BIS_Blackfoot;

_wp1 = BIS_Blackfoot addwaypoint [getMarkerPos "BIS_sofia",0];
_wp1 setWaypointType "SAD";

//it takes too long let's make them mortal again
[] spawn
{
	waitUntil {BIS_immortalityTimeEnd < time};
	{
		_x allowDamage true,
		_x removeAllEventHandlers "HitPart",
		_x allowFleeing 0
	} forEach BIS_CSAT_tanksSof + BIS_NATO_tanksSof;
	BIS_isNotImmortal = true;
};

