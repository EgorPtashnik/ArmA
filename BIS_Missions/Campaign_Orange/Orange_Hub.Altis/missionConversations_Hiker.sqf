case "orange_hiker_out": {
};
case "Call_Rejected": {
	["ex_call_1","orange_hub_hiker"] call BIS_orange_fnc_kbTell;
};

case "Reconnect": {
	["rtc_reconnect","orange_hiker",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["rtc_situation","orange_hiker"] call BIS_orange_fnc_kbTell;
};
case "Flashback": {
	["rtc_flashback","orange_hiker"] call BIS_orange_fnc_kbTell;
};
case "Mission": {
	["rtc_mission","orange_hiker"] call BIS_orange_fnc_kbTell;
};
case "Arrival": {
	["rtc_starting","orange_hiker"] call BIS_orange_fnc_kbTell;
};

//--- After cutscene
case "EOD_Equip": {
	METHOD_SAY(bis_driver)
	["to_intro_post_van","orange_hub_hiker",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	METHOD_AUTO(bis_driver)
};
case "EOD_Equipped": {
	METHOD_SAY(bis_driver)
	["eve_equipped","orange_hub_hiker",nil,KB_TIMEOUT_INSTANT,[0,0]] call BIS_orange_fnc_kbTell;
	METHOD_AUTO(bis_driver)
};
case "EOD_Equipped2": {
	["eve_equipped","orange_hub_hiker",nil,KB_TIMEOUT_INSTANT,[1]] call BIS_orange_fnc_kbTell;
};
case "Minefield_Entered": {
	["eve_minefield_entered","orange_hub_hiker",KB_PRIORITY_DEFAULT_LOC,nil,[0,1]] call BIS_orange_fnc_kbTell;
	sleep 2;
	["fil_asks_task","orange_hub_hiker",KB_PRIORITY_FILLER,KB_TIMEOUT_SHORT,[0,2]] call BIS_orange_fnc_kbTell;
};
case "Minefield_Entered_Unequipped": {
	["ex_entering_unequipped","orange_hub_hiker",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
//case "Road_Filler_Task": {
//	["fil_asks_task","orange_hub_hiker"] call BIS_orange_fnc_kbTell;
//};
case "Road_Filler_Role": {
	["fil_define_role","orange_hub_hiker",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Road_Filler_Bobcat": {
	["fil_bobcat","orange_hub_hiker",KB_PRIORITY_FILLER,nil,[0,3]] call BIS_orange_fnc_kbTell;
};
case "Road_Filler_Mines": {
	["fil_altis_mines","orange_hub_hiker",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Road_Filler_1": {
	["fil_task_filler","orange_hub_hiker",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Road_Filler_2": {
	["fil_task_filler_2","orange_hub_hiker",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Road_Checked": {
	["eve_road_checked","orange_hub_hiker",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Road_Aborted": {
	["ex_road_pirate","orange_hub_hiker",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "FindExplosives": {
	["ta_asks_task_2","orange_hub_hiker"] call BIS_orange_fnc_kbTell;
};
case "Memory_Fragment": {
	["eve_memory_mechanic","orange_hub_hiker",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Bobcat_Soldiers": {
	if !(isnil "bis_bobcatSoldiersPlayed") exitwith {};
	bis_bobcatSoldiersPlayed = true;
	bis_soldier = bis_bobcatSoldier_1;
	METHOD_SAY(bis_soldier)
	["loc_bobcat_soldiers","orange_hub_hiker",KB_PRIORITY_FILLER,KB_TIMEOUT_SHORT,nil,nil,true] call BIS_orange_fnc_kbTell;
};
case "Bodybags": {
	if !(isnil "bis_bodybagsPlayed") exitwith {};
	bis_bodybagsPlayed = true;
	bis_soldier = bis_mort_2;
	METHOD_SAY(bis_soldier)
	["ex_step_bodybag","orange_hub_hiker",KB_PRIORITY_FILLER,KB_TIMEOUT_SHORT,nil,nil,true] call BIS_orange_fnc_kbTell;
};