// TO LOCALIZE

case "BIS_tskRV": {
	if (_taskState == "") then {

		[_taskID, "MOVE"] call bis_fnc_taskSetType;


		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Showcase_Future_Move_Desc",
				localize "STR_A3_Showcase_Future_Move_Title",
				localize "STR_A3_Showcase_Future_Move_Marker"
			],
			getMarkerPos "BIS_mrk_PointCharlie",
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskSecure": {
	if (_taskState == "") then {

		[_taskID, "DEFEND"] call bis_fnc_taskSetType;


		[
			BIS_player,
			_taskID,
			[
				"",
				localize "STR_A3_Showcase_Future_Sofia_Title",
				""
			],
			getMarkerPos "BIS_mrk_Sofia",
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskSniper": {
	if (_taskState == "") then {

		[_taskID, "KILL"] call bis_fnc_taskSetType;


		[
			BIS_player,
			[_taskID, "BIS_tskSecure"],
			[
				localize "STR_A3_Showcase_Future_Sniper_Desc",
				localize "STR_A3_Showcase_Future_Sniper_Title",
				""
			],
			nil,
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskMarkPos": {
	if (_taskState == "") then {

		[_taskID, "MAP"] call bis_fnc_taskSetType;


		[
			BIS_player,
			[_taskID, "BIS_tskSecure"],
			[
				localize "STR_A3_Showcase_Future_Map_Desc",
				localize "STR_A3_Showcase_Future_Map_Title",
				""
			],
			nil,
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskUGV": {
	if (_taskState == "") then {

		[_taskID, "DESTROY"] call bis_fnc_taskSetType;


		[
			BIS_player,
			[_taskID, "BIS_tskSecure"],
			[
				localize "STR_A3_Showcase_Future_UGV_Desc",
				localize "STR_A3_Showcase_Future_UGV_Title",
				localize "STR_A3_Showcase_Future_UGV_Marker"
			],
			getMarkerPos "BIS_mrk_ugv",
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskInvestigate": {
	if (_taskState == "") then {

		[_taskID, "SEARCH"] call bis_fnc_taskSetType;


		[
			BIS_player,
			[_taskID, "BIS_tskSecure"],
			[
				localize "STR_A3_Showcase_Future_Investigate_Desc",
				localize "STR_A3_Showcase_Future_Investigate_Title",
				""
			],
			nil,
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskMove": {
	if (_taskState == "") then {

		[_taskID, "GETIN"] call bis_fnc_taskSetType;


		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Showcase_Future_Helicopter_Desc",
				localize "STR_A3_Showcase_Future_Helicopter_Title",
				localize "STR_A3_Showcase_Future_Helicopter_Marker"
			],
			getMarkerPos "BIS_mrk_elz",
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskConvoy": {
	if (_taskState == "") then {

		[_taskID, "ATTACK"] call bis_fnc_taskSetType;


		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Showcase_Future_Ambush_Desc",
				localize "STR_A3_Showcase_Future_Ambush_Title",
				localize "STR_A3_Showcase_Future_Ambush_Marker"
			],
			getMarkerPos "BIS_mrk_road",
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskCamp": {
	if (_taskState == "") then {

		[_taskID, "ATTACK"] call bis_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Showcase_Future_Hostage_Desc",
				localize "STR_A3_Showcase_Future_Hostage_Title",
				localize "STR_A3_Showcase_Future_Hostage_Marker"
			],
			getMarkerPos "BIS_mrk_enemyCamp",
			"CREATED"
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskArtwork": {
	if (_taskState == "") then {

		[_taskID, "SEARCH"] call bis_fnc_taskSetType;


		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Showcase_Future_Painting_Desc",
				localize "STR_A3_Showcase_Future_Painting_Title",
				localize "STR_A3_Showcase_Future_Painting_Marker"
			],
			[BIS_convoyVan, true],
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};

case "BIS_tskEscape": {
	if (_taskState == "") then {

		[_taskID, "MOVE"] call bis_fnc_taskSetType;


		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Showcase_Future_Escapers_Desc",
				localize "STR_A3_Showcase_Future_Escapers_Title",
				localize "STR_A3_Showcase_Future_Escapers_Marker"
			],
			getMarkerPos "BIS_mrk_jetty",
			TRUE
		] call BIS_fnc_taskCreate
	} else {
		if (_this == "Current") then {_taskID call BIS_fnc_taskSetCurrent} else {[_taskID, _this] call BIS_fnc_taskSetState}
	}
};