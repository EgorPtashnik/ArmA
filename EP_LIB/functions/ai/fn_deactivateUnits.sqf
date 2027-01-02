/*------------------------------------------------------------------------------------------
Function: EP_fnc_deactivateUnits

Description:
	Hides units (and their occupied vehicles), disables simulation, blocks damage,
	and sets captive status to true (inverse of EP_fnc_activateUnits).

Parameters:
	1. Source(s) to collect units from: <STRING>, <GROUP>, <OBJECT>, or <ARRAY>

Returns:
	<ARRAY of OBJECTs> : Deactivated units

Example:
	// Deactivate Eden Editor layer
	"EP_Layer" call EP_fnc_deactivateUnits;

	// Deactivate group
	EP_Alpha call EP_fnc_deactivateUnits;

	// Deactivate multiple sources
	[["EP_Layer", EP_Alpha, unit1]] call EP_fnc_deactivateUnits;

Author:
	EP
------------------------------------------------------------------------------------------*/
private _units = _this call EP_fnc_collectUnits;

if (isNil "_units" || {!(_units isEqualType [])}) exitWith { [] };

private _deactivatedVehicles = [];

{
	if (isNull _x) then { continue };

	// Deactivate the unit itself
	_x hideObject true;
	_x enableSimulation false;
	_x allowDamage false;
	_x setCaptive true;

	// If unit is inside a vehicle, deactivate the vehicle once as well
	private _veh = vehicle _x;
	if (_veh != _x && {!(_veh in _deactivatedVehicles)}) then {
		_veh hideObject true;
		_veh enableSimulation false;
		_veh allowDamage false;
		_veh setCaptive true;
		_deactivatedVehicles pushBack _veh;
	};
} forEach _units;

_units
