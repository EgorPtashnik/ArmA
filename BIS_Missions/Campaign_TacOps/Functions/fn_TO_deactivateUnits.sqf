/*
	Author: Martin Hajek

	Description:
	Turns off simulation and hides requested units.

	Parameters:
		_units: collection of units, groups, mission layer names

	Returns:
		Nothing
*/

private _units = _this call BIS_fnc_TO_unitList;
{
	_x enableSimulationGlobal false;
	_x hideObjectGlobal true;
	_x allowDamage false;
} forEach _units;
