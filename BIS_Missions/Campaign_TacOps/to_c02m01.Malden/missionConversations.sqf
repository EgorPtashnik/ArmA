//["00_Introduction"] spawn BIS_fnc_missionConversations;
case "00_Inf_Opening":
{
	sleep 1;
	saveGame;
	sleep 1;
	playMusic "LeadTrack02_F_EXP";
	["ta_inf_opening","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

};

case "01_Inf_CASTanksGone":
{
	["eve_inf_cas","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

};

case "02_Inf_getHit":
{
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C02_CfgIdentities_Inf_Leader"];
	["eve_inf_player_wounded","TO_c02_m01"] call BIS_fnc_kbTell;
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_radio_a"];
};

case "03_Inf_MarshallLost":
{
	["ex_inf_player_apc_hit","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "04_Inf_leavingArea":
{
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C02_CfgIdentities_Inf_Leader"];
	["ex_inf_leaving_ao","TO_c02_m01"] call BIS_fnc_kbTell;
};


case "05_Inf_PozTakenAlpha":
{
	["ta_all_at_neutralized","TO_c02_m01"] call BIS_fnc_kbTell;

	//move marker on actual position
	"BIS_i_alpha_final" setMarkerPos getMarkerPos "BIS_NATO_tankSpawn";
	"BIS_i_crestone" setMarkerColor "colorBLUFOR";
	"BIS_i_echo_final" setMarkerPos getMarkerPos "BIS_NATO_Echo";
	"BIS_i_elbert" setMarkerColor "colorBLUFOR";

	saveGame;
	sleep 10;
	[30,BIS_invTarget,300] execVM "BIS_artilleryStrike.sqf";
	sleep 3;

	["eve_all_mortars_firing","TO_c02_m01"] call BIS_fnc_kbTell;
	sleep 10;
	["33_Spec_2ndMortarIntel"] spawn BIS_fnc_missionConversations;
	waitUntil {!BIS_artileryRunFirstime};

	// destroys mortars for effect
	{_x setDamage 1} foreach [BIS_Mortar01Gunner,BIS_CSAT_Mortar01];

	["eve_all_mortars_destroyed_a","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	If (count units group player < 4) then

		{
		saveVar "BIS_InfBadPersistence";
		_Hunter01 = [getMarkerPos "BIS_NATO_Backups", 272, "B_MRAP_01_F", west] call BIS_fnc_spawnVehicle;
		BIS_Hunter01 = _Hunter01 select 0;
		_BIS_Nato_InfantryReinf = [getMarkerPos "BIS_NATO_infantryAlpha", west, ["B_Soldier_GL_F","B_medic_F","B_soldier_AT_F"]] call BIS_fnc_spawnGroup;
		BIS_Reinf = units _BIS_Nato_InfantryReinf select 0;
		[driver BIS_Hunter01] join leader BIS_Reinf;
		{_x moveInCargo BIS_Hunter01} forEach units BIS_Reinf;
		_wp1 = group BIS_reinf addwaypoint [getMarkerPos "BIS_InfantryTask01b",0];
		_wp1 setWaypointStatements ["true", "units group BIS_Reinf join player;{_x action ['Eject', vehicle _x]} foreach crew BIS_Hunter01;['07_Inf_FoxtrotJoin'] spawn BIS_fnc_missionConversations;"];

		["ta_inf_attack_reinforcements_c","TO_c02_m01"] call BIS_fnc_kbTell;
		}

		else

		{
		["ta_inf_attack_reinforcements_b","TO_c02_m01"] call BIS_fnc_kbTell;
		["08_Inf_Yeach"] spawn BIS_fnc_missionConversations;
		};
};

case "06_Inf_PozTakenBravo":
{
	["in_inf_point_mitchell","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	//move marker on actual position
	"BIS_i_bravo_final" setMarkerPos getMarkerPos "BIS_InfantryTask01a";
	"BIS_i_mitchell" setMarkerColor "colorBLUFOR";


};

case "07_Inf_FoxtrotJoin":
{
	//delete marker for foxtrot squad
	deleteMarker "BIS_i_foxtrot_final";
	["ta_inf_friendlies_arrived","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "08_Inf_Yeach":
{
	["ex_inf_mortar_remark_a","TO_c02_m01"] call BIS_fnc_kbTell;

	["ex_inf_mortar_remark_b","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "09_Inf_BlackburnGone":
{
	//move marker on actual position

	"BIS_i_blackburn" setMarkerColor "colorBLUFOR";
	"BIS_i_alpha_final" setMarkerPos getMarkerPos "BIS_BlackburnGroupMarker";
	["ta_inf_reinforcements_cleared_a","TO_c02_m01"] call BIS_fnc_kbTell;

	If (count units group player > 1) then
	{
		sleep 5;
		["eve_inf_battle_cry","TO_c02_m01"] call BIS_fnc_kbTell;
	};

};

case "10_Inf_MedPosAlphaGood":
{
	["ta_inf_secure_medical_camp_a","TO_c02_m01"] call BIS_fnc_kbTell;
	["12_Inf_MedPosCrillon"] spawn BIS_fnc_missionConversations;
};

case "11_Inf_MedPosAlphaBad":
{
	["ta_inf_secure_medical_camp_b","TO_c02_m01"] call BIS_fnc_kbTell;
	["12_Inf_MedPosCrillon"] spawn BIS_fnc_missionConversations;
};

case "12_Inf_MedPosCrillon":
{
	["ta_inf_secure_medical_camp_c","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

};

case "13_Inf_EchoToAlphaMain":
{
	["eve_inf_medical_camp_support_a","TO_c02_m01"] call BIS_fnc_kbTell;

	If (count units group player > 1) then
	{
		["15_Inf_EchoToAlphaGood"] spawn BIS_fnc_missionConversations;
	}
	else
	{
		["16_Inf_EchoToAlphaBad"] spawn BIS_fnc_missionConversations;
	};
};

case "15_Inf_EchoToAlphaGood":
{
	["eve_inf_medical_camp_support_b","TO_c02_m01"] call BIS_fnc_kbTell;
	["17_Inf_EchoToAlphaEnd"] spawn BIS_fnc_missionConversations;
};

case "16_Inf_EchoToAlphaBad":
{
	["eve_inf_medical_camp_support_c","TO_c02_m01"] call BIS_fnc_kbTell;
	["17_Inf_EchoToAlphaEnd"] spawn BIS_fnc_missionConversations;
};

case "17_Inf_EchoToAlphaEnd":
{
	["eve_inf_medical_camp_support_d","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	["21_Inf_DeltaAvailable"] spawn BIS_fnc_missionConversations;
};

case "20_Inf_MedPosCaptured":
{
	["ta_inf_medical_camp_secured","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "21_Inf_DeltaGo":
{
	["sup_inf_delta_go","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "21_Inf_DeltaAvailable":
{
	["sup_inf_delta_available","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "22_Inf_FoundAmmo":
{
	["loc_inf_cache_discovered","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "23_Inf_FuelTruckExplodeByPlayer":
{
	["eve_inf_explosion_player","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "24_Inf_FuelTruckExplodeByAI":
{
	["eve_inf_explosion_ai","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "29_Inf_killWoundedEnemy":
{
	0 fadeMusic 0;
	5 fadeMusic 1;
	playMusic "LeadTrack01_F_Orange";
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C02_CfgIdentities_Inf_Leader"];
	["ex_inf_pow_killed","TO_c02_m01"] call BIS_fnc_kbTell;
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_radio_a"];
	5 fadeSound 0;
	sleep 10;
	setCustomMissionData ["WarCrime", missionNamespace getVariable ["STAT_ROLE", "NoRole"]];
	["WarCrime",false,true,false] call BIS_fnc_endMission;
};
case "30_Inf_DeltaETA":
{
	["eve_inf_delta_on_approach","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "31_Inf_DeltaInFight":
{
	["eve_inf_delta_attacking","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "32_Inf_DeltaClear":
{
	["eve_inf_delta_clear","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "33_Inf_DeltaRetreating":
{
	["eve_inf_delta_retreating","TO_c02_m01"] call BIS_fnc_kbTell;
};
//----------------------------
//SPECIAL UNIT
//----------------------------

case "01_Spec_Opening":
{
	sleep 3;

		// Turn off lights
	{
		private ["_lamp"];
		_lamp = _x;
		{_lamp setHit [format ["Light_%1_hitpoint", _x], 1]} forEach [1,2,3];
	} forEach BIS_lamps;

	["ta_sf_opening","TO_c02_m01"] call BIS_fnc_kbTell;
	saveGame;
};

case "02_Spec_MortarTruckToSafe":
{
	["ex_sf_mortar_truck_leaving","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "10_Spec_getHit":
{
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C03_CfgIdentities_Pariah_name"];
	["eve_sf_player_wounded","TO_c02_m01"] call BIS_fnc_kbTell;
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C03_Callsign_Pariah"];
};

case "12_Spec_detectedInBase":
{
	["ex_sf_camp_alarmed","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "13_Spec_TruckWithMortarDetected":
{
	["ex_sf_mortar_truck_detected","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	IF (!BIS_specialDetected) then
	{
		["ex_sf_mortar_truck_detected_silent","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	}
	else
	{
		["ex_sf_mortar_truck_detected_loud","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	};
};

case "14_Spec_whatIsTheStatus":
{
	["eve_sf_hurry_up_a","TO_c02_m01"] call BIS_fnc_kbTell;

	IF (count units group player > 1) then
	{
		player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C03_CfgIdentities_Pariah_name"];
		["eve_sf_hurry_up_a_remark","TO_c02_m01"] call BIS_fnc_kbTell;
		player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C03_Callsign_Pariah"];
	}
};

case "15_Spec_harryUp":
{
	["eve_sf_hurry_up_b","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "20_Spec_MortarsGoneGood":
{
	//cut other possible communications
	BIS_possibleSpeakers = [player,BIS_Guardian,BIS_Avenger];
	{_x kbRemoveTopic "TO_c02_m01_ta_sf_first_mortar_fail"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_eve_sf_cas_approaches_A"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_eve_sf_cas_approaches_B"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_eve_sf_cas_approaches_C"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_eve_sf_cas_approaches_D"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_ta_sf_mortar_fail_out_a"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_ta_sf_mortar_fail_out_b"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_eve_sf_cas_approaches_c"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_eve_sf_cas_approaches_d"} forEach BIS_possibleSpeakers;
	{_x kbRemoveTopic "TO_c02_m01_eve_sf_cas_approaches_out"} forEach BIS_possibleSpeakers;

	sleep 5;
	If (!alive BIS_CSAT_Truck01) then
	{
		//["68_Spec_MortarTruckGone"] spawn BIS_fnc_missionConversations;
	};

	If (!BIS_jetComming) then

	{
		["ta_sf_mortar_gone_a","TO_c02_m01"] call BIS_fnc_kbTell;
	}
	else
	{
		["ta_sf_mortar_gone_a","TO_c02_m01",["to_c02_m01_030_ta_sf_mortar_gone_a_GUARDIAN_1",("to_c02_m01_030_ta_sf_mortar_gone_a_GUARDIAN_2")]] call BIS_fnc_kbTell;
	};

	If ({alive _x} count units group player> 1) then
	{
		["21_Spec_OkWeGo"] spawn BIS_fnc_missionConversations;

		[
			WEST,
			"BIS_c02_m01_st02",
			[
				format [
							localize "STR_A3_TO_c02m01_Task02_SPEC_Description",
							"<marker name = 'BIS_Spec_TankArea'>",	// %1
							"</marker>"				// %2
						],
				"STR_A3_TO_c02m01_Task02_SPEC_Destination",
				nil
			],
			getMarkerPos "BIS_Spec_TankArea",
			true,
			nil,
			true,
			"search",
			false
		] call BIS_fnc_taskCreate;

		["BIS_c02_m01_st02", "ASSIGNED"] call BIS_fnc_taskSetState;

	}

	else

	{
		["22_Spec_WeCant"] spawn BIS_fnc_missionConversations;

		[
			WEST,
			"BIS_c02_m01_st02",
			[
				format [
							localize "STR_A3_TO_c02m01_Task02_SPEC_Description",
							"<marker name = 'BIS_Spec_TankArea'>",	// %1
							"</marker>"				// %2
						],
				"STR_A3_TO_c02m01_Task02_SPEC_Destination",
				nil
			],
			getMarkerPos "BIS_Spec_TankArea",
			true,
			nil,
			true,
			"search",
			false
		] call BIS_fnc_taskCreate;

		["BIS_c02_m01_st02", "ASSIGNED"] call BIS_fnc_taskSetState;

		//"BIS_area" setMarkerSize [150,100];

		[
			WEST,
			"BIS_c02_m01_st03",
			[
				format [
							localize "STR_A3_TO_c02m01_Task03_SPEC_Description",
							"<marker name = 'BIS_specStartPos'>",	// %1
							"</marker>"				// %2
						],
				"STR_A3_TO_c02m01_Task03_SPEC_Destination",
				nil
			],
			getMarkerPos "BIS_specStartPos",
			true,
			nil,
			true,
			"move",
			false
		] call BIS_fnc_taskCreate;

		["BIS_c02_m01_st03", "ASSIGNED"] call BIS_fnc_taskSetState;

	};
};

case "21_Spec_OkWeGo":
{
	["ta_sf_mortar_gone_b","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	sleep 10;
	saveGame;

};

case "22_Spec_WeCant":
{
	["ta_sf_mortar_gone_c","TO_c02_m01"] call BIS_fnc_kbTell;
	saveGame;
};

case "30_Spec_Tanks":
{
	["ta_sf_tanks_alone","TO_c02_m01"] call BIS_fnc_kbTell;

		//NATO Alpha Infantry
	_BIS_Nato_InfantryAlpha = [getMarkerPos "BIS_NATO_infantryAlpha", west, ["B_Soldier_SL_F","B_soldier_AR_F","B_Soldier_GL_F","B_HeavyGunner_F","B_medic_F","B_soldier_AT_F","B_Soldier_F","B_Soldier_F"]] call BIS_fnc_spawnGroup;
	BIS_Alpha = units _BIS_Nato_InfantryAlpha select 0;
	{_x allowFleeing 0} forEach units BIS_Alpha;

	//NATO Bravo Infantry
	_BIS_Nato_InfantryBravo = [getMarkerPos "BIS_NATO_infantryBravo", west, ["B_Soldier_SL_F","B_soldier_AR_F","B_Soldier_GL_F","B_HeavyGunner_F","B_medic_F","B_soldier_AT_F","B_Soldier_F","B_Soldier_F"]] call BIS_fnc_spawnGroup;
	BIS_Bravo = units _BIS_Nato_InfantryBravo select 0;
	{_x allowFleeing 0} forEach units _BIS_Nato_InfantryBravo;

	{_x allowDamage false} foreach units BIS_Alpha + units BIS_Bravo;
	_wp1 = group BIS_Alpha addwaypoint [getMarkerPos "BIS_Alamo",0];
	_wp1 = group BIS_Bravo addwaypoint [getMarkerPos "BIS_Alamo",0];
	_nic = execVM "areas\BIS_INF_createUnitInfantryOpening.sqf";

	saveGame;
};

case "31_Spec_2ndMortar":
{
	["eve_all_hurry_up_c_in","TO_c02_m01"] call BIS_fnc_kbTell;
	sleep 20;
	["33_Spec_2ndMortarIntel"] spawn BIS_fnc_missionConversations;

	[
		WEST,

		"BIS_c02_m01_st05",
		[
			format [
					localize "STR_A3_TO_c02m01_Task05_SPEC_Description",
					"<marker name = 'BIS_Spec_2ndMortarArea'>",	// %1
					"</marker>"				// %2
				],
		"STR_A3_TO_c02m01_Task05_SPEC_Destination",
		nil
		],
		getMarkerPos "BIS_CSAT_Mortar02",
		true,
		nil,
		true,
		"Destroy",
		false
	] call BIS_fnc_taskCreate;

	["BIS_c02_m01_st05", "ASSIGNED"] call BIS_fnc_taskSetState;

	_mrk = createMarker ["BIS_Spec_2ndMortarArea", [5111,4211,0]];
	"BIS_Spec_2ndMortarArea" setMarkerShape "ELLIPSE";
	"BIS_Spec_2ndMortarArea" setMarkerBrush "Solid";
	"BIS_Spec_2ndMortarArea" setMarkerColor "colorOPFOR";
	"BIS_Spec_2ndMortarArea" setMarkerSize [80,80];

};

case "33_Spec_2ndMortarIntel":
{
	BIS_Civilian setvariable ["bis_fnc_kbTellLocal_name", Localize "str_a3_to_c02_callsign_civil"];
	["eve_all_hurry_up_c_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "35_Spec_2ndMortarGone":
{
	["ta_sf_second_mortar_destroyed","TO_c02_m01"] call BIS_fnc_kbTell;
	saveGame;
};

case "40_Spec_ScarlightMortarFail":
{
	If (alive BIS_CSAT_Mortar01) then
	{
		["ta_sf_first_mortar_fail","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	};
	If (count units group player > 1) then
	{
		If (alive BIS_CSAT_Mortar01) then
		{
		["ta_sf_mortar_fail_out_a","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
		};
	}
	else
	{
		If (alive BIS_CSAT_Mortar01) then
		{
		["ta_sf_mortar_fail_out_b","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
		};
	};

};

case "45_Spec_jetETA":
{
	If (alive BIS_CSAT_Mortar01) then
	{
		["eve_sf_cas_approaches_a","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	};
	If (alive BIS_CSAT_Mortar01) then
	{
		If (player distance BIS_CSAT_Mortar01 < 100) then

		{
			["47_Spec_ToClose"] spawn BIS_fnc_missionConversations;
		}
		else
		{
			["48_Spec_Far"] spawn BIS_fnc_missionConversations;
		};
	};

};

case "46_Spec_jetETA2":
{
	["eve_sf_cas_30_seconds","to_c02_m01",nil,"side"] call BIS_fnc_kbTell;

};

case "47_Spec_ToClose":
{


	If (count units group player > 1) then
	{
		["eve_sf_cas_approaches_c","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	}
	else
	{
		["eve_sf_cas_approaches_d","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	};

	["49_Spec_JetEndCom"] spawn BIS_fnc_missionConversations;
};

case "48_Spec_Far":
{
	["eve_sf_cas_approaches_b","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["49_Spec_JetEndCom"] spawn BIS_fnc_missionConversations;
};

case "49_Spec_JetEndCom":
{
	If (alive BIS_CSAT_Mortar01) then
	{
		["eve_sf_cas_approaches_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	};
};

case "50_Spec_jetDone":
{
	["eve_sf_cas_successful_a","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "54_Spec_jetBreakBreakOK":
{
	["ex_sf_cas_not_required_a","TO_c02_m01"] call BIS_fnc_kbTell;

	["ex_sf_cas_not_required_a_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "55_Spec_jetBreakBreakLastSecond":
{
	["ex_sf_cas_not_required_a","TO_c02_m01"] call BIS_fnc_kbTell;

	["ex_sf_cas_not_required_close_a_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "56_Spec_jetBreakSecondTime":
{
	["ex_sf_cas_not_required_a","TO_c02_m01"] call BIS_fnc_kbTell;

	["ex_sf_cas_not_required_close_a_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "59_Spec_RetreatSquadNotSoGood":

{
	["ta_sf_safe_distance_group_dead","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	["65_Spec_RetreatedGuardianBad"] spawn BIS_fnc_missionConversations;

};

case "60_Spec_RetreatSquadBehind":
{
	["ta_sf_safe_distance_alone","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	If (!BIS_jetFiring02 and !BIS_jetFiring) then
	{
		["63_Spec_RetreatedGuardianGod"] spawn BIS_fnc_missionConversations;
	}
	else
	{
		["64_Spec_RetreatedGuardianMiddle"] spawn BIS_fnc_missionConversations;
	};
};

case "61_Spec_RetreatSquadWithHim":
{
	["ta_sf_safe_distance_group","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	If (!BIS_jetFiring02 and !BIS_jetFiring) then

	{
		["63_Spec_RetreatedGuardianGod"] spawn BIS_fnc_missionConversations;
	}
	else
	{
		["64_Spec_RetreatedGuardianMiddle"] spawn BIS_fnc_missionConversations;
	};
};

case "62_Spec_RetreatAlone":
{
	["ta_sf_safe_distance_group_dead","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	If (!BIS_jetFiring02 and !BIS_jetFiring) then
	{
		["66_Spec_RetreatAloneNotSoBad"] spawn BIS_fnc_missionConversations;
	}
	else
	{
		["65_Spec_RetreatedGuardianBad"] spawn BIS_fnc_missionConversations;
	};
};

case "63_Spec_RetreatedGuardianGod":
{
	["ta_sf_safe_distance_review_a","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["67_Spec_HQEnd"] spawn BIS_fnc_missionConversations;
};

case "64_Spec_RetreatedGuardianMiddle":
{
	["ta_sf_safe_distance_review_b","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["67_Spec_HQEnd"] spawn BIS_fnc_missionConversations;
};

case "65_Spec_RetreatedGuardianBad":
{
	["ta_sf_safe_distance_review_c","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["ta_sf_safe_distance_review_d","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["67_Spec_HQEnd"] spawn BIS_fnc_missionConversations;
};

case "66_Spec_RetreatAloneNotSoBad":
{
	["ta_sf_safe_distance_review_c","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["67_Spec_HQEnd"] spawn BIS_fnc_missionConversations;
};

case "67_Spec_HQEnd":
{
	["ta_sf_safe_distance_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "68_Spec_MortarTruckGone":
{
	["eve_sf_truck_destroyed","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "69_Spec_FoundAmmo":
{
	["loc_sf_cache_discovered","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "70_Spec_2ndMortarToLongFirst":
{
	If (alive BIS_CSAT_Mortar02_tuba) then
	{
		["ta_sf_second_mortar_fail","TO_c02_m01"] call BIS_fnc_kbTell;

		["72_Spec_2ndMortarToLongEnd"] spawn BIS_fnc_missionConversations;
	};
};

case "71_Spec_2ndMortarToLongTwice":
{
	If (alive BIS_CSAT_Mortar02_tuba) then
	{
		["ta_sf_second_mortar_fail_twice","TO_c02_m01"] call BIS_fnc_kbTell;

		["72_Spec_2ndMortarToLongEnd"] spawn BIS_fnc_missionConversations;
	};
};

case "72_Spec_2ndMortarToLongEnd":
{
	If (alive BIS_CSAT_Mortar02_tuba) then
	{
		["ta_sf_second_mortar_fail_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
	};
};

case "75_Spec_2ndMortarHarryUp":
{
	If (alive BIS_CSAT_Mortar02_tuba) then
	{
		["eve_sf_hurry_up_c","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

		If (count units group player > 1) then
		{
			["76_Spec_2ndMortarToLongEndGroup"] spawn BIS_fnc_missionConversations;
		}
		else
		{
			["77_Spec_2ndMortarToLongEndAlone"] spawn BIS_fnc_missionConversations;
		};
	};
};

case "76_Spec_2ndMortarToLongEndGroup":
{
	["eve_sf_hurry_up_d","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "77_Spec_2ndMortarToLongEndAlone":
{
	["eve_sf_hurry_up_e","TO_c02_m01"] call BIS_fnc_kbTell;
};

case "80_Spec_2ndMortarAirComming":
{
	If (alive BIS_CSAT_Mortar02_tuba) then
	{
		["eve_sf_cas_approaches_e","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

		If (player distance BIS_CSAT_Mortar02 < 100) then
		{
			If (count units group player > 1) then
			{
				If (alive BIS_CSAT_Mortar02_tuba) then
				{
					["82_Spec_2ndMortarAirCommingCloseGroup"] spawn BIS_fnc_missionConversations;
				};
			}
			else
			{
				If (alive BIS_CSAT_Mortar02_tuba) then
				{
					["81_Spec_2ndMortarAirCommingClose"] spawn BIS_fnc_missionConversations;
				};
			};
		}
		else
		{
			If (alive BIS_CSAT_Mortar02_tuba) then
			{
				["83_Spec_2ndMortarAirCommingFar"] spawn BIS_fnc_missionConversations;
			};
		};
	};
};

case "81_Spec_2ndMortarAirCommingClose":
{
	["eve_sf_cas_approaches_g","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["84_Spec_2ndMortarAirCommingEnd"] spawn BIS_fnc_missionConversations;
};

case "82_Spec_2ndMortarAirCommingCloseGroup":
{
	["eve_sf_cas_approaches_h","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["84_Spec_2ndMortarAirCommingEnd"] spawn BIS_fnc_missionConversations;

};

case "83_Spec_2ndMortarAirCommingFar":
{
	["eve_sf_cas_approaches_f","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

};

case "84_Spec_2ndMortarAirCommingEnd":
{
	["eve_sf_cas_approaches_i","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "85_Spec_2ndMortarAirHit":
{
	["eve_sf_cas_successful_b","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};
/*
case "86_Spec_2ndMortarSpoted":
{
	["eve_all_hurry_up_c_out","TO_c02_m01"] call BIS_fnc_kbTell;
};
*/
case "87_Spec_2ndMortarCancelLastSecond":
{
	["ex_sf_cas_not_required_B","TO_c02_m01"] call BIS_fnc_kbTell;

	["ex_sf_cas_not_required_close_b_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["ex_sf_cas_not_required_civilians","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "88_Spec_2ndMortarCancel":
{
	["ex_sf_cas_not_required_B","TO_c02_m01"] call BIS_fnc_kbTell;

	["ex_sf_cas_not_required_b_out","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;

	["ex_sf_cas_not_required_civilians","TO_c02_m01",nil,"side"] call BIS_fnc_kbTell;
};

case "90_Spec_leaveArea":
{
	player setvariable ["bis_fnc_kbTellLocal_name", Localize "STR_A3_TO_C03_CfgIdentities_Pariah_name"];
	["ex_sf_leaving_ao","TO_c02_m01"] call BIS_fnc_kbTell;
};

// if player kill civilians
case "18_Inf_PlayerKillCiv1st":
{
	["ex_inf_civilian_killed","to_c02_m02"] call BIS_fnc_kbTell;
};

case "19_Inf_PlayerKillCiv2nd":
{
	["ex_inf_second_civilian_killed","to_c02_m02"] call BIS_fnc_kbTell;
};

case "18_Spec_PlayerKillCiv1st":
{
	["ex_sf_civilian_killed","to_c02_m02"] call BIS_fnc_kbTell;
};

case "19_Spec_PlayerKillCiv2nd":
{
	["ex_sf_second_civilian_killed","to_c02_m02"] call BIS_fnc_kbTell;
};