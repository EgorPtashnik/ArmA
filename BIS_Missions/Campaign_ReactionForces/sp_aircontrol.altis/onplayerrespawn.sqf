waitUntil { !isNil "lxrf_supLowPrice" };

waituntil {!isNull findDisplay 46};
player setUnitTrait ["engineer",true];
player setUnitTrait ["UAVHacker", true];

player setvariable ["Deaths", (player getVariable ["Deaths",0]) + 1];

MENU_COMMS_1 =
[
	[localize "STR_LXRF_M_AC_SUP_types", false], //Falcon UCAV Air Support //
	[format [localize "STR_LXRF_M_AC_SUP_AmmoBox",lxrf_supLowPrice], [2], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supLowPrice) then {[nil,'Box_Cargo_Green_RF',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"],
	[format [localize "STR_LXRF_M_AC_SUP_GearBox",lxrf_supLowPrice], [3], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supLowPrice) then {[nil,'CargoNet_01_box_RF',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"],
	[format [localize "STR_LXRF_M_AC_SUP_Fuel",lxrf_supLowPrice], [4], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supLowPrice) then {[nil,'CargoNet_01_barrels_RF',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"],
	[format [localize "STR_LXRF_M_AC_SUP_Meds",lxrf_supLowPrice], [5], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supLowPrice) then {[nil,'Box_Cargo_Medical_RF',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"],
	[format [localize "STR_LXRF_M_AC_SUP_GearBox",lxrf_supHighPrice], [6], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supHighPrice) then {[nil,'B_Slingload_01_Cargo_F',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"],

	[format [localize "STR_LXRF_M_AC_SUP_AmmoBox",lxrf_supHighPrice], [7], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supHighPrice) then {[nil,'B_Slingload_01_Ammo_F',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"],

	[format [localize "STR_LXRF_M_AC_SUP_Fuel",lxrf_supHighPrice], [8], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supHighPrice) then {[nil,'B_Slingload_01_Fuel_F',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"],

	[format [localize "STR_LXRF_M_AC_SUP_Meds",lxrf_supHighPrice], [9], "", -5, [["expression", "if (player getVariable ['EXP',0] >= lxrf_supHighPrice) then {[nil,'B_Slingload_01_Medevac_F',player] remoteexec ['fn_SupplyRun',2];playsound 'additemok';player setvariable ['Requestor',true,true]} else {['REJECTED'] call fn_ac_notification};"]], "1", "1"]
];
MENU_COMMS_2 =
[
	[localize "STR_LXRF_M_AC_SUP_R2", false],
	[localize "STR_LXRF_M_AC_SUP_R2_CAS", [2], "", -5, [["expression", "[] spawn fn_ReaperCAS;"]], "1", "1"],
	[localize "STR_LXRF_M_AC_SUP_R2_LAND", [3], "", -5, [["expression", "[] spawn fn_ReaperLand;"]], "1", "1"],
	[localize "STR_LXRF_M_AC_SUP_R2_RTB", [4], "", -5, [["expression", "[] spawn fn_ReaperRTB;"]], "1", "1"],
	[localize "STR_LXRF_M_AC_SUP_R2_FOLLOW", [5], "", -5, [["expression", "[] spawn fn_ReaperFollow"]], "1", "1"],
	[toupper localize "str_a3_mp_groundsupport_modulemptypegroundsupport_ressuplytasks", [6], "", -5, [["expression", "[] spawn fn_ReaperSupplyRun;"]], "1", "1"], //str_a3_campaign_a_m04_supplies_title // str_a3_mp_groundsupport_modulemptypegroundsupport_ressuplytasks //str_a3_campaign_b_in_instructor_supplies
	[localize "STR_LXRF_M_AC_TaskTitle_MEDEVAC", [7], "", -5, [["expression", "[] spawn fn_ReaperMEDEVAC"]], "1", "1"]
];
if (ismultiplayer) then
{
	MENU_COMMS_2 =
	[
		[localize "STR_LXRF_M_AC_SUP_R2", false],
		[localize "STR_LXRF_M_AC_SUP_R2_CAS", [2], "", -5, [["expression", "[] spawn fn_ReaperCAS;"]], "1", "1"],
		[localize "STR_LXRF_M_AC_SUP_R2_LAND", [3], "", -5, [["expression", "[] spawn fn_ReaperLand;"]], "1", "1"],
		[localize "STR_LXRF_M_AC_SUP_R2_RTB", [4], "", -5, [["expression", "[] spawn fn_ReaperRTB;"]], "1", "1"],
		[toupper localize "str_a3_mp_groundsupport_modulemptypegroundsupport_ressuplytasks", [5], "", -5, [["expression", "[] remoteexec ['fn_ReaperSupplyRun',2];"]], "1", "1"], //str_a3_campaign_a_m04_supplies_title //str_a3_mp_groundsupport_modulemptypegroundsupport_ressuplytasks  //[] spawn fn_ReaperSupplyRun//str_a3_campaign_b_in_instructor_supplies
		[localize "STR_LXRF_M_AC_TaskTitle_MEDEVAC", [6], "", -5, [["expression", "[] spawn fn_ReaperMEDEVAC"]], "1", "1"]
	];
};

MENU_COMMS_3 =
[
	[localize "STR_LXRF_M_AC_SUP_SUP_Types", false],
	[format [localize "STR_LXRF_M_AC_SUP_UAV",100], [2], "", -5, [["expression", "[player,_pos] spawn fn_reqUAVrecon"]], "1", "1"],
	[format [localize "STR_LXRF_M_AC_SUP_Art",100], [3], "", -5, [["expression", "[player,_pos] spawn fn_reqArtillery"]], "1", "1"]
	//[format [localize "STR_LXRF_M_AC_SUP_Falcon",400,10], [4], "", -5, [["expression", "[missionnamespace getvariable ['lxRF_Falcon',objnull],player] spawn fn_uavFollow"]], "1", "1"]
];
//[player,"SupportFT_RTB",nil,nil,""] call BIS_fnc_addCommMenuItem;

player setUnitLoadout (player getVariable ["lxRF_Loadout",[]]);

if !(isMultiplayer) then
{	// in SP make PILOT from player (LOADOUT)
	player setUnitLoadout [["arifle_MXC_F","","","optic_Holosight",["30Rnd_65x39_caseless_mag",30],[],""],[],[],["U_B_HeliPilotCoveralls_MTP_RF",[["FirstAidKit",1],["30Rnd_65x39_caseless_mag",2,30],["Chemlight_green",1,1]]],["V_TacVest_khk",[["30Rnd_65x39_caseless_mag",1,30],["SmokeShellGreen",1,1],["SmokeShellBlue",1,1],["SmokeShellOrange",1,1],["Chemlight_green",1,1]]],[],"H_CrewHelmetHeli_B","",[],["ItemMap","","ItemRadio","ItemCompass","ItemWatch","NVGoggles"]];
};

//--- player will become leader of his own group (if not other players in group already (dynamic groups))
_playerUnits = (units group player) select {_x in (call bis_fnc_listplayers)};
if (count _playerUnits < 2) then
{
	if (leader group player != player) then {(group player) selectLeader player};
};

[] spawn fn_AC_wakingup;

sleep 2;

fn_HA_BoardIN foreach [player];
fn_HA_PylonChange foreach [player];
fn_HA_loadSupplies foreach [player];
fn_HA_Heal foreach [player];
fn_HAarmory foreach [player];
fn_HA_GetOut foreach [player];
fn_HA_MP_Req foreach [player];
fn_HA_Sol_Rec foreach [player];

//--- only MP later //TODO: remove 3d hint fast travel in SP
if ( hasInterface) then //isMultiplayer &&
{
	fn_HA_FastTravel foreach [player];
};
