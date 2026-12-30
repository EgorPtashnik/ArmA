#include "\A3\Missions_F_Orange\Campaign\defineKB.inc"

case "Timeline": {
	["rbi_intro","orange_escape"] call BIS_orange_fnc_kbTell;
};
case "Intro": {
	["oc_intro","orange_escape"] call BIS_orange_fnc_kbTell;
};
case "TakeControl": {
	["to_intro","orange_escape"] call BIS_orange_fnc_kbTell;
};
case "Armed_1": {
	["ta_armed_1","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Armed_2": {
	["ta_armed_2","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Armed_3": {
	["ta_armed_3","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Armed_4": {
	["ta_armed_4","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Armed_5": {
	["ta_armed_5","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Armed_Loaded": {
	["ta_armed_loaded","orange_escape"] call BIS_orange_fnc_kbTell;
};
case "Unarmed_1": {
	["ta_unarmed_1","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Unarmed_2": {
	["ta_unarmed_2","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Unarmed_3": {
	["ta_unarmed_3","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Unarmed_4": {
	["ta_unarmed_4","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Unarmed_5": {
	["ta_unarmed_5","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Unarmed_Loaded": {
	["eve_unarmed_loaded","orange_escape"] call BIS_orange_fnc_kbTell;
};
case "Weapon_Dropped": {
	["ta_weapon_dropped","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Near_FIA": {
	["eve_near_fia","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "First_Blood": {
	["eve_first_blood","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Barricade": {
	["loc_barricade","orange_escape",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
};
case "Tree": {
	["loc_tree","orange_escape",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
};
case "IDAP_Worker": {
	["loc_idap_worker","orange_escape",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
};
case "Acctime": {
	["ex_acctime","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "FIA_Killed": {
	if (bis_isTarget) then {
		["eve_fia_killed_armed","orange_escape",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	} else {
		["eve_fia_killed_unarmed","orange_escape",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	};
};
case "Outro_Unarmed": {
	["cc_outro_unarmed","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Outro_Armed": {
	["cc_outro_armed","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "LeavingAO": {
	["ex_leaving_ao","orange_hiker"] call BIS_orange_fnc_kbTell;
};