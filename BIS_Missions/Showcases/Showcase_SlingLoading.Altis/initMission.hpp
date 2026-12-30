{_x allowFleeing 0} forEach allUnits;
{_x unlinkItem "NVgoggles"} forEach allUnits;
{_x unlinkItem "NVgoggles_indep"} forEach allUnits;
{_x unlinkItem "NVgoggles_opfor"} forEach allUnits;

//Title card
["\a3\Missions_F_Heli\video\SlingLoading.ogv","STR_A3_Showcase_SlingLoading_titlecard"] spawn BIS_fnc_titlecard;
waitUntil { !isNil { BIS_fnc_titlecard_finished } };


// Start establishing shot

	private ["_colorWest", "_colorEast"];
	_colorWest = WEST call BIS_fnc_sideColor;
	_colorEast = EAST call BIS_fnc_sideColor;
	{_x set [3, 0.33]} forEach [_colorWest, _colorEast];

[
	[12487.2,15194.2,0],					// Target position
	localize "STR_A3_Showcase_SlingLoading_SITREP_text",	// SITREP text
	250,							// 250m altitude
	100,							// 100m radius
	0,							// 0 degrees viewing angle
	1,							// Clockwise movement
	
	[]

] spawn BIS_fnc_establishingShot;



