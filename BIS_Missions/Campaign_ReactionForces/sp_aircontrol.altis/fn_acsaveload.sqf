params ["_mode","_args"] ;

if (
    ("[ OFFICIAL ] Arma 3 RF" in serverName) or					// check if it is an official server
    ["lxRF_EnableSave",0] call BIS_fnc_getParamValue == 0// or	// or save is disabled
	//isDedicated													// if is dedicated server
) exitWith {} ;	// disable the entire save system

call {
	private _data = missionProfileNamespace getVariable "lxRF_AC_saveData" ;

	// check if there is a savedata for this mission
	if (_mode == "Check") exitWith {
		/*
		current save structure
		_data = createHashMapFromArray [						// entire save
			[													// one game
				[2024,1,1,1,1,1,1],								// game date
				[												// saves
					["","#(argb,1,1,1)color(0,0,0,0,ca)"],		// metadata for a game
					[											// saves for the game
						createHashMapFromArray [				// saved data
							["bases",createHashMapFromArray []],
							["players",createHashMapFromArray []],
							["saveTime",[2024,1,1,1,1,1,1]],
							["variables",createHashMapFromArray []]
						]
					]
				]
			]
		] ;
		*/

		// wipe corrupted data upon a corrupted save detected
		private _wipe = {
			missionProfileNamespace setVariable ["lxRF_AC_saveData",nil] ;
			saveMissionProfileNamespace ;
			0 spawn {
				sleep 1 ;
				"lxRF_saveLoad_loadFailed" cutRsc ["lxRF_saveLoad_loadFailed","PLAIN"]
			} ;
		} ;

		if (isNil "_data") exitWith {false} ;

		if (typeName _data == "HASHMAP") then {
			// check for the entire data type
			if (count _data == 0) exitWith {
				call _wipe ;
				false
			} ;

			private _return = true ;

			{
				if !(_x isEqualType [] and {count _x == 7}) exitWith {
					_return = false ;
				} ;
			} forEach keys _data ;	// check for save data date

			{
				// check for each games' type
				if (typeName _y == "ARRAY") then {
					// check for the each saves' type
					_return = _return and (_y#0 isEqualTypeArray ["",""]) ;	// check metadata
					{
						// check for every saves stored in the game
						private _save = _x ;
						{
							// check every data
							if (_x == "saveTime") then {
								// one exception that uses array
								_return = _return and ((_save get _x) isEqualType []) ;
							} else {
								// others use hashmap
								_return = _return and ((_save get _x) isEqualType createHashMap) ;
							} ;
						} forEach keys _save ;
					} forEach (_y#1) ;
				} else {
					_return = false ;
				} ;
			} forEach _data ;
			if !(_return) then {
				call _wipe ;
			} ;
			_return
		} else {
			// the data does not exist at all
			false
		} ;
	} ;

	// save into profile
	if (_mode == "Save") exitWith {
		if (isDedicated) exitWith {} ; // no need to run in dedi after all
		private _data = missionProfileNamespace getVariable ["lxRF_AC_saveData",createHashMap] ;
		_data = (_data getOrDefault [lxRF_startDate,[["","#(argb,1,1,1)color(0,0,0,0,ca)"],[]],true]) ;
		private _lastSave = call {
			if (count (_data#1) >= 1) then {
				+ ((_data#1)#-1)
			} else {
				createHashMap
			} ;
		} ;
		private _metaData = (_data#0) ;

		private _players = _lastSave getOrDefault ["players",createHashMap] ;
		{
			private _player = _x ;
			_players set [getPlayerUID _x,
				createHashMapFromArray [
					["variables",
						createHashMapFromArray (
							// [variable string, default value]
							[
								["EXP",0]
							] apply {
								_x params ["_varName","_defVar"] ;
								[_varName,_player getVariable [_varName,_defVar]]
							}
						)
					],
					["loadout",getUnitLoadout _player],
					["name",name _player]
				]
			] ;
		} forEach call BIS_fnc_listPlayers ;

		private _return = createHashMapFromArray [
			["saveTime",systemTime],
			["bases",
				createHashMapFromArray (
					lxRF_bases apply {
						private _base = _x ;
						[str _base,
							// [variable string, default value]
							// don't mess with this order in this very section, it is pretty much hardcoded
							[
								["supplies",0],
								["garrison",0],
								["medicsup",0],
								["morale",0],
								["wounded",0],
								["lxrf_base",true],
								["lxrf_hostile",true]
							] apply {
								_x params ["_varName","_defVar"] ;
								_base getVariable [_varName,_defVar]
							}
						]
					}
				)
			],
			["variables",
				createHashMapFromArray (
					// [variable string, default value]
					([
						["lxRF_CurDay",0],
						["lxRF_StartTime",date],
						["lxRF_Vehs",[]],	//	List of stored vehicles (which player requested)
						["lxrf_Cow",0],		//	Casualities of war
						["lxRF_DeadFr",0],	// Friendly deaths
						["lxRF_DeadEn",0],
						["lxRF_DeadC",0],	// Civilian deaths
						["lxrf_RESP",0],	// Players respawns
						["wndR",0],		//	Wounded Recovered
						["wndH",0],		//	Wounded Healed
						["medD",0],		//	Medevac Dead
						["trSOL",0],	//	Soldiers Transported
						["bxDlv",0],	//	Boxes Delivered
						["bxDst",0],	//	Boxes Destroyed
						["bxART",0],	//	Artilery shells deliered
						["bxMED",0],	//	Medical supplies delivered
						["tskD",0],		//	Tasks Done
						["tskF",0],		//	Tasks Failed
						["rcSOL",0],	//	Soldiers Requested
						["rqVEH",0],	// Vehicles Requested
						["reqbx",0],	// Boxes requested
						["lostVeh",0] 	// Lost vehicles
						//["lxRF_FOBs",lxRF_FOBs]
					] apply {
						_x params ["_varName","_defVar"] ;
						[_varName,missionNamespace getVariable [_varName,_defVar]]
					}) + [
						["lxRF_playTime",lxRF_playTime + (time - lxRF_playTime)],	// store playthrough time
						["lxRF_date",date]
					]
				)
			]
		] ;

		_return set ["players",_players] ;

		private _returnGameData = [] + (_data#1) ;
		_returnGameData pushBack _return ;

		// delete oldest save if there is more than 3 saves
		if (count _returnGameData > 3) then {
			_returnGameData deleteRange [0,1] ;
		} ;

		private _finalData = missionProfileNamespace getVariable ["lxRF_AC_saveData",createHashMap] ;
		_finalData set [lxRF_startDate,[_metaData,_returnGameData]] ;
		missionProfileNamespace setVariable ["lxRF_AC_saveData",_finalData] ;
		saveMissionProfileNamespace ;
		// show notification in bottom-right
		"lxRF_saveLoad_saveSuccessed" cutRsc ["lxRF_saveLoad_saveSuccessed","PLAIN"] ;
	} ;

	// load from profile
	if (_mode == "Load") exitWith {
		_args params ["_game","_loadData"] ;
		private _data = (_data get _game)#1#_loadData ;

		{
			private _base = missionNamespace getVariable [_x,objNull] ;
			{
				_base setVariable [_x,_y#_forEachIndex,true] ;
			} forEach ["supplies","garrison","medicsup","morale","wounded","lxrf_base","lxrf_hostile"] ;
		} forEach (_data get "bases") ;

		{
			missionNamespace setVariable [_x,_y,true] ;
		} forEach (_data get "variables") ;

		lxRF_players = (_data get "players") ;
		publicVariable "lxRF_players" ;

		lxRF_startDate = _game ;

		//setdate lxRF_date;
		[lxRF_date] remoteExec ["setdate",0];
	} ;

	// init the system for player
	if (_mode == "init") exitWith {
		if (isNil "lxRF_players") then {
			lxRF_players = createHashMap ;
		} ;

		// if somebody has joined apply variables from the savedata
		if (isServer) then {
			addMissionEventHandler ["PlayerConnected",{
				params ["_id", "_uid", "_name", "_jip", "_owner", "_idstr"];
				private _data = lxRF_players get _uid ;
				diag_log _data ;
				if !(isNil "_data") then {
					[_data,{
						waitUntil {!isNull player} ;
						{
							player setVariable [_x,_y,true] ;
						} forEach (_this getOrDefault ["variables",createHashMap]) ;

						// failsafe, make sure it does have valid loadout
						if !(isNil {_this get "loadout"}) then {
							player setUnitLoadout (_this get "loadout")
						} ;
					}] remoteExec ["spawn",_owner] ;
				} ;
			}];
		} ;

		// set variables and things into the players
		{
			private _player = _x call BIS_fnc_getUnitByUID ;
			if !(isNull _player) then {
				{
					_player setVariable [_x,_y,true] ;
				} forEach (_y getOrDefault ["variables",createHashMap]) ;
				_player setUnitLoadout (_y getOrDefault ["loadout",[]])
			} ;
		} forEach lxRF_players ;
	} ;
} ;