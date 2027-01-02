/*------------------------------------------------------------------------------------------
Function: EP_fnc_collectUnits

Description:
	Collects a deduplicated array of objects/units from one or more mixed sources
	(Eden Editor layer name, Group, Object, or nested Arrays of sources).

Parameters:
	1. Source(s) to collect units from: <STRING>, <GROUP>, <OBJECT>, or <ARRAY>

Returns:
	<ARRAY of OBJECTs> : Collected non-null, deduplicated units/objects

Example:
	// Get units from an Eden Editor layer
	"Layer_Name" call EP_fnc_collectUnits;

	// Get units from a group
	EP_Alpha call EP_fnc_collectUnits;

	// Get units from an array of units
	[EP_Unit_1, EP_Unit_2] call EP_fnc_collectUnits;

	// Get units from a single unit
	EP_Unit call EP_fnc_collectUnits;

	// Combine multiple mixed sources
	[["Layer_Name", EP_Alpha, EP_Unit_1]] call EP_fnc_collectUnits;

Author:
	EP
------------------------------------------------------------------------------------------*/
if (isNil "_this") exitWith { [] };

// Normalize single parameter into an array
private _sources = if (_this isEqualType []) then { _this } else { [_this] };

private _units = [];
{
	switch (true) do {
		case (_x isEqualType ""): {
			private _layerEntities = getMissionLayerEntities _x;
			if (count _layerEntities > 0) then {
				_units append (_layerEntities # 0);
			} else {
				systemChat format ["[LOG] %1(%2): EP_fnc_collectUnits: Layer '%3' not found or empty!", __FILE__, __LINE__, _x];
			};
		};
		case (_x isEqualType grpNull): {
			if !(isNull _x) then {
				_units append (units _x);
			};
		};
		case (_x isEqualType []): {
			_units append (_x call EP_fnc_collectUnits);
		};
		case (_x isEqualType objNull): {
			if !(isNull _x) then {
				_units pushBack _x;
				// Also include crew if a manned vehicle object was passed directly
				if (!(_x isKindOf "CAManBase") && {count (crew _x) > 0}) then {
					_units append (crew _x);
				};
			};
		};
		default {
			systemChat format ["[LOG] %1(%2): EP_fnc_collectUnits: Wrong parameter type (%3)!", __FILE__, __LINE__, typeName _x];
		};
	};
} forEach _sources;

// Remove null references and duplicates while preserving order
_units = _units select { !isNull _x };
_units = _units arrayIntersect _units;

_units
