0 fadesound 0;
enableSentences false;

//--- set Global Variables
lxrf_mapCliclk = 0;
lxRF_FriendlySide = west;
lxRF_artileryCost = 100;
lxRF_VAunlock = 500;
lxRF_FalconCost = 150;

lxRF_Password_of_the_Day = "HERE WE GO AGAIN";
PublicVariable "lxRF_Password_of_the_Day";

//--- Disable saving in MP
if (isMultiplayer) then {enableSaving [false, false]};

//--- Load all functions
_handle = execVM "functions.sqf";
waitUntil {scriptdone _handle};
FnDone = TRUE;

waitUntil {!isNull player} ;
"lxRF_blackout" cutText ["","BLACK OUT",10e-10] ;
player enableSimulation false ;
player setWeaponReloadingTime [player, currentMuzzle player,1];

// show load screen
/*diag_log "load screen?" ;
if ((isMultiplayer and isServer) and !didJIP) then {
	private _target = call {
		private _return = objNull ;
		if (isServer and hasInterface) exitWith {player} ;
		{
			if (admin (owner _x) != 0) exitWith {_return = _x} ;
		} forEach call BIS_fnc_listPlayers ;
		if !(isNull _return) exitWith {_return} ;

		(call BIS_fnc_listPlayers)#0
	} ;
	diag_log _target ;
	// in case not everybody has ended function load, do this solution instead
	[_target,fn_ACLoadScreen] remoteExec ["spawn"] ;
} ;*/

// if SP ignore the load screen and just proceed as a new game
if (!isMultiplayer) then {
	lxRF_loadEnded = 1;
} ;

private _didJIP = didJIP and !(isNil "lxRF_loadEnded") ;	// should not consider it is a "JIP" if the mission was not started yet

waitUntil {!isNil "lxRF_loadEnded"} ;
"lxRF_blackout" cutText ["","BLACK IN",10e-10] ;

[_didJIP] execVM "RF_initPlayerLocal.sqf" ;




