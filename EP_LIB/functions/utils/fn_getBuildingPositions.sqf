/* ----------------------------------------------------------------------------
Function: EP_fnc_getBuildingPositions

Description:
	Returns available positions inside a building (in AGL format), combining built-in
	building positions with nearby CBA custom building positions (`CBA_buildingPos`)
	that fall within the building's 3D bounding box.

Parameters:
	1. The building to get positions from: <OBJECT>

Optional:
	2. (false) Return only CBA custom positions: <BOOL>
	3. (-1) Maximum positions count to return (-1 for no limit): <NUMBER>

Returns:
	<ARRAY of POSITIONs> : Available building positions (AGL)

Example:
	[nearestBuilding player] call EP_fnc_getBuildingPositions;

	[nearestBuilding player, false, 6] call EP_fnc_getBuildingPositions;

Author:
	EP
---------------------------------------------------------------------------- */
params [
	["_building", objNull, [objNull]],
	["_customPositionsOnly", false, [true]],
	["_max", -1, [0]]
];

if (isNull _building) exitWith { [] };

private _availablePositions = [];

if !(_customPositionsOnly) then {
	_availablePositions = _building buildingPos -1;
};

// Get 3D model-space bounding box bounds
(0 boundingBoxReal _building) params ["_pos1", "_pos2", "_diameter"];
_pos1 params ["_x1", "_y1", "_z1"];
_pos2 params ["_x2", "_y2", "_z2"];

private _minX = _x1 min _x2;
private _maxX = _x1 max _x2;
private _minY = _y1 min _y2;
private _maxY = _y1 max _y2;
private _minZ = _z1 min _z2;
private _maxZ = _z1 max _z2;

// Collect CBA custom positions inside the building's 3D bounding box
private _customObjects = nearestObjects [_building, ["CBA_buildingPos"], _diameter, true];
{
	private _posAGL = ASLToAGL (getPosASL _x);
	private _rel = _building worldToModel _posAGL;
	_rel params ["_rx", "_ry", "_rz"];

	if (
		_rx >= _minX && {_rx <= _maxX} &&
		{_ry >= _minY && {_ry <= _maxY}} &&
		{_rz >= _minZ && {_rz <= _maxZ}}
	) then {
		_availablePositions pushBack _posAGL;
	};
} forEach _customObjects;

if (_max >= 0) then {
	_availablePositions resize (_max min (count _availablePositions));
};

_availablePositions
