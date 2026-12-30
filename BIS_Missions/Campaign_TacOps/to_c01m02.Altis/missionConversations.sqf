
//=========================================
//		FINAL CONVERSATIONS
//========================================

case "am_briefing": //6
{
	if (isnil "BIS_SkipCutscene") then
	{
		["am_briefing","to_c01_m02",["to_c01_m02_001_am_briefing_OLYMPOS_0",("to_c01_m02_001_am_briefing_OLYMPOS_5")],"DIRECT"] call BIS_fnc_kbTell;
	} else {
		["am_briefing","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
	};

};
case "ta_introduction":
{
	If (true) then {["ta_introduction","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;};
};
case "eve_sniper_invite":
{
	["eve_sniper_invite","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "eve_infantry_invite_a":
{
	["eve_infantry_invite_a","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "eve_infantry_invite_b":
{
	["eve_infantry_invite_b","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "eve_infantry_invite_c":
{
	["eve_infantry_invite_c","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "eve_mechanized_invite":
{
	["eve_mechanized_invite","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "eve_sniper_selected":
{
	["eve_sniper_selected","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "ta_sniper_briefing":
{
	["ta_sniper_briefing","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_sniper_planted":
{
	if !(ATTACK_STARTED) then
	{
		["ta_sniper_planted","to_c01_m02"] call BIS_fnc_kbTell;
	} else {
		["ta_sniper_planted","to_c01_m02",["to_c01_m02_010_ta_sniper_planted_MAVROS_0",("to_c01_m02_010_ta_sniper_planted_FALCON_0")]] call BIS_fnc_kbTell;
	};
};
case "eve_sniper_qrf_move_ambush_set":
{
	["eve_sniper_qrf_move_ambush_set","to_c01_m02"] call BIS_fnc_kbTell;
	if (isnil "BIS_planted") then
	{
		["eve_sniper_qrf_move_ambush_not_set","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
	}
};
case "eve_sniper_qrf_move_ambush_not_set":
{
	["eve_sniper_qrf_move_ambush_not_set","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_attack_started_a":
{
	["ta_attack_started_a","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_attack_started_b":
{
	["ta_attack_started_b","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_attack_started_c":
{
	["ta_attack_started_c","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_attack_started_d_a":
{
	["ta_attack_started_d_a","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
	sleep 7;
	["ta_attack_started_d_b","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
	sleep 7;
	tolh_testTimer = true;
	["inf_hq_orders_attack","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
	/*sleep 5;
	["ta_attack_started_d_b"] spawn BIS_fnc_missionConversations;
	sleep 5;
	["inf_hq_orders_attack"] spawn BIS_fnc_missionConversations;*/
};
case "ta_attack_started_d_b":
{
	["ta_attack_started_d_b","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_attack_started_forced":
{
	["ta_attack_started_forced","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "inf_hq_orders_attack":
{
	["inf_hq_orders_attack","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_infantry_convoy_secured":
{
	["ta_infantry_convoy_secured","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_sniper_convoy_secured":
{
	["ta_sniper_convoy_secured","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_sniper_won":
{
	["ta_sniper_won","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_sniper_reinforcements_moving":
{
	["eve_sniper_reinforcements_moving","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_infantry_selected":
{
	["ta_infantry_selected","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "ta_infantry_briefing":
{
	["ta_infantry_briefing","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_infantry_patrol":													//
{
	["eve_infantry_patrol","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_infantry_sniper_covered":
{
	["eve_infantry_sniper_covered","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_infantry_apc_support":
{
	["eve_infantry_apc_support","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_infantry_apc_depart":												//
{
	["eve_infantry_apc_depart","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_infantry_apc_destroyed":
{
	["eve_infantry_apc_destroyed","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_infantry_buildings":
{
	["ta_infantry_buildings","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_infantry_buildings_cleared":
{
	["ta_infantry_buildings_cleared","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_infantry_buildings_cleared_b":
{
	["ta_infantry_buildings_cleared_b","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_infantry_town_clear":
{
	["ta_infantry_town_clear","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_mechanized_selected":
{
	["ta_mechanized_selected","to_c01_m02",[],"DIRECT"] call BIS_fnc_kbTell;
};
case "ta_mechanized_briefing":
{
	["ta_mechanized_briefing","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_mechanized_disembark":
{
	["ta_mechanized_disembark","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
	sleep 7;
	["ta_mechanized_battle_cry"] spawn BIS_fnc_missionConversations;
};
case "ta_mechanized_battle_cry":
{
	["ta_mechanized_battle_cry","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_mechanized_checkpoint_clear":
{
	["ta_mechanized_checkpoint_clear","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_apc_arriving":
{
	["eve_mechanized_apc_arriving","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_mechanized_apc_arrived":
{
	["ta_mechanized_apc_arrived","to_c01_m02"] call BIS_fnc_kbTell;
	BIS_Rearm_info = TRUE;
};
case "ta_mechanized_defend_prepare":
{
	["ta_mechanized_defend_prepare","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_mechanized_town_support":
{
	["ta_mechanized_town_support","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_mechanized_town_cleared":
{
	["ta_mechanized_town_cleared","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_mechanized_counterattack_defeated_a":
{
	["ta_mechanized_counterattack_defeated_a","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_mechanized_counterattack_defeated_b":
{
	["ta_mechanized_counterattack_defeated_b","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_mechanized_counterattack_defeated_player":								//
{
	["ta_mechanized_counterattack_defeated_player","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_mechanized_fail":
{
	["ta_mechanized_fail","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_rearm":													//
{
	["eve_mechanized_rearm","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_mechanized_repair_info":
{
	["eve_mechanized_repair_info","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_mechanized_repaired_a":												//
{
	["eve_mechanized_repaired_a","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_repaired_b":												//
{
	["eve_mechanized_repaired_b","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_aiming_remark_a":
{
	["eve_mechanized_aiming_remark_a","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_mechanized_aiming_remark_b":
{
	["eve_mechanized_aiming_remark_b","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_mechanized_aiming_remark_c":
{
	["eve_mechanized_aiming_remark_c","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_mechanized_driver_pos":
{
	["eve_mechanized_driver_pos","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_mechanized_gunner_pos":
{
	["eve_mechanized_gunner_pos","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "eve_mechanized_leader_kia":												//
{
	["eve_mechanized_leader_kia","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_apc_immobile_ai":											//
{
	["eve_mechanized_apc_immobile_ai","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_apc_immobile_player":										//
{
	["eve_mechanized_apc_immobile_player","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_apc_immobile_player_out":									//
{
	["eve_mechanized_apc_immobile_player_out","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_apc_hit_player":
{
	["eve_mechanized_apc_hit_player","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_strider_player":
{
	["eve_mechanized_strider_player","to_c01_m02"] call BIS_fnc_kbTell;
};
case "eve_mechanized_strider_ai":
{
	["eve_mechanized_strider_ai","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_infantry_galati":
{
	["ta_infantry_galati","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "ta_sniper_no_stop":
{
	["ta_sniper_no_stop","to_c01_m02"] call BIS_fnc_kbTell;
};
case "ta_sniper_no_stop_first":
{
	["ta_sniper_no_stop_first","to_c01_m02"] call BIS_fnc_kbTell;
};
case "su_sniper_mechanized_artillery_in":
{
	["su_sniper_mechanized_artillery_in","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "su_sniper_mechanized_artillery_request_a":
{
	["su_sniper_mechanized_artillery_request_a","to_c01_m02"] call BIS_fnc_kbTell;
};
case "su_sniper_mechanized_artillery_request_b":
{
	["su_sniper_mechanized_artillery_request_b","to_c01_m02"] call BIS_fnc_kbTell;
};
case "su_sniper_mechanized_artillery_request_c":
{
	["su_sniper_mechanized_artillery_request_c","to_c01_m02"] call BIS_fnc_kbTell;
};
case "su_sniper_mechanized_artillery_fired_a":
{
	["su_sniper_mechanized_artillery_fired_a","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "su_sniper_mechanized_artillery_fired_b":
{
	["su_sniper_mechanized_artillery_fired_b","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};
case "su_sniper_mechanized_artillery_fired_c":
{
	["su_sniper_mechanized_artillery_fired_c","to_c01_m02",[],"SIDE"] call BIS_fnc_kbTell;
};

/*
bis_cobra_b disableai "anim";bis_cobra_b setpos getpos cursortarget; 0 = [] spawn {bis_cobra_b switchmove "Acts_SupportTeam_Back_StartMove"};

AmovPknlMstpSrasWrflDnon_AadjPpneMstpSrasWrflDright

AmovPknlMstpSrasWrflDnon_AmovPercMsprSrasWrflDf_2 // prebeh

AmovPknlMstpSrasWrflDnon_AmovPknlMevaSrasWrflDr // ukroky a strelba

cursorTarget playmove "Acts_AidlPercMstpSnonWnonDnon_warmup_5_out";cursortarget selectweapon (primaryWeapon cursortarget);cursortarget move getpos player;cursortarget enableAI "ANIM"



///////////////////////////////////////////////////
player addEventHandler
[
	"AnimStateChanged",
	{
		_this spawn
		{
			sleep 1;
			_anim = _this select 1;

			if (_anim == "ainvpknlmstpslaywrfldnon_medic" && !BIS_Healing) then
			{
				_sentece = selectrandom ["70_MI_Repairing_B","70_MI_Repairing_A"];
				[_sentece] spawn BIS_fnc_missionConversations;
			};
		};
}];

player addEventHandler ["HandleHeal",
{
	_this spawn
	{
	 	BIS_Healing = TRUE;
	  	params ["_injured","_healer"];
	 	 _damage = damage _injured;
	  	if (_injured == _healer) then
	  	{
		   	waitUntil {damage _injured != _damage};
		   	BIS_Healing = FALSE;
	  	};
 	};
}];

///////////////////////////////////////////////////

player addEventHandler ["AnimStateChanged", {

_anim = _this select 1;

 hint format ["%1",_anim];
}];


BIS_panduro_2 addEventHandler ["HandleHeal", {

  params ["_injured","_healer"];
  _damage = damage _injured;
	hint format ["%1,%2",_injured,healer];
}];


player addEventHandler ["HandleHeal",
{
	BIS_Healing = TRUE;
	params ["_injured","_healer"];
	_damage = damage _injured;
	if (player == _healer) then
	{
		waitUntil {damage _injured != _damage};
		BIS_Healing = FALSE;
	};
}];
