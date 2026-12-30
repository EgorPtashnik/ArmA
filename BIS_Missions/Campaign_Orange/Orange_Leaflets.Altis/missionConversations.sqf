#include "\A3\Missions_F_Orange\Campaign\defineKB.inc"

case "Timeline": {
	["rbi_intro","orange_leaflets"] call BIS_orange_fnc_kbTell;
};
case "Intro": {
	["oc_intro","orange_leaflets"] call BIS_orange_fnc_kbTell;
};
case "TakeControl": {
	["to_intro","orange_leaflets"] call BIS_orange_fnc_kbTell;
};
case "Leaflet": {
	["ta_leaflet","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Special_Car_1": {
	["eve_special_car_1","orange_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Special_Car_2": {
	["eve_special_car_2","orange_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Hint_Van": {
	["ex_hint_van","orange_leaflets"] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Hint_SUV": {
	["ex_hint_suv","orange_leaflets"] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Hint_Hatchback": {
	["ex_hint_hatchback","orange_leaflets"] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "In_Ambulance": {
	["eve_in_ambulance","orange_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "In_Van": {
	["eve_in_van","orange_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "In_SUV": {
	bis_timeFiller = time;
	sleep 6; //--- Wait for car alarm to be finished
	["eve_in_suv","orange_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "In_Hatchback": {
	["eve_in_hatchback","orange_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Filler_1": {
	["fil_context_filler_0","orange_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Filler_2": {
	["fil_loac_filler_1","orange_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
//case "Filler_3": {
//	["fil_filler_2","orange_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
//	bis_timeFiller = time;
//};
case "Filler_4": {
	["fil_filler_3","orange_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Earthquake_1": {
	["eve_earthquake","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Earthquake_2": {
	["eve_earthquake_2","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Vehicle_Destroyed": {
	["ex_vehicle_destroyed","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "All_Vehicles_Destroyed": {
	["ex_all_vehicles_destroyed","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["wrecked",false] call bis_fnc_endMission;
};
case "Barricade_Approached": {
	["eve_barricade_approached","orange_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Barricade_Connected": {
	["eve_loac_barricade_connected","orange_leaflets",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Barricade_Done": {
	["ta_barricade_built","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	sleep 20;
	["Moving_to_Minefield"] call bis_fnc_missionConversations;
};
case "Moving_to_Minefield": {
	["fil_moving_to_minefield","orange_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Near_Backpack": {
	["eve_near_backpack","orange_leaflets",KB_PRIORITY_FILLER_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "Mines_Equipped": {
	sleep 1.5;
	["eve_mines_equipped","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Mine_Placed": {
	["eve_mine_placed","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Mine_Placed_Bad": {
	["ex_mine_placed_bad","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Mines_Placed": {
	["ta_mines_placed","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["To_Quadbike"] call bis_fnc_missionConversations;
};
case "Mines_Placed_Bad": {
	["ex_mines_placed_bad","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["To_Quadbike"] call bis_fnc_missionConversations;
};
case "To_Quadbike": {
	["ta_to_quadbike","orange_leaflets"] call BIS_orange_fnc_kbTell;
};
case "In_Quadbike": {
	["eve_in_quadbike","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Barricade_On_Quadbike": {
	["loc_barricade_on_quadbike","orange_leaflets"] call BIS_orange_fnc_kbTell;
};
case "Quadbike_Destroyed": {
	["ex_quadbike_wrecked","orange_leaflets",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Moving_to_Castle": {
	["fil_moving_to_castle","orange_leaflets",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};
case "Outro": {
	["cc_outro","orange_leaflets",nil,KB_TIMEOUT_INSTANT] spawn BIS_orange_fnc_kbTell;

	//--- Rain
	waituntil {missionnamespace getvariable ["bis_orange_kbCurrentID",-1] >= 3 || bis_orange_cameraDone};
	playsound ["Orange_Rain",true];
	waituntil {!bis_orange_kbSpeaking || bis_orange_cameraDone};

	//--- Bobcat
	if (bis_orange_cameraDone) exitwith {};
	playsound ["Orange_Bobcat_Start_Close",true];
	1 fademusic 0;
	_time = time + 1; waituntil {time > _time || bis_orange_cameraDone};

	["cc_outro_2","orange_leaflets",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;

	_time = time + 1; waituntil {time > _time || bis_orange_cameraDone};
	1 fadespeech 0;
	_time = time + 1; waituntil {time > _time || bis_orange_cameraDone};
};

case "Home": {
	["loc_home","orange_leaflets"] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Hiker_Home": {
	["loc_hiker_home","orange_leaflets"] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
	case "Hiker": {
		["eve_hiker","orange_leaflets"] call BIS_orange_fnc_kbTell;
		bis_timeFiller = time;
	};
case "AAF_Outpost": {
	["loc_aaf_outpost","orange_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "FIA_Armory": {
	["loc_fia_armory","orange_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "Church": {
	["loc_church","orange_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "NGOCamp": {
	["loc_ngo_camp","orange_leaflets",KB_PRIORITY_FILLER_LOC] call BIS_orange_fnc_kbTell;
	bis_timeFiller = time;
};
case "LeavingAO": {
	["ex_leaving_ao","orange_hiker"] call BIS_orange_fnc_kbTell;
};