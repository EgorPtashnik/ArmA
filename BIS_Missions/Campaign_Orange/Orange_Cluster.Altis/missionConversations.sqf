#include "\A3\Missions_F_Orange\Campaign\defineKB.inc"

case "Timeline": {
	["rbi_intro","orange_cluster"] call BIS_orange_fnc_kbTell;
};
case "Intro": {
	["oc_intro","orange_cluster"] call BIS_orange_fnc_kbTell;
};
case "TakeControl": {
	["to_intro","orange_cluster"] call BIS_orange_fnc_kbTell;
};
case "Landed": {
	["to_landed","orange_cluster"] call BIS_orange_fnc_kbTell;
	[["View","NV"]] call bis_orange_fnc_beginnerHint;
};
case "Castle_Approach": {
	["fil_castle_approach","orange_cluster",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	[["Weapons","Pointers","LaserPointer_sub"]] call bis_fnc_advHint;
};
case "Castle_Approach_2": {
	["fil_castle_approach_2","orange_cluster",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	[["Command","CombatModes","Hint"]] call bis_fnc_advHint;
};
case "Castle_Alarm": {
	sleep 1;
	["eve_castle_alarm","orange_cluster",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "Castle_Fired": {
	sleep 0.5;
	["eve_castle_fired","orange_cluster",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "Castle_KIA": {
	sleep 0.5;
	["eve_castle_kia","orange_cluster",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "Castle_Cleared": {
	["ta_castle_cleared","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Air_Strike_Available": {
	["ta_air_strike_available","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Laser_Designator": {
	["eve_laser_designator","orange_cluster",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "FIA_HQ_Spotted": {
	["eve_fia_hq_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Technicals_Spotted": {
	["eve_technicals_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Sniper_Spotted": {
	["eve_sniper_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Gunner_Spotted": {
	["eve_gunner_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Barricade_Spotted": {
	["eve_barricade_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Tree_Spotted": {
	["eve_tree_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "NGO_Spotted": {
	["eve_ngo_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "NGO_Spotted_Late": {
	["eve_ngo_spotted_late","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "NGO_Worker_Spotted": {
	["eve_ngo_worker_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "NGO_Worker_Spotted_Late": {
	["eve_ngo_worker_spotted_late","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "NGO_Worker_Move": {
	["eve_ngo_worker_move","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "NGO_Worker_Move_Spotted": {
	["ngo_worker_move_spotted","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Air_Strike_Called": {
	if (bis_isRadioRequest) then {
		true call bis_orange_fnc_kbTell;
		sleep 0.1;
		player sideradio "SentSupportRequestRGCASBombing";
		sleep 4;
		group bis_hq setgroupid [localize "str_a3_cfgfactionclasses_ind_f0"];
		bis_hq setspeaker "Male05GRE";
		bis_hq setpitch 0.97;
		bis_hq sideradio "SentRequestAcknowledgedSGCASBombing";
		sleep 3;
	};
	["fil_air_strike_called","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	if !(bis_reconIDAPWorker) then {
		["eve_ngo_worker_spotted_late","orange_cluster"] call BIS_orange_fnc_kbTell;
	};
};
case "Bomb_Dropped": {
	if (bis_isRadioRequest) then {
		//bis_hq sideradio "SentRequestAccomplishedSGCASBombing";
	};
};
case "NGO_Neutralized": {
	["ex_ngo_neutralized","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["NGO_Neutralized",false] call bis_fnc_endMission;
};
case "Air_Strike_Failed": {
	["ex_air_strike_failed","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["Air_Strike_Failed",false] call bis_fnc_endMission;
};
case "Air_Strike_Completed": {
	["ta_air_strike_completed","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["NGO_Worker"] call bis_fnc_missionConversations;
};
case "NGO_Worker": {
	_mode = if (alive bis_IDAPWorker) then {
		if (bis_reconIDAPWorker) then {"eve_ngo_worker_alive_spotted"} else {"eve_ngo_worker_alive"};
	} else {
		if (bis_reconIDAPWorker) then {"eve_ngo_worker_dead_spotted"} else {"eve_ngo_worker_dead"};
	};
	["eve_ngo_worker_status","orange_cluster"] call BIS_orange_fnc_kbTell;
	[_mode,"orange_cluster"] call BIS_orange_fnc_kbTell;
};
case "Moving_To_EXFIL": {
	["cc_outro","orange_cluster",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	sleep 3;
	["cc_outro_2","orange_cluster",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Outro": {
	["fil_moving_to_exfil","orange_cluster"] call BIS_orange_fnc_kbTell;
};
case "LeavingAO": {
	["ex_leaving_ao","orange_hiker"] call BIS_orange_fnc_kbTell;
};