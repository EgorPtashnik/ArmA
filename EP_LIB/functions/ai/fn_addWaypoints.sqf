/*------------------------------------------------------------------------------------------
Function: EP_fnc_addWaypoints

Description:
	Adds one or more waypoints to a group (or unit's group) in sequence, automatically
	configuring type, behaviour, combat mode, formation, speed, statements, timeouts,
	completion radius, loiter settings, object/building attachment, and visibility.

Parameters:
	1. Target group or unit: <GROUP> or <OBJECT>
	2. Waypoint definition(s): <ARRAY> — either multiple waypoint arrays passed directly
	   ([group, wp1, wp2]) or wrapped in an outer array ([group, [wp1, wp2]]).
	   Each waypoint array starts with its position (<POSITION>, <OBJECT>, <STRING> marker,
	   or [pos, placementRadius]), followed by any optional modifiers in any order:
	   - Type (<STRING>): "MOVE", "SAD", "DESTROY", "GETIN", "GETOUT", "LOITER", "CYCLE", etc.
	   - Behaviour (<STRING>): "CARELESS", "SAFE", "AWARE", "COMBAT", "STEALTH"
	   - Combat Mode (<STRING>): "BLUE", "GREEN", "WHITE", "YELLOW", "RED"
	   - Formation (<STRING>): "COLUMN", "STAG COLUMN", "WEDGE", "LINE", "VEE", "FILE", "DIAMOND", etc.
	   - Speed (<STRING>): "LIMITED", "NORMAL", "FULL"
	   - Description (<STRING>): Any other string sets waypoint description
	   - Statements (<ARRAY>): [{condition}, {onActivation}]
	   - Timeout (<ARRAY>): [min, mid, max]
	   - Loiter (<ARRAY>): ["CIRCLE" / "CIRCLE_L", altitude, radius]
	   - Attach (<ARRAY>): ["ATTACH", buildingID or vehicleObject, (optional) housePosIndex]
	   - Completion Radius (<NUMBER>): e.g. 25
	   - Visibility (<BOOL>): true / false (default: false)

Returns:
	<ARRAY of WAYPOINTs> : Created waypoints

Example:
	[EP_Alpha,
		["wp1", "MOVE", "AWARE", "FULL", 20],
		[markerPos "wp2", "SAD", "COMBAT", "RED", [{true}, {hint "Engaging!"}]]
	] call EP_fnc_addWaypoints;

	// Single waypoint shorthand
	[EP_Alpha, ["wp1", "HOLD", "STEALTH"]] call EP_fnc_addWaypoints;

Author:
	EP
------------------------------------------------------------------------------------------*/
if (isNil "_this" || {!(_this isEqualType [])} || {count _this < 2}) exitWith { [] };

private _group = _this # 0;
if (_group isEqualType objNull) then { _group = group _group; };
if (isNull _group) exitWith { [] };

// Support both [group, wp1, wp2] and [group, [wp1, wp2]] calling formats
private _waypoints = [];
if (count _this == 2) then {
	private _arg1 = _this # 1;
	// Check if _arg1 is a single waypoint definition (first element is pos/marker/object or [pos, radius])
	if (
		(_arg1 # 0) isEqualType "" ||
		{(_arg1 # 0) isEqualType objNull} ||
		{(_arg1 # 0) isEqualType 0} ||
		{count (_arg1 # 0) == 2 && {((_arg1 # 0) # 1) isEqualType 0}}
	) then {
		_waypoints = [_arg1];
	} else {
		_waypoints = _arg1;
	};
} else {
	_waypoints = _this select [1, (count _this) - 1];
};

private _wpArray = [];

{
	private _wpData = _x;
	if (!(_wpData isEqualType []) || {count _wpData == 0}) then { continue };

	private _wp = [];

	{
		private _param = _x;

		if (_forEachIndex == 0) then {
			// Create waypoint from [pos, placementRadius] or direct pos/marker/object
			if (_param isEqualType [] && {count _param == 2} && {(_param # 1) isEqualType 0} && {!((_param # 0) isEqualType 0)}) then {
				private _pos = (_param # 0) call BIS_fnc_position;
				_wp = _group addWaypoint [_pos, _param # 1];
			} else {
				private _pos = _param call BIS_fnc_position;
				_wp = _group addWaypoint [_pos, 0];
			};

			_wp setWaypointVisible false;
			_wpArray pushBack _wp;
		} else {
			switch (true) do {
				// String modifiers: Type, Behaviour, Combat Mode, Formation, Speed, or Description
				case (_param isEqualType ""): {
					private _upper = toUpper _param;
					switch (_upper) do {
						case "MOVE";
						case "DESTROY";
						case "GETIN";
						case "SAD";
						case "JOIN";
						case "LEADER";
						case "GETOUT";
						case "CYCLE";
						case "LOAD";
						case "UNLOAD";
						case "TR UNLOAD";
						case "HOLD";
						case "SENTRY";
						case "GUARD";
						case "TALK";
						case "SCRIPTED";
						case "SUPPORT";
						case "GETIN NEAREST";
						case "DISMISS";
						case "LOITER";
						case "HOOK";
						case "UNHOOK";
						case "AND";
						case "OR": { _wp setWaypointType _upper; };

						case "CARELESS";
						case "SAFE";
						case "AWARE";
						case "COMBAT";
						case "STEALTH": { _wp setWaypointBehaviour _upper; };

						case "BLUE";
						case "GREEN";
						case "WHITE";
						case "YELLOW";
						case "RED": { _wp setWaypointCombatMode _upper; };

						case "COLUMN";
						case "STAG COLUMN";
						case "WEDGE";
						case "ECH LEFT";
						case "ECH RIGHT";
						case "VEE";
						case "LINE";
						case "FILE";
						case "DIAMOND": { _wp setWaypointFormation _upper; };

						case "LIMITED";
						case "NORMAL";
						case "FULL": { _wp setWaypointSpeed _upper; };

						default { _wp setWaypointDescription _param; };
					};
				};

				// Waypoint statements: [{condition}, {statement}]
				case (_param isEqualTypeArray [{}, {}]): {
					_wp setWaypointStatements [toString (_param # 0), toString (_param # 1)];
				};

				// Waypoint timeout: [min, mid, max]
				case (_param isEqualTypeArray [0, 0, 0]): {
					_wp setWaypointTimeout [_param # 0, _param # 1, _param # 2];
				};

				// Specific LOITER params: ["CIRCLE" / "CIRCLE_L", altitude, radius]
				case (_param isEqualTypeArray ["", 0, 0]): {
					_wp setWaypointLoiterType (_param # 0);
					_wp setWaypointLoiterAltitude (_param # 1);
					_wp setWaypointLoiterRadius (_param # 2);
				};

				// Specific ATTACH params: ["ATTACH", objectOrHouseID, (optional) housePos]
				case (_param isEqualType [] && {count _param >= 2} && {(_param # 0) isEqualType ""} && {toUpper (_param # 0) == "ATTACH"}): {
					private _attachTo = _param # 1;
					if (_attachTo isEqualType 0) then {
						_wp waypointAttachObject _attachTo;
					};
					if (_attachTo isEqualType objNull) then {
						_wp waypointAttachVehicle _attachTo;
					};
					if (count _param == 3 && {(_param # 2) isEqualType 0}) then {
						_wp setWaypointHousePosition (_param # 2);
					};
				};

				// Completion radius: <NUMBER>
				case (_param isEqualType 0): {
					_wp setWaypointCompletionRadius _param;
				};

				// Waypoint visibility: <BOOL>
				case (_param isEqualType false): {
					_wp setWaypointVisible _param;
				};
			};
		};
	} forEach _wpData;
} forEach _waypoints;

_wpArray
