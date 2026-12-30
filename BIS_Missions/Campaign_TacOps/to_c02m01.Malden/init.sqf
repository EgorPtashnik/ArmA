enableTeamSwitch false;
// Black screen, opening titles + logos
BIS_BlackScreen = ppEffectCreate ["colorCorrections", 1501];
BIS_BlackScreen ppEffectEnable true;
BIS_BlackScreen ppEffectAdjust [0, 0, 0, [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]];
BIS_BlackScreen ppEffectCommit 0;
BIS_plane03 = objNull;

//ammount of killed civilians
BIS_CivilKilledByPlayer = 0;

#include "AnimBriefing\initBriefing.sqf";

0 fadeSound 0;

// mission details
player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Situation_title",
		format [
			localize "STR_A3_TO_c02_m01_Situation",
			"<marker name='marker_112'>", 	// North group
			"</marker>",
			"<marker name='BIS_g_natoBeachArrow'>",		// South group
			"<marker name='BIS_g_airportRedCircle'>", 	// Airfield
			"<marker name='BIS_g_islandCsat_4'>",  		// La trinite
			"<marker name='BIS_g_lePortCircle'>",		// Harbour
			"<marker name='BIS_g_natoLePort_2_final'>"	// Camp Noe
		]
	]
];

BIS_CSAT_Wounded01 switchMove "Acts_InjuredLyingRifle01";
BIS_CSAT_Wounded02 switchMove "Acts_InjuredLyingRifle02";
BIS_CSAT_Wounded03 switchMove "Acts_InjuredLyingRifle02_180";

//delete fence and other staffs
{_x hideObjectglobal TRUE} foreach (nearestTerrainObjects [getpos BIS_baraknik02,[],5]);
{_x hideObjectglobal TRUE} foreach (nearestTerrainObjects [getpos BIS_baraknik02,["WALL"],50]);

BIS_Guardian setGroupID [localize "STR_A3_TO_C03_Callsign_Guardian","GroupColor0"];
BIS_Avenger setGroupID [localize "STR_A3_TO_C02_Callsign_Avenger","GroupColor0"];
BIS_BravoSpeaker setGroupID [localize "STR_A3_radio_b","GroupColor0"];
BIS_CharlieSpeaker setGroupID [localize "STR_A3_radio_c","GroupColor0"];
BIS_DeltaSpeaker setGroupID [localize "STR_A3_radio_d","GroupColor0"];
BIS_EchoSpeaker setGroupID [localize "STR_A3_radio_e","GroupColor0"];
BIS_FoxtrotSpeaker setGroupID [localize "STR_A3_radio_f","GroupColor0"];
BIS_Civilian setGroupID [localize "STR_A3_TO_C02_Callsign_Civil","GroupColor0"];

//attach mortar tube on offroad
BIS_CSAT_Mortar01 disableCollisionWith BIS_CSAT_Truck01;
BIS_Mortar01Gunner disableCollisionWith BIS_CSAT_Truck01;
BIS_CSAT_Mortar01 disableCollisionWith driver BIS_CSAT_Truck01;
BIS_Mortar01Gunner disableCollisionWith driver BIS_CSAT_Truck01;
BIS_CSAT_Mortar01 attachTo [BIS_CSAT_Truck01, [-0.40, -1.55, 0.05]];
BIS_CSAT_Mortar01 setDir (getDir BIS_CSAT_Truck01) - 150;
BIS_mortarDone = false;

BIS_CSAT_box01 disableCollisionWith BIS_CSAT_Truck01;
BIS_CSAT_box02 disableCollisionWith BIS_CSAT_Truck01;
BIS_CSAT_box01 attachTo [BIS_CSAT_Truck01, [-0.40, -0, -0.64]];
BIS_CSAT_box01 setDir 98;
BIS_CSAT_box02 attachTo [BIS_CSAT_Truck01, [0.40, -0, -0.64]];
BIS_CSAT_box02 setDir 82;

chem01 = "Chemlight_red" createVehicle getPos BIS_CSAT_Truck01;
chem01 attachTo [BIS_CSAT_Truck01, [0.00, -1.3, -0.70]];
chem02 = "Chemlight_red" createVehicle getPos BIS_CSAT_Truck01;
chem02 attachTo [BIS_CSAT_Truck01, [0.20, -0.3, -0.70]];

[] spawn
{
	waitUntil {BIS_mortarDetected};
	["13_Spec_TruckWithMortarDetected"] spawn BIS_fnc_missionConversations;
	If (difficulty < 2) then {["BIS_c02_m01_st01",[BIS_CSAT_Truck01,true]] call BIS_fnc_taskSetDestination};

};

// Build array of lamps in the town
BIS_lamps = nearestObjects [
	getMarkerPos "BIS_lights",
	[
		"Land_LampShabby_F",
		"Land_LampStreet_small_F",
		"Land_PowerPoleWooden_L_F",
		"Land_LampDecor_F",
		"Land_LampSolar_F",
		"Lamps_Base_F",
		"Land_LampAirport_F",
		"Land_LampSolar_F",
		"Land_LampStreet_F",
		"Land_LampStreet_small_F",
		"PowerLines_base_F",
		"Land_LampDecor_F",
		"Land_LampHalogen_F",
		"Land_LampHarbour_F",
		"Land_LampShabby_F",
		"Land_PowerPoleWooden_L_F",
		"Land_NavigLight",
		"Land_runway_edgelight",
		"Land_runway_edgelight_blue_F",
		"Land_Flush_Light_green_F",
		"Land_Flush_Light_red_F",
		"Land_Flush_Light_yellow_F",
		"Land_Runway_PAPI",
		"Land_Runway_PAPI_2",
		"Land_Runway_PAPI_3",
		"Land_Runway_PAPI_4",
		"Land_fs_roof_F", // Fuel station roof lights
		"Land_fs_sign_F"
	],
	3000
];

[] spawn
{
    waitUntil {BIS_CivilKilledByPlayer == 2};

    0 fadeMusic 0;
    5 fadeMusic 1;
    playMusic "LeadTrack01_F_Orange";
    5 fadeSound 0;
    sleep 10;
	setCustomMissionData ["WarCrime", missionNamespace getVariable ["STAT_ROLE", "NoRole"]];
    ["WarCrime",false,true,false] call BIS_fnc_endMission;
};