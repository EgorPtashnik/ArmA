//["00_Introduction"] spawn BIS_fnc_missionConversations;

/*

Victor 1 - player callsign
PAPA BEAR - HQ
Zulu - tank platoon attacking on Sofia
Yankee - tank section attacking with player through the valley
Charlie - APC crew hidden in the house, reporting to player scouts position.

*/
//opening speech with tank commander and engineer.
//character introducing, different between Rhino and Slammer (different tactic), set the main plot (beers issue).
case "01_TA_TD_Opening_speech":
{
	["ta_opening_speech","ta_showcase_tank_destroyers",["ta_showcase_tank_destroyers_001_ta_opening_speech_TDPLAYER_0",("ta_showcase_tank_destroyers_001_ta_opening_speech_TDPLAYER_4")],"direct"] call BIS_fnc_kbTell;
	["ta_opening_speech","ta_showcase_tank_destroyers",["ta_showcase_tank_destroyers_001_ta_opening_speech_TDHQ_0",(true)],"side"] call BIS_fnc_kbTell;
	["ta_opening_speech","ta_showcase_tank_destroyers",["ta_showcase_tank_destroyers_001_ta_opening_speech_TDZULU_2",(true)],"direct"] call BIS_fnc_kbTell;
	//at the end of conversation unlock the Rhino, tank commander is leaving, taks will change the place and icon
	BIS_AFV lock false;
	BIS_tdZulu_fake assignAsCargo BIS_NATO_t1;
	[BIS_tdZulu_fake] orderGetIn true;
	BIS_Wipeout deleteVehicleCrew driver BIS_Wipeout;
	deleteVehicle BIS_Wipeout;
	currentTask Player setSimpleTaskDestination [getPos BIS_AFV select 0, getPos BIS_AFV select 1, 3];
	currentTask player setSimpleTaskType "getIn";
};

//player reports, he is ready to action.
case "02_TA_TD_PlayerInRhino":
{
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_radio_v"];
	["am_player_in_rhino","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//update player task.
case "03_TA_TD_TaskUpdate":
{
	["am_task_update","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//player on position. chat with HQ and Charlie, task kill spotter added at the end of conversation
case "04_TA_TD_playerOnPosition":
{
	["ta_player_at_position","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
	BIS_tdZulu setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_radio_z"];
};

//harry up 1# NOTE: please keep it in one sentence!
case "05_TA_TD_harryUp1":
{
	["in_spotter_hurry_01","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//harry up 2# NOTE: please keep it in one sentence!
case "06_TA_TD_harryUp2":
{
	["in_spotter_hurry_02","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//player report to HQ, spotter is killed.
case "07_TA_TD_SpotterKilled":
{
	["ta_spotter_killed","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
	"08_TA_TD_CounterAttack" spawn BIS_fnc_missionConversations;
};


//HQ report incomming armored attack. follow player report to HQ spotter is killed
case "08_TA_TD_CounterAttack":
{
	["ta_counterattack_in","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
	["ta_counterattack_out","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;

	//-------------------- TASK -----------------------------
	"BIS_stopCounterattack" call BIS_fnc_missionTasks;
	//-------------------- TASK -----------------------------

	//PIP speech in case that player can have it.
	//if (isPipEnabled) then {"09_TA_TD_UAVpicture" spawn BIS_fnc_missionConversations;};
};

//Only in case that player have PIP on.
/*
case "09_TA_TD_UAVpicture":
{
	["ta_counterattack_uav","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
	waitUntil {!alive BIS_UAV};
	["ex_darter_destroyed","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};
*/
//player report that he eliminate enemy counterattack. HQ order all units to attack.
case "10_TA_TD_CounterAttackEliminated":
{
	["ta_counterattack_eliminated","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
	//-------------------- TASK -----------------------------
	"BIS_attack" call BIS_fnc_missionTasks;
	//-------------------- TASK -----------------------------
};


//player is tasked to destroy enemy anti aircraft position.
case "11_TA_TD_DestroyAA":
{
	["ta_destroy_aa","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//player confirm.
case "12_TA_TD_DestroyAAConfirmed":
{
	["ta_destroy_aa_confirmed","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;

};

//player don´t have MARUK missiles task canceled.
case "13_TA_TD_DestroyAAnoAmmoCanceled":
{
	["ta_destroy_aa_no_ammo","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//player weast all of his MARUK missiles and target is still alive.
case "14_TA_TD_DestroyAAmised":
{
	["ta_destroy_aa_missed","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//player hit the AA system by MARUK missile
case "15_TA_TD_DestoyAAdone":
{
	["ta_destroy_aa_complete","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//player reached the point where he will be re-tasked to help Zulu around Sofia
case "16_TA_TD_dispatch":
{
	["ta_redirect","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//ending speech with HQ
case "17_TA_TD_WinHQ":
{
	["ta_win_hq_in","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
	["am_win_zulu","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
	BIS_speechWithHQEnd = true;
	BIS_speechWithZuluEnd = true;
};

//ending speech player score less then ZULU
case "19_TA_TD_WinBetLower":
{
	["am_win_bet_lower","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
	BIS_speechKilsEnd = true;
};

//ending speech player score same as ZULU
case "20_TA_TD_WinBetEqual":
{
	["am_win_bet_equal","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
	BIS_speechKilsEnd = true;
};

//ending speech player score more then ZULU
case "21_TA_TD_WinBetHigher":
{
	["am_win_bet_higher","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
	BIS_speechKilsEnd = true;
};

// POTENTIAL EDGE CASES
//player killed goats on the hill before spotters tell him about them
case "24_TA_TD_GoatsKilled":
{
	["eve_goats_killed","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
	sleep 3;
};

//Engineer report player that he fix the FCS
case "25_TA_TD_FCSFixed":
{
	["in_fcs_repaired","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//player killed goats on the hill before spotters tell him about them
case "26_TA_TD_FCSDialogue":
{
	["eve_goats_killed_charlie","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//player lost Rhino before fight starts
case "29_TA_TD_RhinoLostAccident":
{
	["ex_rhino_lost_accident","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//player lost Rhino in fight.
case "30_TA_TD_RhinoLostFight":
{
	["ex_rhino_lost","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//player don't attacking on AA system too loong..
case "31_TA_TD_PlayerIgnoreAA":
{
	["ex_aa_ignored","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//NATO tanks durring fight in valley are destroyed.
case "32_TA_TD_NATOtanksLost":
{
	["ex_yankee_gone","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//ending speech with HQ all NATO tanks near Sofia was gone
case "33_TA_TD_WinZuluGone":
{
	["ex_win_zulu_gone","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//mortar is firing on player vehicle keep it in one line please
case "34_TA_TD_UnderMortarFire":
{
	["eve_player_target","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//Rhino is out of fuel
case "35_TA_TD_OutOfFuel":
{
	["ex_fuel_leak_fail","ta_showcase_tank_destroyers"] call BIS_fnc_kbTell;
};

//CSAT push throught
case "36_TA_TD_CSATseizeSofia":
{
	["ex_zulu_gone","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//loosing fuel
case "37_TA_TD_loosingFuelWarning":
{
	["ex_fuel_leak","ta_showcase_tank_destroyers",nil,"VEHICLE"] call BIS_fnc_kbTell;
};

//leavingOA
case "38_TA_TD_leavingOA":
{
	["ex_leaving_ao","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};

//leftOA
case "39_TA_TD_leftOA":
{
	["ex_left_ao","ta_showcase_tank_destroyers",nil,"SIDE"] call BIS_fnc_kbTell;
};