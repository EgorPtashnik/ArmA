/* ----------------------------------------------------------------------------
Function: EP_fnc_setInsidePosition

Description:
	Positions an AI unit inside a nearby building (if not already inside), sets stance
	to standing indoors or kneeling on an exposed roof, and orients the unit to watch
	outward through a window or clear opening.

Parameters:
	1. Unit to position: <OBJECT>

Optional:
	2. (50) Search radius for nearby buildings in meters: <NUMBER>
	3. (true) Move unit to a random available building position if outside: <BOOL>

Returns:
	<BOOL> : TRUE if positioned successfully, FALSE if no valid building/position found

Example:
	EP_Unit call EP_fnc_setInsidePosition;

	[EP_Unit, 30, false] call EP_fnc_setInsidePosition;

Author:
	EP
---------------------------------------------------------------------------- */
params [
	["_unit", objNull, [objNull]],
	["_searchRadius", 50, [0]],
	["_moveIntoBuilding", true, [true]]
];

if (isNull _unit || {!alive _unit}) exitWith { false };

private _nearBuildings = nearestObjects [_unit, ["BagBunker_base_F", "HouseBase"], _searchRadius];
if (count _nearBuildings == 0) exitWith { false };

private _targetBuilding = _nearBuildings # 0;
private _inside = [_unit, 0, 0, 25] call EP_fnc_isFacingWall;

// If unit is outside and moving is enabled, place at a random building position
if (!_inside && {_moveIntoBuilding}) then {
	private _positions = if (!isNil "EP_fnc_getBuildingPositions") then {
		[_targetBuilding] call EP_fnc_getBuildingPositions
	} else {
		_targetBuilding buildingPos -1
	};

	// Filter out spots already occupied by another soldier
	_positions = _positions select { count (_x nearEntities ["CAManBase", 1.2]) == 0 };

	if (count _positions > 0) then {
		_unit setPosATL (selectRandom _positions);
		_inside = [_unit, 0, 0, 25] call EP_fnc_isFacingWall;
	};
};

// Re-check roof overhead: stand if covered, kneel if on an open roof/balcony
if !(_inside) then {
	_unit setUnitPos "MIDDLE";
} else {
	_unit setUnitPos "UP";
};

// Default to facing outward away from the building's center (world compass bearing)
private _dirToBuilding = _unit getDir _targetBuilding;
private _unitDir = (_dirToBuilding + 180) mod 360;
private _isFacingWall = [_unit, _unitDir] call EP_fnc_isFacingWall;

if (_isFacingWall) then {
	// Sweep left and right from outward direction to find the nearest window/opening
	for "_offset" from 5 to 175 step 5 do {
		private _dirRight = (_unitDir + _offset) mod 360;
		if !([_unit, _dirRight] call EP_fnc_isFacingWall) exitWith {
			_unitDir = _dirRight;
			_isFacingWall = false;
		};

		private _dirLeft = (_unitDir - _offset + 360) mod 360;
		if !([_unit, _dirLeft] call EP_fnc_isFacingWall) exitWith {
			_unitDir = _dirLeft;
			_isFacingWall = false;
		};
	};

	// If completely boxed in by walls, face inward toward the building center/doorway
	if (_isFacingWall) then {
		_unitDir = _dirToBuilding;
	};
};

_unit setDir _unitDir;
_unit doWatch (_unit getPos [20, _unitDir]);

true
