/**
	Add waypoint/s to a group in order

	// Activate layer
	[EP_Alpha,
		[markerPos "wp1", "MOVE", "AWARE", "FULL"],
		[markerPos "wp2", "SAD", "COMBAT", "RED"]
	] call EP_fnc_activateUnits;


	RETURNS:
	ARRAY<waypoint> - Array of waypoints 
*/

params [
	"_group",
	"_waypoints"
];

// _waypoints must be array, even for single waypoint
if !(_waypoints # 0 isEqualType []) then {_waypoints = [_waypoints]};

// _group must be group, so get group if unit is passed
if (_group isEqualType objNull) then {_group = group _group};

private ["_wp", "_wpArray"];
_wpArray = [];
{
	{

		if (_forEachIndex == 0) then {
			// Create waypoint
			if (count _x == 2) then {
				_wp = _group addWaypoint [_x # 0, _x # 1];
			} else {
				_wp = _group addWaypoint [_x, 0];
			};

			_wp setWaypointVisible false;
			_wpArray pushBack _wp;
		} else {
			// Set waypoint type, behaviour, formation, combat mode, speed
			if (_x isEqualType "") then {
				switch (toUpper _x) do {
					case "MOVE"			:
					case "DESTROY"		:
					case "GETIN"		:
					case "SAD"			:
					case "JOIN"			:
					case "LEADER"		:
					case "GETOUT"		:
					case "CYCLE"		:
					case "LOAD"			:
					case "UNLOAD"		:
					case "TR UNLOAD"	:
					case "HOLD"			:
					case "SENTRY"		:
					case "GUARD"		:
					case "TALK"			:
					case "SCRIPTED"		:
					case "SUPPORT"		:
					case "GETIN NEAREST":
					case "DISMISS"		:
					case "LOITER"		:
					case "HOOK"			:
					case "UNHOOK"		:
					case "AND"			:
					case "OR"			: {_wp setWaypointType (toUpper _x)};

					case "CARELESS"		:
					case "SAFE"			:
					case "AWARE"		:
					case "COMBAT"		:
					case "STEALTH"		: {_wp setWaypointBehaviour (toUpper _x)};

					case "BLUE"			:
					case "GREEN"		:
					case "WHITE"		:
					case "YELLOW"		:
					case "RED"			: {_wp setWaypointCombatMode (toUpper _x)};

					case "COLUMN"		:
					case "STAG COLUMN"	:
					case "WEDGE"		:
					case "ECH LEFT"		:
					case "ECH RIGHT"	:
					case "VEE"			:
					case "LINE"			:
					case "FILE"			:
					case "DIAMOND"		: {_wp setWaypointFormation (toUpper _x)};

					case "LIMITED"		:
					case "NORMAL"		:
					case "FULL"			: {_wp setWaypointSpeed (toUpper _x)};

					default 			  {_wp setWaypointDescription _x};
				};

				// Set waypoints statements
				if (_x isEqualTypeArray [{}, {}]) then {
					_wp setWaypointStatements [toString (_x # 0), toString (_x # 1)];
				};

				// Set waypoint timeout
				if (_x isEqualTypeArray [0, 0, 0]) then {
					_wp setWaypointTimeout [_x # 0, _x # 1, _x # 2];
				};

				// Specific LOITER waypoint params
				if (_x isEqualTypeArray ["", 0, 0]) then {
					_wp setWaypointLoiterType (_x # 0);
					_wp setWaypointLoiterAltitude (_x # 1);
					_wp setWaypointLoiterRadius (_x # 2);
				};

				// Specific attach waypoint params
				if (_x isEqualType [] && toUpper (_x # 0) == "ATTACH") then {
					// Attach to either a house or vehicle
					private _attachTo = _x # 1;
					if (_attachTo isEqualType 0) then {
						_wp waypointAttachObject _attachTo;
					};

					if (_attachTo isEqualType objNull) then {
						_wp waypointAttachVehicle _attachTo;
					};

					// Only when attached to a house we can set house position
					if (count _x == 3) then {
						_wp setWaypointHousePosition (_x # 2);
					};
				};

				if (_x isEqualType 0) then {
					_wp setWaypointCompletionRadius _x;
				};

				if (_x isEqualType false) then {
					_wp setWaypointVisible _x;
				};
			};
		};

	} forEach _x;
} forEach _waypoints;

_wpArray
