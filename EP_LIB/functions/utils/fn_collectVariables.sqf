/**
	Get all variable values by their prefix

	// Get EP_Car_1, EP_Car_2, ... EP_Car_n
	["EP_Car", false] call EP_fnc_collectVariables;

	// Get EP_Car_1, EP_Car_2, ... EP_Car_n (Reversed order)
	["EP_Car", true] call EP_fnc_collectVariables;

	PARAMETERS:
	_varPrefixes	: STRING 		- prefix of variables (e.g. EP_Car will return EP_Car_1, EP_Car_2 ... EP_Car_n)
	_reversed		: BOOL (true) 	- return in reversed order

	RETURNS:
	ARRAY<VAR> - Array of variable values 
*/

params [
	"_varPrefixes",
	["_reversed", false]
];

// If called without params array then convert to array
if (_this isEqualType "") then {
	_this = [_this];
};

// Collect variables
private _array = [];
{
	for "_i" from 1 to 128 do {
		private _varName = format["%1_%2", _x, _i];
		private _varValue = missionNamespace getVariable _varName;

		if (isNil "_varValue") exitWith {};

		if (_reversed) then {
			_array pushBack _varValue;
		} else {
			_array append [_varValue];
		};
	};
} forEach _this;

// Return array of not null variables
(_array select {!isNull _x})
