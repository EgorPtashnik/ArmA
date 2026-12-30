case "BIS_tskGetIn": {
	if (_taskState == "") then {

		[_taskID,"getin"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Showcase_SlingLoading_BIS_tskGetIn_description",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskGetIn_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskGetIn_WP"
			],
			getPos BIS_Heli,
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskAmmoLoad": {
	if (_taskState == "") then {

		[_taskID,"Container"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				format [localize "STR_A3_Showcase_SlingLoading_BIS_tskAmmoLoad_description", "</marker>", "<marker name = 'BIS_mrkAmmo_Take'>"],
				localize "STR_A3_Showcase_SlingLoading_BIS_tskAmmoLoad_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskAmmoLoad_WP"
			],
			[BIS_Ammo,true],
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskAmmoDrop": {
	if (_taskState == "") then {

		[_taskID,"move"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				format [localize "STR_A3_Showcase_SlingLoading_BIS_tskAmmoDrop_description", "</marker>", "<marker name = 'BIS_mrkAmmo_Drop'>"],
				localize "STR_A3_Showcase_SlingLoading_BIS_tskAmmoDrop_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskAmmoDrop_WP"
			],
			(getMarkerPos "BIS_mrkAmmo_Drop"),
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskStriderLoad": {
	if (_taskState == "") then {

		[_taskID,"container"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				format [localize "STR_A3_Showcase_SlingLoading_BIS_tskStriderLoad_description", "</marker>", "<marker name = 'BIS_mrkStrider_Take'>"],
				localize "STR_A3_Showcase_SlingLoading_BIS_tskStriderLoad_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskStriderLoad_WP"
			],
			[BIS_Strider,true],
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskStriderDrop": {
	if (_taskState == "") then {

		[_taskID,"move"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				format [localize "STR_A3_Showcase_SlingLoading_BIS_tskStriderDrop_description", "</marker>", "<marker name = 'BIS_mrkStrider_Drop'>"],
				localize "STR_A3_Showcase_SlingLoading_BIS_tskStriderDrop_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskStriderDrop_WP"
			],
			(getMarkerPos "BIS_mrkStrider_Drop"),
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskReinforcementsLoad": {
	if (_taskState == "") then {

		[_taskID,"getin"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				format [localize "STR_A3_Showcase_SlingLoading_BIS_tskReinforcementsLoad_description", "</marker>", "<marker name = 'BIS_mrkInfantry'>"],
				localize "STR_A3_Showcase_SlingLoading_BIS_tskReinforcementsLoad_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskReinforcementsLoad_WP"
			],
			(getMarkerPos "BIS_mrkInfantry"),
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskReinforcementsDrop": {
	if (_taskState == "") then {

		[_taskID,"getout"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				format [localize "STR_A3_Showcase_SlingLoading_BIS_tskReinforcementsDrop_description", "</marker>", "<marker name = 'BIS_mrkBase'>"],
				localize "STR_A3_Showcase_SlingLoading_BIS_tskReinforcementsDrop_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskReinforcementsDrop_WP"
			],
			(getMarkerPos "BIS_mrkBase"),
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskRTB": {
	if (_taskState == "") then {

		[_taskID,"land"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				format [localize "STR_A3_Showcase_SlingLoading_BIS_tskRTB_description", "</marker>", "<marker name = 'BIS_mrkStart'>"],
				localize "STR_A3_Showcase_SlingLoading_BIS_tskRTB_title",
				localize "STR_A3_Showcase_SlingLoading_BIS_tskRTB_WP"
			],
			(getMarkerPos "BIS_mrkStart"),
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};
