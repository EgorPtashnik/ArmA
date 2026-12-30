//--- Save user markers
{
	BIS_userMarkers pushback [
		_x,
		markerpos _x,
		markertype _x,
		markercolor _x,
		markertext _x
	];
} foreach (allmapmarkers select {_x find "_USER" >= 0 && markertype _x != ""});