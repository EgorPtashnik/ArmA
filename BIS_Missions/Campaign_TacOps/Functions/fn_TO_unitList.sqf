/*
	Author: Martin Hajek

	Description:
	Returns array of objects from various collections of data. Groups, mission layers, multiple arrays of objects, group, layers (via recursion) etc.

	Parameters:
		_array: Source data of units

	Returns:
		Array of objects
*/

//private _array = param [0,objNull,[objNull,grpNull,"",[]]];
private _array = _this;

// Make sure array is passed down
if (typeName _array != "ARRAY") then {
	_array = [_array];
};

private _unitList = [];
{
	switch (typeName _x) do {
		case "ARRAY": {
			{
				if (typeName _x == "OBJECT") then {
					_unitList pushBackUnique _x;
				} else {
					private _unitArray = [_x] call BIS_fnc_TO_unitList;
					{
						_unitList pushBackUnique _x;
					} forEach _unitArray;
				};
			} forEach _x;
		};
		case "GROUP": {
			{
				_unitList pushBackUnique _x;
			} forEach units _x;
		};
		case "OBJECT": {
			_unitList pushBackUnique _x;
		};
		// Mission layer
		case "STRING": {
			private _layerObjects = (getMissionLayerEntities _x) select 0;
			if (!isNil "_layerObjects") then {
				{
					_unitList pushBackUnique _x;
				} forEach _layerObjects;
			} else {
				["%1 is not valid layer name", _x] call BIS_fnc_error;
			};
		};
		default {
			["Wrong type in unit list for conversion"] call BIS_fnc_error;
		};
	};
} forEach _array;

_unitList
