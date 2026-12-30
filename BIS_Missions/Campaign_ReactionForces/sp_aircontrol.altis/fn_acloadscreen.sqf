// if SP ignore and skip
//if (!isMultiplayer) exitWith {} ;

fn_ACSaveLoad = compile preprocessFileLineNumbers "fn_ACSaveLoad.sqf";
fn_ACLoadScreen = compile preprocessFileLineNumbers "fn_ACLoadScreen.sqf";

// if the thrown unit is you (player) show the load screen
if (_this == player) then {

	// if there is no savedata for this mission skip
	if !("check" call fn_ACSaveLoad) exitWith {
		lxRF_startDate = systemTime ;
		lxRF_loadEnded = 1 ;
		publicVariable "lxRF_loadEnded" ;
	} ;

	waitUntil {!isNull (call BIS_fnc_displayMission)} ;
	private _disp = call BIS_fnc_displayMission createDisplay "lxRF_displayACLoad";
	private _saves = ((missionProfileNamespace getVariable "lxRF_AC_saveData")) ;
	
	private _dateFormat = call {
		// use Eden's way to format the date style localized
		private _return = getText (configfile >> "Display3DENSave" >> "textDate") regexReplace ["%Y/i","%1"] ;
		private _return = _return regexReplace ["%m/i","%2"] ;
		private _return = _return regexReplace ["%d/i","%3"] ;
		private _return = _return regexReplace ["%H/i","%4"] ;
		private _return = _return regexReplace ["%M/i","%5"] ;
		_return
	} ;

	private _list = _disp displayCtrl 10 ;

	_list ctrlAddEventHandler ["LBSelChanged",{
		params ["_ctrl","_index"] ;
		private _disp = ctrlParent _ctrl ;
		private _startDate = _ctrl lbData _index ;
		_startDate = parseSimpleArray _startDate ;

		private _data = ((missionProfileNamespace getVariable "lxRF_AC_saveData") get _startDate)#1 ;

		private _list = _disp displayCtrl 11;
		lbClear _list ;
	
		private _dateFormat = call {
			private _return = getText (configfile >> "Display3DENSave" >> "textDate") regexReplace ["%Y/i","%1"] ;
			private _return = _return regexReplace ["%m/i","%2"] ;
			private _return = _return regexReplace ["%d/i","%3"] ;
			private _return = _return regexReplace ["%H/i","%4"] ;
			private _return = _return regexReplace ["%M/i","%5"] ;
			_return
		} ;

		{
			private _curData = _x ;
			private _add = _list lbAdd format [localize "STR_LXRF_M_AC_MP_LoadScreen_Save",((count _data)-_forEachIndex)] ;
			_list lbSetValue [_add,_forEachIndex] ;
			private _time = (_x get "saveTime" apply {
				if (count (str _x) == 1) then {"0" + str _x} else {_x}
			}) ;

			private _siezed = 0 ;
			(_x get "bases") apply {if !(_y#6) then {_siezed = _siezed + 1}} ;
			
			_list lbSetTextRight [_add,format [_dateFormat,_time#0,_time#1,_time#2,_time#3,_time#4]] ;
			_list lbSetTooltip [_add,
				format [
					localize "STR_LXRF_M_AC_MP_LoadScreen_Statistic",
					_x get "variables" get "lxRF_CurDay",
					[(_x get "variables" get "lxRF_playTime"),"HH:MM:SS"] call BIS_fnc_secondsToString,
					_siezed,
					count (_x get "bases"),
					(_x get "players" apply {
						format [localize "STR_LXRF_M_AC_MP_LoadScreen_TT_Exp",(_curData get "players" get _x get "name"),(_curData get "players" get _x get "variables" get "EXP")]
					} joinString "\n")
				]
			] ;
		} forEachReversed _data ;

		if (count _data != 0) then {
			_list lbSetCurSel 0 ;
		} ;
		
		private _ok = _disp displayCtrl 1;
		_ok ctrlEnable true;
	}] ;

	// to reuse listing savedata function
	fn_listLoad = {
		params ["_selectIndex"] ;
		private _saves = ((missionProfileNamespace getVariable "lxRF_AC_saveData")) ;
		private _list = _disp displayCtrl 10;
		lbClear _list ;

		_saves = [(keys _saves), [], {
			(_x#0) + (dateToNumber [_x#0,_x#1,_x#2,_x#3,_x#4])*100
		}, "DESCEND"] call BIS_fnc_sortBy;
		{
			private _saveData = ((missionProfileNamespace getVariable "lxRF_AC_saveData") get _x) ;
			// add row
			private _add = _list lbAdd format [(localize "STR_LXRF_M_AC_MP_LoadScreen_Game") + "%2",_forEachIndex+1,call {
				// if there is a nickname show it
				if (_saveData#0#0 == "") then {""} else {format [" (%1)",_saveData#0#0]} ;
			}] ;

			private _dateFormat = call {
				// use Eden's way to format the date style localized
				private _return = getText (configfile >> "Display3DENSave" >> "textDate") regexReplace ["%Y/i","%1"] ;
				private _return = _return regexReplace ["%m/i","%2"] ;
				private _return = _return regexReplace ["%d/i","%3"] ;
				private _return = _return regexReplace ["%H/i","%4"] ;
				private _return = _return regexReplace ["%M/i","%5"] ;
				_return
			} ;
			
			private _time = _x apply {
				if (count (str _x) == 1) then {"0" + str _x} else {_x}
			} ;
			_list lbSetPicture [_add,_saveData#0#1] ;
			_list lbSetTextRight [_add,format [_dateFormat,_time#0,_time#1,_time#2,_time#3,_time#4]] ;
			_list lbSetTooltip [_add,format [localize "STR_LXRF_M_AC_MP_LoadScreen_Manage",_list lbText _add]] ;	// todo localize
			_list lbSetData [_add,str _x] ;
		} forEach _saves ;

		if (lbSize _list != 0) then {
			_list lbSetCurSel (_selectIndex min (lbSize _list-1)) ;
		} else {
			private _disp = ctrlParent _list ;
			lbClear (_disp displayCtrl 11) ;
			(_disp displayCtrl 1) ctrlEnable false ;
		} ;
	} ;

	0 call fn_listLoad ;

	// manage screen init

	// overwrite Esc behavior if manage screen is up
	_disp displayAddEventHandler ["KeyDown",{
		params ["_disp","_key"] ;
		private _return = false ;
		if (ctrlShown (_disp displayCtrl 1002) and _key == 1) then {
			(_disp displayCtrl 1001) ctrlShow true ;
			(_disp displayCtrl 1002) ctrlShow false ;
			ctrlSetFocus (_disp displayCtrl 1001) ;

			lxRF_loadScreen_manage = false ;
			publicVariable "lxRF_loadScreen_manage" ;

			_return = true
		} ;
		_return
	}] ;

	private _iconCombo = _disp displayCtrl 1022 ;
	{
		_x params ["_text","_data"] ;
		private _add = _iconCombo lbAdd _text ;
		_iconCombo lbSetData [_add,_data] ;
		_iconCombo lbSetPicture [_add,_data] ;
	} forEach [	// todo localize? Maybe not, since they're usually left unlocalized
		["None","#(argb,1,1,1)color(0,0,0,0,ca)"],
		["Reaction Forces","\lxRF\data_rf\Logos\arma3_lxrf_logo_ca.paa"],
		["Arma 3","\a3\ui_f\data\Logos\arma3_expansion_ca.paa"],
		["Karts","\a3\data_f_kart\Logos\arma3_karts_icon_ca.paa"],
		["Helicopters","\a3\data_f_heli\Logos\arma3_heli_icon_ca.paa"],
		["Marksmen","\a3\data_f_mark\Logos\arma3_mark_icon_ca.paa"],
		["Apex","\a3\data_f_exp\Logos\arma3_exp_icon_ca.paa"],
		["Malden","\a3\data_f_argo\Logos\arma3_argo_icon_ca.paa"],
		["Jets","\a3\data_f_jets\Logos\jets_icon_ca.paa"],
		["Laws of War","\a3\data_f_orange\Logos\arma3_orange_logo_ca.paa"],
		["Tac-Ops","\a3\data_f_tacops\Logos\arma3_tacops_icon_ca.paa"],
		["Tanks","\a3\data_f_tank\Logos\arma3_tank_icon_ca.paa"],
		["Contact","\a3\data_f_enoch\Logos\arma3_enoch_logo_ca.paa"],
		["Art of War","\a3\data_f_aow\Logos\arma3_aow_icon_ca.paa"]
	] ;

	// delete button behavior
	private _deleteButton = _disp displayCtrl 1023 ;
	_deleteButton ctrlAddEventHandler ["ButtonClick",{
		params ["_deleteButton"] ;
		// you need to click twice
		if (_deleteButton getVariable ["confirm",false]) then {
			private _disp = ctrlParent _deleteButton ;
			(_disp displayCtrl 1001) ctrlShow true ;
			(_disp displayCtrl 1002) ctrlShow false ;
			ctrlSetFocus (_disp displayCtrl 1001) ;

			lxRF_loadScreen_manage = false ;
			publicVariable "lxRF_loadScreen_manage" ;

			private _list = _disp displayCtrl 10;
			private _startDate = _list lbData (lbCurSel _list) ;
			_startDate = parseSimpleArray _startDate ;
			private _data = ((missionProfileNamespace getVariable "lxRF_AC_saveData") deleteAt _startDate) ;	
			saveMissionProfileNamespace ;	

			(lbCurSel _list) call fn_listLoad ;
		} else {
			_deleteButton setVariable ["confirm",true] ;
			_deleteButton ctrlSetText localize "STR_SURE" ;	// todo localize...?
		} ;
	}] ;
	_deleteButton ctrlAddEventHandler ["MouseExit",{
		params ["_deleteButton"] ;
		// if the mouse leaves the button, reset the state
		_deleteButton setVariable ["confirm",false] ;
		_deleteButton ctrlSetText localize "STR_LXRF_M_AC_MP_LoadScreen_DeleteSave" ;	// todo localize
	}] ;

	// apply changes
	private _applyButton = _disp displayCtrl 1024 ;
	_applyButton ctrlAddEventHandler ["ButtonClick",{
		params ["_applyButton"] ;
		private _disp = ctrlParent _applyButton ;

		private _list = _disp displayCtrl 10;
		private _startDate = _list lbData (lbCurSel _list) ;
		_startDate = parseSimpleArray _startDate ;
		private _data = ((missionProfileNamespace getVariable "lxRF_AC_saveData") get _startDate) ;
		
		private _finalData = missionProfileNamespace getVariable ["lxRF_AC_saveData",createHashMap] ;
		_finalData set [_startDate,[[ctrlText (_disp displayCtrl 1021),(_disp displayCtrl 1022) lbData lbCurSel (_disp displayCtrl 1022)],_data#1]] ;
		missionProfileNamespace setVariable ["lxRF_AC_saveData",_finalData] ;
		saveMissionProfileNamespace ;

		(_disp displayCtrl 1001) ctrlShow true ;
		(_disp displayCtrl 1002) ctrlShow false ;
		ctrlSetFocus (_disp displayCtrl 1001) ;

		lxRF_loadScreen_manage = false ;
		publicVariable "lxRF_loadScreen_manage" ;

		(lbCurSel _list) call fn_listLoad ;
	}] ;

	// discard just discards
	private _discard = _disp displayCtrl 1025 ;
	_discard ctrlAddEventHandler ["ButtonClick",{
		params ["_discard"] ;
		private _disp = ctrlParent _discard ;
		(_disp displayCtrl 1001) ctrlShow true ;
		(_disp displayCtrl 1002) ctrlShow false ;
		ctrlSetFocus (_disp displayCtrl 1001) ;

		lxRF_loadScreen_manage = false ;
		publicVariable "lxRF_loadScreen_manage" ;
	}] ;

	lxRF_loadScreen_manage = false ;
	publicVariable "lxRF_loadScreen_manage" ;

	// double click to enter manage screen
	_list ctrlAddEventHandler ["LBDblClick",{
		params ["_ctrl","_index"] ;
		private _disp = ctrlParent _ctrl ;
		private _startDate = _ctrl lbData _index ;
		_startDate = parseSimpleArray _startDate ;

		private _data = ((missionProfileNamespace getVariable "lxRF_AC_saveData") get _startDate) ;
		(_disp displayCtrl 1001) ctrlShow false ;
		(_disp displayCtrl 1002) ctrlShow true ;
		ctrlSetFocus (_disp displayCtrl 1002) ;

		private _dateFormat = call {
			private _return = getText (configfile >> "Display3DENSave" >> "textDate") regexReplace ["%Y/i","%1"] ;
			private _return = _return regexReplace ["%m/i","%2"] ;
			private _return = _return regexReplace ["%d/i","%3"] ;
			private _return = _return regexReplace ["%H/i","%4"] ;
			private _return = _return regexReplace ["%M/i","%5"] ;
			_return
		} ;

		private _time = (_startDate apply {
			if (count (str _x) == 1) then {"0" + str _x} else {_x}
		}) ;

		private _cGrp = (_disp displayCtrl 1002) ;
		(_cGrp controlsGroupCtrl 1020) ctrlSetText format [
			localize "STR_LXRF_M_AC_MP_LoadScreen_GameCreated",	// todo localize
			format [_dateFormat,_time#0,_time#1,_time#2,_time#3,_time#4],
			count _data
		] ;
		(_cGrp controlsGroupCtrl 1021) ctrlSetText (_data#0#0) ;

		private _combo = (_cGrp controlsGroupCtrl 1022) ;
		for "_i" from 0 to lbSize _combo-1 do {
			if (_combo lbData _i == (_data#0#1)) then {
				_combo lbSetCurSel _i
			} ;
		} ;

		lxRF_loadScreen_manage = true ;
		publicVariable "lxRF_loadScreen_manage" ;
	}] ;

	//private _ok = _disp displayCtrl 1;
	//_ok ctrlEnable false;

	_disp displayAddEventHandler ["Unload",{
		params ["_disp","_code"] ;

		if (_code == 1) then {
			private _list1 = _disp displayCtrl 10;
			private _list2 = _disp displayCtrl 11;

			private _game = parseSimpleArray (_list1 lbData (lbCurSel _list1)) ;
			["load",[_game,(_list2 lbValue lbCurSel _list2)]] call fn_ACSaveLoad ;
			lxRF_loadEnded = 2 ;	// 2 means loaded a save
			lxRF_playTime = time ;
		} else {
			//lxRF_players = createHashMapFromArray ((call BIS_fnc_listPlayers) apply {[getPlayerUID _x,createHashMap]}) ;
			//lxRF_startDate = systemTime ;
			lxRF_loadEnded = 1 ;	// 1 means a new game
			//lxRF_playTime = time ;
		} ;
		publicVariable "lxRF_loadEnded" ;
	}] ;

	// timeout screen
	lxRF_timeout = diag_tickTime + 45 ;
	[_disp] spawn {
		params ["_disp"] ;
		private _timeoutString = localize "STR_DISP_MP_TIMEOUT" regexReplace ["%d/i","%1"];
		private _cGrp = _disp displayCtrl 1001 ;
		while {
			uiSleep 0.05 ;
			lxRF_timeout > diag_tickTime and
			!(isNull _disp)
		} do {
			if (ctrlShown _cGrp) then {
				(_cGrp controlsGroupCtrl 511) ctrlSetText format [_timeoutString,(floor (lxRF_timeout - diag_tickTime)) max 0] ;
			} else {
				lxRF_timeout = diag_tickTime + 45 ;
			} ;
		} ;
		if !(isNull _disp) then {
			_disp closeDisplay 2 ;
		} ;
	} ;
} else {
	// if false, please wait screen
	//private _disp = call BIS_fnc_displayMission createDisplay "lxRF_displayACWait";
	waitUntil {!isNull (call BIS_fnc_displayMission)} ;
	waitUntil {!isNull player} ;
	player enableSimulation false ; // prevent one from control "player"
	player setWeaponReloadingTime [player,currentWeapon player,1] ;	// workaround to stop pulling the trigger

	"lxRF_displayACWait" cutRsc ["lxRF_displayACWait","PLAIN"] ;
	private _disp = localNamespace getVariable ["lxRF_displayACWait",displayNull] ;

	private _text = _disp displayCtrl 10;
	_text ctrlSetText format [localize "STR_LXRF_M_AC_MP_LoadScreen_Wait_02",name _this];

	// failsafe if it fails to publicVariable
	if (isNil "lxRF_loadScreen_manage") then {
		lxRF_loadScreen_manage = false ;
	} ;

	// timeout screen
	//_disp setVariable ["lxRF_timeout",diag_tickTime + 45] ;
	if (isNil "lxRF_timeout") then {
		lxRF_timeout = diag_tickTime + 45 ;
	} ;
	
	[_disp,name _this] spawn {
		params ["_disp","_name"] ;
		private _timeoutString = localize "STR_DISP_MP_TIMEOUT" regexReplace ["%d/i","%1"];
		while {
			uiSleep 0.05 ;
			/*((_disp getVariable ["lxRF_timeout",45]) > diag_tickTime and*/
			!(isNull _disp) or lxRF_loadScreen_manage
		} do {
			if (!lxRF_loadScreen_manage) then {
				(_disp displayCtrl 511) ctrlSetText format [_timeoutString,(floor (lxRF_timeout - diag_tickTime)) max 0] ;
			} else {
				(_disp displayCtrl 511) ctrlSetText format [localize "STR_LXRF_M_AC_MP_LoadScreen_PlayerManageData",_name] ;	// todo localize
				lxRF_timeout = diag_tickTime + 45 ;
			} ;
		} ;
		if !(isNull _disp) then {
			_disp closeDisplay 2 ;
		} ;
	} ;

	_disp spawn {
		waitUntil {!isNil "lxRF_loadEnded"} ;
		"lxRF_displayACWait" cutText ["","PLAIN"] ;
		// the player simulation will be enabled later in RF_initPlayerLocal anyways
	} ;
} ;