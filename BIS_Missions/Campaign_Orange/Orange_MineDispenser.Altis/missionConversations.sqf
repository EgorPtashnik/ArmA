#include "\A3\Missions_F_Orange\Campaign\defineKB.inc"

case "Timeline": {
	["rbi_intro","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Intro": {
	["oc_intro","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "TakeControl": {
	["to_intro","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Heli_Approach": {
	sleep 11;
	["eve_heli_approach","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Heli_Destroyed": {
	sleep 2;
	["ta_heli_destroyed","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Move_Out": {
	sleep 10;
	["fil_move_out","orange_minedispenser",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Mine_Dispenser_Intro": {
	["ta_mine_dispenser_intro","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Mine_Dispenser_Detonate": {
	["ta_mine_dispenser_detonate","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Backpack": {
	["ta_backpack","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Backpack_Equipped": {
	sleep 1;
	["ta_backpack_equipped","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Detonate": {
	["eve_detonate","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Placed": {
	["eve_placed","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Loaded_1": {
	["eve_loaded_1","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Loaded_2": {
	["eve_loaded_2","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Loaded_3": {
	["eve_loaded_3","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Not_Placed": {
	["ex_not_placed","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Officer_Dead_1": {
	["ex_officer_dead_1","orange_minedispenser",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Officer_Dead_2": {
	["ex_officer_dead_2","orange_minedispenser",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Officer_Dead_3": {
	["ex_officer_dead_3","orange_minedispenser",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Evac_Officer_Alive": {
	["ta_evac_officer_alive","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Evac_Officer_Dead": {
	["evac_officer_dead","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Brother": {
	["eve_brother","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Brother_Executed": {
	sleep 1;
	["eve_brother_executed","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Brother_Killed": {
	sleep 1;
	["eve_brother_killed","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
//case "Brother_Not_Found": {
//	_mode call bis_orange_fnc_kbTellPlaceholder;
//};
case "Incapacitated": {
	["eve_incapacitated","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Incapacitated_Executed": {
	sleep 1;
	["eve_incapacitated_executed","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
//case "Incapacitated_Not_Executed": {
//	_mode call bis_orange_fnc_kbTellPlaceholder;
//};
case "Exfil_Officer_Alive": {
	["fil_exfil_officer_alive","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Exfil_Officer_Dead": {
	["fil_exfil_officer_dead","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro": {
	2 fadesound 0.2;
	2 fademusic 0.15;
	sleep 1;
	["cc_outro_1_default","orange_minedispenser"] call BIS_orange_fnc_kbTell;
	[bis_outro1] call bis_fnc_missionConversations;
	["cc_outro_2_default","orange_minedispenser"] call BIS_orange_fnc_kbTell;
	[bis_outro2] call bis_fnc_missionConversations;
};
case "Outro_1_Nobody_Encountered": {
	["cc_outro_1_a_no_encounter","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro_1_Nobody_Executed": {
	["cc_outro_1_b_nobody_executed","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro_1_Some_Executed": {
	["cc_outro_1_c_some_executed","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro_1_All_Executed": {
	["cc_outro_1_d_all_executed","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro_2_Brother_Not_Encountered": {
	["cc_outro_2_a_brother_not_encountered","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro_2_Brother_Alive": {
	["cc_outro_2_b_brother_alive","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro_2_Brother_Dead": {
	["cc_outro_2_c_brother_dead","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Outro_2_Brother_Executed": {
	["cc_outro_2_d_brother_executed","orange_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "LeavingAO": {
	["ex_leaving_ao","orange_hiker"] call BIS_orange_fnc_kbTell;
};

//#include "\a3\Missions_F_Orange\Campaign\Missions\Orange_Hiker.Altis\missionConversations.sqf"