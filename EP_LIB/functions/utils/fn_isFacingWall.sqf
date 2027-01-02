/* ----------------------------------------------------------------------------
Function: EP_fnc_isFacingWall

Description:
	Checks if an object is facing a wall or solid structure within a given direction,
	distance, and vertical height offset.

Parameters:
	1. Unit or object to check: <OBJECT>
	2. Direction to check (0–360): <NUMBER>

Optional:
	3. (15) Detection distance in meters: <NUMBER>
	4. (0) Vertical height offset in meters from eye/origin level: <NUMBER>

Returns:
	<BOOL> : TRUE if facing a wall or structure, FALSE otherwise.

Example:
	[EP_Unit, getDir EP_Unit] call EP_fnc_isFacingWall;

	[EP_Unit, getDir EP_Unit, 10, 0.5] call EP_fnc_isFacingWall;

Author:
	EP
---------------------------------------------------------------------------- */
params [
	["_object", objNull, [objNull]],
	["_dir", 0, [0]],
	["_dis", 15, [0]],
	["_height", 0, [0]]
];

if (isNull _object) exitWith { false };

private _posASL = if (_object isKindOf "CAManBase") then { eyePos _object } else { getPosASL _object };
private _endPosASL = _posASL getPos [_dis, _dir];
_endPosASL set [2, (_posASL # 2) + _height];

// Check both editor-placed objects and baked terrain/map walls
private _surfaces = lineIntersectsSurfaces [_posASL, _endPosASL, _object, vehicle _object, true, 1, "GEOM", "FIRE"];
if (count _surfaces == 0) exitWith { false };

private _hitObj = (_surfaces # 0) # 2;

// True if hit a baked map wall (objNull with surface hit) or a building/bunker/wall object
isNull _hitObj || {_hitObj isKindOf "HouseBase" || {_hitObj isKindOf "Wall_F" || {_hitObj isKindOf "BagBunker_base_F"}}}
