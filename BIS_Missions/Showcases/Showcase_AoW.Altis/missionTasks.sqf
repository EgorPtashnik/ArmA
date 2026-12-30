case "BIS_tskExplore":
{
	if (_taskState == "") then
	{
		[_taskID,"search"] call bis_fnc_taskSetType;
		[
			player,
			_taskID,
			[
				localize "STR_A3_Showcase_AoW_Explore_Desc",
				localize "STR_A3_Showcase_AoW_Explore_Title",
				""
			],
			nil,
			false
		] call BIS_fnc_taskCreate;
	}
	else
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};