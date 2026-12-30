private _markers = ["mrk_phoenix_1","mrk_phoenix_2","mrk_phoenix_3","mrk_phoenix_4","mrk_phoenix_5","mrk_phoenix_6","mrk_phoenix_7","mrk_phoenix_8","mrk_phoenix_9","mrk_phoenix_10","mrk_phoenix"];
private _markerRadius = 60;

private _setMarkerColor = {
	params ["_marker"];
	private _pos = getMarkerPos _marker;

	// check nearEntities
	private _nearEntities = _pos nearEntities 30;
	private _nFriendlies = {side _x == WEST} count _nearEntities;
	private _nEnemies = {side _x == EAST || side _x == RESISTANCE} count _nearEntities;

	//debugLog str [count _nearEntities, _nFriendlies, _nEnemies];

	private _resultColor = "colorBlack";
	if (_nFriendlies > 0 && _nEnemies == 0) then {
		_resultColor = "colorBlufor";
	};
	if (_nEnemies > 0 && _nFriendlies == 0) then {
		_resultColor = "colorIndependent";
	};
	if (_nEnemies > 0 && _nFriendlies > 0) then {
		_resultColor = "ColorOrange";
	};

	_marker setMarkerColor _resultColor;
};

while {true} do {
	{
		sleep 0.2;
		[_x] call _setMarkerColor;
	} forEach _markers;
};