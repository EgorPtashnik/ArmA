/*=====================================================================
=======================================================================
=====================================================================*/

//["BR_BRIEFING_A"] spawn BIS_fnc_missionConversations;
case "br_briefing_a":
{
	["br_briefing_a","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
	//["BR_BRIEFING_A"] spawn BIS_fnc_showSubtitle;
};
//["BR_BRIEFING_B"] spawn BIS_fnc_missionConversations;
case "br_briefing_b":
{
	["br_briefing_b","to_c01_m01"] call BIS_fnc_kbTell;
	//["BR_BRIEFING_B"] spawn BIS_fnc_showSubtitle;
};
//["AM_AMBIENT_CONVERSATION_A"] spawn BIS_fnc_missionConversations;
case "am_ambient_conversation_a":
{
	["am_ambient_conversation_a","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["AM_AMBIENT_CONVERSATION_B"] spawn BIS_fnc_missionConversations;
case "am_ambient_conversation_b":
{
	["am_ambient_conversation_b","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["AM_AMBIENT_CONVERSATION_C"] spawn BIS_fnc_missionConversations;
case "am_ambient_conversation_c":
{
	["am_ambient_conversation_c","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["AM_AMBIENT_CONVERSATION_D"] spawn BIS_fnc_missionConversations;
case "am_ambient_conversation_d":
{
	["am_ambient_conversation_d","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["TA_INTRODUCTION_A"] spawn BIS_fnc_missionConversations;
case "ta_introduction_a":
{
	["ta_introduction_a","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["FIL_INTRODUCTION_B"] spawn BIS_fnc_missionConversations;
case "fil_introduction_b":
{
	["fil_introduction_b","to_c01_m01"] call BIS_fnc_kbTell;
};
//["FIL_INTRODUCTION_C"] spawn BIS_fnc_missionConversations;
case "fil_introduction_c":
{
	["fil_introduction_c","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_LOST_SQUAD"] spawn BIS_fnc_missionConversations;
case "ta_lost_squad":
{
	["ta_lost_squad","to_c01_m01"] call BIS_fnc_kbTell;
};
//["INF_SURVIVOR_SHOUTING_A"] spawn BIS_fnc_missionConversations;
case "inf_survivor_shouting_a":
{
	["inf_survivor_shouting_a","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["INF_SURVIVOR_SHOUTING_B"] spawn BIS_fnc_missionConversations;
case "inf_survivor_shouting_b":
{
	["inf_survivor_shouting_b","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["INF_SURVIVOR_SHOUTING_C"] spawn BIS_fnc_missionConversations;
case "inf_survivor_shouting_c":
{
	["inf_survivor_shouting_c","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["INF_SURVIVOR_SHOUTING_D"] spawn BIS_fnc_missionConversations;
case "inf_survivor_shouting_d":
{
	["inf_survivor_shouting_d","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["INF_SURVIVOR_SHOUTING_E"] spawn BIS_fnc_missionConversations;
case "inf_survivor_shouting_e":
{
	["inf_survivor_shouting_e","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["TA_HEALING"] spawn BIS_fnc_missionConversations;
case "ta_healing":
{
	["ta_healing","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["TA_MOVING_IN"] spawn BIS_fnc_missionConversations;
case "ta_moving_in":
{
	["ta_moving_in","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MOVING_A"] spawn BIS_fnc_missionConversations;
case "ta_moving_a":
{
	["ta_moving_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MOVING_B"] spawn BIS_fnc_missionConversations;
case "ta_moving_b":
{
	["ta_moving_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MOVING_OUT"] spawn BIS_fnc_missionConversations;
case "ta_moving_out":
{
	["ta_moving_out","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};

//["TA_SURVIVOR_KILLED"] spawn BIS_fnc_missionConversations;
case "ta_survivor_killed":
{
	["ta_survivor_killed","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["INF_CAPTIVES_INFO"] spawn BIS_fnc_missionConversations;
case "inf_captives_info":
{
	["inf_captives_info","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
	sleep 5;
	[
		WEST,
		["BIS_AT_3"],
		[
			localize "STR_A3_to_c01m01_Task_Captives_B_Description",
			localize "STR_A3_to_c01m01_Task_Captives_B_Title",
			nil
		],
		[BIS_RFspawn_2,false],
		false,
		nil,
		true,
		"unknown",
		false
	] call BIS_fnc_taskCreate;
};
//["TA_MOIRA_DETECTED_A"] spawn BIS_fnc_missionConversations;
case "ta_moira_detected_a":
{
	["ta_moira_detected_a","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_MOIRA_DETECTED_B"] spawn BIS_fnc_missionConversations;
case "ta_moira_detected_b":
{
	["ta_moira_detected_b","to_c01_m01"] call BIS_fnc_kbTell;
};

//["TA_GORGON_DETECTED"] spawn BIS_fnc_missionConversations;
case "ta_gorgon_detected":
{
	["ta_gorgon_detected","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_MG_DETECTED_A"] spawn BIS_fnc_missionConversations;
case "ta_mg_detected_a":
{
	["ta_mg_detected_a","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_MG_DETECTED_B"] spawn BIS_fnc_missionConversations;
case "ta_mg_detected_b":
{
	["ta_mg_detected_b","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_MG_DETECTED_C"] spawn BIS_fnc_missionConversations;
case "ta_mg_detected_c":
{
	["ta_mg_detected_c","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_MORTARS_DETECTED"] spawn BIS_fnc_missionConversations;
case "ta_mortars_detected":
{
	["ta_mortars_detected","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_CAPTIVES_DETECTED"] spawn BIS_fnc_missionConversations;
case "ta_captives_detected":
{
	["ta_captives_detected","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_CAPTIVES_DETECTED_CLOSE"] spawn BIS_fnc_missionConversations;
case "ta_captives_detected_close":
{
	["ta_captives_detected_close","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["TA_IFV_DESTROYED_ARTILLERY_A"] spawn BIS_fnc_missionConversations;
case "ta_ifv_destroyed_artillery_a":
{
	["ta_ifv_destroyed_artillery_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};

//["TA_IFV_DESTROYED_ARTILLERY_B"] spawn BIS_fnc_missionConversations;case "BR_BRIEFING_A":
case "ta_ifv_destroyed_artillery_b":
{
	["ta_ifv_destroyed_artillery_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_APC_DETROYED_ARTILLERY"] spawn BIS_fnc_missionConversations;
case "ta_apc_destroyed_artillery":
{
	["ta_apc_destroyed_artillery","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_IFV_DESTROYED_A"] spawn BIS_fnc_missionConversations;
case "ta_ifv_destroyed_a":
{
	["ta_ifv_destroyed_a","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_IFV_DESTROYED_B"] spawn BIS_fnc_missionConversations;
case "ta_ifv_destroyed_b":
{
	["ta_ifv_destroyed_b","to_c01_m01"] call BIS_fnc_kbTell;
};

//["TA_MG_DESTROYED_ARTILLERY_A"] spawn BIS_fnc_missionConversations;
case "ta_mg_destroyed_artillery_a":														//
{
	["ta_mg_destroyed_artillery_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MG_DESTROYED_ARTILLERY_B"] spawn BIS_fnc_missionConversations;
case "ta_mg_destroyed_artillery_b":														//
{
	["ta_mg_destroyed_artillery_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MG_DESTROYED_ARTILLERY_C"] spawn BIS_fnc_missionConversations;
case "ta_mg_destroyed_artillery_c":														//
{
	["ta_mg_destroyed_artillery_c","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MG_DESTROYED_A"] spawn BIS_fnc_missionConversations;

case "ta_mg_destroyed_a":
{
	["ta_mg_destroyed_a","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_MG_DESTROYED_B"] spawn BIS_fnc_missionConversations;
case "ta_mg_destroyed_b":														//
{
	["ta_mg_destroyed_b","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_MG_DESTROYED_C"] spawn BIS_fnc_missionConversations;
case "ta_mg_destroyed_c":														//
{
	["ta_mg_destroyed_c","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_CAPTIES_RESCUED_IN"] spawn BIS_fnc_missionConversations;
case "ta_captives_rescued_in":
{
	["ta_captives_rescued_in","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};

//["TA_CAPTIES_RESCUED_OUT"] spawn BIS_fnc_missionConversations;
case "ta_captives_rescued_out":
{
	["ta_captives_rescued_out","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["LOC_CAPTIVES_EXECUTED"] spawn BIS_fnc_missionConversations;
case "loc_captives_executed":														//
{
	["loc_captives_executed","to_c01_m01"] call BIS_fnc_kbTell;
};

//["EVE_MORTAR_REVEALED_GROUP"] spawn BIS_fnc_missionConversations;
case "eve_mortar_revealed_group":
{
	["eve_mortar_revealed_group","to_c01_m01"] call BIS_fnc_kbTell;
};
//["EVE_MORTAR_FIRED_A"] spawn BIS_fnc_missionConversations;
case "eve_mortar_fired_a":
{
	["eve_mortar_fired_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_MORTAR_FIRED_B"] spawn BIS_fnc_missionConversations;
case "eve_mortar_fired_b":														//
{
	["eve_mortar_fired_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};

//["EVE_MORTAR_FIRED_C"] spawn BIS_fnc_missionConversations;
case "eve_mortar_fired_c":
{
	["eve_mortar_fired_c","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};

case "eve_mortar_fired_c_out":
{
	["eve_mortar_fired_c_out","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};

//["EVE_MORTAR_FIRED_D"] spawn BIS_fnc_missionConversations;
case "ta_mortar_fired_d":
{
	["ta_mortar_fired_d","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_MORTAR_FIRED_END_A"] spawn BIS_fnc_missionConversations;
case "eve_mortar_fired_end_a":
{
	["eve_mortar_fired_end_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_MORTAR_FIRED_END_B"] spawn BIS_fnc_missionConversations;
case "eve_mortar_fired_end_b":														//
{
	["eve_mortar_fired_end_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_MORTAR_SECURED"] spawn BIS_fnc_missionConversations;
case "eve_mortar_secured":
{
	if (isnil "TOLH_ORINO_SECURED") then {
		["eve_mortar_secured","to_c01_m01"] call BIS_fnc_kbTell;
	}
	else
	{
		["eve_mortar_secured","to_c01_m01",["to_c01_m01_053_eve_mortar_secured_MAVROS_0",("to_c01_m01_053_eve_mortar_secured_OLYMPOS_0")]] call BIS_fnc_kbTell;
	};
};
//["SUP_ASSAULT_STARTS"] spawn BIS_fnc_missionConversations;
case "sup_assault_starts":
{
	["sup_assault_starts","to_c01_m01"] call BIS_fnc_kbTell;
};
//["EVE_ASSAULT_STARTS_HQ"] spawn BIS_fnc_missionConversations;
case "eve_assault_starts_hq":
{
	["eve_assault_starts_hq","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_ASSAULT_REPORTS"] spawn BIS_fnc_missionConversations;
case "eve_assault_reports":
{
	["eve_assault_reports","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_ORINO_SECURED"] spawn BIS_fnc_missionConversations;
case "ta_orino_secured":
{
	["ta_orino_secured","to_c01_m01"] call BIS_fnc_kbTell;
};
//["TA_ORINO_FAILED_OUT"] spawn BIS_fnc_missionConversations;
case "ta_orino_failed_out":
{
	["ta_orino_failed_out","to_c01_m01"] call BIS_fnc_kbTell;
};
//["EVE_CIVILIAN_PANICKED_A"] spawn BIS_fnc_missionConversations;
case "eve_civilian_panicked_a":														//
{
	["eve_civilian_panicked_a","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["EVE_CIVILIAN_PANICKED_B"] spawn BIS_fnc_missionConversations;
case "eve_civilian_panicked_b":														//
{
	["eve_civilian_panicked_b","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "eve_civilian":
{
	["eve_civilian","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
//["EVE_ORINO_CLEARED"] spawn BIS_fnc_missionConversations;
case "eve_orino_cleared":
{
	["eve_orino_cleared","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_ORINO_CLEARED_QRF"] spawn BIS_fnc_missionConversations;
case "eve_orino_cleared_qrf":
{
	["eve_orino_cleared_qrf","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_ORINO_CLEARED_MORTARS"] spawn BIS_fnc_missionConversations;
case "eve_orino_cleared_mortars":
{
	["eve_orino_cleared_mortars","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_PATROL_A"] spawn BIS_fnc_missionConversations;
case "eve_patrol_a":														//
{
	["eve_patrol_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_PATROL_B"] spawn BIS_fnc_missionConversations;
case "eve_patrol_b":														//
{
	["eve_patrol_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_SENTRY_A"] spawn BIS_fnc_missionConversations;
case "eve_sentry_a":														//
{
	["eve_sentry_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_SURRPRISED_A"] spawn BIS_fnc_missionConversations;
case "eve_surprised_a":														//
{
	["eve_surprised_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_SURRPRISED_B"] spawn BIS_fnc_missionConversations;
case "eve_surprised_b":														//
{
	["eve_surprised_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_PLAYER_WOUNDED"] spawn BIS_fnc_missionConversations;
case "eve_player_wounded":														//
{
	["eve_player_wounded","to_c01_m01"] call BIS_fnc_kbTell;
};
//["EVE_DEAD_MANS_CLICK"] spawn BIS_fnc_missionConversations;
case "eve_dead_mans_click":														//
{
	["eve_dead_mans_click","to_c01_m01"] call BIS_fnc_kbTell;
};
//["EVE_ENEMY_QRF"] spawn BIS_fnc_missionConversations;
case "eve_enemy_qrf":
{
	["eve_enemy_qrf","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["IN_CAPTIVES_LOCATION_IN"] spawn BIS_fnc_missionConversations;
case "in_captives_location_in":
{
	["in_captives_location_in","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["IN_CAPTIVES_LOCATION_UNAWARE"] spawn BIS_fnc_missionConversations;
case "in_captives_location_unaware":
{
	["in_captives_location_unaware","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["IN_CAPTIVES_LOCATION_OUT"] spawn BIS_fnc_missionConversations;
case "in_captives_location_out":
{
	["in_captives_location_out","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MORTAR_INFO_IN"] spawn BIS_fnc_missionConversations;
case "ta_mortar_info_in":
{
	["ta_mortar_info_in","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MORTAR_INFO_A"] spawn BIS_fnc_missionConversations;
case "ta_mortar_info_a":
{
	["ta_mortar_info_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MORTAR_INFO_B"] spawn BIS_fnc_missionConversations;
case "ta_mortar_info_b":
{
	["ta_mortar_info_b","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MORTAR_INFO_C"] spawn BIS_fnc_missionConversations;
case "ta_mortar_info_c":
{
	["ta_mortar_info_c","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["TA_MORTAR_INFO_OUT"] spawn BIS_fnc_missionConversations;
case "ta_mortar_info_out":
{
	["ta_mortar_info_out","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};

//["EVE_MORTAR_DESTROYED"] spawn BIS_fnc_missionConversations;
case "eve_mortar_destroyed":														//
{
	["eve_mortar_destroyed","to_c01_m01"] call BIS_fnc_kbTell;
};
//["SU_ARTILLERY_SUPPORT"] spawn BIS_fnc_missionConversations;
case "su_artillery_support":
{
	["su_artillery_support","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["SU_COORDINATES_A"] spawn BIS_fnc_missionConversations;
case "su_coordinates_a":
{
	["su_coordinates_a","to_c01_m01"] call BIS_fnc_kbTell;
};
//["SU_COORDINATES_B"] spawn BIS_fnc_missionConversations;
case "su_coordinates_b":
{
	["su_coordinates_b","to_c01_m01"] call BIS_fnc_kbTell;
};
//["SU_COORDINATES_C"] spawn BIS_fnc_missionConversations;
case "su_coordinates_c":
{
	["su_coordinates_c","to_c01_m01"] call BIS_fnc_kbTell;
};
//["SU_NO_COORDINATES"] spawn BIS_fnc_missionConversations;
case "su_no_coordinates":
{
	["su_no_coordinates","to_c01_m01"] call BIS_fnc_kbTell;
};
//["EX_SURVIVOR_TOO_LATE"] spawn BIS_fnc_missionConversations;
case "ex_survivor_too_late":
{
	["ex_survivor_too_late","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EX_LEAVING_AO"] spawn BIS_fnc_missionConversations;
case "ex_leaving_ao":														//
{
	["ex_leaving_ao","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EX_FRIENDLY_FIRE_A"] spawn BIS_fnc_missionConversations;
case "ex_friendly_fire_a":														//
{
	["ex_friendly_fire_a","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EX_CIVILIAN_KIA"] spawn BIS_fnc_missionConversations;
case "ex_civilian_kia":
{
	["ex_civilian_kia","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EX_CIVILIAN_KIA_END"] spawn BIS_fnc_missionConversations;
case "ex_civilian_kia_end":
{
	["ex_civilian_kia_end","to_c01_m01",[],"SIDE"] call BIS_fnc_kbTell;
};
//["EVE_STOLEN_APC"] spawn BIS_fnc_missionConversations;
case "eve_stolen_apc":
{
	["eve_stolen_apc","to_c01_m01"] call BIS_fnc_kbTell;
};
//["EVE_INTRODUCTION_HUB"] spawn BIS_fnc_missionConversations;
case "eve_introduction_hub":
{
	["eve_introduction_hub","to_c01_m01",[],"DIRECT"] call BIS_fnc_kbTell;
};
