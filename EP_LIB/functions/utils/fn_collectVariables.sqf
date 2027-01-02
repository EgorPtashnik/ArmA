/*------------------------------------------------------------------------------------------
Function: EP_fnc_collectVariables

Description:
	Collects values of sequentially numbered global variables by their prefix
	(e.g., "EP_Car_1", "EP_Car_2", ... "EP_Car_n").
	Supports single or multiple prefixes and optional reversed order.

Parameters:
	1. Variable prefix(es): <STRING> or <ARRAY of STRINGs>

Optional:
	2. (false) Return reversed array: <BOOL>

Returns:
	<ARRAY> : Collected non-nil, non-null variable values

Example:
	// Get EP_Car_1, EP_Car_2, ... EP_Car_n
	"EP_Car" call EP_fnc_collectVariables;

	// Get EP_Car_1, EP_Car_2, ... EP_Car_n (Reversed order)
	["EP_Car", true] call EP_fnc_collectVariables;

	// Get multiple prefixes combined
	[["EP_Car", "EP_Truck"], false] call EP_fnc_collectVariables;

Author:
	EP
------------------------------------------------------------------------------------------*/
if (isNil "_this") exitWith { [] };

// Support direct string call ("EP_Car" call EP_fnc_collectVariables)
private _args = if (_this isEqualType []) then { _this } else { [_this] };

_args params [
	["_varPrefixes", [], ["", []]],
	["_reversed", false, [true]]
];

if (_varPrefixes isEqualType "") then {
	_varPrefixes = [_varPrefixes];
};

if !(_varPrefixes isEqualType [] && {count _varPrefixes > 0}) exitWith {
	systemChat format ["[LOG] %1(%2): EP_fnc_collectVariables: Cannot get variables! Parameter must be <STRING> or [<STRING>...]!", __FILE__, __LINE__];
	[]
};

// Collect variables
private _array = [];
{
	private _prefix = _x;
	if !(_prefix isEqualType "") then { continue };

	for "_i" from 1 to 128 do {
		private _varName = format ["%1_%2", _prefix, _i];
		private _varValue = missionNamespace getVariable _varName;

		if (isNil "_varValue") exitWith {};

		// Filter out null objects/groups while allowing primitive types (numbers, strings, arrays, bools)
		private _isValid = if (_varValue isEqualTypeAny [objNull, grpNull, controlNull, displayNull, taskNull, locationNull, scriptNull]) then {
			!isNull _varValue
		} else {
			true
		};

		if (_isValid) then {
			_array pushBack _varValue;
		};
	};
} forEach _varPrefixes;

if (_reversed) then {
	reverse _array;
};

_array
