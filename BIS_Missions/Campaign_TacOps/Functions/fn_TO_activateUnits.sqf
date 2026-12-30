/*
	Author: Martin Hajek

	Description:
	Turns on simulation and unhides requested units.

	Parameters:
		_units: collection of units, groups, mission layer names

	Returns:
		Nothing
*/

private _units = _this call BIS_fnc_TO_unitList;
{
	_x enableSimulationGlobal true;
	_x hideObjectGlobal false;
	_x allowDamage true;
} forEach _units;