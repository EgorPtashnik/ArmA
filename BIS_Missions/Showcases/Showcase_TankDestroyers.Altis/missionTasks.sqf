// 1# task get into the Rhino
case "BIS_getIntoRhino" : {
	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_getIntoRhino_desc",
					"<marker name = 'BIS_RhinoTaskPoz'>", //%1
					"</marker>" //%2
					],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_getIntoRhino_title"
			],
			getMarkerPos "BIS_RhinoTaskPoz",
			true,
			nil,
			true,
			"talk",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 2# task support infantry
case "BIS_supportInfantry" : {
	["BIS_getIntoRhino", "SUCCEEDED"] call BIS_fnc_taskSetState;

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_supportInfantry_desc",
					"<marker name = 'BIS_CharliePoz'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_supportInfantry_title"
			],
			getPos BIS_defendPosition,
			true,
			nil,
			true,
			"defend",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 3# kill spotter
case "BIS_killSpotter" : {
	["BIS_supportInfantry", "SUCCEEDED"] call BIS_fnc_taskSetState;

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_killSpotter_desc",
					"<marker name = 'BIS_house'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_killSpotter_title"
			],
			nil,//getPos player,
			true,
			nil,
			true,
			"kill",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 4# enemy counterattack
case "BIS_stopCounterattack" : {
	["BIS_killSpotter", "SUCCEEDED"] call BIS_fnc_taskSetState;

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_stopCounterattack_desc",
					"<marker name = 'BIS_Rooikat_task05Poz'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_stopCounterattack_title"
			],
			getPos bis_defendPosition,
			true,
			nil,
			true,
			"defend",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 5# attack
case "BIS_attack" : {
		if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_attack_desc",
					"<marker name = 'BIS_Yukon'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_attack_title"
			],
			getMarkerPos "BIS_Rooikat_task05Poz",
			true,
			nil,
			true,
			"attack",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 6# ambush tanks near Sofia
case "BIS_helpSofia" : {
	["BIS_attack", "CANCELED"] call BIS_fnc_taskSetState;

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_helpSofia_desc",
					"<marker name = 'BIS_sofiaCity'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_helpSofia_title"
			],
			getMarkerPos "bis_sofia",
			true,
			nil,
			true,
			"attack",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 7# destroy AA: Optional task
case "BIS_destroyAAOptional" : {

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_destroyAAOptional_desc",
					"<marker name = 'BIS_AAPos'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_destroyAAOptional_title"
			],
			nil,
			false,
			nil,
			true,
			"target",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 8# Retreat Rhino gone in fight
case "BIS_retreatRhinoGone" : {

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_retreatRhinoGone_desc",
					"<marker name = 'BIS_markerCampBig'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_retreatRhinoGone_title"
			],
			getMarkerPos "BIS_RetreatMarker",
			true,
			nil,
			true,
			"run",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 9# Retreat NATO armoreds are destroyed
case "BIS_retreatNATOGone" : {

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_retreatNATOGone_desc",
					"<marker name = 'BIS_markerCampBig'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_retreatNATOGone_title"
			],
			getMarkerPos "BIS_RetreatMarker",
			true,
			nil,
			true,
			"run",
			false
		] call BIS_fnc_taskCreate;
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

// 10# Rearm: Optional task
case "BIS_rearm" : {

	if (_taskState == "") then {

		[
			player,
			_taskID,
			[
				format [
					localize "STR_A3_TA_Showcase_TankDestroyers_BIS_rearm_desc",
					"<marker name = 'BIS_markerCampBig'>", //%1
					"</marker>" //%2
				],
				localize "STR_A3_TA_Showcase_TankDestroyers_BIS_rearm_title"
			],
			getPos BIS_BobcatSupport,
			false,
			nil,
			true,
			"rearm",
			false
		] call BIS_fnc_taskCreate;
		[_taskID,[BIS_BobcatSupport,true]] call BIS_fnc_taskSetDestination;
		if (BIS_AFV magazineTurretAmmo ["12Rnd_120mm_APFSDS_shells_Tracer_Red",[0]] < 8) then {["BIS_rearm", "ASSIGNED"] call BIS_fnc_taskSetState};
	} else {
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};