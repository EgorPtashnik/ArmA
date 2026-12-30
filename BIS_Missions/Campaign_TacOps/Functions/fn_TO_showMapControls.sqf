scriptname "BIS_fnc_showMapControls";
/*
	Author: Zozo, modified by Riccardo Argiolas

	Description:
	Hides or shows map controls in the top bar of the map display

 	Parameters:
 	Select 0 - BOOL: whether we should show the controls or hide them (show = true).
	Select 1 - NUMBER: duration of animation played when showing controls.

	Returns:
	none
*/

params
[
	[ "_show", 				false, 	[false] ],
	[ "_transitionSpeed", 	0.5, 	[0]		]
];

disableSerialization;

if(!_show) then
{
	private _diaryControl =
	[
		(findDisplay 12 displayCtrl 1001),
		(findDisplay 12 displayCtrl 1021)
	];
	private _topBarControl =
	[
		(findDisplay 12 displayCtrl 1102),
		(findDisplay 12 displayCtrl 2302),
		(findDisplay 12 displayCtrl 1090),
		(findDisplay 12 displayCtrl 1091),
		(findDisplay 12 displayCtrl 1201)
	];


	private _diaryPos = [];

	{
		_diaryPos pushBack ctrlPosition _x;
		_x ctrlSetPosition [safeZoneX - 0.5, (ctrlPosition _x select 1) ];
		_x ctrlCommit 0;
	} forEach _diaryControl;

	private _topBarPos = [];
	{
		_topBarPos pushBack ctrlPosition _x;
		_x ctrlSetPosition [ (ctrlPosition _x select 0), safeZoneY - 0.5 ];
		_x ctrlCommit 0;
	} forEach _topBarControl;

	missionNamespace setVariable ["BIS_diaryControl", _diaryControl];
	missionNamespace setVariable ["BIS_topBarControl", _topBarControl];
	missionNamespace setVariable ["BIS_diaryPos", _diaryPos];
	missionNamespace setVariable ["BIS_topBarPos", _topBarPos];
}
else
{
	{
		_x ctrlSetPosition ((missionNamespace getVariable "BIS_diaryPos") select _forEachIndex);
		_x ctrlCommit _transitionSpeed;
	} forEach (missionNamespace getVariable ["BIS_diaryControl", []]);

	{
		_x ctrlSetPosition ((missionNamespace getVariable "BIS_topBarPos") select _forEachIndex);
		_x ctrlCommit _transitionSpeed;
	} forEach (missionNamespace getVariable ["BIS_topBarControl", []]);
};