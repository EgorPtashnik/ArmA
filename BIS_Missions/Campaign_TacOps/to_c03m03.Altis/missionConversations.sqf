case "00_animBrief": {
	["br_briefing_a","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;

	if (!isNil "BIS_to_mortarSaved" && {BIS_to_mortarSaved}) then {
		["br_briefing_mortar_saved","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
	};
	["br_briefing_b","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;

	private _casualties = 0;
	switch (_casualties) do {
		case 0: {
			["br_briefing_numbers_good","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
		};
		case 1: {
			["br_briefing_numbers_satisfactory","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
		};
		case 2: {
			["br_briefing_numbers_badly","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
		};
	};
};

case "01_preparing": {
	["ta_intro_start","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "05_orders": {
};
case "10_go": {
};

case "15_firstContact": {
	["eve_contact_chalkeia_alpha","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "20_bravoContact": {
	["eve_contact_chalkeia_bravo","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "25_charlieContact": {
	["eve_contact_chalkeia_charlie","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};

// Locations captured
case "20_phoenixCaptured": {
	["eve_position_captured_a","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "25_stLouisCaptured": {
	["eve_position_captured_b","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "30_sanJoseCaptured": {
	["eve_position_captured_c","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "35_miamiCaptured": {
	["eve_position_captured_d","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "40_bostonCaptured": {
	["eve_position_captured_e","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "45_dallasCaptured": {
	["eve_position_captured_f","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "50_houstonCaptured": {
	["eve_position_captured_h","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "55_atlantaCaptured": {
	["eve_position_captured_g","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};

// Tigris troubles
case "61_tigrisSpotted": {
	["ta_tigris_spotted_guardian","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;

	if ({alive _x} count units BIS_groupAlpha > 0) then {
		["ta_tigris_advice_lt_alive","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
	};
};
case "60_tigrisLocated": {
};
case "63_tigrisAttacking": {
	["eve_tigris_attacking","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "65_tigrisMoved": {
};
case "65_tigrisDestroyed": {
	["ta_tigris_destroyed","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};

// Counterattack
case "67_counterattack": {
	["ta_enemy_reinforcements","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "68_holdOn": {
	["ta_enemy_reinforcements_inbound","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
	sleep 3;
	["ta_enemy_reinforcements_inbound_guardian","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};

// Mission ending - good
case "70_supportIncomming": {
	["eve_airstrike_available","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "75_supportActive": {
};
case "72_townCleared": {
};
case "80_victory": {
	["ta_chalkeia_captured","to_c03_m03",[["guardian",0],["guardian",2]],"side"] call BIS_fnc_kbTell;
};

// Mission ending - bad
case "90_enemyArrived": {
};
case "92_evacOrdered": {
	["ta_evacuate_opportunity","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "95_evacIncomming": {
	["eve_ctrg_rv","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "100_evacDone": {
};

//Squad problems
case "x01_alphaTroubles": {
	["eve_casualties_chalkeia_alpha","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "x05_bravoTroubles": {
	["eve_casualties_chalkeia_bravo","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "x10_charlieTroubles": {
	["eve_casualties_chalkeia_charlie","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};

case "x15_alphaLost": {
	["eve_lost_chalkeia_alpha","to_c03_m03",nil,"side"] call BIS_fnc_kbTell;
};
case "x20_bravoLost": {
	["eve_lost_chalkeia_bravo","to_c03_m03",[["GUARDIAN",0],["GUARDIAN",0]],"side"] call BIS_fnc_kbTell;
	sleep 2;
	["eve_lost_chalkeia_bravo","to_c03_m03",[["GUARDIAN",1],["GUARDIAN",1]],"side"] call BIS_fnc_kbTell;
	sleep 3;
	["eve_lost_chalkeia_bravo","to_c03_m03",[["GUARDIAN",2],["GUARDIAN",2]],"side"] call BIS_fnc_kbTell;
	sleep 2;
	["eve_lost_chalkeia_bravo","to_c03_m03",[["GUARDIAN",3],["GUARDIAN",3]],"side"] call BIS_fnc_kbTell;
};
case "x25_charlieLost": {
	["eve_lost_chalkeia_charlie","to_c03_m03",[["GUARDIAN",0],["GUARDIAN",0]],"side"] call BIS_fnc_kbTell;
	sleep 3;
	["eve_lost_chalkeia_charlie","to_c03_m03",[["GUARDIAN",1],["GUARDIAN",1]],"side"] call BIS_fnc_kbTell;
	sleep 2;
	["eve_lost_chalkeia_charlie","to_c03_m03",[["GUARDIAN",2],["GUARDIAN",2]],"side"] call BIS_fnc_kbTell;
	sleep 3;
	["eve_lost_chalkeia_charlie","to_c03_m03",[["GUARDIAN",3],["GUARDIAN",3]],"side"] call BIS_fnc_kbTell;
};

case "x30_LostAPC": {
};
