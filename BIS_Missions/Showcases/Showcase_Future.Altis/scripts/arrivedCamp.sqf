// Variables 

private _offroad = BIS_convoyOffroad;
private _van = BIS_convoyVan;
private _suv = BIS_convoySUV;

private _defender1 = BIS_convoyDefender1;
private _defender2 = BIS_convoyDefender2;
// private _defender3 = BIS_convoyDefender3;
private _defender4 = BIS_convoyDefender4;
private _defender5 = BIS_convoyDefender5;
private _defender6 = BIS_convoyDefender6;
private _defender7 = BIS_convoyDefender7;
private _defender8 = BIS_convoyDefender8;
private _defender9 = BIS_convoyDefender9;
// private _defender10 = BIS_convoyDefender10;
private _defender11 = BIS_convoyDefender11;
// private _defender12 = BIS_convoyDefender12;
private _defender13 = BIS_convoyDefender13;

_convoyUnits = [

_defender1, 
_defender2,
// _defender3,
_defender4,
_defender5,
_defender6,
_defender7,
_defender8,
_defender9,
// _defender10,
_defender11,
// _defender12,
_defender13

];

{

	_x setUnloadInCombat [true, true];

} forEach [_offroad, _van, _suv];

// Stop Convoy

{

	_x stop true;
	_x lock true;

} forEach 

[

	_offroad,
	_van,
	_suv

];

sleep 1;

// Disembark Passengers

unassignVehicle _defender2;
_defender2 leaveVehicle vehicle _defender2;

unassignVehicle _defender8;
_defender8 leaveVehicle vehicle _defender8;

sleep 0.5;

/*

if (alive _defender12) then {

	_van animateDoor ['Door_2_source',1]; 
	
};

*/

sleep 0.5;

/*

unassignVehicle _defender12;
_defender12 leaveVehicle vehicle _defender12;

*/

if (alive _defender5) then {

	_defender5 action ["useWeapon", _suv, driver _suv, 0];

};

sleep 0.5;

unassignVehicle _defender5;
_defender5 leaveVehicle vehicle _defender5;

/*

unassignVehicle _defender3;
_defender3 leaveVehicle vehicle _defender3;

unassignVehicle _defender10;
_defender10 leaveVehicle vehicle _defender10;

*/

sleep 0.5;

unassignVehicle _defender4;
_defender4 leaveVehicle vehicle _defender4;

if (alive _defender6) then {

	_van animateDoor ['Door_1_source',1]; 
	
};

sleep 0.5; 

unassignVehicle _defender6;
_defender6 leaveVehicle vehicle _defender6;

unassignVehicle _defender1;
_defender1 leaveVehicle vehicle _defender1;

sleep 0.5; 

unassignVehicle _defender5;
_defender5 leaveVehicle vehicle _defender5;

BIS_convoyVan animateDoor ['Door_4_source',1]; 

sleep 1;

unassignVehicle _defender9;
_defender9 leaveVehicle vehicle _defender9;

sleep 0.5;

unassignVehicle _defender11;
_defender11 leaveVehicle vehicle _defender11;

sleep 1;

if (alive _defender7) then {

	_van animateDoor ['Door_3_source',1]; 
	
};

unassignVehicle _defender7;
_defender7 leaveVehicle vehicle _defender7;

{

	_x enableAI "ALL";
	_x setCombatMode "RED";
	_x setBehaviour "AWARE";
	_x move (player modelToWorld [0,10,0]);

} forEach _convoyUnits;

