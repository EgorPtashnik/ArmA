/*------------------------------------------------------------------------------------------
Function: EP_fnc_activateUnits

Description:
	Unhides units (and their occupied vehicles), enables simulation, restores damage,
	and clears captive status.

Parameters:
	1. Source(s) to collect units from: <STRING>, <GROUP>, <OBJECT>, or <ARRAY>

Returns:
	<ARRAY of OBJECTs> : Activated units

Example:
	// Activate Eden Editor layer
	"EP_Layer" call EP_fnc_activateUnits;

	// Activate group
	EP_Alpha call EP_fnc_activateUnits;

	// Activate multiple sources
	[["EP_Layer", EP_Alpha, unit1]] call EP_fnc_activateUnits;

Author:
	EP
------------------------------------------------------------------------------------------*/
private _units = _this call EP_fnc_collectUnits;

if (isNil "_units" || {!(_units isEqualType [])}) exitWith { [] };

private _activatedVehicles = [];

{
	if (isNull _x) then { continue };

	// Activate the unit itself
	_x hideObject false;
	_x enableSimulation true;
	_x allowDamage true;
	_x setCaptive false;

	// If unit is inside a vehicle, activate the vehicle once as well
	private _veh = vehicle _x;
	if (_veh != _x && {!(_veh in _activatedVehicles)}) then {
		_veh hideObject false;
		_veh enableSimulation true;
		_veh allowDamage true;
		_veh setCaptive false;
		_activatedVehicles pushBack _veh;
	};
} forEach _units;

_units
