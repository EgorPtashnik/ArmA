case "orange_leaflets_blocked": {
	["ex_blocked","orange_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_leaflets_approach": {
	["ap_hub_intro","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "orange_leaflets_trigger": {
	["trg_hub_intro","orange_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_leaflets_in": {
	["hbo_hub_intro","orange_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "orange_leaflets_out": {
	["hbi_post_leaflets","orange_hub_leaflets"] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "Barricade_Cleared": {
	["eve_barricade_cleared","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Terminal_Equipped": {
	METHOD_SAY(bis_driver)
	["eve_terminal_equipped","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	METHOD_AUTO(bis_driver)
};
case "Drone_Controlled": {
	["eve_drone_controlled","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Minefield": {
	if (player in list bis_orange_leaflets_minefield) then {
		if (bis_orange_leaflets_minefieldCleared) then {
			["On_Foot_Cleared"] call bis_fnc_missionConversations;
		} else {
			["On_Foot_Not_Cleared"] call bis_fnc_missionConversations;
		};
	} else {
		_kbMinefield = missionnamespace getvariable ["bis_kbMinefield",0];
		if (_kbMinefield < 2 && {time > (missionnamespace getvariable ["bis_minefieldEnterTime",-60]) + 60}) then {
			[["Minefield_1","Minefield_2","Minefield_3"] select _kbMinefield] spawn bis_fnc_missionConversations;
			missionnamespace setvariable ["bis_kbMinefield",_kbMinefield + 1];
		};
	};
	bis_minefieldEnterTime = time;
};
case "Minefield_1": {
	["eve_minefield_enter","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	sleep 3;
	["eve_drone_crosshair_and_ammo","orange_hub_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Minefield_2": {
	["eve_drone_detector","orange_hub_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Minefield_3": {
	["eve_drone_safe_height","orange_hub_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Minefield_Exit": {
	_kbMinefieldExit = missionnamespace getvariable ["bis_kbMinefieldExit",false];
	if (!_kbMinefieldExit && {time > bis_minefieldEnterTime + 20 && cameraon != player}) then {
		["eve_minefield_exit","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
		missionnamespace setvariable ["bis_kbMinefieldExit",true];
	};
};
case "Drone_Fired": {
	["eve_drone_fired","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "Drone_Crashed": {
	["ex_drone_crashed","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "All_Drones_Crashed": {
	["ex_all_drones_crashed","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Out_of_Ammo_1": {
	["ex_out_of_ammo_1","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Out_of_Ammo_2": {
	["ex_out_of_ammo_2","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Out_of_Ammo_3": {
	["ex_out_of_ammo_3","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Rearm": {
	["eve_rearm","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Cleared_First": {
	sleep 2;
	["eve_cleared_first","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Cleared_Half": {
	sleep 1;
	["eve_cleared_half","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Cleared_Almost_All": {
	sleep 1;
	["eve_cleared_almost_all","orange_hub_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Cleared_All": {
	sleep 1;
	["eve_cleared_all","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT,[0,0]] call BIS_orange_fnc_kbTell;
	sleep 0.5;
};
case "Collapse": {
	sleep 1;
	["eve_building_collapse","orange_hub_leaflets",nil,KB_TIMEOUT_INSTANT,[0,3]] call BIS_orange_fnc_kbTell;
};
case "Church_Enter": {
	["loc_church_enter","orange_hub_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
};
case "Castle_Enter": {
	["loc_castle_enter","orange_hub_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
};
case "On_Foot_Not_Cleared": {
	["ex_on_foot_not_cleared","orange_hub_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
};
case "On_Foot_Cleared": {
	["loc_on_foot_cleared","orange_hub_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
};