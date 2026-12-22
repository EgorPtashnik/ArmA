/**
	Show units and enable simulation

	// Activate layer
	"EP_Layer" call EP_fnc_activateUnits;

	// Activate group
	EP_Alpha call EP_fnc_activateUnits;

	PARAMETERS:
	_source		: STRING/GROUP/ARRAY<OBJECT>/OBJECT or ARRAY - from which source/sources to get the units array from

	RETURNS:
	ARRAY<VAR> - Array of units 
*/

private _units = _this call EP_fnc_collectUnits;

private "_veh";
{
	_veh = vehicle _x;
	_veh hideObject true; _veh enableSimulation false; _veh allowDamage false; _veh setCaptive true
} forEach _units;

_units
