/**
	Get array of units from different sources (group, layer, etc.).
	Can be called with several sources to get one array for all units within

	// Get units array from layer
	"Layer_Name" call EP_fnc_collectUnits;

	// Get units array from group
	EP_Alpha call EP_fnc_collectUnits;

	// Get units array from array
	[EP_Unit_1, EP_Unit_2] call EP_fnc_collectUnits;

	// Get units from unit
	EP_Unit call EP_fnc_collectUnits;

	PARAMETERS:
	_source/s	: STRING/GROUP/ARRAY<OBJECT>/OBJECT or ARRAY - from which source/sources to get the units array from

	RETURNS:
	ARRAY<OBJECT> - Array of units
*/

// If called without params array then convert to array
if !(_this isEqualType []) then {_this = [_this]};

// Collect units
private _units = [];
{
	switch true do {
		case (_x isEqualType "")        : {_units append (getMissionLayerEntities _x # 0)};
		case (_x isEqualType grpNull)   : {_units append (units _x)};
		case (_x isEqualType [])        : {_units append _x};
		case (_x isEqualType objNull)   : {_units append [_x]};
		default {systemChat format ["[LOG] %1", "EP_fnc_collectUnits: Cannot get units! Wrong parameter type!"]}
	};
} forEach _this;

_units