/*------------------------------------------------------------------------------------------
Function: EP_fnc_collectMarkers

Description:
	Collects sequentially numbered markers by their prefix (e.g. "mrk_Pos_1", "mrk_Pos_2", "mrk_Pos_3").
	Can return marker positions instead of marker names.
	Can return a reversed array.

Parameters:
	1. Marker prefixes: <STRING> or <ARRAY of STRINGs>

Optional:
	2. (false) Return reversed array: <BOOL>
	3. (false) Return marker positions: <BOOL>

Returns:
	<ARRAY of STRINGs or POSITIONs> : Collected marker names or 3D positions

Example:
	"mrk_Pos" call EP_fnc_collectMarkers;

	[["mrk_Camp01Pos", "mrk_Camp02Pos"]] call EP_fnc_collectMarkers;

	[["mrk_Camp01Pos", "mrk_Camp02Pos"], true, true] call EP_fnc_collectMarkers;

Author:
	EP
------------------------------------------------------------------------------------------*/
params [
	["_markersPrefixes", [], ["", []]],
	["_reversed", false, [true]],
	["_markersPositions", false, [true]]
];

if (_markersPrefixes isEqualType "") then {
	_markersPrefixes = [_markersPrefixes];
};

if !(_markersPrefixes isEqualType [] && {count _markersPrefixes > 0}) exitWith {
	systemChat format ["[LOG] %1(%2): %3", __FILE__, __LINE__, "EP_fnc_collectMarkers: Cannot get markers! Parameter must be <STRING> or [<STRING>...]!"];
	[]
};

// Collect data
private _array = [];
{
	private _mrkPrefix = _x;
	if !(_mrkPrefix isEqualType "") then { continue };

	for "_i" from 1 to 128 do {
		private _mrkName = format ["%1_%2", _mrkPrefix, _i];

		// Stop sequence if marker does not exist (works for both icon and area markers)
		if (markerShape _mrkName == "" && {getMarkerType _mrkName == ""}) exitWith {};

		if (_markersPositions) then {
			_array pushBack (markerPos _mrkName);
		} else {
			_array pushBack _mrkName;
		};
	};
} forEach _markersPrefixes;

if (_reversed) then {
	reverse _array;
};

_array
