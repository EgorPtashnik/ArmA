#include "\A3\Missions_F_Orange\Campaign\defineKB.inc"

BIS_fillerTime = time + 1000;

////////////////////////////////////////
//--- Intro
////////////////////////////////////////
case "Timeline": {
	["rbi_intro","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "Intro": {
	["oc_intro","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "TakeControl": {
	["to_intro","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "Map": {
	processDiaryLink createDiaryLink ["Tasks",player,""]; //--- Show tasks
	["ta_map","orange_airdrop"] call BIS_orange_fnc_kbTell;
	BIS_fillerTime = time;
};
case "Filler1": {
	["fil_backstory","orange_airdrop",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};
case "Filler2": {
	["fil_filler2","orange_airdrop",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};
case "Filler3": {
	["fil_filler3","orange_airdrop",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};

////////////////////////////////////////
//--- Events
////////////////////////////////////////
case "GetInCar": {
	["eve_get_in_car","orange_airdrop"] call BIS_orange_fnc_kbTell;
	BIS_fillerTime = time;
};
case "bis_drop_1": {
	["loc_bis_drop_a","orange_airdrop"] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};
case "bis_drop_2": {
	["loc_bis_drop_b","orange_airdrop"] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};
case "bis_drop_3": {
	["loc_bis_drop_c","orange_airdrop"] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};
case "bis_drop_4": {
	["loc_bis_drop_d","orange_airdrop"] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};
case "bis_drop_5": {
	["loc_bis_drop_e","orange_airdrop"] call BIS_orange_fnc_kbTell;
	bis_fillerTime = time;
};
case "Marked": {
	["ta_marked","orange_airdrop",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["WaitForPlane"] call bis_fnc_missionConversations;
};
case "MarkedCustom": {
	["ta_marked_custom","orange_airdrop",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["WaitForPlane"] call bis_fnc_missionConversations;
};
case "Smoke": {
	["ta_smoke","orange_airdrop",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "WaitForPlane": {
	["fil_wait_for_plane","orange_airdrop",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "AirDrop": {
	["ta_airdrop_starts","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_1": {
	["ta_bis_cargo_1","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_2": {
	["ta_bis_cargo_2","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_3": {
	["ta_bis_cargo_3","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_4": {
	["ta_bis_cargo_4","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_1_destroyed": {
	["ta_bis_cargo_1_destroyed","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_2_destroyed": {
	["ta_bis_cargo_2_destroyed","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_3_destroyed": {
	["ta_bis_cargo_3_destroyed","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "BIS_cargo_4_destroyed": {
	["ta_bis_cargo_4_destroyed","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "CargoDrowned": {
	["ta_cargo_drowned","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "FIA": {
	["eve_fia","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "FIA_KIA": {
	sleep 3;
	["ta_fia_killed","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "FIA_KIA_Continue": {
	sleep 3;
	["ta_fia_killed_continue","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "Flare": {
	["ta_flare","orange_airdrop"] call BIS_orange_fnc_kbTell;
	[["Weapons","Flares"]] call bis_fnc_advHint;
};
case "FlareGood": {
	if !(isnil "BIS_camera") exitwith {};
	["ta_flare_good","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "FlareBad": {
	if !(isnil "BIS_camera") exitwith {};
	["ex_flare_bad","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Outro": {
	["cc_outro","orange_airdrop",nil,nil,[0,5]] call BIS_orange_fnc_kbTell;
	sleep 2;
	if (true) exitwith {};

	["cc_outro","orange_airdrop"] spawn BIS_orange_fnc_kbTell;

	//--- Rain
	waituntil {missionnamespace getvariable ["bis_orange_kbCurrentID",-1] >= 6 || bis_orange_cameraDone};
	playsound ["Orange_Rain",true];
	waituntil {!bis_orange_kbSpeaking || bis_orange_cameraDone};

	//--- Bobcat
	if (bis_orange_cameraDone) exitwith {};
	playsound ["Orange_Bobcat_Start_Distant",true];
	_time = time + 1; waituntil {time > _time || bis_orange_cameraDone};

	["cc_outro_2","orange_airdrop"] call BIS_orange_fnc_kbTell;

	_time = time + 1; waituntil {time > _time || bis_orange_cameraDone};
	1 fadespeech 0;
	_time = time + 1; waituntil {time > _time || bis_orange_cameraDone};
};
case "CarWrecked": {
	["ex_vehicle_wrecked","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "GoatKilled": { // ToDo
	["ex_goat_killed","orange_airdrop"] call BIS_orange_fnc_kbTell;
};
case "LeavingAO": {
	["ex_leaving_ao","orange_hiker"] call BIS_orange_fnc_kbTell;
};