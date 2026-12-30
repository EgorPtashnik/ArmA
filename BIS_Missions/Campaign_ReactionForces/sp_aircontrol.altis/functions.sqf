/*-------------------------------------------------------
	Air Control Functions
	Author: Chris Jansen
-------------------------------------------------------*/
#define GET_EDITOR_PREVIEW(x) getText (configFile >> "CfgVehicles" >> x >> "editorPreview")

//--- hostile setup
lxRF_enUnits = [];
lxRF_enUnitsTier2 = [];
lxRF_enVehs = [];
lxRF_enAPCs = [];
lxRF_enHeavy = [];
lxRF_enAA = [];
lxRF_enTurrets = []; //I_static_AT_F
lxRF_enQRFtruck = [];
lxRF_enSupports = [];
lxRF_enSpecOpsUnits = [];
lxRF_enHelos = [];
lxRF_enHVT = [];
lxrf_enUAV = [];
lxrf_enBoats = [];

//--- friendly setup
lxRF_friendlyUnits = ["B_soldier_AR_F","B_medic_F","B_engineer_F","B_soldier_exp_F","B_Soldier_GL_F","B_HeavyGunner_F","B_soldier_M_F","B_soldier_AT_F","B_officer_F","B_Soldier_F","B_soldier_LAT_F","B_soldier_LAT2_F","B_Sharpshooter_F","B_Soldier_SL_F","B_Soldier_TL_F"];
lxRF_UnitsTier2  = ["B_HeavyGunner_F","B_soldier_AT_F","B_soldier_LAT_F","B_soldier_LAT2_F","B_soldier_AT_F"];
lxRF_SpecOpsUnits = ["B_QRF_Sharpshooter_RF","B_QRF_Soldier_RF","B_QRF_Soldier_AR_RF","B_recon_JTAC_F","B_recon_M_F","B_recon_LAT_F","B_ghillie_ard_F","B_Recon_Sharpshooter_F","B_recon_medic_F","B_recon_F","B_Patrol_Soldier_A_F","B_Patrol_Engineer_F","B_Patrol_HeavyGunner_F","B_Patrol_Soldier_MG_F","B_Patrol_Soldier_M_F","B_Patrol_Soldier_AT_F","B_Patrol_Soldier_TL_F","B_Patrol_Soldier_UAV_F","B_QRF_Soldier_RF","B_QRF_Soldier_AR_RF"];
lxRF_friendlyVehs = ["B_MRAP_01_gmg_F","B_MRAP_01_hmg_F","B_LSV_01_armed_F","B_LSV_01_AT_F","B_Pickup_mmg_rf"];
lxRF_frSupports = ["B_Truck_01_fuel_F","B_Truck_01_ammo_F","B_Truck_01_Repair_F"];
lxRF_friendlyAPCs = ["B_APC_Wheeled_01_cannon_F","B_APC_Wheeled_01_cannon_F","B_AFV_Wheeled_01_up_cannon_F","B_APC_Tracked_01_rcws_F"];
lxRF_friendlyHeavy = ["B_MBT_01_TUSK_F"];
lxRF_friendlyTurrets = ["B_HMG_01_high_F","B_GMG_01_high_F"]; //B_static_AT_F
lxRF_QRFtruck = ["B_Truck_01_covered_F"];
lxRF_frHelos = ["B_Heli_EC_03_RF","B_Heli_Transport_01_F"];

// WS compatibility
if (isClass (configfile >> "CfgPatches" >> "data_f_lxWS")) then
{
	lxRF_friendlyAPCs append ["APC_Wheeled_01_atgm_base_lxWS"];
};

// EF compatibility
if (isClass (configfile >> "CfgPatches" >> "EF_Data")) then
{
	lxRF_friendlyVehs append ["EF_B_MRAP_01_AT_NATO", "EF_B_MRAP_01_FSV_NATO", "EF_B_MRAP_01_LAAD_NATO"];
	lxRF_friendlyAPCs append ["EF_B_AAV9_MJTF_Des", "EF_B_AAV9_50mm_MJTF_Des"];
};

//--- Artillery types
lxRF_ArtiLight = ["B_TwinMortar_RF"];//"B_Mortar_01_F"
lxRF_enArtiLight = [];

lxRF_Arti = ["B_MBT_01_mlrs_F","B_MBT_01_arty_F"]; //"",
lxRF_enArti = [];// "I_Truck_02_MRL_F" //I_TwinMortar_RF

//--- If player enters base behind enemy line
lxRF_enBaseVeh = [];

_sideParam = "lxRF_EnFaction" call BIS_fnc_getParamValue;
switch (_sideParam) do
{
    case 0:
    {	//--- AAF
		lxRF_enUnits = ["I_Soldier_SL_F","I_soldier_F","I_Soldier_LAT_F","I_Soldier_M_F","I_Soldier_TL_F","I_Soldier_AR_F","I_Soldier_A_F","I_medic_F"];
		lxRF_enUnitsTier2 = ["I_Soldier_LAT_F","I_Soldier_LAT_F"];
		lxRF_enVehs = ["I_MRAP_03_gmg_F","I_MRAP_03_hmg_F","I_pickup_hmg_rf","I_pickup_hmg_rf","I_UGV_01_rcws_F"];
		lxRF_enAPCs = ["I_APC_Wheeled_03_cannon_F","I_APC_tracked_03_cannon_F","I_LT_01_cannon_F"];
		lxRF_enHeavy = ["I_MBT_03_cannon_F"];
		lxRF_enAA = ["I_Pickup_aat_rf","I_LT_01_AA_F"];
		lxRF_enAAR = ["O_Radar_System_02_F"];
		lxRF_enTurrets = ["I_HMG_02_high_F","I_HMG_01_high_F","I_GMG_01_high_F"]; //I_static_AT_F
		lxRF_enQRFtruck = ["I_Truck_02_covered_F"];
		lxRF_enSupports = ["I_Truck_02_ammo_F","I_Truck_02_fuel_F","I_Truck_02_box_F"];
		lxRF_enSpecOpsUnits = ["I_Soldier_SL_F","I_soldier_F","I_Soldier_LAT_F","I_Soldier_M_F","I_Soldier_TL_F","I_Soldier_AR_F","I_Soldier_A_F","I_medic_F","I_ghillie_ard_F","I_Spotter_F","I_ghillie_sard_F"];
		lxRF_enHelos = ["I_Heli_Transport_02_F","I_Heli_light_03_dynamicLoadout_F"];
		lxRF_enHVT = ["I_Story_Colonel_F"];
		lxrf_enUAV = ["I_UGV_01_rcws_F"];
		lxRF_enArtiLight = ["I_Mortar_01_F"];
		lxRF_enArti = ["I_G_Pickup_mrl_rf","I_Truck_02_MRL_F"];
		lxRF_enBaseVeh = ["I_APC_Wheeled_03_cannon_F","I_APC_Wheeled_03_cannon_F","I_MBT_03_cannon_F","I_APC_tracked_03_cannon_F"];
		lxrf_enBoats = ["I_Boat_Armed_01_minigun_F"];
		lxRF_aaSol = ["I_Soldier_AA_F"];

		if (isClass (configfile >> "CfgPatches" >> "data_f_lxWS")) then
		{
			lxRF_enAA append ["I_A_Truck_02_aa_lxWS"];
		};
    };
    case 1:
    {	//--- CSAT
        lxRF_enUnits = ["O_Soldier_SL_F","O_Soldier_AR_F","O_HeavyGunner_F","O_Soldier_AAR_F","O_soldier_M_F","O_Sharpshooter_F","O_Soldier_LAT_F","O_medic_F"];
		lxRF_enUnitsTier2 = ["O_Soldier_AT_F","O_Soldier_HAT_F","O_Sharpshooter_F","O_HeavyGunner_F"];
		lxRF_enVehs = ["O_MRAP_02_gmg_F","O_MRAP_02_hmg_F","O_LSV_02_armed_F","O_LSV_02_AT_F","O_UGV_01_rcws_F"];
		lxRF_enAPCs = ["O_APC_Wheeled_02_rcws_v2_F","O_APC_Wheeled_02_rcws_v2_F","O_APC_Tracked_02_cannon_F"];
		lxRF_enHeavy = ["O_MBT_02_cannon_F","O_MBT_02_railgun_F","O_MBT_04_cannon_F","O_MBT_04_command_F"];
		lxRF_enAA = ["O_SAM_System_04_F","O_APC_Tracked_02_AA_F"]; //,"O_Radar_System_02_F"
		lxRF_enAAR = ["O_Radar_System_02_F"];
		lxRF_enTurrets = ["O_HMG_01_high_F","O_HMG_01_high_F","O_GMG_01_high_F"]; //O_static_AT_F
		lxRF_enQRFtruck = ["O_Truck_03_covered_F","O_Truck_03_transport_F","O_Truck_02_transport_F","O_Truck_02_covered_F"];
		lxRF_enSupports = ["O_Truck_02_Ammo_F","O_Truck_02_fuel_F","O_Truck_02_box_F","O_Truck_03_ammo_F","O_Truck_03_fuel_F","O_Truck_03_repair_F"];
		lxRF_enSpecOpsUnits = ["O_V_Soldier_Exp_hex_F","O_V_Soldier_JTAC_hex_F","O_V_Soldier_M_hex_F","O_V_Soldier_hex_F","O_V_Soldier_Medic_hex_F","O_V_Soldier_LAT_hex_F","O_V_Soldier_TL_hex_F","O_QRF_Soldier_AR_RF","O_QRF_medic_RF","O_QRF_Soldier_GL_RF","O_QRF_Soldier_RF","O_QRF_Soldier_HAT_RF","O_QRF_soldier_M_RF","O_QRF_Soldier_SL_RF","O_QRF_Soldier_UAV_RF"];
		lxRF_enHelos = ["O_Heli_Transport_04_covered_F","O_Heli_Light_02_dynamicLoadout_F","O_Heli_Attack_02_dynamicLoadout_F"];
		lxRF_enHVT = ["O_Officer_Parade_Veteran_F"];
		lxrf_enUAV = ["O_UGV_01_rcws_F"];
		lxRF_enArtiLight = ["O_Mortar_01_F"];
		lxRF_enArti = ["O_MBT_02_arty_F","O_G_Pickup_mrl_rf"];
		lxRF_enBaseVeh = ["O_MBT_02_cannon_F","O_MBT_02_railgun_F","O_MBT_04_cannon_F","O_MBT_04_command_F"];
		lxrf_enBoats = ["O_Boat_Armed_01_hmg_F"];
		lxRF_aaSol = ["O_Soldier_AA_F"];

		if (isClass (configfile >> "CfgPatches" >> "data_f_lxWS")) then
		{
			lxRF_enVehs append ["O_APC_Wheeled_02_hmg_lxWS"];
			lxRF_enAPCs append ["O_APC_Tracked_02_30mm_lxWS"];
		};
    };
};

//--- laptops for motorPool
lxRF_mpLPT = missionNamespace getvariable ["lxRF_mpLPT",[lxRF_MP]];
lxRF_recLPT = missionNamespace getvariable ["lxRF_recLPT",[lxRF_RC]];
lxRF_RepairPoints = missionNamespace getvariable ["lxRF_RepairPoints",[lxRF_RepairSpot]];
lxRF_FTs = missionNamespace getvariable ["lxRF_FTs",[lxRF_FT]];
lxRF_VAs = missionNamespace getvariable ["lxRF_VAs",[lxRF_VA]];
lxRF_Heals = missionNamespace getvariable ["lxRF_Heals",[lxRF_Heal]];

fn_createBaseMarkers =
{
	params ["_base"];
	_check = format ["lxRF_mrk%1",_base];
	_mrk = createMarker [format ["lxRF_mrk%1",_base], _base];
	_mrk setMarkerShape "ELLIPSE";
	_mrk setMarkerBrush "DIAGGRID";
	_mrk setMarkerSize [-700, -700];
	_mrk setMarkerAlpha 0.22;
	_color = "";
	if (_base getvariable ["lxRF_Hostile",true]) then {_color = "ColorOpfor"} else {_color = "ColorKhaki"}; //Colorwest
	_mrk setMarkerColor _color;

	_adasymbol = createMarker [format ["lxRF_mrkADA_%1",_base],[((getpos _base) select 0) + 100, (getpos _base) select 1]];
	_adaSymbolCount = createMarker [format ["lxRF_mrkADACount_%1",_base],[((getpos _base) select 0) + 100, (getpos _base) select 1]];
};

fn_updateBaseMarker =
{
	params ["_base"];
	_mrk = format ["lxRF_mrk%1",_base];
	_color = "";
	if (_base getvariable ["lxRF_Hostile",true]) then {_color = "ColorOpfor"} else {_color = "ColorKhaki"};
	_mrk setMarkerColor _color;
};

fn_dateAnnouncement =
{
	_curDay = date;

	if (isnil "lxRF_StartTime") then {lxRF_StartTime = date};

	/*private _startTime = [] + lxRF_StartTime ;
	_startTime set [3,0] ;
	_startTime set [4,0] ;
	_result = [_startTime, _curDay, "d"] call BIS_fnc_calculateDateTime;
	lxRF_CurDay = floor (_result max 0);*/

	lxRF_CurDay = [] call fn_calCurDay;

	if !(hasInterface) exitwith {};

	titleCut ["","BLACK in", 10e10];

	player allowdamage false;
	player setVariable ["vehReq",0];
	0 fadesound 0;

	_location = localize "STR_LXRF_M_AC_LocationDefaultName";

	_FOBs = lxRF_FOBs select {_x distance player < 500};
	if (count _FOBs > 0) then
	{
		_namen = (_FOBs select 0) getvariable ["Name","FOB"];
		switch _namen do
		{
			case "A":
			{
				_location = localize "STR_LXRF_M_AC_mrk_FOB_A";
			};

			case "B":
			{
				_location = localize "STR_LXRF_M_AC_mrk_FOB_B";
			};

			case "C":
			{
				_location = localize "STR_LXRF_M_AC_mrk_FOB_C";
			};
			case "D":
			{
				_location = localize "STR_LXRF_M_AC_mrk_FOB_D";
			};

			default
			{
				_location = localize "STR_LXRF_M_AC_LocationDefaultName";
			};
		};

		_location = toupper _location;
	};
	_curTime = format
	[
	"%1%2",
		(if (date select 3 < 10) then { "0" } else { "" }) + str (date select 3),
		(if (date select 4 < 10) then { "0" } else { "" }) + str (date select 4)
	];
	if (!isMultiplayer && player distance SP_START < 200) then {_location = toupper (localize "STR_LXRF_M_AC_mrk_FOB_Intro")};
	playmusic selectrandom ["jingle_01_RF","jingle_02_RF","jingle_03_RF","jingle_04_RF"];
	[
		[
			[format [localize "STR_LXRF_M_AC_DayAnnouncer" + ",",lxRF_CurDay], "align = 'center' shadow = '1' size = '0.7' font='PuristaMedium'"], //, "#BDB76C" // "#FFA50DDDDD0"
			[" " + (format ["%1",_location]), "align = 'center' shadow = '1' size = '0.7' font='PuristaLight'", "#aaaaaa"],
			["", "<br/>"], // line break
			[format [localize "STR_LXRF_M_AC_LocalTime_Announcer",_curTime], "align = 'center' shadow = '0.1' size = '0.8' font='PuristaLight'"]
		]
	] spawn BIS_fnc_typeText2;

	sleep 8;
	player allowdamage true;
	"colorCorrections" ppEffectEnable FALSE;
	titleCut ["","black In",6];
	5 fadesound 1;
	SHOWHUD [true,true,true,true,true,true,true,true,true,true];
};

fn_skiptime =
{
	titleCut ["","black out",5];
	6 fademusic 0;
	sleep 6.3;
	PlayMusic "";
	forcemap false;
	0 fademusic 0.8;
	enableSentences false;
	//["lxRF_RTB",lxRF_FriendlySide,true] call BIS_fnc_deleteTask;
	//{[_x,lxRF_FriendlySide,true] call BIS_fnc_deleteTask} foreach ("LxRF_Transport_TaskList" call BIS_fnc_taskChildren);
	//{[_x,lxRF_FriendlySide,true] call BIS_fnc_deleteTask} foreach ("LxRF_Deliver_TaskList" call BIS_fnc_taskChildren);

	if (hasInterface) then
	{
		{[_x,lxRF_FriendlySide,true] call BIS_fnc_deleteTask} foreach ((player call BIS_fnc_tasksUnit) - ["LxRF_Deliver_TaskList","LxRF_Transport_TaskList"]);
	};
	lxrRF_OldDay = date select 2;
	_ranTime = selectrandom [9,10,12,15];
	if (isServer) then
	{
		_ranOC = selectrandom [0,0,0.2,0.4,0.6,0.8,1];
		0 setOvercast _ranOC;
		Skiptime _ranTime;
	};
	sleep 1;
	[] spawn fn_dateAnnouncement;
	sleep 7;
	_rewardFinal = 100;
	if (hasInterface && isMultiplayer) then
	{
		//systemchat str (player getvariable ["Deaths",0]);
		if (player getvariable ["iR",true]) then
		{	//--- remove -1 because of connection respawn
			player setvariable ["Deaths", (player getvariable ["Deaths",0])-1];
			player setVariable ["iR",false];
		};
		//systemchat str (player getvariable ["Deaths",0]);

		if ( player getvariable ["Deaths",0] > 0) then
		{
			[_rewardFinal,player] spawn fn_addPlayerReward;
		} else {
			_reward = 500;
			[_reward,player,nil,localize "STR_LXRF_M_AC_Not_DaySurvivedReward",_reward - _rewardFinal] spawn fn_addPlayerReward;
		};
	};
	if !(isMultiplayer) then
	{   //--- add default reward in SP (he has no choice than survive)
		[_rewardFinal,player] spawn fn_addPlayerReward; //,nil,localize "STR_LXRF_M_AC_Not_EXP"
	};

	if (isServer) then
	{
		lxRF_EDIT = [] execFSM "mainflow.fsm";
	};
	sleep 2;
	if !(isMultiplayer) then {savegame};
	enableSentences true;


	//----  reset value
	player setvariable ["Deaths",0];
};

fn_mapIcons_RF =
{
	if !(hasInterface) exitwith {};
	disableMapIndicators [true, false, false, false];
	findDisplay 12 displayCtrl 51 ctrlAddEventHandler
	["Draw",
	{
		{
			_iconColor = [0.5,0.6,0.4,1] ;//[0,0.3,0.6,1];//[1,1,1,1]; 0.5
			//_iconShape = getText (configfile >> "CfgVehicles" >> typeOf (vehicle _x) >> "icon");
			_iconShape = "\A3\ui_f\data\map\markers\nato\b_air.paa";
			if (typeof _x == "B_Helipilot_F") then {_iconShape = "\A3\ui_f\data\map\markers\nato\b_air.paa"} else {_iconShape = "\A3\ui_f\data\map\markers\nato\b_recon.paa";};
			if ("Plane" in typeof (vehicle _x)) then {_iconShape = "\A3\ui_f\data\map\markers\nato\b_plane.paa"};
			_iconSize = 30;

			_text = "";

			private _vehicle = vehicle _x;
			if (_vehicle != _x && count ((crew _vehicle) select {alive _x}) > 1) then
			{
				_nam =  "";
				if !(isMultiplayer) then { _nam =  localize "STR_LXRF_M_AC_mrk_Reaper1"} else
				{
					_nam = format ["%1%2%3",name _x," + ",(count ((crew (vehicle _X)) select {alive _X})-1)];

				};
				if (count ((crew _vehicle) select {isplayer _x})>1) then
				{
					_chosen = ((crew _vehicle) select {isplayer _x}) select 0;
					_nam = format ["%1%2%3",name _chosen," + ",(count ((crew (vehicle _X)) select {alive _X})-1)];
				};
				_text = _nam;
			} else {
				_text = format ["%1",name _x];
				if !(isMultiplayer) then { _text =  localize "STR_LXRF_M_AC_mrk_Reaper1"};
			};

			_this select 0 drawIcon
			[
				_iconShape,
				_iconColor,
				visiblePosition vehicle _x,
				_iconSize,
				_iconSize,
				0,// getDir vehicle _x
				_text,
				1,
				0.035,
				'PuristaMedium',
				'right'
			]
		} forEach ((call bis_fnc_listPlayers) select {(vehicle _x == _x || (effectiveCommander (vehicle _X)) == _x)});
	}];
};

fn_groupOrbat =
{
	/*
	create marker with time stamp if UAV was called
	parametrize fnc for more factions
	create different condition for showing according friendly faction (alive or time stamp)
	*/
	params ["_grp","_uav"];

	//--- group is not friendly and player didnt request UAV scan
	if (side _grp != lxRF_FriendlySide && isnil "_uav") exitWith {};

	_color = "ColorKhaki"; //ColorBlufor
	_prefix = "b_";
	_mrkText = "";

	if (side _grp != lxRF_FriendlySide) then
	{
		_color = "ColorOpfor";
		_prefix = "o_";
		_mrkText = format ["!",date select 3, date select 4];
	};

	_adasymbol = createMarker [format ["lxRF_mrk_%1_%2_%3",_grp,side _grp,time],getPosATL (leader _grp)];
	_adasymbol setmarkercolor _color;
	_adasymbol setMarkerSize [0.65,0.65];

	_adasymbol setMarkerText format ["%1",_mrkText];

	if (side _grp != lxRF_FriendlySide) exitwith
	{   //--- check enemy group and if player didnt request UAV this scope will be terminated
		if (isnil "_uav") exitwith {}; //--- terminated
		//hint "uav called";
		if (vehicle (leader _grp) == leader _grp) then {_adasymbol setmarkertype (format ["%1inf",_prefix])} else
		{
			if (vehicle (leader _grp) iskindof "CAR") then {_adasymbol setmarkerType (format ["%1motor_inf",_prefix])};
			if (vehicle (leader _grp) iskindof "APC" || vehicle (leader _grp) iskindof "TANK") then {_adasymbol setmarkerType (format ["%1mech_inf",_prefix])};
			if (("UAV" in (typeof (vehicle (leader _grp)))) || ("UGV" in (typeof (vehicle (leader _grp))))) then {_adasymbol setmarkerType (format ["%1uav",_prefix])};
			if (("Heli" in (typeof (vehicle (leader _grp))))) then {_adasymbol setmarkerType (format ["%1air",_prefix])};
			if (("Plane" in (typeof (vehicle (leader _grp))))) then {_adasymbol setmarkerType (format ["%1plane",_prefix])};
		};
		_adasymbol setMarkerPos getPosATL (leader _grp);
		sleep 80;
		_fade = 1;
		while {_fade >0} do
		{
			_fade = _fade - 0.05;
			_adasymbol setMarkerAlpha _fade;
			sleep 1;
		};

		deletemarker _adasymbol;
	};

	while {count ((units _grp) select {alive _x}) > 0} do
	{
		sleep 2;
		if (vehicle (leader _grp) == leader _grp) then {_adasymbol setmarkertype (format ["%1inf",_prefix])} else
		{
			if (vehicle (leader _grp) iskindof "CAR") then {_adasymbol setmarkerType (format ["%1motor_inf",_prefix])};
			if (vehicle (leader _grp) iskindof "APC" || vehicle (leader _grp) iskindof "TANK") then {_adasymbol setmarkerType (format ["%1mech_inf",_prefix])};
			if (("UAV" in (typeof (vehicle (leader _grp)))) || ("UGV" in (typeof (vehicle (leader _grp))))) then {_adasymbol setmarkerType (format ["%1uav",_prefix])};
			if (("Heli" in (typeof (vehicle (leader _grp))))) then {_adasymbol setmarkerType (format ["%1air",_prefix])};
			if (("Plane" in (typeof (vehicle (leader _grp))))) then {_adasymbol setmarkerType (format ["%1plane",_prefix])};
		};
		_adasymbol setMarkerPos getPosATL (leader _grp);
	};
	deletemarker _adasymbol;
};

fn_selAttackPoint =
{
	/*
	PARAMS:
	1 - BOOL - if attack is friendly or hostile
	*/
	_curAttacks = lxRF_bases select {_x getVariable ["lxRF_UnderAttack",false]};
	if (count _curAttacks > 1) exitwith {}; //hint "skip another battle"
	params ["_friendly"];
	_garissonRequired = 20;
	_basesToAttack = [];
	_condition = {};
	_condition2 = {};
	if (_friendly) then
	{
		_condition = lxRF_bases select {(_x getvariable ["Garrison",0] > _garissonRequired) && !(_x getvariable ["lxRF_Hostile",true]) && !(_x getvariable ["lxRF_Attacking",false])};
		_condition2 = {_x getvariable ["lxRF_Hostile",true] && (_x in  lxRF_bases) && !(_x getvariable ["lxRF_UnderAttack",false])};
	}
		else
	{
		_condition = lxRF_bases select {(_x getvariable ["Garrison",0] > _garissonRequired) && (_x getvariable ["lxRF_Hostile",true])};
		_condition2 = {!(_x getvariable ["lxRF_Hostile",true]) && (_x in  lxRF_bases) && !(_x getvariable ["lxRF_UnderAttack",false])};
	};
	//--- check if base has enough garrison to make an attack
	_bases = _condition;
	//--- no base  which can do attack
	if (count _bases == 0) exitwith
	{
		//systemchat "no base can do an attack"; //TODO: Remove
	};
	//--- pick which base will do an attack
	_attGarrison = selectrandom _bases;
	//--- create pool of potential bases to attack
	{
		_base = _x;
		//--- check which enemy bases are connected
		_enBases = (synchronizedObjects _base) select _condition2;
		//--- insert enemy base into pool
		_basesToAttack append _enBases;
	} foreach _bases;
	//--- choose final base to attack
	if (count _basesToAttack == 0) exitwith {};
	_finalAreaToAttack =  selectrandom _basesToAttack;

	//--- check if base is in enemy AA range
	_aa = (synchronizedObjects _finalAreaToAttack) select {(_x getvariable ["Range",0] > 0) && !(_x getvariable ["AA_Disabled",false])};
	//---------------------------------- TEST NEW PART IN GAME
	if (count _aa > 0) exitwith
	{   //--- cancel attack - send SpecOps to destroy AA
		_aaLogic = _aa select 0;

		//--- task with specOps already created so cancel task creation
		if (_aaLogic getvariable ["SpecOpSent",false]) exitwith {};
		_aaLogic setvariable ["SpecOpSent",true];

		//--- Find AA Site
		_aaSite = objNull;

		private _aaSites = (synchronizedObjects _aaLogic) select {_x getvariable ["AA_site",false]};
		if (count _aaSites > 0) then
		{
			_aaSite = selectrandom _aaSites;
			SEND_GHOSTS = TRUE;
		};
		if (count _aaSites == 0) exitwith
		{
			//--- no aasite found - disable AA area with VO that AA site was disabled
			_aaLogic setvariable ["AA_Disabled",true,true];
			["120_GHOST_AA"] remoteexec ["BIS_fnc_missionConversations",0];
		};

		//--- grab LZ if exists
		private _LZLogicObjects = (synchronizedObjects _aaSite) select {_x getvariable ["AA_LZ",false]};

		_finalLZ = getpos _aaLogic;
		if (count _LZLogicObjects > 0) then
		{   //--- LZ exist select random one
			_finalLZ = getpos (selectrandom _LZLogicObjects);
		}
			else
		{
			//--- create random LZ - because LZ werent found
			for "_i" from 0 to 100 do
			{
				_finalLZ = [_aaLogic, 500, _aaLogic getvariable ["Range",2000], 30, 0, 0.4, 0] call BIS_fnc_findSafePos;
				_mrk = createmarker [format ["%1",random 1000],_LZ];
				if (lxRF_bases findif {_x distance _LZ < 1000} == -1) exitwith {};
			};
		};
		//
		if (isMultiplayer) then
		{ //--- MP create sidetask with AA
			[_aaSite,true] spawn fn_CreateSideTask;
		}
		else
		{ //--- Singleplayer version - send specops to LZ
			[_finalLZ,_aaLogic,_aaSite] execFSM "SpecOps_AA.fsm";
		};
	};
	//[_LZ,_aaLogic] execFSM "SpecOps_AA.fsm";
	//-------------------------------------- END OF NOT TESTED PART
	//--- check if base has strong point (forward defend line)
	_defpoints = (synchronizedObjects _finalAreaToAttack) select {_x getvariable "Defpoint" != ""};
	_defpoint = nil;
	if (count _defpoints > 0) then
	{   //--- base do have forward defend lines
		//--- check if base have enough garrison to fullfil forward defend line
		if (_finalAreaToAttack getVariable ["garrison",0] > 50) then
		{
			//-- check if defline is on correct side of the defarea
			_rotation = [_finalAreaToAttack,_attGarrison] call BIS_fnc_relativeDirTo;
			_midpos = _finalAreaToAttack getrelpos [700,_rotation];

			if (_defpoints findif {_x distance _midpos < 1500} != -1) then
			{
				//-- spawn defend line
				_defpoint = selectrandom _defpoints;
				//--- if attack point is closer to base than defpoint - dont spawn forward line
				if (_defpoint distance _finalAreaToAttack > _midpos distance _finalAreaToAttack) exitwith {_defpoint = nil};
				//systemchat str format ["%1 will have forward defense position",_finalAreaToAttack];
			};
		};
	};
	if !(isnil "_defpoint") exitwith {[_defpoint,_finalAreaToAttack,_attGarrison] spawn fn_defpointArea};
	//systemChat str (format ["Base %1 will be attacked by %2",_finalAreaToAttack,_attGarrison]); //TODO: Remove
	//--- return selected area to attack
	_result = [_finalAreaToAttack,_attGarrison];
	_result spawn fn_CreateAttack;

	lxRF_dayTasks = lxRF_dayTasks + 1;
	//systemchat str format ["BATTLE: day task increased (%1)",lxRF_dayTasks];
};


fn_CreateAttack =
{
	params ["_defBase","_attBase"];
	_defCount = 16 min (_defBase getVariable ["Garrison",0]);
	_attCount = floor ((_attBase getVariable ["Garrison",0])/3);

	_side = lxRF_enSide;
	_sideAtt = lxRF_FriendlySide;
	_unit = [];
	_vehs = [];
	_apc = [];
	_heavy = [];
	_attUnits = [];
	_attVeh = [];
	_attApc = [];
	_attHeavy = [];
	_tier2 = [];

	//--- create dummy group to base so units can stalk (_defbase getvariable ["DumGrp",grpNull])
	_dummyGroup = CreateGroup Civilian;
	_dummySol = _dummyGroup createUnit ["C_man_1_1_F", _defBase, [], 0, "FORM"];
	_dummySol hideobjectglobal true;
	_dummySol allowdamage false;
	_dummySol disableAI "ALL";
	_defbase setvariable ["DumGrp",_dummyGroup,true];

	if (_defBase getVariable ["lxRF_Hostile",true]) then
	{
		_side = lxRF_enSide;
		_sideAtt = lxRF_FriendlySide;
		_unit = lxRF_enUnits;
		_vehs = lxRF_enVehs;
		_apc = lxRF_enAPCs;
		_heavy = lxRF_enHeavy;
		_attUnits = lxRF_friendlyUnits;
		_attVeh =  lxRF_friendlyVehs;
		_attApc = lxRF_friendlyHeavy;
		_attHeavy = lxRF_friendlyHeavy;
		_tier2 = lxRF_enUnitsTier2;
		if (isMultiplayer) then
		{
			_defCount = 24 min (_defBase getVariable ["Garrison",0]);
		};
	} else {
		_side = lxRF_FriendlySide;
		_sideAtt = lxRF_enSide;
		_unit = lxRF_friendlyUnits;
		_vehs = lxRF_friendlyVehs;
		_apc = lxRF_friendlyAPCs;
		_heavy = lxRF_friendlyHeavy;
		_attUnits = lxRF_enUnits;
		_attVeh = lxRF_enVehs;
		_attApc = lxRF_enHeavy;
		_attHeavy = lxRF_enHeavy;
		_tier2 = lxRF_UnitsTier2;
		if (isMultiplayer) then
		{
			_defCount = 16 min (_defBase getVariable ["Garrison",0]);
		};
	};

	_defBase setVariable ["attCount",_attCount,true]; //--- store attackers to defbase
	_defBase setVariable ["defCount",_defCount,true]; //--- store how many defenders were spawn
	//_attBase setVariable ["attackers_Out",_attCount,true]; //--- reading only once (to see how many soldiers were sent into battle - via base map info)

	_activeDefenders = [];
	_activeAttackers = [];

	//--- remove defenders from base pool
	_defBase setvariable ["garrison",(_defBase getVariable ["Garrison",0]) - _defCount,true];
	//--- remove attackers  from base pool
	_attBase setvariable ["garrison",(_attBase getVariable ["Garrison",0]) - _attCount,true];

	//---  DEFENDERS first
	//--- add spawn chance of better guys (AT,MG,GL) into pool if ammo storage at base is good
	if (_defBase getVariable ["Supplies",0] > 60) then {_unit append _tier2};
	//if (_attBase getvariable ["Supplies",0] > 60) then {};
	//--- NOT IMPLEMENTED YET

	//--- add vehicles (cars, tanks) if there is more than enough defenders and supplies FOR DEFENDERS
	_vehicleBudget = _defbase getvariable ["Supplies",0];
	_vehCount = 0;
	_maxVehCount = 3;

	_rotation = [_attBase, _defBase ] call BIS_fnc_relativeDirTo;
	_DEFpos = _defbase getrelpos [700,_rotation];

	//--- terrain is not friendly for vehicles - dont spawn vehicles for defenders
	if (_defbase getVariable ["VehAllowed",true]) then
	{
		 while {_vehicleBudget/2 >= lxRF_TankPrice  && _vehCount <= _maxVehCount} do
		{   //--- spawn tank
			_vehCount = _vehCount + 1;
			_defbase setvariable ["Supplies",(_defbase getVariable ["Supplies",0]) - lxRF_TankPrice,true];
			_vehicleBudget = _vehicleBudget - lxRF_TankPrice;

			_pos = [_defBase, 1, 300, 10, 0, 0.2, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
			_veh = [_pos, 0, selectrandom _heavy , _side] call BIS_fnc_spawnVehicle;
			_activeDefenders append (_veh select 1);
			[_veh select 2] spawn fn_groupOrbat;
			_defBase setvariable ["garrison",((_defBase getVariable ["Garrison",0]) - count (_veh select 1)) max 0,true];

			[_veh select 2,(_defbase getvariable ["DumGrp",grpNull]),80,200] spawn BIS_fnc_Stalk;
		};

		while {_vehicleBudget/2 >= lxRF_APCPrice && _vehCount <= _maxVehCount} do
		{   //--- spawn APC
			_vehCount = _vehCount + 1;
			_defbase setvariable ["Supplies",(_defbase getVariable ["Supplies",0]) - lxRF_APCPrice,true];
			_vehicleBudget = _vehicleBudget - lxRF_APCPrice;

			_pos = [_defBase, 1, 200, 10, 0, 0.2, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
			_veh = [_pos, 0, selectrandom _apc , _side] call BIS_fnc_spawnVehicle;
			_activeDefenders append (_veh select 1);
			[_veh select 2] spawn fn_groupOrbat;
			_defBase setvariable ["garrison",((_defBase getVariable ["Garrison",0]) - count (_veh select 1)) max 0,true];

			[_veh select 2,(_defbase getvariable ["DumGrp",grpNull]),80,200] spawn BIS_fnc_Stalk;
		};

		while {_vehicleBudget/2 >= lxRF_carPrice && _vehCount <= _maxVehCount} do
		{   //--- spawn car
			_vehCount = _vehCount + 1;
			_defbase setvariable ["Supplies",(_defbase getVariable ["Supplies",0]) - lxRF_carPrice,true];
			_vehicleBudget = _vehicleBudget - lxRF_carPrice;

			_pos = [_DEFpos, 1, 200, 10, 0, 0.2, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
			_veh = [_pos, 0, selectrandom _vehs , _side] call BIS_fnc_spawnVehicle;
			[_veh select 2] spawn fn_groupOrbat;
			_activeDefenders append (_veh select 1);
			_defBase setvariable ["garrison",((_defBase getVariable ["Garrison",0]) - count (_veh select 1)) max 0,true];

			[_veh select 2,(_defbase getvariable ["DumGrp",grpNull]),80,200] spawn BIS_fnc_Stalk;
		};

	} else {
		//--- because no vehicle friendly terrain - spawn more ATs soldiers
		_unit append _tier2
	};

	//--- find safepos for def group
	_pos = [_defBase, 1, 100, 7, 0, 0.2, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
	_defGroup = createGroup _side;
	for "_i" from 1 to _defCount/2 do
	{
		_soldier = _defGroup createUnit [selectrandom _unit, _pos, [], 0, "FORM"];
		if !(_soldier in _activeDefenders) then
		{
			_activeDefenders append [_soldier];
		};
		_newpos = _soldier getrelpos [random 5,random 360];
		_soldier setpos _newpos;
		_soldier setskill ((skill _soldier) + (_defBase getvariable ["Morale",0])/300);
		_soldier allowFleeing 0;
	};
	_defGroup deleteGroupWhenEmpty true;
	[_defGroup] spawn fn_groupOrbat;
	//--- add patrol waypoints
	for "_i" from 0 to 3 do
	{
		_wpPos = [_defBase, 1, 150, 7, 0, 20, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
		_wp = _defGroup addWaypoint [_wpPos,_i];
		if (_i == 3) then {_wp setWaypointType "CYCLE"};
	};

	_defGroup setBehaviour "SAFE";
	_defGroup setspeedmode "LIMITED";

	//--- create forward defenders
	_pos = [_defBase, 1, 300, 5, 0, 20, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
	_defGroup2 = createGroup _side;
	for "_i" from 1 to _defCount/2 do
	{
		_soldier = _defGroup2 createUnit [selectrandom _unit, _pos, [], 0, "FORM"];
		if !(_soldier in _activeDefenders) then
		{
			_activeDefenders append [_soldier];
		};
		_soldier allowFleeing 0;
		_soldier setskill ((skill _soldier) + (_defBase getvariable ["Morale",0])/300);
	};
	_defGroup2 deleteGroupWhenEmpty true;
	[_defGroup2] spawn fn_groupOrbat;

	//--- spawn additional defenders in MP
	if (isMultiplayer && _sideAtt == lxRF_FriendlySide) then
	{
		_defGrpMPextra = createGroup _side;
		for "_i" from 0 to 7 do
		{
			_soldier = _defGrpMPextra createUnit [selectrandom _unit, _pos, [], 0, "FORM"];
			if !(_soldier in _activeDefenders) then
			{
				_activeDefenders append [_soldier];
			};
			_newpos = _soldier getrelpos [random 200,random 360];
			_soldier setpos _newpos;
			_soldier setskill ((skill _soldier) + (_defBase getvariable ["Morale",0])/300);
			_soldier allowFleeing 0;
		};
		_defGrpMPextra deleteGroupWhenEmpty true;
		[_defGrpMPextra] spawn fn_groupOrbat;
		[_defGrpMPextra, (_defbase getvariable ["DumGrp",grpNull]) ,35,200] spawn BIS_fnc_stalk;
	};

	//--- find pos for attackers 700 m away from target area
	_rotation = [_defBase, _attBase] call BIS_fnc_relativeDirTo;
	_attpos = _defbase getrelpos [700,_rotation];
	_attpos2 =  _defbase getrelpos [1200,_rotation];
	_pos = [_attpos, 1, 300, 3, 0, 20, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
	//------------------------------------------------------------------------------------------------------
	//--- spawn ATTACKERS
	_attGroup = createGroup _sideAtt;
	for "_i" from 1 to (_attCount  min 12) do
	{
		_soldier = _attGroup createUnit [selectrandom _attUnits, _pos, [], 0, "FORM"];
		if !(_soldier in _activeDefenders) then
		{
			_activeAttackers append [_soldier];
		};
		_soldier allowFleeing 0;
		_soldier setskill ((skill _soldier) + (_attBase getvariable ["Morale",0])/300);
	};
	if (side _attGroup == lxRF_FriendlySide ) then
	{
		_attGroup enableIRLasers true;
		{
			private _ran = selectrandom [1,2];
			if (_ran == 2) then {_x enableGunLights "forceon"};
		} foreach (units _attGroup);
	};
	_attGroup deleteGroupWhenEmpty true;
	[_attGroup] spawn fn_groupOrbat;

	//--- send both group to fight
	[_attGroup, (_defbase getvariable ["DumGrp",grpNull]) ,35,200] spawn BIS_fnc_stalk; //nil,nil,{count ((units _defGroup) select {alive _x}) < 2},getpos _defbase
	[_defGroup2,_attGroup,nil,nil,{count ((units _attGroup) select {alive _x}) < 2},getpos _defbase] spawn BIS_fnc_stalk;

	if (isMultiplayer && _sideAtt == lxRF_enSide) then
	{	//--- spawn one more attack group if enemy is attacking (IN MP)
		_attpos3 = _defbase getrelpos [700,_rotation + (selectrandom [-5,-2,2,5])];

		_attGrpMPextra = createGroup _sideAtt;
		for "_i" from 1 to (_attCount  min 8) do
		{
			_soldier = _attGrpMPextra createUnit [selectrandom _attUnits, _attpos3, [], 0, "FORM"];
			if !(_soldier in _activeDefenders) then
			{
				_activeAttackers append [_soldier];
			};
			_soldier allowFleeing 0;
			_soldier setskill ((skill _soldier) + (_attBase getvariable ["Morale",0])/300);
		};
		[_attGrpMPextra, (_defbase getvariable ["DumGrp",grpNull]) ,35,200] spawn BIS_fnc_stalk; //jebat
	};

	//--- spawn attacking vehicles
	if (_defbase getVariable ["VehAllowed",true]) then  //--- check if vehicle friendly terrain
	{
		[_attbase,_defbase,_activeAttackers,_attpos2] call fn_spawnAttackVehs;
	};

	//--- store def and attackers stats into location attributes (count)
	_defBase setvariable ["Defenders",_activeDefenders,true];
	_defBase setvariable ["Attackers",_activeAttackers,true];

	//--- check fight situation
	//==============================================
	[_activeDefenders,_activeAttackers,_defBase,_attBase] execFSM "fight_manager.fsm";
};
/*
	//--- debug QRF

	[loc_syrta,loc_galati] spawn fn_createattack;

	_rotation = [loc_syrta,loc_galati] call BIS_fnc_relativeDirTo;

	_defpos2 = loc_syrta getrelpos [-1000,_rotation + selectrandom [-20,-10,-0,10,20]];
	_defSpawnPos2 = [_defpos2, 1, 300, 10, 0, 20, 0] call BIS_fnc_findSafePos;

	[lxRF_enUnits,independent,_defSpawnPos2,loc_syrta,loc_syrta getvariable "Defenders"] spawn fn_motorizedQRF;

	[] spawn fn_cheat;
*/

fn_spawnAttackVehs =
{ // [_attbase,_defbase,_pool] spawn fn_spawnAttackVehs;
	params ["_base","_attackPoint","_pool","_startpos"];

	_vehicleBudget = _base getvariable ["Supplies",0];
	_vehCount = 0;
	_maxVehCount = 2;

	_side = lxRF_enSide;
	_vehs = [];
	_apc = [];
	_heavy = [];

	if (_base getVariable ["lxRF_Hostile",true]) then
	{
		_side = lxRF_enSide;
		_vehs = lxRF_enVehs;
		_apc = lxRF_enAPCs;
		_heavy = lxRF_enHeavy;
	} else {
		_side = lxRF_FriendlySide;
		_vehs = lxRF_friendlyVehs;
		_apc = lxRF_friendlyAPCs;
		_heavy = lxRF_friendlyHeavy;
	};

	while {_vehicleBudget/2 >= lxRF_TankPrice  && _vehCount <= _maxVehCount} do
	{   //--- spawn tank
		_vehCount = _vehCount + 1;
		_base setvariable ["Supplies",(_base getVariable ["Supplies",0]) - lxRF_TankPrice,true];
		_vehicleBudget = _vehicleBudget - lxRF_TankPrice;

		_pos = [_startpos, 1, 200, 10, 0, 0.2, 0] call BIS_fnc_findSafePos;
		_veh = [_pos, 0, selectrandom _heavy , _side] call BIS_fnc_spawnVehicle;
		_pool append (units (_veh select 2));
		_base setvariable ["garrison",((_base getVariable ["Garrison",0]) - count (_veh select 1) max 0),true];
		if ((_side == lxRF_FriendlySide && _attackPoint getvariable ["lxRF_Hostile",true]) || (_side == lxRF_enSide && !(_attackPoint getvariable ["lxRF_Hostile",true]))) then
		{   // attackers
			_attackPoint setvariable ["attCount",(_attackPoint getVariable ["attCount",0]) - count (_veh select 1),true];
			_attackPoint setvariable ["Attackers",_pool,true];
		} else { //defenders
			_attackPoint setvariable ["Garrison",(_attackPoint getVariable ["Garrison",0]) + count (_veh select 1),true];
			_attackPoint setvariable ["Defenders",_pool,true];
		};
		//_wpPos = [_attackPoint, 1, 300, 10, 0, 0.2, 0] call BIS_fnc_findSafePos;
		//_wp = (_veh select 2) addWaypoint [_wpPos, 0];
		[(_veh select 2)] spawn fn_groupOrbat;
		[_veh select 2,(_attackPoint getvariable ["DumGrp",grpNull]),100,200] spawn BIS_fnc_Stalk;
	};

	while {_vehicleBudget/2 >= lxRF_APCPrice && _vehCount <= _maxVehCount} do
	{   //--- spawn APC
		_vehCount = _vehCount + 1;
		_base setvariable ["Supplies",(_base getVariable ["Supplies",0]) - lxRF_APCPrice,true];
		_vehicleBudget = _vehicleBudget - lxRF_APCPrice;

		_pos = [_startpos, 1, 200, 10, 0, 0.2, 0] call BIS_fnc_findSafePos;
		_veh = [_pos, 0, selectrandom _apc , _side] call BIS_fnc_spawnVehicle;
		_pool append (units (_veh select 2));
		[(_veh select 2)] spawn fn_groupOrbat;
		_base setvariable ["garrison",((_base getVariable ["Garrison",0]) - count (_veh select 1) max 0),true];
		if ((_side == lxRF_FriendlySide && _attackPoint getvariable ["lxRF_Hostile",true]) || (_side == lxRF_enSide && !(_attackPoint getvariable ["lxRF_Hostile",true]))) then
		{   // attackers
			_attackPoint setvariable ["attCount",(_attackPoint getVariable ["attCount",0]) - count (_veh select 1),true];
		   _attackPoint setvariable ["Attackers",_pool,true];
		} else {
			// defenders
			_attackPoint setvariable ["Garrison",((_attackPoint getVariable ["Garrison",0]) + count (_veh select 1)) max 0,true];
		   _attackPoint setvariable ["Defenders",_pool,true];
		};

		[_veh select 2,(_attackPoint getvariable ["DumGrp",grpNull]),100,200] spawn BIS_fnc_Stalk;
	};

	while {_vehicleBudget/2 >= lxRF_carPrice && _vehCount <= _maxVehCount} do
	{   //--- spawn car
		_vehCount = _vehCount + 1;
		 _base setvariable ["Supplies",(_base getVariable ["Supplies",0]) - lxRF_carPrice,true];
		 _vehicleBudget = _vehicleBudget - lxRF_carPrice;

		_pos = [_startpos, 1, 200, 10, 0, 0.2, 0] call BIS_fnc_findSafePos;
		_veh = [_pos, 0, selectrandom _vehs , _side] call BIS_fnc_spawnVehicle;
		_pool append (units (_veh select 2));
		[(_veh select 2)] spawn fn_groupOrbat;
		_base setvariable ["garrison",((_base getVariable ["Garrison",0]) - count (_veh select 1)) max 0,true];
		if ((_side == lxRF_FriendlySide && _attackPoint getvariable ["lxRF_Hostile",true]) || (_side == lxRF_enSide && !(_attackPoint getvariable ["lxRF_Hostile",true]))) then
		{   // attackers
			_attackPoint setvariable ["attCount",(_attackPoint getVariable ["attCount",0]) - count (_veh select 1),true];
			_attackPoint setvariable ["Attackers",_pool,true];
		} else {
			// defenders
			_attackPoint setvariable ["Garrison",((_attackPoint getVariable ["Garrison",0]) + count (_veh select 1)) max 0,true];
		   _attackPoint setvariable ["Defenders",_pool,true];
		};

		[_veh select 2,(_attackPoint getvariable ["DumGrp",grpNull]),100,200] spawn BIS_fnc_Stalk;
	};
};

fn_motorizedQRF =
{
	params ["_units","_side","_startPos","_endpos","_pool"];
	/*
	DEBUG EXECUTION
	_defBase = loc_birkha;
	_defSpawnPos2 = [_defBase,300, 600, 10, 0, 20, 0,lxrf_BL_Areas] call BIS_fnc_findSafePos;
	[lxRF_enUnits,EAST,_defSpawnPos2,_defBase,_defBase getvariable "Defenders"] spawn fn_motorizedQRF;
	*/

	//--- find closest possible spawn point (friendly base); - endpos == defbase - which is not under attack
	_condition = "";
	_variable = "";
	if (_side == lxRF_enSide) then {_condition = {_x getvariable ["lxRF_Hostile",true] && !(_x getvariable ["lxrf_underattack",false])}} else {_condition = {!(_x getvariable ["lxRF_Hostile",true]) && !(_x getvariable ["lxrf_underattack",false])}};
	if (_endpos getvariable ["lxRF_Hostile",true]) then
	{
		if (_side == lxRF_enSide) then {_variable = "Defenders"} else {_variable = "Attackers"};
	};

	if !(_endpos getvariable ["lxRF_Hostile",true]) then
	{
		if (_side == lxRF_FriendlySide) then {_variable = "Defenders"} else {_variable = "Attackers"};
	};
	//--- connected bases
	_connectedBases = (synchronizedObjects _endpos) select _condition;
	if (count _connectedBases == 0) exitwith {};
	//--- remove morale from connected bases in surrounding
	{_x setvariable ["Morale",(_X getvariable ["Morale",0]) - 3,true]} foreach _connectedBases;
	//--- failcheck
	_QRFSpawnPos = _endpos;
	_QRFbase = objNUll;

	_QRFbase = selectrandom _connectedBases;                         //--- selectrandom base which is suitable for sending QRF
	_finalQRFpos = getpos _QRFbase;
	//_finalQRFbase =                                        //--- store base

	_truck = "";
	_heli = [];
	_veh = objNUll;
	_grp = grpNUll;
	_heliSpawn = false;
	_dist = 300;

	if (_side == lxRF_enSide) then
	{
		_truck = selectrandom lxRF_enQRFtruck;
		_heli = selectRandom lxRF_enHelos;
	} else {
		_truck = selectrandom lxRF_QRFtruck;
		_heli = selectrandom lxRF_frHelos;
	};

	////if (_QRFbase getVariable ["Supplies",0] > 60) then {};
	_heliRanChance = selectrandom [1,1,2]; //[1,1,2];
	if (_QRFbase distance _endpos > 3000) then {_heliRanChance = 2};
	if (_heliRanChance == 2) then
	{ //--- create ambient helo flying to zone and away
		if (_finalQRFpos distance _endpos < 2000) then                      //--- if QRF base is closer than 2 km place helo further
		{
			_rotation = [_endpos,_QRFbase] call BIS_fnc_relativeDirTo;  //-- get QRF aproach direction
			_finalQRFpos = _QRFbase getrelpos [4000,_rotation];         //--- set 4km distance for helo
		};
	   // systemchat "helo1";
		_veh = createVehicle [ _heli, _finalQRFpos, [], 0, "FLY"];
		createVehicleCrew _veh;
		_rotation = [_veh, getpos _endpos] call BIS_fnc_relativeDirTo;
		_veh setDir _rotation;
		_grp = group (driver _veh);
		_heliSpawn = true;
		_dist = 500;
		//systemchat "heli1";
	} else {
		if (_finalQRFpos distance _endpos > 2000) then
		{   //--- if base is too far find point 1750 m away in direction of base
			_rotation = [_endpos,_QRFbase] call BIS_fnc_relativeDirTo;
			_newPos = _endpos getrelpos [1750,_rotation]; //  _QRFbase getrelpos [1750,_rotation];
			//---save new pos
            _finalQRFpos =  _newPos;
		};

		//--- find suitable position - and nearest road where truck can spawn
		_QRFSpawnPos = [_finalQRFpos, 1,200, 3, 0, 0.2, 0,[],_finalQRFpos] call BIS_fnc_findSafePos;
		_road = [_QRFSpawnPos, 500] call BIS_fnc_nearestRoad;
		//--- if road is not found set suitable position as default
		if !(_road isEqualTo objnull) then {_QRFSpawnPos = getpos _road};

		//--- create truck loaded with soldiers and continue fighting
		_vehicle = [_QRFSpawnPos, 0, _truck, _side] call BIS_fnc_spawnVehicle; //TODO: SCRIPTERROR
		_veh = _vehicle select 0;
		_grp = _vehicle select 2;
		_pool append (units _grp);
		_grp setspeedmode "FULL";
		_grp setBehaviour "CARELESS";
		_rotation = [_veh, getpos _endpos] call BIS_fnc_relativeDirTo;
		_veh setDir _rotation;
		_dist = 300;
	};
	//--- add waypoint for vehicle
	private _wp = _grp addWaypoint [_endpos,0];
	_wp setWaypointType "SAD";

	//--- create passangers
	_separateGroup = creategroup _side;
	for "_i" from 1 to ((_veh emptyPositions 'Cargo') min 7) do
	{
		_soldier = _separateGroup createUnit [selectrandom _units, _QRFSpawnPos, [], 0, "FORM"];
		_soldier assignascargo _veh;
		_soldier moveincargo _veh;
		[_soldier] ordergetin TRUE;
		_soldier allowFleeing 0;
		if !(_soldier in _pool) then
		{
			_pool append [_soldier];
		};
		sleep 0.35;
	};
	//--- store separae group into base pool (attackers/defenders)
	_endpos setvariable [_variable,_pool,true];
	//--- send separate group to endpos
	[_separateGroup,(_endpos getvariable ["DumGrp",grpNull]),35,200] spawn BIS_fnc_stalk;

	//private _wpSg = _separateGroup addWaypoint [_endpos,0];
	//_wpSg setWaypointType "SAD";
	//--- show orbat marker of separate group
	[_separateGroup] spawn fn_groupOrbat;

	0 = [_veh,_separateGroup,_endpos,_heliSpawn,_dist,_pool,_variable] spawn
	{
		params ["_veh","_separateGroup","_endpos","_heliSpawn","_dist","_pool","_variable"];
		_startPos = getpos _veh;

		//--- VEHICLE GOT INTO WAR ZONE // OR  CANT REACH FINAL DESTINATION
		waitUntil {((getpos _veh) distance _endpos <= _dist) || (!(canmove _veh) && !_heliSpawn) || (!(alive driver _veh) && !_heliSpawn)};
		if ((_veh distance _endpos > 1000 ) && !_heliSpawn || (!(alive driver _veh) && !_heliSpawn)) then
		{	//--- vehicle didnt got into zone - its damaged - remove soldiers from defender pool
			{
				_pool = _pool - [_x];
			} foreach units _separateGroup;
			_endpos setvariable [_variable,_pool,true];

			//systemchat "QRF WILL NOT REACH FINAL DESTINATION";
			//systemchat str count _pool;
		};
		if (_heliSpawn) then
		{   //--- HELI
			_ranDrop = selectrandom [1,1,1,2];
			if (_ranDrop == 1) then
			{
				//--- PARACHUTE DROP
				[_veh,_separateGroup,_startPos] spawn
				{
					params ["_veh","_separateGroup","_startPos"];
					//--- eject soldiers from heli
					{
						if (alive _x) then
						{
							removeBackpack _x;
							_x addBackpack "B_Parachute";
							[_x] ordergetin false;
							[_x] allowGetIn false;
							unassignvehicle _x;
							moveout _x;
							_x action ["Eject", _veh];
						};
						sleep 0.4;
					} foreach (units _separateGroup);
					//--- clear waypoints
					while {(count (waypoints (group (driver _veh)))) > 0} do
					{
						deleteWaypoint ((waypoints (group (driver _veh))) select 0);
					};
					//--- send helo back
					_wp = (group (driver _veh)) addWaypoint [_startPos, 0];
					_wp setWaypointType "MOVE";
					//--- delete helo
					waituntil {(driver _veh) distance _startPos < 1000  || !alive _veh}; //TODO: Check if player is close - then comeup with something
					if !(alive _veh) exitwith {};
					{ _veh deleteVehicleCrew _x } forEach crew _veh;
					deleteVehicle _veh;
				};
			} else {
				//hint "landing";
				//systemchat "landing";
				//--- LANDING DROP
				[_veh,_separateGroup,_startPos,_endpos] spawn
				{
					params ["_veh","_separateGroup","_startPos","_endpos"];
					//--- DEBUG MARKERS
				   	/* _mrk  = createmarker [format ["QRF_debug_mrk_%1",time],_startPos]; //TODO: Remove
					_mrk setmarkertype "mil_marker";
					_mrk setmarkertext "HELI START POS(DEBUG)";

					_mrkW  = createmarker [format ["QRF_debug_mrkW_%1",time],_endpos]; //TODO: Remove
					_mrkW setmarkertype "mil_marker";
					_mrkW setmarkertext "HELO END POS";*/

					//--- clear WPs
					while {(count (waypoints (group (driver _veh)))) > 0} do
					{
						deleteWaypoint ((waypoints (group (driver _veh))) select 0);
					};
					//--- find LandingZone
					_lz= [];
					for "_i" from 0 to 100 do
					{
						_lz = [_endpos , 1, 300, 15, 0, 0.2, 0] call BIS_fnc_findSafePos;
						if (count _lz > 0) exitwith {};
					};
					if (count _lz == 0) then {_lz = getpos _endpos};
					_getoutWP = _separateGroup addWaypoint [_endpos,0];
					_getoutWP setWaypointType "GETOUT";

					_drGroup = (group (driver _veh));
					//_dynamicAirport1 = "Land_HelipadEmpty_F" createVehicle [0,0,0];
					//_dynamicAirport1 setpos _lz;
					_veh land "LAND";
					[_veh,"LAND"] remoteExec ["LAND", 0, TRUE];
					//_veh landat _dynamicAirport1;

					//--- wait till LZ is close
					waituntil {((getpos _veh)#2) < 2 || !alive _veh};
					if !(alive _veh) exitwith {};//deleteVehicle _dynamicAirport1;

					//--- eject soldiers from heli
					{
						[_x] ordergetin false;
						[_x] allowGetIn false;
						unassignvehicle _x;
					} foreach (units _separateGroup);

					waituntil {count ((units _separateGroup) select {_x in _veh}) == 0 || !alive _veh};
					if !(alive _veh) exitwith {};//deleteVehicle _dynamicAirport1;
					_veh land "NONE";
					[_veh,"NONE"] remoteExec ["LAND", 0, TRUE];

					//--- clear helo WPs
					while {(count (waypoints (group (driver _veh)))) > 0} do
					{
						deleteWaypoint ((waypoints (group (driver _veh))) select 0);
					};
					//--- send helo back
					_wp = (group (driver _veh)) addWaypoint [_startPos, 0];
					_wp setWaypointType "MOVE";
					(group (driver _veh)) setBehaviour "CARELESS";
					(group (driver _veh)) allowFleeing 0;
					//--- delete helo
					waituntil {(driver _veh) distance _startPos < 1000  || !alive _veh};
					if !(alive _veh) exitwith {};
					{ _veh deleteVehicleCrew _x } forEach crew _veh;
					deleteVehicle _veh;
					//deleteVehicle _dynamicAirport1;
				};
			};
		}
		else
		{   //--- TRUCK
			//--- get all soldiers from truck
			_grpDriver = group (driver _veh);
			(driver _veh) leaveVehicle _veh;
			(driver _veh) setbehaviour "COMBAT";
			//--- make driver to join cargo group
			[(driver _veh)] joinsilent _separateGroup;
			_separateGroup leaveVehicle _veh;
			while {(count (waypoints _separateGroup)) > 0} do
			{
				deleteWaypoint ((waypoints _separateGroup) select 0);
			};

			[_separateGroup,(_endpos getvariable ["DumGrp",grpNull]),35,200] spawn BIS_fnc_Stalk;
			[_grpDriver,(_endpos getvariable ["DumGrp",grpNull]),35,200] spawn BIS_fnc_Stalk;
		};
	};
	 //--- can base send additional QRF
	if (_QRFbase getvariable ["Supplies",0] > 20) then
	{
		//systemchat "QRF spawned";
		[_QRFbase,_endpos,_pool,_startPos] call fn_spawnAttackVehs;
	};
};

fn_defpointArea =
{
	params ["_defpoint","_finalAreaToAttack","_attGarrison"];

	_areaPoints = (synchronizedObjects _defpoint) select {!(_x getvariable ["lxrf_base",false])};
	_defMarkers = [];

	_color = "";

	if (_finalAreaToAttack getVariable ["lxRF_Hostile",true]) then {_color = "ColorOpfor"} else {_color = "ColorKhaki"};

	if (count _areaPoints <= 1) then
	{
		// Only one point - not defend line but forward area
		_spawnPos = _defpoint;
		if (count _areaPoints > 1) then {_spawnPos = _areaPoints select 0};
		_mrkDef = createMarker [format ["mrk_def_%1_%2",_foreachindex,time],_spawnPos];
		_mrkDef setMarkerShape "Ellipse";
		_mrkDef setmarkerbrush "Fdiagonal";
		_mrkDef setMarkerColor _color;
		_mrkDef setmarkerSize [200,200];
	} else {
		//--- more  logics detected - create defend line (connect them)
		{
			_dist = (_areaPoints select _foreachindex) distance (_areaPoints select (_foreachindex + 1));
			_smer =  [(_areaPoints select _foreachindex ), (_areaPoints select (_foreachindex + 1))] call BIS_fnc_dirTo;
			_relpos = (_areaPoints select _foreachindex) getRelPos [_dist/2, _smer - (getDir (_areaPoints select _foreachindex))];

			_logicCenter = createCenter sideLogic;
			_logicGroup = createGroup _logicCenter;
			_LZLogicObject = _logicGroup createUnit ["Logic", _relpos, [], 0, "NONE"];

			//--- draw lines
			_mrkDef = createMarker [format ["mrk_def_%1_%2",_foreachindex,time],_areaPoints select _foreachindex];
			_mrkDef setMarkerShape "RECTANGLE";
			_mrkDef setmarkerbrush "Solid";
			_mrkDef setMarkerColor _color;
			_mrkDef setMarkerDir (_smer + 90);
			_mrkDef setMarkerSize  [_dist/2,3];
			_mrkDef setMarkerPos _relpos;

			_sirka = 20;

			_relpos_2 = _LZLogicObject getRelPos [_sirka, _smer-90 ];

			_mrkDef_2 = createMarker [format ["mrk_def2_%1_%2",_foreachindex,time],_areaPoints select _foreachindex];
			_mrkDef_2 setMarkerShape "RECTANGLE";
			_mrkDef_2 setmarkerbrush "Horizontal";
			_mrkDef_2 setMarkerColor _color;
			_mrkDef_2 setMarkerDir (_smer + 90);
			_mrkDef_2 setMarkerSize  [_dist/2,_sirka];
			_mrkDef_2 setMarkerPos  _relpos_2;

			_defMarkers append [_mrkDef,_mrkDef_2];
			deleteVehicle _LZLogicObject;
		} foreach _areaPoints - [_areaPoints select (count (_areaPoints)-1)];
	};
	_defpoint setvariable ["Markers",_defMarkers];
	[_defpoint,_finalAreaToAttack,_attGarrison] spawn fn_populateFDefArea;
};

/*
_mrkDefpos = createmarkerlocal [format ["mrk_%1_time",time],_areaPoints select _test];
_mrkDefpos setMarkerShapeLocal "ICON";
_mrkDefpos setMarkerTypeLocal "hd_dot";
_mrkDefpos setMarkerTextLocal format ["%1",_test];

_mrkDefpos = createmarkerlocal [format ["mrk_%1_timew",time],_areaPoints select (count (_areaPoints)-1)];
_mrkDefpos setMarkerShapeLocal "ICON";
_mrkDefpos setMarkerTypeLocal "hd_dot";
_mrkDefpos setMarkerTextLocal format ["%1",4];
*/
//--- defensive line
//--- defend line
//--- defend pos
fn_populateFDefArea =
{
	params ["_defpoint","_finalAreaToAttack","_attGarrison"];

	//--------------------------------
	//systemchat str _This;

	_finalAreaToAttack setVariable ["lxRF_UnderAttack",true,true];
	_areaPoints = (synchronizedObjects _defpoint) select {!(_x getvariable ["lxrf_base",false])};
	_strategicPoints = [];

	_deffenders = [];

	_vehicleBudget = _finalAreaToAttack getvariable ["Supplies",0];
	_vehCount = 0;
	_maxVehCount = 4;

	_unit = [];
	_side = lxRF_enSide;
	_vehs = [];
	_apc = [];
	_heavy = [];
	_turrets = [];

	if (_finalAreaToAttack getVariable ["lxRF_Hostile",true]) then
	{
		_unit = lxRF_enUnits;
		_side = lxRF_enSide;
		_vehs = lxRF_enVehs;
		_apc = lxRF_enAPCs;
		_heavy = lxRF_enHeavy;
		_turrets = lxRF_enTurrets;
	} else {
		_unit = lxRF_FriendlyUnits;
		_side = lxRF_FriendlySide;
		_vehs = lxRF_friendlyVehs;
		_apc = lxRF_friendlyAPCs;
		_heavy = lxRF_friendlyHeavy;
		_turrets = lxRF_friendlyTurrets;
	};

	_taskTitle = "";
	_taskDescription = "";
	_icon = "";

	if (count _areaPoints == 0) then
	{
		_areaPoints = [_defpoint];
		if (_finalAreaToAttack getVariable ["lxRF_Hostile",true]) then
		{
			_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_ClearArea";
			_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_ClearArea","",""];
			_icon = "target";
		} else {
			_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_ProvideSupport";
			_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_ProvideSupport","",""];
			_icon = "defend";
		};
		_alllogics = _x nearEntities ["logic", 200];
		_strategicPos = _areaPoints select {_x getVariable ["Strategic",false]};
		_strategicPoints append _strategicPos;

	} else {
		if (_finalAreaToAttack getVariable ["lxRF_Hostile",true]) then
		{
			_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_ClearArea";
			_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_ClearArea","",""];
			_icon = "destroy";
		} else {
			_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_Defend";
			_taskDescription =  format [localize "STR_LXRF_M_AC_TaskDescription_ProvideSupport","",""];
			_icon = "defend";
		};

		{
			_point = _x;
			_alllogics = _point nearEntities ["logic", 200];
			_strategicPos = _alllogics select {_x getVariable ["Strategic",false]};
			//if (count _strategicPos == 0) exitWith {};
			if (count _strategicPos == 0) then {_strategicPoints = []};
			if (count _strategicPos == 1) then { _strategicPoints append [_strategicPos select 0]};
			if (count _strategicPos > 1) then {_strategicPoints  append _strategicPos};
			//systemchat "searching for turrets";
		} foreach _areaPoints;
	};

	//---------------------------
	//systemchat "SPAWN VEHICLES";

	_vehpool = [];
	_price = lxRF_TankPrice;
	_rotation = [_finalAreaToAttack,_attGarrison] call BIS_fnc_relativeDirTo;
	_attPos =  _defpoint getrelpos [750,_rotation];
	while {_vehicleBudget > lxRF_CarPrice  && _vehCount <= _maxVehCount } do
	{
		_vehicleBudget = _finalAreaToAttack getvariable ["Supplies",0];

		if (_vehicleBudget/2 >= lxRF_CarPrice) then {_vehpool = _vehs;_price = lxRF_CarPrice};
		if (_vehicleBudget/2 >= lxRF_ApcPrice) then {_vehpool = _apc;_price = lxRF_ApcPrice};
		if (_vehicleBudget/2 >= lxRF_TankPrice) then {_vehpool = _heavy;_price = lxRF_TankPrice};

		if (_vehicleBudget/2 < lxRF_CarPrice) exitwith {};

		while {_vehicleBudget/2 >= _price  && _vehCount <= _maxVehCount} do
		{
			_vehCount = _vehCount + 1;
			_finalAreaToAttack setvariable ["Supplies",(_finalAreaToAttack getVariable ["Supplies",0]) - _price,true];
			_vehicleBudget = _vehicleBudget - _price;

			_point = selectRandom _areaPoints;
			_closestPoint =  _areaPoints findif {_x distance _point < 500};
			_dir = [_point,_areaPoints select _closestPoint] call BIS_fnc_relativeDirTo;
			_distance = _point distance (_areaPoints select _closestPoint);
			_midpos = _point getrelpos [random _distance,_dir];

			_pos = [_midpos, 1, 40 , 8, 0, 0.2, 0] call BIS_fnc_findSafePos;
			_veh = [_pos, 0, selectrandom _vehpool , _side] call BIS_fnc_spawnVehicle;

			//_midpos = _finalAreaToAttack getrelpos [700,_rotation];
			_veh#0 setdir _rotation;
			_deffenders append (units (_veh select 2));

			_finalAreaToAttack setvariable ["garrison",(_finalAreaToAttack getVariable ["Garrison",0]) - count (_veh select 1),true];
			sleep 0.01;
		};
		sleep 0.01;
	};
	_grps = 1;
	_grpCount = 4;
	_garrisonAvailable = _finalAreaToAttack getvariable ["Garrison",0];
	_garrisonSendtoDefend = (_garrisonAvailable/2) min 30;
	_unitCount = floor (_garrisonSendtoDefend/_grpCount);


	//---------------------------
	//systemchat "SPAWN turrets";


	//--- spawn turrets
	if (count _strategicPoints > 0) then
	{
		if (count _turrets == 0) exitwith {};
		_ran = floor (random  (count _turrets));
		_rnd = selectRandom [_ran,_ran,_ran,_ran,_ran];
		for "_i" from 1 to _rnd do
		{
			_pos = selectrandom _strategicPoints; //TODO: Check if duplicated pos
			//systemchat str _strategicPoints;
			_turret =  [getpos _pos, _rotation, selectrandom _turrets , _side] call BIS_fnc_spawnVehicle;
			_deffenders append (units (_turret#2));
			//(_turret select 0) setdir _rotation;
		};
	};


	//---------------------------
	//systemchat "SPAWN GARRISON";


	_size = 40;
	if (count _areaPoints <= 1) then {_size = 200};
	// populate defensive pos by infantry
	while {_grps < _grpCount} do
	{
		_grpPos = [selectRandom _areaPoints, 1, _size , 6, 0, 0.2, 0] call BIS_fnc_findSafePos;
		_grps = _grps + 1;
		_defGroup = creategroup _side;
		_inx = 0;

		while {count units _defGroup <= _unitCount} do
		{
			_inx = _inx + 1;
			 _soldier = _defGroup createUnit [selectrandom _unit, _grpPos, [], 0, "FORM"];
			if !(_soldier in _deffenders) then
			{
				_deffenders append [_soldier];
			};
			_finalAreaToAttack setvariable ["garrison",(_finalAreaToAttack getVariable ["Garrison",0]) - 1 ,true];
			_newpos = _soldier getrelpos [_inx,random 360];
			_soldier setpos _newpos;
			_soldier setskill ((skill _soldier) + (_finalAreaToAttack getvariable ["Morale",0])/300);
			_soldier allowFleeing 0;
			//_soldier setFormationTask "COVER";
		};
	   // _defGroup setFormation "LINE";
		_defGroup setFormDir _rotation;
		//_defGroup setBehaviour "COMBAT";
		_defGroup deleteGroupWhenEmpty true; //!!!!!
		[_defGroup] spawn fn_groupOrbat;

		 private _wp3 = _defGroup addWaypoint [_grpPos,0];
		//_wp3 setWaypointType "HOLD";
	};


	//------------------------
	//systemchat "create task";

	//--- create task
	[lxRF_FriendlySide, [format ["tsk_DefPoint_%1",_finalAreaToAttack]],
	[
		_taskDescription,
		_taskTitle,
		nil
	], _defpoint ,false, 2, true,_icon,FALSE] call BIS_fnc_taskCreate;

	[_deffenders,_finalAreaToAttack,_attGarrison,_areaPoints,_defpoint,_attPos] execFSM "DefensePoint.fsm";
	_defpoint setVariable ["Defenders",_deffenders,true];
};

fn_CreateGarrisonGroup =
{
	//--- spawn group from specific base (so remove garrison points);
	params ["_base","_pos"];

	if (_base getVariable ["garrison",0] < 8) exitwith {};

	_unit = [];
	_side = lxRF_enSide;

	if (_base getVariable ["lxRF_Hostile",true]) then
	{
		_unit = lxRF_enUnits;
		_side = lxRF_enSide;
	} else {
		_unit = lxRF_FriendlyUnits;
		_side = lxRF_FriendlySide;
	};

	_grpPos = [ _pos , 1, 50 , 6, 0, 0.2, 0] call BIS_fnc_findSafePos;
	_grp = createGroup _side;
	for "_i" from 0 to 6 do
	{
		_soldier = _grp createUnit [selectrandom _unit, _grpPos, [], 0, "FORM"];
		_base setvariable ["garrison",(_base getVariable ["Garrison",0]) - 1 ,true];
		_newpos = _soldier getrelpos [_i,random 360];
		_soldier setpos _newpos;
		_soldier setskill ((skill _soldier) + (_base getvariable ["Morale",0])/300);
		_soldier allowFleeing 0;
	};
	_grp deleteGroupWhenEmpty true;
	[_grp] spawn fn_groupOrbat;

	_grp
};

fn_CreateSideTask =
{
	params ["_logic","_forcedPlace"];
	_taskTitle = "";
	_taskDescription = "";
	_VO_Line = "";
	_icon = "";
	_pos = _logic;
	_condition = "";
	//--- size of markers
	_sideTaskDistance = 1000;
	_objectsToDestroy = [];
	_sideTask_Mrk = "";
	_sideTasks_Mrks = [];
	//-- store time for taksID
	_idc = time;
	//--- Create fsm script placeholder variable
	_fsm = "";

	_allConnectedTasks = (synchronizedObjects _logic) select {_x getvariable ["MissionType",""] != ""};

	_choosedTask = selectRandom _allConnectedTasks;
	if !(isnil "_forcedPlace") then
	{
		_choosedTask = _logic;
		_logic setVariable ["PopForced",true];
	};
	_checkType = _choosedTask getvariable ["MissionType",""]; // SAD | DESTROY | CLEAR AREA


	switch (_checkType) do
	{
		case "SAD":
		{
			_locationLogic = objnull;

			_timeID = time;
			_sideTask_Mrk = createMarker [format ["sadMrk_%1_%2",_logic,_timeID], _pos];
			_sideTask_Mrk setMarkerShape "ELLIPSE";
			_sideTask_Mrk setMarkerBrush "DIAGGRID";
			MRK = format ["sadMrk_%1_%2",_logic,_timeID];

			_icon = "search";
			_pos = getpos _logic;

			_texts = _choosedTask getvariable ["Dialogs",""];

			switch (_texts) do
			{
				case "Supply":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SAD";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SAD_Supply","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_fsm = "SideMissions\SAD.FSM";
				};
				case "Arti":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SAD";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SAD_Arti","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_fsm = "SideMissions\SAD.FSM";
				};

				case "Armored":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SAD";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SAD_Armored","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_fsm = "SideMissions\SAD.FSM";
				};
				case "Motorized":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SAD";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SAD_Motorized","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_fsm = "SideMissions\SAD.FSM";
				};
				case "AA":
				{   //--- only MP Task
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SAD";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SAD_AA","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_fsm = "SideMissions\SAD.FSM";
					_sideTaskDistance = 500;
				};
				case "UGV":
				{
					_sideTaskDistance = 500;

					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_UGV";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_UGV","",""];
					_VO_Line = "";

					_icon = "Kill";
					_pos = getpos _choosedTask;

					_fsm = "SideMissions\EliminateSniper.FSM";
				};
			};
			_sideTask_Mrk setMarkerSize [_sideTaskDistance, _sideTaskDistance];
			_sideTask_Mrk setMarkerAlpha 0.4;
			_sideTask_Mrk setMarkerColor "ColorBlack";

			_sideTasks_Mrks append [_sideTask_Mrk];

			[_choosedTask,_objectsToDestroy,format ["sideTask_%1",_idc],_sideTasks_Mrks] execFSM _fsm;
		};
		case "Destroy":
		{   // SNIPER POS, STRATEGIC POS (MG.AT NEST)// HOUSE

			_texts = _choosedTask getvariable ["Dialogs",""];
			switch (_texts) do
			{
				//--- DEFINE ALL POSSIBILE TASKS DIALOGS FOR SEARCH AND DESTROY
				case "House":
				{
					_objectsToDestroy = (synchronizedObjects _choosedTask) select {_x getvariable ["Structure",false]};

					if (count _objectsToDestroy > 1) then
					{   //--- Multiple house
						_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_DaC";
						_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_DaC_Multiple","",""];
						//--- task position on parent position
						_pos = getpos _choosedTask;
						_VO_Line = "";

						_buildings = [];

						{
							//_house = ((getpos _x) nearObjects ["House", 10]);//nearestBuilding getpos _x;
							_house = nearestTerrainObjects [getposATL _x, ["BUILDING","house"], 10];
							if (count _house > 0) then {_buildings append _house};
						} foreach _objectsToDestroy;

						_objectsToDestroy = _buildings;
					}
					 else
					{   //--- one house
						_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_DaC";
						_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_DaC_One","",""];

						// task icon position exact on building
						_structure = (_objectsToDestroy select 0);
						_pos = getposATL _structure;
						_VO_Line = "";

					   _finalTarget = nearestTerrainObjects [ _pos, ["BUILDING","house"], 10];//((getpos _structure) nearObjects ["House", 10]);
					   if (count _finalTarget > 0) then
					   {
					   		_objectsToDestroy = _finalTarget; //nearestBuilding getpos _structure;
					   };
					};

					{	//---- CREATE MARKER AT HOUSE(/S) POSITION
						_sideTask_Mrk = createMarker [format ["sideTask_House_%1_%2",_logic,_foreachindex], _objectsToDestroy select _foreachindex];
						_sideTask_Mrk setmarkertype "Contact_circle2";
						_sideTask_Mrk setmarkercolor "ColorOpfor";
						_sideTask_Mrk setMarkerDir (random 360);
						_sideTasks_Mrks append [_sideTask_Mrk];
					} foreach _objectsToDestroy;
					_icon = "Destroy";
					[_choosedTask,_objectsToDestroy,(format ["sideTask_%1",_idc]),_sideTasks_Mrks] execFSM "SideMissions\DestroyStructure.FSM";
				};
			};
		};

		case "ClearArea":
		{
			_timeID = time;
			_sideTask_Mrk = createMarker [format ["sideTaskMrk_%1_%2",_logic,_timeID], _choosedTask];
			MRK = format ["sideTaskMrk_%1_%2",_logic,_timeID];
			_sideTask_Mrk setMarkerShape "ELLIPSE";
			_sideTask_Mrk setMarkerBrush "DIAGGRID";
			_mrkSize = 300;
			_sideTask_Mrk setMarkerAlpha 0.4;
			_sideTasks_Mrks append [_sideTask_Mrk];
			_color = "ColorOPFOR";
			_texts = _choosedTask getvariable ["Dialogs",""];
			_fsm = "SideMissions\ClearArea.FSM";
			switch (_texts) do
			{
				//--- DEFINE ALL POSSIBILE TASKS DIALOGS FOR SEARCH AND DESTROY
				case "ClearArea":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SA";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SA","<marker name = 'MRK'>","</marker>"]; ///rer
					_VO_Line = "";

					_icon = "Attack";
					_pos = getpos _choosedTask;
				};
				case "ConvoyRescue":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_F_Convoy";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_F_Convoy","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_color = "ColorBlack";

					_icon = "Help";
					_pos = getpos _choosedTask;

					_fsm = "SideMissions\ConvoyRescue.FSM";
				};

				case "DestroyConvoy":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_En_Convoy";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_En_Convoy","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_color = "ColorOpfor";

					_icon = "Destroy";
					_pos = getpos _choosedTask;

					_fsm = "SideMissions\DestroyConvoy.FSM";
				};
				case "Minefield":
				{
					_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_Minefield";
					_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_Minefield","<marker name = 'MRK'>","</marker>"];
					_VO_Line = "";
					_color = "ColorBlack";

					_icon = "Help";
					_pos = getpos _choosedTask;
					_mrkSize = 60;

					_fsm = "SideMissions\Minefield.FSM";
				};
				case "CAS":
				{
					_icon = "defend";
					if (_choosedTask getvariable ["Ghost",false]) then
					{
						_taskTitle = "";
						if (isMultiplayer) then {_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SupportGhost" } else {_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_CAS"};
						//_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_SupportGhost";
						_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SupportTeam",localize "STR_LXRF_M_AC_Ghost_Default","3","<marker name = 'MRK'>","</marker>"];
						_VO_Line = "";

						_icon = "ghosts_RF";
					} else {
						_taskTitle = "";
						if (isMultiplayer) then {_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_Support" } else {_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_CAS"};
						_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_Support";
						_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_SupportTeam",selectrandom [localize "str_a3_group_alpha",localize "str_a3_group_bravo",localize "str_a3_group_charlie",localize "str_a3_group_delta"],selectrandom [1,2,3],"<marker name = 'MRK'>","</marker>"];
						_VO_Line = "";
					};

					_color = "ColorKhaki";


					_pos = getpos _choosedTask;
					_mrkSize = 200;

					_fsm = "SideMissions\CAS.FSM";
				}
			};
			_sideTask_Mrk setMarkerColor _color;
			_sideTask_Mrk setMarkerSize [_mrkSize, _mrkSize];

			[_choosedTask,(format ["sideTask_%1",_idc]),_sideTasks_Mrks] execFSM _fsm;
		};
	};

	//--- check till players are away from side task logic and then spawn
	waituntil {sleep 3;((call BIS_fnc_listPlayers) findif {_x distance _choosedTask < 1000}) == -1};
	//--- create side task
	[lxRF_FriendlySide, [format ["sideTask_%1",_idc]],
	[
		_taskDescription,
		_taskTitle,
		nil
	], _pos ,false, 2, true,_icon,FALSE] call BIS_fnc_taskCreate;

	lxRF_dayTasks = lxRF_dayTasks + 1;
	//systemchat str format ["SIDETASK: day task added (%1)",lxRF_dayTasks];
};

fn_genericSideTaskPop =
{   // EXAMPLE: [500,Center_spawn,120,5,4,"WAVE"] spawn fn_genericSideTaskPop;
	params ["_range","_centerObj","_radius","_groups","_unitsCount","_vehcs","_inhouse"];
	_centerObj setvariable ["LOCATION_Defenders",[]];

	private _centerPos = [getpos (_this select 1), 1, 60, 3, 0, 20, 0] call BIS_fnc_findSafePos;
	private _relativePositions = [[0,0,0],[_radius,-_radius,0],[_radius,_radius,0],[-_radius,_radius,0],[-_radius,-_radius,0]];
	private _spawnPositions = [];
	private _groupCount = _this select 3;
	private _groups = [];

	// Find positions
	{
		private _pos = [(_centerPos select 0) + (_x select 0), (_centerPos select 1) + (_x select 1), 0];
		_pos = [_pos, 1, (_this select 2), 3, 0, 20, 0] call BIS_fnc_findSafePos;
		_spawnPositions pushBack _pos;
	} forEach _relativePositions;

	private _storePos = _spawnPositions;

	_limitPos = [];
	for "_i" from 1 to _groupCount do
	{
		_pos = selectrandom  _spawnPositions;
		_storePos = _storePos - [_pos];
		_limitPos append [_pos];
		if (count _storePos < 1) then {_storePos = _spawnPositions};
	};
	_spawnPositions = _limitPos;

	// Spawn groups
	{
		private _pos = _x;
		private _group = createGroup lxRF_enSide;
		//_group enableDynamicSimulation true;
		_enCount = _unitsCount;
		if !(isMultiplayer) then {_enCount = _unitsCount - 1};
		for "_i" from 0 to _enCount do {
			_soldier = _group createUnit [selectrandom lxRF_enUnits, _x, [], 0, "FORM"];
			(_centerObj getvariable "LOCATION_Defenders") append [_soldier];
			Sleep 0.35;
		};
		_group allowFleeing 0;
		_group deleteGroupWhenEmpty true;

		// remove WPs
		while {(count (waypoints _group)) > 0} do
		{
			deleteWaypoint ((waypoints _group) select 0);
		};

		// Add waypoints
		{
			private _pos = [(_pos select 0) + (_x select 0)/2, (_pos select 1) + (_x select 1)/2, 0];
			_pos = [_pos, 1, (_this select 2), 3, 0, 20, 0] call BIS_fnc_findSafePos;

			private _wp = _group addWaypoint [_pos, 10, _forEachIndex];
			if (_forEachIndex == 4) then {_wp setWaypointType "CYCLE"};
			_group setBehaviour "SAFE";
			_group setspeedmode "LIMITED";
		} forEach _relativePositions;

		_groups pushBack _group;
	} forEach _spawnPositions;
	sleep 5;

	if !(isnil "_vehcs") then
	{   //--- spawn some random vehicles
		if !(_vehcs) exitwith {};

		_sideMissionparentArr = [];
		_sideMissionLogic = objNull;

		if (_centerObj getvariable ["PopForced",false]) then
		{	//--- search for sidemission object
			_sideMissionparentArr = (synchronizedObjects _centerObj) select {(_x getvariable ["SideMissions",false])};
			if (count _sideMissionparentArr > 0) then
			{
				_sideMissionLogic = selectrandom _sideMissionparentArr;
			} else {
				//--- side mission object not found - its probably AA site
				_sideMissionparentArr =  (synchronizedObjects _centerObj) select {(_x getvariable ["Range",-1]) > 0};
				if (count _sideMissionparentArr > 0) then
				{
					_sideMissionLogic = selectrandom _sideMissionparentArr;
				};
			};
		};
		//--- nothing worked
		if (_sideMissionLogic isEqualTo objnull) exitwith {};

		_connectedBases = (synchronizedObjects _sideMissionLogic) select {_x getvariable ["lxrf_base",false]};
		_possibleEnBases = [];
		_base = objNull;

		if (count _connectedBases > 0) then
		{
			_base = (selectrandom _connectedBases)
		}
		 else
		{
			_possibleEnBases = lxrf_bases select {_x distance _sideMissionLogic < 2000 && _x getvariable ["lxRF_Hostile",false]};
			if (count _possibleEnBases > 0) then
			{
				_base = selectrandom  _possibleEnBases;
			} else {
				_enBase = lxRF_Bases select {_x getVariable ["lxRF_Hostile",false]};
				_base = selectrandom _enBase;
			};
		};

		if (count _possibleEnBases == 0 && count _connectedBases == 0 ) exitwith {};

		_supplyBudget = _base getVariable ["Supplies",0];
		_vehPool = lxRF_enVehs;
		_price = lxRF_carPrice;

		_vehIdnx = 0;
		_maxCount = 2;
		if (isMultiplayer) then {_maxCount = 3};

		while {(_base getvariable ["Supplies",20] > lxRF_CarPrice)} do
		{
			_vehIdnx = _vehIdnx + 1;
			if (_vehIdnx >= _maxCount) exitwith {};
			if (_supplyBudget > (lxRF_TankPrice + lxRF_TankPrice/2)) then {_vehPool = lxRF_enHeavy;_price = lxRF_TankPrice};
			if (_supplyBudget > (2*lxRF_APCPrice)) then {_vehPool = lxRF_enAPCs;_price = lxRF_APCPrice};
			_base setvariable ["Supplies",(_base getVariable ["Supplies",0]) - _price,true];
			_pos = [_centerObj, 1, 300, 10, 0, 0.2, 0] call BIS_fnc_findSafePos;
			_veh = [_pos, 0, selectrandom _vehPool , lxRF_enSide] call BIS_fnc_spawnVehicle;
			(_centerObj getvariable "LOCATION_Defenders") append (units (_veh select 2));
			_base setvariable ["garrison",(_base getVariable ["Garrison",0]) - count (_veh select 1),true];

			_wpPos = [_centerObj, 1, 300, 10, 0, 0.2, 0] call BIS_fnc_findSafePos;
			_wp = (_veh select 2) addWaypoint [_wpPos, 0];
			_wp setWaypointTimeout [60,120,60];
			_wpPos2 = [_centerObj, 1, 300, 10, 0, 0.2, 0] call BIS_fnc_findSafePos;
			_wp3= (_veh select 2) addWaypoint [_wpPos2, 1];
			_wp3 setwaypointtype "SAD";
		};
	};

	if !(isnil "_inhouse") then
	{   //--- spawn some random shooters inside the building
		_count = 0;
		if (isMultiplayer) then {_count = count (call bis_fnc_listPlayers) min 4} else {_count = selectrandom [1,2]};
		for "_i" from 0 to 2 do
		{
			//if (lxws_curVideolPos distance lxWS_currentTask < 300) exitwith {};
			_ranChance = selectrandom [0,0,0,1,1];
			if (_ranChance == 1) then
			{
				//if (lxws_curVideolPos distance lxWS_currentTask < 300) exitwith {};
				_newPos = [];
				_buildpos = [];
				_findBuildingPos = [];
				//--- search for roof positions
				for "_i" from 0 to 50 do
				{
					_newPos = [_centerObj, 20, 150, 5, 0, 1, 0] call BIS_fnc_findSafePos;
					_findBuildingPos = nearestBuilding _newPos buildingPos -1;
					_buildpos = _findBuildingPos select {_x select 2 > 3};
					if (count _buildpos > 0) exitwith {_buildpos = _findBuildingPos};
				};

				if (count _findBuildingPos == 0) exitWith {};
				//hint "static village guy spawned";
				_banGroup = createGroup lxRF_enSide;
				_soldier = _banGroup createUnit [selectrandom lxRF_enUnits, [10,15,0], [], 0, "FORM"];
				_soldier setpos selectRandom _buildpos;
				_soldier setunitpos "UP";
				(_centerObj getvariable "LOCATION_Defenders") append [_soldier];
				//_allCivs append [_soldier];
				_banGroup deleteGroupWhenEmpty true;

				_animList = selectrandom ["WATCH","WATCH1","WATCH2","STAND","STAND_IA"];
				[_soldier, _animList, "FULL", { behaviour _this != "AWARE"}] call BIS_fnc_ambientAnimCombat;

				private _wp = group _soldier addWaypoint [getpos _soldier,0];
				_wp setWaypointType "SAD";
			};
		};
	};

	waituntil
	{
		sleep 2;
		count ((_centerObj getvariable ["LOCATION_Defenders",[]]) select {alive _x}) <= (floor ((5*(_unitsCount+ 1))/3))
	};

	// send rest of alive units to player position
	private _NewGroup = createGroup lxRF_enSide;
	{
		[_x] joinsilent GrpNull;
		[_x] joinsilent _NewGroup;
		_x setbehaviour "AWARE";
	} foreach ((_centerObj getVariable "LOCATION_Defenders") select {alive _x});

	while {(count (waypoints _NewGroup)) > 0} do
	{
		deleteWaypoint ((waypoints _NewGroup) select 0);
	};

	// Add waypoints
	private _wp = _NewGroup addWaypoint [_centerObj, 10, 0];
	_wp setWaypointType "SAD";
	_NewGroup setBehaviour "COMBAT";
	_NewGroup allowFleeing 0;
};

fn_AA_areas =
{
	{
		_trig = createTrigger ["EmptyDetector", getPosWorld _x, false];
		_range = _x getvariable ["Range",3000];
		_trig setvariable ["Logic",_x];
		_trig setTriggerActivation ["ANYPLAYER", "PRESENT", true];
		_trig setTriggerArea [_range, _range, 0, false];
		_trig setTriggerTimeout [2, 2, 3, false];
		_trig execFSM "AAarea.fsm";
		_trig setTriggerStatements
		[
			"this",
			"thisTrigger setvariable ['Active',true,true]", //activation
			"thisTrigger setvariable ['Active',false,true]" //deactivaton
		];
	} foreach lxRF_AAareas;
};

fn_revealAllHelos =
{
	params ["_aasol","_trigger","_range"];

	_aasol addEventHandler ["Fired",
	{
		params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile", "_gunner"];
		if (_weapon == primaryWeapon _aasol) then
		{
			_aasol setcaptive false;
			_aasol removeEventHandler [_thisEvent, _thisEventHandler];
		};
	}];

	while {_trigger getvariable ["Active",false] && alive _aasol} do
	{
		_unitsToReveal = (call bis_fnc_listPlayers) select {_x distance _aasol < _range};
		{_aasol reveal [vehicle _x,4]} foreach _unitsToReveal;
		sleep 5;
	};
};

fn_SetUpWounded =
{
	_newpos = _this getrelpos [random 7,random 360];
	_this setpos _newpos;
	_this setdir random 360;
	_this setdamage (0.25 + (random 0.35));
	_ran = selectrandom [1,1,2,2,3];
	if (_ran == 1) then {_this addHeadgear "H_HeadBandage_Bloody_F"};
	if (_ran == 2) then {_this playaction "GestureAgonyCargo"};
	if (_ran == 3) then {_this setBleedingRemaining 60};
	if !((typeof _this) in lxRF_SpecOpsUnits) then
	{
		removeAllWeapons _this;
		removeheadgear _this;
		_this unassignItem (hmd _this);
		_this removeItem (hmd _this);
	};
	_this setBehaviour "CARELESS";
	_this allowFleeing 0;
	_this setCaptive true;
	if ((group _this) getvariable ["Ghost",false]) then {[_this, "Ghosts_RF"] call BIS_fnc_setUnitInsignia};
};

fn_setUpSoldier =
{
	_newpos = _this getrelpos [random 7,random 360];
	_this setpos _newpos;
	if ((lxRF_FOBs findif {_x distance _this < 300}) != -1 || (_this distance2d sp_Start) < 300) then
	{
		_this setunitpos "UP";
		_this disableai "COVER";
		_this disableai "SUPPRESSION";
		_animList = selectrandom ["WATCH","WATCH1","WATCH2","STAND","STAND_IA"];
		[_this, _animList, "ASIS", { behaviour _this != "AWARE"}] call BIS_fnc_ambientAnimCombat;
		_this setvariable ["ambAn",true];
	} else {
		_this setunitpos "Middle";
	};
	_this setdir random 360;
	if ((group _this) getvariable ["Ghost",false]) then
	{
		[_this, "Ghosts_RF"] call BIS_fnc_setUnitInsignia;
		removeGoggles _this;
		_this addGoggles "G_Balaclava_Skull1";
	};
};

fn_addArtiAmmo =
{
	params ["_ammoStatus","_vehicle","_HowMany"];
	_ammo = magazines _vehicle;
	_mag = ((magazinesAmmo _vehicle) select 0)  select 0;
	_magAmmo = ((magazinesAmmo _vehicle) select 0) select 1;

	_countMag = count ((magazinesAmmo _vehicle) select {_mag in _x});
	if ((_magAmmo*_countMag)*_HowMany <= _ammoStatus ) then
	{
		//systemchat "higher";
	}
		else
	{
		//systemchat "lower";
		//_vehicle setVehicleAmmo 0.0;
		_divided = floor (_ammoStatus/ _HowMany);
		_nmb = 0;
		while {_nmb < _divided} do
		{
			if (_divided > _magAmmo) then
			{
				_vehicle addmagazine [_mag,_magAmmo];
				_nmb = _nmb + _magAmmo;
			} else {
				_rest = _divided - _nmb;
				_vehicle addmagazine [_mag,_rest];
			};
		};
	};
	// ADD THIS TO GALARI ARTILLERY PLEAS BIATCH
	_vehicle addEventHandler ["Fired",
	{
		params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile", "_gunner"];
		_logic = ((nearestObjects [_unit, ["logic"], 400]) select {_x getvariable "Artillery"}) select 0;
		_logic setvariable ["Ammo",(_logic getvariable ["Ammo",0]) -1 ,true];
	}];
};

fn_artiReqbyPlayer =
{
	params ["_artiBase","_pos","_caller"];
	_artTargets =  _artiBase getvariable ["ArtiCoords",[]];
	_artTargets append [_pos];

	_artiBase setvariable ["ArtiCoords",_artTargets,true];

	//_artiBase setvariable ["ArtiTargets",_pos,true];
	_artiBase setvariable ["ArtiRequested",TRUE,true];
	_artiBase setvariable ["PlayerReq",true,true];
	_artibase setvariable ["requestor",_caller,true];
};

fn_artiBarage =
{
	params ["_artiBase","_baseUnderAttack","_isFriendly"];
	sleep 30;
	if (_artibase getVariable ["PlayerReq",false]) exitwith {};
	if !(_baseUnderAttack getvariable ["lxRF_UnderAttack",true]) exitwith {}; //systemchat "arti no longer needed"
	if (_artiBase getVariable ["Ammo",0] <= 0) exitwith
	{
		if (isnil "ammo_low") then
		{
			["230_ART_NO_AMMO"] remoteexec ["BIS_fnc_missionConversations",west];
			ammo_low = true;
			0 = [] spawn
			{
				sleep 600;
				ammo_low = nil;
			};
		};
	};

	//--- scan for enemies
	_side = lxRF_FriendlySide;
	//_targetGroup = [];
	if (_isFriendly) then {_side = lxRF_enSide;};

	_targetQueue = [];
	_VehTargets = (nearestObjects [_baseUnderAttack, ["Car","APC", "Tank"], 1000]) select {(count (crew _x) !=0) && (side group driver _x == _side) && (speed _x < 20)};
	_SolTargets = (nearestObjects [_baseUnderAttack, ["Man"],1000]) select {side group _x == _side && (count (units group _x) > 3)};

	if (count _VehTargets > 0) then
	{
		{_targetQueue append [_x]} foreach _VehTargets;
		//_targetQueue append [_VehTargets]
	};
	if (count _SolTargets > 0 && (count (_targetQueue) <2) ) then {_targetQueue append [selectrandom _SolTargets]};
	if (count _targetQueue == 0) exitwith {}; //systemchat "no targets for arti"

	//systemchat str _targetQueue;

	_artiBase setvariable ["ArtiTargets",_targetQueue];
	_artiBase setvariable ["ArtiRequested",TRUE];
};

fn_reqTrans =
{
	params ["_caller","_pos"];

	//if (_caller getvariable ["ReqTrans",false]) exitwith {};
	if (_pos isEqualTo []) exitwith
	{
		systemchat localize ("STR_LXRF_M_AC_Not_NoTransport");
	};
	if (vehicle _caller != _caller) exitwith {};

	[_caller,_pos,"GROUP",group _caller] spawn fn_createTransportTask;
	(group _caller) setVariable ["DropPosInfo",_pos,true];
	sleep 60;
	_caller setVariable ["ReqTrans",false,true];
};

fn_reqArtillery =
{
	params ["_caller","_pos"];

	//systemchat str _This;

	if (_pos isEqualTo []) exitwith {};
	if ((_caller getVariable ["EXP",0]) < lxRF_artileryCost) exitwith
	{
		['REJECTED'] call fn_ac_notification;// systemchat "No EXP";
	};

	if (_pos distance lxRF_FOB < 300) exitwith
	{
		['REJECTED_FRIENDLY'] call fn_ac_notification;
	};

	_final = objnull;

	_artBase = lxRF_ArtilleryBases select {_x distance _pos > 750 && (_x getvariable ["Ammo",0]) > 0};
	if (count _artBase > 0 ) then
	{
		//systemchat str _artBase;
		_final  = selectrandom _artBase;
		//systemchat str _final;
		if ( _pos distance getpos _final <= 750) exitwith {['REJECTED_FRIENDLY'] call fn_ac_notification;}; // test
		[_final,_pos,_caller] spawn fn_artiReqbyPlayer;

		[format [localize "STR_LXRF_M_AC_Not_ArtilleryRequestor", name _caller]] remoteexec ["systemchat",west];
		_caller setvariable ["Exp",(_caller getvariable ["EXP",0]) - lxRF_artileryCost,true];

		if (_caller getvariable ["Arti_VO",true]) then
		{
			["225_ART_REQUEST"] spawn BIS_fnc_missionConversations;
			_caller setVariable ["Arti_VO",false];

			[_caller] spawn
			{
				params ["_caller"];
				sleep 120;
				_caller setVariable ["Arti_VO",true];
			};
		};

		//--- create mrk at target destination --- ART MARKER
		_mrk_artIcon = createMarker [format ["mrkArtIcon_%1_%2",_caller,time], _pos];
		_mrk_artIcon setmarkertype "loc_artillery_rf";//"loc_search";
		_mrk_artIcon setmarkercolor "Color2_FD_F";
		_mrk_artIcon setMarkerSize [0.65, 0.65];

		_mrk_artArea = createMarker [format ["mrkArtArea_%1_%2",_caller,time], _pos];
		_mrk_artArea setMarkerShape "ELLIPSE";
		_mrk_artArea setMarkerSize [0, 0];
		_mrk_artArea setMarkerAlpha 0.3;
		_mrk_artArea setmarkercolor "ColorOpfor";

		[_mrk_artIcon,_mrk_artArea,200,4,objnull] spawn fn_dynMrkArea;

	} else {
		if ((count (lxRF_ArtilleryBases select {_x getvariable ["Ammo",0] > 0})  == 0) && (count lxRF_ArtilleryBases > 0)) exitwith {['REJECTED_NO_AMMO'] call fn_ac_notification;};
		['REJECTED_ARTI'] call fn_ac_notification;// systemchat "No range for artillery" //str_a3_no_ammo
	};
};

fn_reqUAVrecon =
{
	params ["_caller","_pos"];

	if (isnil "_pos" || _pos isEqualTo []) then {_pos = getpos _caller};

	Playsound (selectrandom ["TacticalPing2","TacticalPing3","TacticalPing4"]);
	if ((lxRF_bases select {_x getVariable ["lxRF_Hostile",true] && !(_x getvariable ["lxRF_UnderAttack",false])})  findif {_x distance _pos < 700} != -1) exitwith
	{
		["220_SCAN_REJECTED"] spawn BIS_fnc_missionConversations;
	};
	_uavScanSize = 1200;
	_line = "195_SCAN_REQUEST";
	if !(visibleMap) then {_pos = getpos _caller} else {if (_pos isEqualTo []) then {_pos = getpos _caller};_line ="200_SCAN_REQUEST_M"};

	if ((_caller getVariable ["EXP",0]) < lxRF_artileryCost) exitwith
	{
		['REJECTED'] call fn_ac_notification
	};
	[_line] spawn BIS_fnc_missionConversations;
	_mrk_UavScanStart = createMarker [format ["UAV_start_%1_%2",_caller,time], _pos];
	_mrk_UavScanStart setmarkertype "b_uav";//"loc_search";
	_mrk_UavScanStart setmarkercolor "Color2_FD_F";
	_mrk_UavScanStart setMarkerSize [0.65, 0.65];
	//_mrk_UavScanStart setmarkercolor "ColorKhaki";
	//_mrk_UavScanStart setmarkertext "!";

	//Systemchat "UAV scout requested";
	_mrk_UavScan = createMarker [format ["UAV_scan_%1_%2",_caller,time], _pos];
	_mrk_UavScan setMarkerShape "ELLIPSE";
	_mrk_UavScan setMarkerSize [0, 0];
	_mrk_UavScan setMarkerAlpha 0.3;
	_mrk_UavScan setmarkercolor "Color2_FD_F";

	sleep 10;
	["205_SCAN_START"] spawn BIS_fnc_missionConversations;
	//systemchat "UAV scout starts";
	[format [localize "STR_LXRF_M_AC_Not_ScanRequestor", name _caller]] remoteexec ["systemchat",west];

	[_mrk_UavScanStart,_mrk_UavScan,_uavScanSize,2,objnull] spawn fn_dynMrkArea;

	sleep 30;

	_EnemyGroups = allgroups select {side _x != lxRF_FriendlySide && count (units _x) > 0 && (leader _x) distance _pos < _uavScanSize && (side _x != civilian)};
	if (count _EnemyGroups > 0) then
	{
		{
			[_x,true] spawn fn_groupOrbat;
		} foreach _EnemyGroups;
		["210_SCAN_REPORT"] spawn BIS_fnc_missionConversations;

	} else {
		["215_SCAN_NO_TARGETS"] spawn BIS_fnc_missionConversations;
	};
	_caller setvariable ["Exp",(_caller getvariable ["EXP",0]) - lxRF_artileryCost,true];
};

fn_dynMrkArea =
{
	params ["_mrk_Icon","_mrk_Area","_mrkSize","_repeatCount","_centerLogic"];
	kokoti =  _centerLogic;
	_repeat = 0;
	_size = 0;
	while {(_repeat < _repeatCount)} do
	{
		if (_centerLogic getvariable ["D_DynMrk",false]) exitwith {};
		_mrk_Icon setmarkercolor "ColorWhite";
		_size = _size + (_mrkSize/100);
		_mrk_Area setMarkerSize [_size, _size];
		sleep 0.08;
		if (_size >= _mrkSize) then
		{
			_mrk_Area setMarkerSize [0, 0];
			_size = 0;
			_repeat = _repeat + 1;
		};
	};
	deletemarker _mrk_Icon;
	deletemarker _mrk_Area;
};

fn_defReward =
{
	if !(hasInterface) exitwith {};

	params ["_defbase"];
	_rewardReason = localize "STR_LXRF_M_AC_Not_DefReward";
	if (_defbase getVariable ["lxRF_Hostile",true]) then
	{
		_rewardReason = localize "STR_LXRF_M_AC_Not_AttReward";
	};
	while {_defbase getVariable ["lxRF_UnderAttack",false]} do
	{
		if !(_defbase getVariable ["lxRF_UnderAttack",false]) exitwith {};
		_alldefPlayers = (call bis_fnc_listPlayers) select {_x distance _defbase < 500};
		_reward = 5;
		if !("pilot" in typeof player) then {_reward = 20};
		//--- send reward for defenders
		[_reward ,nil,nil,_rewardReason] remoteexec ["fn_addPlayerReward",_alldefPlayers];

		//[nil] remoteexec ["fn_ambJXB_RF",_alldefPlayers];

		sleep 60;
	};
};

fn_createTransportTask =
{ // [] fn_createTransportTask;
	/*
		PARAMS:
		0 - Pick UP point (Object)
		1 - Drop Off point (if nil random will be selected)
		2 - type GROUP/MEDEVAC/VEHICLE (vehicle not implemented yet)
		3 - GROUP -  ONLY if group exist
	*/
	params ["_pickupPoint","_dropOffPoint","_transportType","_grp"];

	if !(isnil "_grp") then
	{
		if ((leader _grp) getvariable ["ReqTrans",false]) exitwith {};
	};

	_passanger = objnull;
	_icon = "";
	_newGrp = grpNull;
	_taskTitle = "";
	_taskDescription = "";
	_medevac = nil;
	_LZLogicObject = objNUll;
	_playerRequest = nil;
	_convo = "";

	if !(isnil "_pickupPoint") then
	{
		/*if (_pickupPoint in (call bis_fnc_listPlayers)) exitwith
		{
			_playerRequest = TRUE;
			lxRF_PickUpPoints append [_pickupPoint];
			publicVariable "lxRF_PickUpPoints";
			_LZLogicObject  = _pickupPoint;
			_LZLogicObject setvariable ["PickUpPoint",true,true];
		};*/

		if !(_pickupPoint in lxRF_PickUpPoints) then
		{
			lxRF_PickUpPoints append [_pickupPoint];
			publicVariable "lxRF_PickUpPoints";
		};
	} else {
		//--- create logic (Players boarding hold action needs this)
		_logicCenter = createCenter sideLogic;
		_logicGroup = createGroup _logicCenter;
		_LZLogicObject = _logicGroup createUnit ["Logic", [12,11,0], [], 0, "NONE"];
		lxRF_PickUpPoints append [_LZLogicObject];
		PublicVariable "lxRF_PickUpPoints";
		_LZLogicObject setvariable ["PickUpPoint",true,true];
	};

	switch (_transportType) do
	{
		case "GROUP":
		{
			if (isnil "_grp") then
			{//--- create group
				_newGrp = createGroup lxRF_FriendlySide;

				for "_i" from 0 to 9 do
				{
					_soldier = _newGrp createUnit [selectrandom lxRF_friendlyUnits, _pickupPoint, [], 0, "FORM"];
					_soldier spawn fn_setUpSoldier;
				};
				_convo = "410_TR";
			}
				else
			{ //--- group exist already
				_newGrp = _grp;
			};

			_newGrp deleteGroupWhenEmpty true;
			_newGrp enableDynamicSimulation true;
			if !(isnil "_pickupPoint") then
			{
				_pickupPoint setvariable ["Transport",_newGrp,true]
			} else {
				_pickupPoint = _LZLogicObject;
				_newGrp setvariable ["Logic",_LZLogicObject,true];
				_LZLogicObject setvariable ["Transport",_newGrp,true];
				_pos = getpos (leader _newGrp);
				_LZLogicObject setpos _pos;
			};

			//---- store WP into group if we know final destination
			if !(isnil "_dropOffPoint") then
			{
				_newGrp setVariable ["DropPosInfo",_dropOffPoint,true];
			};

			_passanger = _newGrp;
			_grouID = groupId _newGrp;
			//_newGrp setGroupIdGlobal [format ["Ghost - %1",1]];
			_icon = "meet";
			if (_newGrp getvariable ["Ghost",false]) then {_icon = "ghosts_RF"};
			if (leader _newGrp in (call bis_fnc_listPlayers)) then
			{
				_grouID = name (leader _newGrp);
				_passanger = format ["%1%2",name (leader _newGrp),time];
				(leader _newGrp) setvariable ["ReqTrans",true,true];
			};
			_taskTitle = format [localize "STR_LXRF_M_AC_TaskTitle_Board",_grouID];
			_taskDescription = localize "STR_LXRF_M_AC_TaskDescription_Board";
			/* SET UP EXTRACTIO TITLE IF GROUP IS AWAY FROM MAIN BASES (NOT DONE YET)*/

			if (count ((units _newGrp) select {_x getvariable ["HVT",false]}) > 0) then  //HVT
			{
				_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_HVT";
				_taskDescription = localize "STR_LXRF_M_AC_TaskDescription_HVT";

			};
			if (count ((units _newGrp) select {_x getvariable ["VIP",false]}) > 0) then //VIP
			{
				_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_VIP";
				_taskDescription = localize "STR_LXRF_M_AC_TaskDescription_VIP";

				_convo = "415_VIP"; // VIP Convo
			};

			if (_convo != "") then
			{ //--- play conversation to all players
				if (time > lxRF_noVOtime) then {[_convo] remoteexec ["BIS_fnc_missionConversations",0];};
			};
		};
		case "MEDEVAC":
		{
			/* EXAMPLES
			1 - [loc_Abdera,lxRF_Hospital_1,"MEDEVAC"] spawn fn_createTransportTask; - will request transport all wounded from loc_abdera to hospital
			2 - [nil,lxRF_Hospital_1,"MEDEVAC"] spawn fn_createTransportTask; - will request transport of wounded from random friendly base
			3 - [nil,lxRF_Hospital_1,"MEDEVAC",grp_one] spawn fn_createTransportTask; - will create medevac task for grp_one wherever they are (IN CASE you want to script custom group)
			4 - [object_pos,lxRF_Hospital_1,"MEDEVAC"] spawn fn_createTransportTask; - create random group at object_pos which will request medevac
			5 - [object_pos,lxRF_Hospital_1,"MEDEVAC",grp_one] spawn  fn_createTransportTask; grp_one will request medevac at object_pos
			*/
			if (isnil "_grp") then
			{
				_newGrp = createGroup lxRF_FriendlySide;
			}
			else {
				_newGrp = _grp;
			};

			_base = objNull;
			_woundedCount = 0;//_base getvariable ["WoundedReady",0];
			_passanger = _newGrp;
			if !(isnil "_pickupPoint") then
			{   //--- pickupPoint defined

				//--- no wounded for pickup at pickupPoint
				if (_pickupPoint getvariable ["wounded",0]==0) exitWith {_medevac = true};

				if (_pickupPoint in lxRF_bases) then
				{ //--- LAZARET pickupPoint is Base
					_base =  _pickupPoint;
					_lazPoint = (synchronizedObjects _pickupPoint) select {_x getvariable ["Lazaret",false]};
					_pickupPoint = _lazPoint select 0;
					_waitingPoint = (synchronizedObjects _pickupPoint) select {_x distance _pickupPoint <= 100 && !(_x getVariable ["lxRF_Base",false])};
					if (count _waitingPoint == 0) then {_waitingPoint = [_pickupPoint] };
					//--- create new group if doesnt exist
					_woundedAllowed = 0;
					if (isnil "_grp") then
					{
						//---create just leader
						_soldier = _newGrp createUnit [selectrandom lxRF_friendlyUnits,_waitingPoint#0, [], 0, "FORM"];
					 	_soldier spawn fn_SetUpWounded;
						_woundedAllowed = ((_base getvariable ["wounded",0]) min 9);
						lxRF_BL_Arr append [_soldier];
					};

					_newGrp enableDynamicSimulation true;
					_newGrp deleteGroupWhenEmpty true;

					//--- remove wounded from base pool
					_base setvariable ["Wounded",(_base getVariable ["Wounded",0]) - _woundedAllowed,true];
					_base setvariable ["WoundedReady",_woundedAllowed,true];

					//--- overwrite pickup poit to base medical place
					if !(_pickupPoint in lxRF_PickUpPoints) then
					{
						lxRF_PickUpPoints append [_pickupPoint];
						publicVariable "lxRF_PickUpPoints";
						_pickupPoint setvariable ["Transport",_newGrp,true]; //mrdkas
						_pickupPoint setvariable ["PickUpPoint",true,true];
					} else { //--- TEST MEDEVAC FIX
						_pickupPoint setvariable ["Transport",_newGrp,true];
					};
					_woundedCount = _base getvariable ["WoundedReady",0];
				};
				//else
				//{   //--- pickupPoint is somewhere else than base (Needs to be object)

				//};
			}
			else
			{ //--- pickup point is not defined
				if (isnil "_grp") then
				{   //--- and group not defined
					//--- all friendly bases
					_allFriendlyBases =  lxRF_bases select {!(_x getvariable ["lxRF_Hostile",true])};

					//--- select base with the most wounded count
					_pickupPoint = selectRandom _allFriendlyBases;
					_base = _pickupPoint;
				}
				else
				{//--- group exist so find LZ
					_pos = getpos leader _grp;

					//--- XXX
					_LZLogicObject setpos _pos;
					_newGrp setvariable ["Logic",_LZLogicObject,true];
					_LZLogicObject setvariable ["Transport",_newGrp,true];
					_pickupPoint = _LZLogicObject;
					_woundedCount = count units _newGrp;
					_base = _pickupPoint;
				};
			};

			if !(isnil "_dropOffPoint") then
			{
				_newGrp setVariable ["DropPosInfo",_dropOffPoint,true];
			} else {
				//--- drop point is not defined - that means you can drop soldiers in any hospital
			};

			_icon = "help";
			_taskTitle = localize "STR_LXRF_M_AC_TaskTitle_MEDEVAC"; //Board Wounded
			_taskDescription = format [localize "STR_LXRF_M_AC_TaskDescription_MEDEVAC","<marker name = 'lxRF_mrk_Hospital_1'>","</marker>"];

			if (_newGrp getVariable ["Ghost",false]) then {_icon = "ghosts_RF"};
			//--- spawn loop which sets damage
			private _fsm = [_newGrp,_woundedCount,_base] execFSM "woundedStateCheck.fsm";
		};
	};
	//--- Double check if MEDEVAC task was selected but no wounded for transport are ready
	if (_pickupPoint getvariable ["wounded",0]==0 && !isnil "_medevac") exitWith {}; //hint "no wounded"
	//--- make taskID unique (or task where group has same name as already delete group will not create task)
	_IDnumber= time + 1;
	//--- create task
	[lxRF_FriendlySide, [format ["transport_%1_%2",_passanger,_IDnumber],"LxRF_Transport_TaskList"],
	[
		_taskDescription,
		_taskTitle,
		nil
	], _pickupPoint ,false, -1, true,_icon,false] call BIS_fnc_taskCreate;

	//systemchat str (units _newGrp);
	_countOfVIPs = count ((units _newGrp) select {_x getvariable ["HVT",false] || _x getvariable ["VIP",false]});
	//systemchat str  _countOfVIPs;
	_newGrp setvariable ["VIP_A",_countOfVIPs,true];

	if (isnil "_playerRequest") then
	{
		lxRF_dayTasks = lxRF_dayTasks + 1;
		//systemchat str format ["TRANSPORT: day task increased (%1)",lxRF_dayTasks];

		if !(_pickupPoint getvariable ["Lazaret",false]) then
		{//--- wounded have own dynamic simulation
			[_newGrp] execFSM "dynSpawn.fsm";
		};
	};

	[_newGrp,_pickupPoint,format ["transport_%1_%2",_passanger,_IDnumber]] execFSM "TransTask_manager.fsm";
};
/* ---------------------------------
			3D HINTS
	------------------------------*/
fn_3d_hints =
{
	if !(hasInterface) exitwith {};
	if (side group player == sideLogic) exitWith {};

	private _eh_objects = addMissionEventHandler ["Draw3D",
	{
		// Get the list of objects to draw
		private _list = missionNamespace getVariable ["RF_3DHints", []];

		// Make sure we have any objects to draw
		if (count _list > 0) then
		{
			if (count (lxRF_FOBs select {_x distance player < 300}) == 0) exitwith {};
			if (isRemoteControlling player)  exitwith {};

			// Iterate through objects to draw
			{
				_x params
				[
					["_object", objNull, [objNull]],
					["_distance", 3.0, [0.0]],
					["_height",0.0,[0.0]],
					["_text1", "", [""]],
					["_text2", "", [""]]
				];

				if (
					!isNull _object && alive _object &&
					focusOn distance _object < _distance &&
					vehicle focusOn == focusOn
				   )
				then
				{
					_addpos = 0;
					if ((getposatl player)#2 > 100) then {_addpos =  ((getposasl player) select 2);};
					drawIcon3D
					[
						//"a3\UI_f\data\IGUI\Cfg\Cursors\watch_ca.paa",
						"\a3\UI_f\data\IGUI\Cfg\Actions\arrow_down_gs.paa",
						[1,1,1,1],
						[(position _object select 0),(position _object select 1), ( position   _object select 2) + _height + _addpos],
						0.5,
						0.5,
						0,//45
						"",
						0,
						0.05,
						"PuristaMedium",
						"CENTER"
					];

					drawIcon3D
					[
						"\lxRF\data_rf\img\3dActions\bck_cross.PAA",
						[1,1,1,0.6],
						[(position _object select 0),(position _object select 1), ( position   _object select 2) + _height + _addpos],
						15,//25
						1.5,
						0,
						"",
						0,
						0.05,
						"PuristaMedium",
						"CENTER"
					];

					drawIcon3D
					[
						"",
						[1,1,1,1],
						[(position _object select 0),(position _object select 1), ( position  _object select 2) + _height + _addpos],
						2,
						-1.40,
						0,
						_text1,
						0.3,
						0.04,
						"PuristaMedium",
						"right"
					];

					drawIcon3D
					[
						"",
						[189/255,183/255,108/255,1],//[1,0.75,0,1],
						[(position _object select 0),(position _object select 1), ( position  _object select 2) + _height + _addpos],
						2,
						0.20,
						0,
						_object getvariable ["text2",""],
						0.3,
						0.03,
						"PuristaMedium",
						"RIGHT"
					];
				};
			}
			forEach _list;
		};
	}];
};

fn_OpRep =
{
	_frBases = count (lxrf_bases select {!(_x getvariable ["lxRF_Hostile",true])});
	_opREP = floor ((_frBases * 100)/(count lxrf_bases));

	_opREP
};

fn_stringReplace = {
	params["_str", "_find", "_replace"];

	private _return = "";
	private _len = count _find;
	private _pos = _str find _find;

	while {(_pos != -1) && (count _str > 0)} do {
		_return = _return + (_str select [0, _pos]) + _replace;

		_str = (_str select [_pos+_len]);
		_pos = _str find _find;
	};
	_return + _str;
};

fn_introCredits =
{
	sleep 10;
	if !(hasInterface) exitwith {};
	waitUntil {player distance sp_Start > 100};
	_allCategories = ((MissionConfigFile >> "CfgCredits" >> "ReactionForces") call BIS_fnc_getCfgSubClasses);

	for "_i" from  0 to ((count _allCategories) -1) do
	{
		_x = _allCategories select _i;
		_angle = selectrandom [350,10];
		_relpos = player getrelpos [950,_angle];

		_relpos set [2,100];

		lxrf_3DCreditsLGC setposasl _relpos;

		_names = getArray (MissionConfigFile >> "CfgCredits" >> "ReactionForces" >> _x >> "names");
		_title = getText (MissionConfigFile >> "CfgCredits" >> "ReactionForces" >> _x >> "title");
		if ("&amp;" in _title) then {_title = [_title, "&amp;", "&"] call fn_stringReplace};
		lxrf_3DCreditsLGC setvariable ["texta",toupper _title];

		lxrf_3DCreditsLGC setvariable ["textb",_names select 0];

		_slp2 = 1;

		if (count _names > 1) then
		{
			for "_i" from 0 to ((count _names)-1) do
			{
				lxrf_3DCreditsLGC setvariable ["textb",_names select _i];
				_slp = 4;
				if (speed vehicle player > 100) then {_slp = 2.8;};
				sleep _slp;
				_slp2 = 0;
			};
		} else {
			lxrf_3DCreditsLGC setvariable ["textb",_names select 0];
			_slp2 = 7.5;
		};
		sleep _slp2;
	};
	Credits_Done = TRUE;
};

fn_3D_credits =
{

	if !(hasInterface) exitwith {};
	if (side group player == sideLogic) exitWith {};

	private _eh_credits = addMissionEventHandler ["Draw3D",
	{
		// Get the list of objects to draw
		private _list = missionNamespace getVariable ["RF_3DCredits", []];

		// Make sure we have any objects to draw
		if (count _list > 0) then
		{
			// Iterate through objects to draw
			{
				_x params
				[
					["_object", objNull, [objNull]],
					["_distance", 1000, [0.0]],
					["_height",100,[0.0]],
					["_text1", "", [""]],
					["_text2", "", [""]]
				];

				if (!isnil "Credits_Done") exitwith { removeMissionEventHandler ["Draw3D", _thisEventHandler]};

				if (
					!isNull _object && alive _object &&
					player distance _object < _distance
				   )
				then
				{
					drawIcon3D
					[
						"",
						[189/255,183/255,108/255,1],
						[(position _object select 0),(position _object select 1), (position _object select 2) + _height],
						2,
						0,
						0,
						_object getvariable ["textA",""],
						2,
						0.075,
						"PuristaMedium",
						"right"
					];

					drawIcon3D
					[
						"",
						[1,1,1,1],//[1,0.75,0,1],
						[(position _object select 0),(position _object select 1), (position _object select 2) + _height],
						2,
						-1.2,
						0,
						_object getvariable ["textB",""],
						2,
						0.06,
						"PuristaMedium",
						"RIGHT"
					];
				};
			}
			forEach _list;
		};
	}];
};

fn_TR_unload =
{
	params ["_grp"];
	_transportVeh = vehicle leader _grp;

	_grp leaveVehicle _transportVeh;
	units _grp orderGetIn false;
	{unassignVehicle _x} foreach units _grp;
	_grp setbehaviour "AWARE";

	if (vehicle leader _grp != leader _grp) then
	{
		[_transportVeh, "open"] spawn fn_HeliDoors;
	};

	_position = ((lxRF_bases select {_x distance leader _grp < 500}));
	if (count _position > 0) then {_position=  _position select 0} else {_position = getpos leader _grp};
	_newPos = [_position, 0, 50, 2, 0, 1, 0] call BIS_fnc_findSafePos;
	_grp addWaypoint [_newPos,0];

	{
		_x setBehaviour "AWARE";
		_x setSpeedMode "FULL";
		_x enableAI "AUTOCOMBAT";
		_x enableAI "COVER";
		_x enableAI "FSM";
		_x setunitpos "AUTO";
	} foreach units _grp;
	sleep 10;
	_inUnits = (units _grp) select {_x in _transportVeh};
	if (count _inUnits > 0) then
	{
		{
			_x action ["GetOut", _transportVeh];
			sleep 0.8;
		} foreach _inUnits;
	};
};

/* ---------------------------------
			HOLD ACTIONS
	------------------------------*/

fn_HA_BoardIN = // 1st
{
   [
		_x,
		localize "STR_LXRF_M_AC_HA_Board_In",
		"a3\ui_f_oldman\data\igui\cfg\holdactions\meet_ca.paa",
		"\a3\data_f_destroyer\data\UI\IGUI\Cfg\holdactions\holdAction_loadVehicle_ca.paa", //a3\ui_f\data\igui\cfg\actions\getincargo_ca.paa a3\ui_f\data\igui\cfg\actions\getincargo_ca.paa
		"vehicle _target != _target && (lxRF_PickUpPoints findif {_target distance _x < 50 && !(_x getVariable ['Transport',grpNull] isEqualTo grpNull) && !(_x in (call bis_fnc_listPlayers))} != -1) && canmove (vehicle _target) && speed (vehicle _target) < 5 && (getpos (vehicle _target) select 2) <2",
		"(getpos (vehicle _target) select 2) < 2 && ((vehicle _target emptyPositions 'Cargo') >= count (units (((lxRF_PickUpPoints select {_x distance vehicle _target < 50})select 0) getvariable 'Transport'))) || (_target distance sp_start < 100)",
		{},
		{},
		{
			//--- code
			_transportVeh = vehicle _target;
			_pUpID =  lxRF_PickUpPoints findif {_target distance _x < 50 && !(_x getVariable ['Transport',grpNull] isEqualTo grpNull)};
			private _pupPoint = (lxRF_PickUpPoints select _pUpID);
			_grp = (lxRF_PickUpPoints select _pUpID) getVariable ["Transport",grpNull];
			[_grp,_transportVeh,_pupPoint] remoteexec ["fn_transportTeam",2];

			[_transportVeh, "open"] spawn fn_HeliDoors;
		},
		{},
		[],
		1,
		3,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_HA_GetOut = // 2nd
{
   [
		_x,
		localize "STR_LXRF_M_AC_HA_GetOut",
		"\a3\missions_f_oldman\data\img\holdactions\holdAction_follow_stop_ca.paa",
		"\a3\data_f_destroyer\data\UI\IGUI\Cfg\holdactions\holdAction_unloadVehicle_ca.paa", //a3\ui_f\data\igui\cfg\actions\eject_ca.paa
		"_target getvariable ['TR_Unload',false] && count (crew vehicle _target) > count (units group _target) && speed vehicle _target < 5",
		"_target getvariable ['TR_Unload',false]",
		{},
		{},
		{
			//--- get all groups in vehicles (no players or their units included)
			_leaders = crew vehicle _target select {_x == leader group _x && !(_x in call bis_fnc_listplayers) && !(_x == driver vehicle _target || _x == gunner vehicle _target)};
			//--- store count of groups
			_leadersCount = count _leaders;

			//--- somehow AI are already getting out (leader is not there anymore)
			if (_leadersCount == 0) exitwith {};

			_ranGrp = group (selectrandom _leaders);

			//--- check if vehicle is near hospital - and then check which group wants to get out at hospital
			_exit = false;
			_nearHospitals = lxRF_Hospitals select {_x distance _target < 200};
			if (count _nearHospitals > 0) then
			{
				_medevacBoys =  _leaders select {((group _x) getvariable ["Alive",-1]) >=0};
				if (count _medevacBoys > 0) then
				{
					_ranGrp = group (selectrandom _medevacBoys);
				} else {
					//--- NOONE WANTS TO GET OUT AT HOSPITAL
					["REJECTED_DEFAULT"] call fn_ac_notification;
					_exit = true;
					_target setVariable ['TR_Unload',false];
				};
			} else {
				//-- no hospitals nearby
				_transportBoys = [];
				_closeToBase =
				{ //--- drop anywhere has FINAL LOCATION set as position of leader - so we will check if they are close to base
					_y = _x;
					//if ((((group _x) getvariable ["finalDest",[objnull,550]]) select 0) != (leader group _x)) exitwith {};
					if (lxRF_Bases findif {_x distance _y < (((group _x) getvariable ["finalDest",[objnull,550]]) select 1)} != -1) then
					{
						if ((((group _x) getvariable ["finalDest",[objnull,550]]) select 0) == (leader group _x)) then
						{
							_transportBoys = _transportBoys + [_y];
						};
					};
				} foreach _leaders;

				_others = _leaders select {(((group _x) getvariable ["finalDest",[objnull,550]])#0) distance (leader (group _x)) < (((group _x) getvariable ["finalDest",[objnull,550]])#1) && (((group _x) getvariable ["finalDest",[objnull,550]])#0) != (leader group _x)};

				if (count _others > 0 ) then
				{
					_transportBoys = _transportBoys + _others;
				};

				if (count _transportBoys > 0) then
				{
					_ranGrp = group (selectrandom _transportBoys);
				} else {
					//--- REST want to go to different location
					["REJECTED_DEFAULT"] call fn_ac_notification;
					_exit = true;
					_target setVariable ['TR_Unload',false];
				};
			};

			if (_exit) exitwith {};

			//--- order one of the groups to get out
			[_ranGrp] remoteexec ["fn_TR_unload",2]; // 0
			//--- remove one group from pool
			_leadersCount = _leadersCount - 1;
			//--- if pool of groups is 0 hold action wont appear again
			if (_leadersCount <= 0) then
			{
				_target setVariable ['TR_Unload',false];
			} else {
				//--- reappear holdaction (because it got terminated by transport team fsm)
				[_target,_ranGrp] spawn
				{
					params ["_target","_ranGrp"];
					_target setVariable ['TR_Unload',false];
					//--- when all units out of vehicle show hold action again
					waitUntil {sleep 0.1;count ((units _ranGrp) select {vehicle _x != _x}) == 0};
					sleep 2;
					_target setVariable ['TR_Unload',true];
				};
			};
		},
		{},
		[],
		1,
		5,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_HA_Heal = // 3rd
{
   [
		_x,
		localize "STR_LXRF_M_AC_HA_Heal",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_reviveMedic_ca.paa",
		"(lxRF_Heals findif {_target distance _x < 5}) != -1 && damage _target > 0" , // _target distance lxrf_heal < 10
		"speed _target == 0",
		{},
		{},
		{
			//--- code
			{_x setdamage 0} foreach units group _target;
			"colorCorrections" ppEffectAdjust [1.03,1.09,0.03,[-0.09,0.34,0.12,0],[5,3.46,2.69,0.75],[0.33,0.33,0.33,0],[0,0,0,0,0,0,4]];
			"colorCorrections" ppEffectCommit 0.2;
			"colorCorrections" ppEffectEnable true;
			sleep 0.25;
			"colorCorrections" ppEffectAdjust [1,1, 0, [0,0, 0, 0.0], [0.85, 0.85, 0.85, 1],  [0.5, 0.5, 0.5, 0]];
			"colorCorrections" ppEffectCommit 1;
			"colorCorrections" ppEffectEnable true;
		},
		{},
		[],
		1,
		nil,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_HAarmory = // 4th
{
	[
		_x,
		localize "str_a3_wl_arsenal_open" + format [" (%1 %2)",lxRF_VAunlock,localize "STR_LXRF_M_AC_Not_EXP"], //format [localize "STR_LXRF_M_AC_HA_Request_Weapon",lxRF_VAunlock],
		"\a3\ui_f_oldman\data\IGUI\Cfg\holdactions\holdAction_market_ca.paa",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
		"(lxRF_VAs findif {_target distance _x < 5}) != -1 && vehicle _target == _target", // _target distance lxRF_VA < 5
		"speed _target == 0 && _target getvariable ['EXP',0] >= lxRF_VAunlock",
		{},
		{},
		{
			["Open",true] call BIS_fnc_arsenal;
			_target setVariable ["Exp",(_target getVariable ["exp",0]) - lxRF_VAunlock,true];
		},
		{},
		[],
		1,
		nil,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_HA_FastTravel = // 5th
{
	if !(hasInterface) exitwith {};
   [
		_x,
		format [localize "STR_LXRF_M_AC_HA_Fast_Travel",lxRF_FT_Cost],
		"\a3\ui_f_orange\Data\CfgOrange\Missions\action_fragment_back_ca.paa",
		"\a3\ui_f_orange\Data\CfgOrange\Missions\action_fragment_back_ca.paa",
		"_target == driver vehicle _Target && !(vehicle _target isKindOf 'AIR') && (lxRF_FTs findif {_target distance _x < 10}) != -1" ,  //_target distance lxRF_FT < 10
		"!(_target getVariable ['atFOB',false])", //_target getVariable ['Exp',0] >= lxRF_FT_Cost &&  //!(['lxRF_RTB'] call BIS_fnc_taskExists)
		{},
		{},
		fn_OpenFT,
		{},
		[],
		1,
		nil,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_OpenFT =
{
	if !(hasInterface) exitwith {};
	RTBCost = 300;

	//---- exit with player is trying to fast travel with supplies
	if (count (ropeAttachedObjects (vehicle player)) >0 || count (getVehicleCargo (vehicle player)) > 0) exitwith {["REJECTED_DEFAULT"] call fn_ac_notification;};
	//--- player has AIR asset - no possible to fast travel
	if (vehicle player isKindOf "AIR") exitwith {["REJECTED_DEFAULT"] call fn_ac_notification;};
	if (lifestate player == "INCAPACITATED") exitwith {};
	//--- code
	openmap true;
	//--- notification
	if (count lxRF_FT_Arr >0) then
	{
		["FAST_TRAVEL"] call fn_ac_notification;
	} else {
		["NO_FAST_TRAVEL"] call fn_ac_notification;
	};

	_mrkArr = [];
	{
		_free = "";
		_markerstr = createMarkerLocal [format ["ft_mrk_%1_%2",_x,time], _x];
		_markerstr setmarkertypelocal "selector_selectedMission";
		if (_x getVariable ["FOB",false]) then
		{
			if ((lxRF_FOBs findif {_x distance player < 500}) == -1) then {_free = format ["(%1 %2)",RTBCost,(localize "STR_LXRF_M_AC_Not_EXP")]} else {_free = localize "STR_LXRF_M_AC_Not_NoCost"};
		};
		_markerstr setmarkertextlocal (localize "STR_LXRF_M_AC_mrk_FastTravel" + " " + _free);
		_markerstr setMarkerSizelocal [0.6, 0.6];
		_markerstr setMarkerColorlocal "ColorWhite";
		_mrkArr append [_markerstr];
	} foreach  lxRF_FT_Arr;

	if (count _mrkArr > 0) then
	{
		{
			[_x] spawn
			{
				params ["_mrk"];
				_alpha = 0.1;
				_lower = true;
				while {visibleMap} do
				{
					if (_lower) then {_alpha = _alpha + 0.01; if (_alpha >= 1) then {_lower = false}} else
					{
						_alpha = _alpha - 0.01;
						if (_alpha <= 0.1) then {_lower = true};
					};
					_mrk setMarkerAlphaLocal _alpha;
					sleep 0.01;
				};
			};
		} foreach _mrkArr;
	};

	onMapSingleClick
	{
		0 = [_pos] spawn
		{
			params ["_pos","_extraCost"];

			if (lxRF_FT_Arr findif {_x distance _pos < 300} == -1) exitwith
			{
				[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_CASH_Notification_InsRejected",localize "STR_LXRF_M_AC_Not_FT_Restricted"], [getMousePosition select 0,getMousePosition select 1 , 1,1], nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
			};
			_cost = lxRF_FT_Cost;
			_FTlogic = (lxRF_FT_Arr select {_x distance _pos <= 500}) select 0;

			if (_FTlogic getVariable ["FOB",false]) then
			{	//---adjust price of fast travel to FOB if player is RTB or FT between FOBs
				if ((lxRF_FOBs findif {_x distance player < 500}) == -1) then {_cost = RTBCost} else {_cost = 0};
			};
			// --- player tried to fast travel to carrier with vehicle
			if (_FTlogic getVariable ["FOB",false] && _FTlogic getVariable ["RW_C",false] && vehicle player != player) exitwith {["REJECTED_DEFAULT"] call fn_ac_notification;};
			//--- player has no exp for fast travel
			if ((player getVariable ["EXP",0] )< _cost) exitwith
			{
				["REJECTED"] call fn_ac_notification;
				playsound "additemfailed";
			};
			_forgotten = [];
			playsound "TacticalPing2";
			titleCut ["","BLACK Out", 2];
			sleep 3;
			_safepos = [_FTlogic, 0, 150, 10, 0, 0.4, 0,[], getpos _FTlogic] call BIS_fnc_findSafePos;
			_forgotten = ((units group player) select {_x distance player < 100 && vehicle _x == _x && (_x in formationMembers player) && alive _x && !(_x in (call bis_fnc_listplayers))}) - [player];
			if (_FTlogic getVariable ["RW_C",false]) then
			{
				_safepos =  getposasl _FTlogic;
				(vehicle player) setposasl _safepos;
			} else {
				(vehicle player) setpos _safepos;
			};

			_helperLogic = (synchronizedobjects _FTlogic);
			if (count _helperLogic > 0) then {_helperLogic = _helperLogic select 0} else {_helperLogic = (lxrf_FT_arr select {_x distance _FTlogic < 1000}) select 0};
			_rotation = [ _helperLogic,vehicle player] call BIS_fnc_relativeDirTo;
            vehicle player setDir (getDir vehicle player)+_rotation;

			openMap false;
			titleCut ["","BLACK IN", 2];
			player setvariable ["Exp",(player getvariable ["EXP",0]) - _cost,true];
			sleep 1;
			if (count (units group player) > 1) then
			{
				{
					_newpos = (vehicle player) getrelpos [random 7,random 360];
					_x setpos _newpos;
				} foreach _forgotten;
			};
		};
	};
	_mrkArr spawn
	{
		waituntil {!visibleMap};
		onMapSingleClick "";

		{deleteMarker _x} foreach _this;
	};
};

fn_HA_loadSupplies = // 6th
{
   [
		_x,
		localize "STR_LXRF_M_AC_HA_Load_Supplies",
		"a3\ui_f\data\igui\cfg\actions\loadvehicle_ca.paa",
		"a3\ui_f\data\igui\cfg\actions\loadvehicle_ca.paa", //a3\missions_f_oldman\data\img\holdactions\holdaction_box_ca.paa // (lxRF_SupplyPoints findif {_target distance _x < 50}) != -1 &&
		"speed (vehicle _target) < 1 &&  vehicle _target != _target  && (((vehicle _target) canVehicleCargo lxrf_VivTest) select 0) && {(_target nearObjects 30) findif {_x getvariable ['viv',false] && (isVehicleCargo _x) isEqualTo objnull} != -1}",// && !(_x in (getVehicleCargo (vehicle _target)))
		"speed (vehicle _target) < 1",
		{},
		{},
		{
			// via script
			_box = objnull;
			_boxes = ((_target nearObjects 50) select {_x getvariable ['viv',false] && (isVehicleCargo _x) isEqualto objnull});
			if (count _boxes > 0) then
			{
				_box = _boxes select {((vehicle _target) canVehicleCargo _x) select 0};
				if (count _box > 0) then
				{
					(vehicle _target) setVehicleCargo (_box select 0);
				};
			};
		},
		{},
		[],
		1,
		nil,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_HA_PylonChange = // 7th
{
   [
		_x,
		localize "STR_LXRF_M_AC_HA_Service",
		"a3\ui_f_oldman\data\igui\cfg\holdactions\repair_ca.paa",
		"a3\ui_f_oldman\data\igui\cfg\holdactions\repair_ca.paa",
		"(lxRF_RepairPoints findif {_target distance _x < 20}) != -1 && vehicle _target == _target && !(_target getVariable ['lxrf_bussy',false]) && { _target distance cursorTarget < 10 && cursorTarget in vehicles && alive cursorTarget}" ,
		"(speed _target == 0) &&  ((crew cursorObject) findif {_x in (call bis_fnc_listplayers)} == -1)",
		{},
		{},
		{
			[cursortarget,_target] spawn fn_ServiceArea;
		},
		{},
		[],
		1,
		1,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_HA_MP_Req = // 8th
{
   [
		_x,
		localize "STR_LXRF_M_AC_HA_ReqVeh",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_hack_ca.paa",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
		"(lxRF_mpLPT findif {_target distance _x < 2}) != -1  && !(_target getVariable ['browsing',false])" ,
		"speed _target == 0",
		{},
		{},
		{
			_lpObject = (lxRF_mpLPT select {_x distance _target < 100}) select 0;
			[_lpObject,_target] spawn fn_MotPool_Browse;
			_target setvariable ["browsing",true];

			[_target] spawn
			{
				params ["_target"];
				waitUntil {speed _target > 0};
				_target setvariable ["browsing",false];
			};
		},
		{},
		[],
		1,
		1,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_HA_Sol_Rec = // 9th
{
   [
		_x,
		localize "STR_LXRF_M_AC_HA_RecSoldier",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_hack_ca.paa",
		"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",
		"(lxRF_recLPT findif {_target distance _x < 2}) != -1  && !(_target getVariable ['browsing',false])" ,
		"speed _target == 0",
		{},
		{},
		{
			_lpObject = (lxRF_recLPT select {_x distance _target < 100}) select 0;
			[_lpObject,_target] spawn fn_Recruit_Browse;
			_target setvariable ["browsing",true];

			[_target] spawn
			{
				params ["_target"];
				waitUntil {speed _target > 0};
				_target setvariable ["browsing",false];
			};
		},
		{},
		[],
		1,
		1,
		false,
		false
	] call BIS_fnc_holdActionAdd;
};

fn_ServiceArea =
{
	if !(hasInterface) exitwith {};
	params ["_vehicle","_player"];
	if (isnil "_vehicle") exitwith {};

	//--- automaticaly fix helo
	_vehicle setdamage 0;
	_vehicle setfuel 1;
	_vehicle setvehicleammo 1;

	_repairSound = selectrandom ["a3\sounds_f_aow\sfx\showcase_aow\ambient_positional_tools_01.wss","a3\sounds_f_jets\vehicles\air\shared\fx_plane_jet_gear_down.wss","a3\sounds_f_aow\sfx\showcase_aow\ambient_positional_tools_02.wss"];
	//a3\sounds_f_heli\vehicles\air\heli_transport_03\gear_up_ext.wss
	playSoundUI [_repairSound, 1, 1];

	if !(_vehicle isKindOf "AIR") exitWith {};

	// define _munitionPrices
	//#include "fn_serviceArea_prices.hpp"

	lxrf_PylonsConfirmed = false;

	_pylons = (getAllPylonsInfo _vehicle);
	_numPylons = count (getAllPylonsInfo _vehicle);

	_currentPylons = [];
	_player setvariable ["lxrf_bussy",true];

	{   //--- grab all available pylons
		_pylon = (((getAllPylonsInfo _vehicle) select _forEachIndex) select 3);
		_currentPylons append [_pylon];
	} foreach _pylons;

	uinamespace setvariable ["Pylons",_currentPylons];
	uinamespace setvariable ["veh",_vehicle];

	_comboWidth = 0.18;
	_comboHeight = 0.04;

	_myDisplay = findDisplay 46;
	//disableSerialization;

	waitUntil {!isnull _myDisplay};
	// create RscControlsGroup
	_myControlsGroup = createDialog ["RscDisplayEmpty"]; //_myDisplay createDisplay "RscDisplayEmpty";
	//_myControlsGroup ctrlCreate ["RscText", 5542];
	_myControlsGroup setvariable ["player",_player];

	uinamespace setvariable ["disp",_myControlsGroup];
	// combobox pos
	_posX = 0.5 - (_numPylons * _comboWidth ) / 2;
	_posY = 0.8;

	uiNamespace setvariable ["pylonsPrice",0];

	// BG
	private _BG = _myControlsGroup ctrlCreate ["RscBackground",-1];
	_BG ctrlSetBackgroundColor [189/255,183/255,108/255,0.05];
	_BG ctrlSetPosition [0, _posY-0.425, 1, 0.65];
	_BG ctrlcommit 0;

	private _BGL = _myControlsGroup ctrlCreate ["RscPicture",-1];
	_BGL ctrlSetText "a3\ui_f\data\IGUI\RscTitles\RscAANnews\gradient_right_gs.paa";
	_BGL ctrlSetTextColor [189/255,183/255,108/255,0.05];
	_BGL ctrlSetPosition [-0.3, _posY-0.425, 0.3, 0.65];
	_BGL ctrlcommit 0;

	private _BGR = _myControlsGroup ctrlCreate ["RscPicture",-1];
	_BGR ctrlSetText "a3\ui_f\data\IGUI\RscTitles\RscAANnews\gradient_left_gs.paa";
	_BGR ctrlSetTextColor [189/255,183/255,108/255,0.05];
	_BGR ctrlSetPosition [1, _posY-0.425, 0.3, 0.65];
	_BGR ctrlcommit 0;

	// show the UI picture
	private _uiPic = _myControlsGroup ctrlCreate ["RscPictureKeepAspect",-1];
	_uiPic ctrlSetText getText (configOf _vehicle >> "Components" >> "TransportPylonsComponent" >> "uiPicture") ;
	_uiPic ctrlSetPosition [0, _posY-0.4, 1, 0.6];
	_uiPic ctrlcommit 0;

	_myControlsGroup setVariable ["updatePriceTag",{
		private _disp = ctrlParent (_this#0) ;
		private _player = _disp getVariable ["player",objNull] ;

		private _textureCombo = _disp displayCtrl 1532 ;
		private _pylonCombos = _disp getVariable ["pylonCombos",[]] ;
		private _myButton = _disp displayCtrl 1 ;

		_exp = _player getVariable ["Exp",0];
		private _finalPrice = 0 ;
		// get all pylon price and sum
		_pylonCombos apply {
			_finalPrice = _finalPrice + ((_x lbValue lbCurSel _x) max 0) ;
		} ;
		private _finalPrice = _finalPrice + (_textureCombo lbValue lbCurSel _textureCombo) ;

		if (_finalPrice > _exp) then
		{
			_myButton ctrlSetTextColor [0.694118,0.2,0.223529,1] ;
			_myButton ctrlSetText format [localize "STR_LXRF_M_AC_PylonUI_EXP_Required",_finalPrice];
			_myButton ctrlSetBackgroundColor [0,0,0,1] ;
			_myButton ctrlEnable false ;
		} else {
			if (_finalPrice == 0) then {
				_myButton ctrlSetText localize "STR_LXRF_M_AC_PylonUI_Confirm";
			} else {
				_myButton ctrlSetText format [localize "STR_LXRF_M_AC_PylonUI_Confirmation",_finalPrice];
			} ;
			_myButton ctrlSetTextColor [1, 1, 1, 1];
			_myButton ctrlSetBackgroundColor [189/255,183/255,108/255,1];//[(191/255),(184/255),(148/255), 1];//[0.941176,0.509804,0.192157,1];
			_myButton ctrlEnable true ;
		};
	}];

	//--- show how much money player has
	_myMoney =  _myControlsGroup ctrlCreate ["RscText", 1002];
	uiNamespace setvariable ["myMoneyText",_myMoney];
	_myMoney ctrlSetText format [localize "STR_LXRF_M_AC_PylonUI_EXP",_player getVariable ["EXP",0]];
	_myMoney ctrlSetPosition [0.3, safeZoneY+safeZoneH-0.10, 0.4, 0.05];
	_myMoney ctrlSetFont "PuristaLight";
	_myMoney ctrlSetTextColor [1, 1, 1, 1];
	_myMoney ctrlSetFontHeight 0.035;
	_myMoney ctrlcommit 0;

	private _pylonCombos = [] ;

	// create comboboxes
	{
		_idc = 5578+_forEachIndex;
		_myCombo = _myControlsGroup ctrlCreate ["RscCombo", _idc];
		_pylonCombos pushBack _myCombo ;
		_myCombo ctrlShow true;

		_currentPylon = _forEachIndex + 1;
		_pylonMags = (_vehicle getCompatiblePylonMagazines (_currentPylon));

		_cmbOrder = 0;

		_myCombo lbAdd format ["<%1>",localize "str_empty"];	// same way with Arsenal

		{
			private "_price" ;
			if (isNumber (missionConfigFile >> "lxRF_AirControl_MunitionPrices" >> _x)) then {
				_price = getNumber (missionConfigFile >> "lxRF_AirControl_MunitionPrices" >> _x) ;
			} else {
				_price = 500 ;	// default price, especially modded pylon
			} ;
			if (isNil "_price") then {
			} ;
			_mdn = [configFile >> "CfgMagazines" >> _x] call BIS_fnc_displayName;
			private _add = _myCombo lbAdd _mdn;
			_myCombo lbSetValue [_add,_price];
			_myCombo lbSetData [_add,_x];
			//--- current ammo on pylon is the same, show different color
			if (_x == (getPylonMagazines _vehicle select (_currentPylon-1))) then
			{
				_cmbOrder = _add;
				_myCombo lbSetValue [_add,0];
				_myCombo lbSetColor [_add,[189/255,183/255,108/255,1]]; //[0.941176,0.509804,0.192157,0.5]
			};
		} forEach _pylonMags ;

		// get UI pos for corresponded pylon
		((configOf _vehicle >> "Components" >> "TransportPylonsComponent" >> "Pylons" >> (_x#1) >> "UIPosition") call BIS_fnc_parseNumberSafe) params ["_UIposX","_UIposY"] ;

		_myCombo ctrlSetPosition [_UIposX + _comboWidth/2, _posY + _UIposY - 0.4, _comboWidth, _comboHeight];
		_myCombo ctrlSetBackgroundColor [0, 0, 0, 0.4];
		_myCombo ctrlSetForegroundColor [1, 0, 0, 1];
		_myCombo lbSetCurSel _cmbOrder;
		_myCombo ctrlcommit 0;
		_myCombo setVariable ["pylonIndex",_currentPylon] ;

		_myCombo ctrlAddEventHandler ["LBSelChanged",{
			params ["_combo","_index"] ;
			private _pylonIndex = _combo getVariable ["pylonIndex",1] ;
			_selectedAmmo = (_combo lbData _index);

			_vehicle = uinamespace getvariable ["veh",objnull];

			private _weapon = getText (configFile >> "CfgMagazines" >> ((getPylonMagazines _vehicle)#(_pylonIndex-1)) >> "pylonWeapon");

			[
				[
					_vehicle,
					[_pylonIndex, _selectedAmmo,true],
					[_weapon, ((getAllPylonsInfo _vehicle) select (_pylonIndex-1)) select 2]
				],
				{
					params ["_vehicle","_loadout","_weapon"] ;
					if ((_weapon#0) != "") then {
						_vehicle removeWeaponTurret _weapon ;
					} ;
					_vehicle setPylonLoadout _loadout ;
				}
			] remoteExecCall ["call",_vehicle];

			_this call ((ctrlParent (_this#0)) getVariable ["updatePriceTag",{}]) ;
		}];

		// if found nothing, set the cursel into None, will remove the pylon ammo (if necessary)
		if (_cmbOrder == 0) then {
			_myCombo lbSetColor [_cmbOrder,[189/255,183/255,108/255,1]] ;
			_myCombo lbSetCurSel _cmbOrder ;
		} ;
	} forEach _pylons;

	_myControlsGroup setVariable ["pylonCombos",_pylonCombos] ;	// store all pylon combos

	// change texture combo
	private _textureCombo = _myControlsGroup ctrlCreate ["RscCombo",1532];
	_textureCombo ctrlSetPosition [0, _posY-0.4, _comboWidth, _comboHeight];
	_textureCombo ctrlSetBackgroundColor [0, 0, 0, 0.4];
	_textureCombo ctrlSetForegroundColor [1, 0, 0, 1];
	_textureCombo ctrlcommit 0;

	// detect all available textures
	private _sideID = lxrf_friendlySide call BIS_fnc_sideID ;

	private _convertTexturePath = {
		// convert filepath so won't confuse while compare
		private _return = toLowerANSI _x ;
		// remove backslash if there is
		if (_return select [0,1] == "\") then {
			_return = _return select [1] ;
		} ;
		// remove paa extension if there is
		if (_return select [count _return -4] == ".paa") then {
			_return = _return select [0,count _return -4] ;
		} ;
		_return
	} ;

	private _currentTextures = getObjectTextures _vehicle apply _convertTexturePath ;
	private _currentTextureSource = "" ;
	{
		private _factions = getArray (_x >> "factions") ;
		private _textureSource = _x ;
		private _toAdd = count _factions == 0 ;	// if the texture doesn't belong to any faction, add anyways
		{
			// add into the combo if the corresponded side can use
			if (getNumber (configFile >> "CfgFactionClasses" >> _x >> "side") == _sideID) exitWith {_toAdd = true} ;
		} forEach _factions ;

		if (_toAdd and isText (_textureSource >> "displayName")) then {
			private _add = _textureCombo lbAdd getText (_textureSource >> "displayName") ;
			_textureCombo lbSetData [_add,configName _textureSource] ;
			_textureCombo lbSetValue [_add,500] ;	// define the price

			// change the current combo selection if the texture is applied already
			if (
				(getArray (_textureSource >> "textures") apply _convertTexturePath) isEqualTo _currentTextures
			) then {
				_textureCombo lbSetCurSel _add ;
				_textureCombo lbSetValue [_add,0] ;	// define the price
				_textureCombo lbSetColor [_add,[189/255,183/255,108/255,1]];
				_currentTextureSource = configName _textureSource ;
			} ;
		} ;
	} forEach (configProperties [configOf _vehicle >> "TextureSources","isClass _x",true]) ;

	// apply texture upon the combo change
	_textureCombo ctrlAddEventHandler ["LbSelChanged",{
		params ["_ctrl","_index"] ;

		private _vehicle = uiNamespace getVariable ["veh",objNull] ;
		[_vehicle,(_ctrl lbData _index)] call BIS_fnc_initVehicle ;

		_this call ((ctrlParent (_this#0)) getVariable ["updatePriceTag",{}]) ;
	}] ;

	// if the combo is empty, hide!
	if (lbSize _textureCombo == 0) then {
		_textureCombo ctrlShow false ;
	} else {
		// in case the game failed to find the current liverly, use the first item
		if (_currentTextureSource == "") then {
			_textureCombo lbSetCurSel 0 ;
			_textureCombo lbSetValue [0,0] ;	// define the price
			_textureCombo lbSetColor [0,[189/255,183/255,108/255,1]];
			_currentTextureSource = _textureCombo lbData 0 ;
		} ;
	} ;

	_myControlsGroup setVariable ["currentTextures",_currentTextures] ;
	_myControlsGroup setVariable ["currentTextureSource",_currentTextureSource] ;

	// vytvoření tlačítka OK
	_myButton = _myControlsGroup ctrlCreate ["RscButton", 1];
	uiNamespace setvariable ["confirmButton",_myButton];
	_myButton ctrlSetText localize "STR_LXRF_M_AC_PylonUI_Confirm";
	_myButton ctrlSetPosition [0.3, safeZoneY+safeZoneH-0.15, 0.4, 0.05];
	_myButton ctrlSetFont "PuristaMedium";
	_myButton ctrlSetTextColor [1, 1, 1, 1];
	_myButton ctrlSetBackgroundColor   [0.95,0.98,0.6,1];//[0.941176,0.509804,0.192157,1]; // button kunda
	//_myButton ctrlSetActiveColor [1,0,0,1];
	_mybutton ctrlcommit 0;

	// unload event, will happen either you press Esc or button
	_myControlsGroup displayAddEventHandler ["unload",{
		params ["_disp","_exitCode"] ;
		private _player = _disp getVariable ["player",objNull] ;

		private _textureCombo = _disp displayCtrl 1532 ;
		private _currentTextureSource = _disp getVariable ["currentTextureSource",""] ;
		private _pylonCombos = _disp getVariable ["pylonCombos",[]] ;
		private _vehicle = uiNamespace getVariable ["veh",objNull] ;

		private _finalPrice = 0 ;
		_pylonCombos apply {
			_finalPrice = _finalPrice + (_x lbValue lbCurSel _x) ;
		} ;
		private _finalPrice = _finalPrice + (_textureCombo lbValue lbCurSel _textureCombo) ;

		if (_exitCode == 1 and (_finalPrice <= _player getVariable ["EXP",0])) then {
			_player setVariable ["Exp",(_player getvariable ["Exp",0]) - _finalPrice,true];
			playsound "additemok";
			playSound "Repair";
			[
				[
					_vehicle,
					getPylonMagazines _vehicle
				],
				{
					params ["_vehicle","_loadout"] ;
					{
						// reset once and reapply to apply weapons too
						_vehicle setPylonLoadout [_forEachIndex + 1, "", true];
						_vehicle setPylonLoadout [_forEachIndex + 1, _x, true];
					} foreach _loadout;
				}
			] remoteExecCall ["call",_vehicle];

		} else {
			[
				[
					_vehicle,
					(uinamespace getvariable ["Pylons",_currentPylons])
				],
				{
					params ["_vehicle","_loadout"] ;
					{
						private _weapon = getText (configFile >> "CfgMagazines" >> _x#3 >> "pylonWeapon");
						_vehicle setPylonLoadout [_x#1, "",true];
						if (_weapon != "") then {
							_vehicle removeWeaponTurret [_weapon, _x#2];
							_vehicle removeWeaponTurret [_weapon, [-1]];
						} ;
					} forEach (getAllPylonsInfo _vehicle);

					{
						_vehicle setPylonLoadout [_forEachIndex + 1 ,_x, true];
					} foreach _loadout;
				}
			] remoteExecCall ["call",_vehicle];

			// reset texture
			if (_currentTextureSource != "") then {
				// use the initVehicle solution if we can
				[_vehicle,_currentTextureSource] call BIS_fnc_initVehicle ;
			} else {
				{_vehicle setObjectTextureGlobal [_forEachIndex,_x]} forEach (_disp getVariable ["currentTextures",[]]) ;
			} ;

		} ;
		_player setvariable ["lxrf_bussy",false];
	}] ;
};

//===============================================================================================================
fn_HeliDoors =
{
	params ["_obj", "_state"];

	private _obj = _this#0;
	private _state = _this#1;

	switch _state do
	{
	   case "open": { _state = 1; };
	   case "close": { _state = 0; };
	};

   _obj animateDoor ["door_cargo_left", _state];   // Cougar
   _obj animateDoor ["Door_L", _state];            // Ghosthawk
   _obj animateDoor ["Door_L_source", _state];     // Huron front door
   _obj animateDoor ["Door_rear_source", _state];  // Huron rear door
   _obj animateDoor ["door_1", _state];            // Wildcat
   _obj animate ["dvere1_posunZ",_state];          // Orca
   sleep 0.5;
   _obj animateDoor ["door_cargo_right", _state];  // Cougar
   _obj animateDoor ["Door_R", _state];            // Ghosthawk
   _obj animateDoor ["Door_R_source", _state];     // Huron front door
   _obj animateDoor ["door_2", _state];            // Wildcat
   _obj animate ["dvere2_posunZ",_state];          // Orca
};

fn_MotPool_Browse =
{
	params ["_laptop","_player"];

	/*lxRF_MP_List =
	[
	    ["B_Quadbike_01_F",  75,"LAND", "MP"],
	    ["B_Truck_01_flatbed_F",  100,"LAND", "SP"],
	    ["B_Truck_01_covered_F", 100,"LAND", "SP"],
	    ["B_Truck_01_ammo_F",  100,"LAND", "SP"],
	    ["B_Truck_01_fuel_F",  100,"LAND", "SP"],
	    ["B_Truck_01_Repair_F",   100,"LAND", "SP"],
	    ["B_pickup_mmg_rf",  100,"LAND", "MP"],
	    ["B_UGV_01_rcws_F", 300,"LAND", "MP"],
	    ["B_Heli_Light_01_dynamicLoadout_F",250,"AIR", "MP"],
	    ["B_MRAP_01_gmg_F",  400,"LAND", "MP"],
	    ["B_MRAP_01_hmg_F", 350,"LAND", "MP"],
	    ["B_LSV_01_AT_F", 200,"LAND", "MP"],
	    ["B_LSV_01_armed_F",  150,"LAND", "MP"],
	    ["B_Heli_EC_03_RF",  400,"AIR", "MP"],
	    ["B_Heli_EC_02_RF", 1000,"AIR", "MP"],
	    ["B_UAV_02_dynamicLoadout_F",  1000,"AIR", "MP"],
	    ["B_Heli_Attack_01_dynamicLoadout_F",2000, "AIR", "MP"] ,
	    ["B_Heli_light_03_dynamicLoadout_RF", 250, "AIR", "MP"],
	    ["B_Heli_Light_01_F", 200,"AIR", "MP"],
	    ["B_Heli_Transport_01_F",  300, "AIR", "MP"],
	    ["B_Heli_Transport_03_F",  500,  "AIR", "MP"],
	    ["B_T_VTOL_01_armed_F", 3000, "AIR", "MP"],
	    ["B_APC_Tracked_01_CRV_F",  600, "LAND", "MP"],
	    ["B_AFV_Wheeled_01_cannon_F", 600,  "LAND", "MP"],
	    ["B_APC_Wheeled_01_cannon_F",600,"LAND", "MP"],
	    ["B_MBT_01_cannon_F",   1500, "LAND", "MP"],
	    ["B_Plane_CAS_01_dynamicLoadout_F", 3000,      "RUNWAY", "MP"],
	    ["B_Plane_Fighter_01_F", 4200,"RUNWAY", "MP"],
	    ["B_UAV_05_F", 1000, "RUNWAY", "MP"]
	];*/

	lxRF_MP_List = getArray (configFile >> "CfgSettings_RF" >> "mission_AC" >> "Units_List");

	if (isClass (configfile >> "CfgPatches" >> "data_f_lxWS")) then
	{
	    lxRF_MP_List append [["APC_Wheeled_01_atgm_base_lxWS",700, "LAND", "MP"]];
	};

	if (isClass (configfile >> "CfgPatches" >> "EF_Data")) then
	{
	  lxRF_MP_List append [
	     ["EF_B_AAV9_50mm_MJTF_Des",800,"LAND", "MP"],
	     ["EF_B_MRAP_01_AT_NATO",500,"LAND", "MP"],
	     ["EF_B_MRAP_01_FSV_NATO",500,"LAND", "MP"],
	     ["EF_B_MRAP_01_LAAD_NATO",500,"LAND", "MP"],
        ["EF_B_AH99J_NATO",2500,"AIR", "SP"]
	  ];
	};

	lxRF_VehCap = 4;
	if (isMultiplayer) then {lxRF_VehCap = 2};
	curLaptop = _laptop;
    MP_StartIndex = 0;

    getDisplayName =
    {
        _veh = lxRF_MP_List#MP_StartIndex#0;
        _displayName = [configFile >> "CfgVehicles" >> _veh] call BIS_fnc_displayName;
        _text = format ['%1\n\n%3\n%2 (%4)',_displayName,lxRF_MP_List#MP_StartIndex#1,localize "STR_LXRF_M_AC_VehReqUI_Req",localize "STR_LXRF_M_AC_Not_EXP"];
        _value = "#(rgb,512,512,3)text(1, 1,""PuristaMedium"", 0.10, ""#FFFFFF00"", ""#FFFFFFFF""," + _text + ")";
        //--- return text
        _value;
    };

    _landVehicle = lxRF_MP_List select {_x select 2 == "LAND"};
    _newArr = [];
    {
    	_newArr append [_x select 0]
    } foreach _landVehicle;
    _landVehicleClasses = _newArr;

	_sp_LandVehicles = lxRF_MP_List select {_x select 2 == "LAND" && _x select 3 == "SP"};
	_mp_LandVehicles = lxRF_MP_List select {_x select 2 == "LAND" && _x select 3 == "MP"};

	_vehReqRunway = lxRF_MP_List select {_x select 2 == "RUNWAY"};
	_vehReqRunwayClasses = [];
    {
    	_vehReqRunwayClasses append [_x select 0]
    } foreach _vehReqRunway;

    //--- find out if FOB has proper runway and add JETs
    _FOBs = lxRF_FOBs select {_x distance _laptop < 500};
    if (count _FOBs > 0) then
    {
    	_FOB = _FOBs select 0;
    	if (_FOB getVariable ["RW",false] || _FOB getvariable ["RW_C",false]) then
    	{//--- add jets into Motor Pool
    		{
    			_plane = _x;
	    		_index = lxRF_MP_List findif  {_x select 0 == _plane#0};
	    		if (_index == -1) then
	    		{
	    			lxRF_MP_List append [[_plane#0,_plane#1]]; //GET_EDITOR_PREVIEW(_plane#0)
	    		};
    		} foreach _vehReqRunway;
    	} else {
    		//--- remove jets from Motor Pool
    		{
    			_planeClass = _x;
    			_index = lxRF_MP_List findif  {_x select 0 == _planeClass};
	    		if (_index != - 1) then
	    		{
	    			lxRF_MP_List deleteAt _index;
	    		};
    		} foreach _vehReqRunwayClasses;
    	};

    	if (_FOB getvariable ["RW_C",false]) then
    	{	//--- FOB is at carrier - remove all land vehicles
    		{
    			_vehClass = _x;
    			_index = lxRF_MP_List findif  {_x select 0 == _vehClass};
	    		if (_index != - 1) then
	    		{
	    			lxRF_MP_List deleteAt _index;
	    		};
    		} foreach _landVehicleClasses;
    	} else {
    		//--- not carier so add land vehicles back
    		{
    			_vehicle = _x;
	    		_index = lxRF_MP_List findif  {_x select 0 == _vehicle#0};
	    		if (_index == -1) then
	    		{
	    			lxRF_MP_List append [[_vehicle#0,_vehicle#1]]; //GET_EDITOR_PREVIEW(_vehicle#0)
	    		};
    		} foreach _sp_LandVehicles;

    		if (isMultiplayer) then
    		{	//---add rest of vehicles
	    		{
	    			_vehicle = _x;
		    		_index = lxRF_MP_List findif  {_x select 0 == _vehicle#0};
		    		if (_index == -1) then
		    		{
		    			lxRF_MP_List append [[_vehicle#0,_vehicle#1]]; //GET_EDITOR_PREVIEW(_vehicle#0),
		    		};
	    		} foreach _mp_LandVehicles;
    		};
    	};
    };

    //---
    curLaptop setObjectTexture [2,call getDisplayName];
    //curLaptop setObjectTexture [1,(lxRF_MP_List#MP_StartIndex#1)];
    curLaptop setObjectTexture [1,GET_EDITOR_PREVIEW((lxRF_MP_List#0#0))];

    ///_display = findDisplay 46 createDisplay "RscDisplayEmpty";
    _display = createDialog ["RscDisplayEmpty"];
    waitUntil {!isnull _display};

    _butConfirm = _display ctrlCreate ["RscButton", -1];
    _butConfirm ctrlSetPosition [0.407187 * safezoneW + safezoneX,0.698 * safezoneH + safezoneY,0.165 * safezoneW,0.044 * safezoneH];
    _butConfirm ctrlSetText (localize "STR_LXRF_M_AC_PylonUI_Confirm" + (format [' (%1 %2)',lxRF_MP_List#MP_StartIndex#1, localize "STR_LXRF_M_AC_Not_EXP"]));//"REQUEST (XYZ XP)"; //STR_LXRF_M_AC_PylonUI_Confirm
    if (lxRF_MP_List#MP_StartIndex#1 > player getVariable ["EXP",0]) then {_butConfirm ctrlSetTextColor [1,1,1,0.3]} else {_butConfirm ctrlSetTextColor [0.95,0.98,0.6,1]};
    _butConfirm ctrlCommit 0;
    _butConfirm buttonSetAction
    "
        if (lxRF_MP_List#MP_StartIndex#1 <= (player getVariable ['EXP',0])) then { if ((player getvariable ['vehReq',0])> lxRF_VehCap) exitwith {['REJECTED_DEFAULT'] call fn_ac_notification;if !(player getvariable ['mpFreeze',false]) then {[curLaptop] spawn fn_MPfreeze}};player setvariable ['vehReq',(player getvariable ['vehReq',0])+1];_veh = lxRF_MP_List#MP_StartIndex#0;_price = lxRF_MP_List#MP_StartIndex#1;[_veh,(getpos player),player,_price] remoteexec ['fn_ReqVeh',2];playsound 'AdditemOk';_displayName = [configFile >> 'CfgVehicles' >> _veh] call BIS_fnc_displayName;_requestor = name player;if !(isMultiplayer) then {_requestor = localize 'STR_LXRF_M_AC_Player' };[format [localize 'STR_LXRF_M_AC_Not_VehRequest', _requestor,_displayName]] remoteexec ['systemchat',0];player setvariable ['EXP',(player getVariable ['EXP',0]) - (lxRF_MP_List#MP_StartIndex#1),true];};
        if (lxRF_MP_List#MP_StartIndex#1 > (player getVariable ['EXP',0])) then {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [1,1,1,0.3];(uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_Not_NoExp');};
        (uiNamespace getvariable 'ConfBut_MP') ctrlCommit 0;
    ";
    //systemchat (localize 'STR_LXRF_M_AC_Not_VehDailyLimit');
    uiNamespace setvariable ["ConfBut_MP",_butConfirm];

    _butPrev = _display ctrlCreate ["RscButton", -1];
    _butPrev ctrlSetPosition [0.335 * safezoneW + safezoneX,0.698 * safezoneH + safezoneY,0.0670312 * safezoneW,0.044 * safezoneH];
    _butPrev ctrlSetText "<<";
            //curLaptop setObjectTexture [1,(lxRF_MP_List#MP_StartIndex#1)];
    _butPrev buttonSetAction
    "
        MP_StartIndex = MP_StartIndex - 1;
        if (MP_StartIndex < 0) then {MP_StartIndex = (count (lxRF_MP_List)) -1;};
        newPreview = getText (configFile >> 'CfgVehicles' >> lxRF_MP_List#MP_StartIndex#0 >> 'editorPreview');
        curLaptop setObjectTexture [1,newPreview];
        curLaptop setObjectTexture [2,call getDisplayName];
        (uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_PylonUI_Confirm' + (format [' (%1 %2)',lxRF_MP_List#MP_StartIndex#1,localize 'STR_LXRF_M_AC_Not_EXP']));
        if (lxRF_MP_List#MP_StartIndex#1 > (player getVariable ['EXP',0])) then {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [1,1,1,0.3];(uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_Not_NoExp')} else {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [0.95,0.98,0.6,1]};
        (uiNamespace getvariable 'ConfBut_MP') ctrlCommit 0;
    ";
    _butPrev ctrlCommit 0;

    _butNext = _display ctrlCreate ["RscButton", -1];
    _butNext ctrlSetPosition [0.577344 * safezoneW + safezoneX,0.698 * safezoneH + safezoneY,0.0670312 * safezoneW,0.044 * safezoneH];
    _butNext ctrlSetText ">>";
    //        curLaptop setObjectTexture [1,(lxRF_MP_List#MP_StartIndex#1)];
    _butNext buttonSetAction
    "
        MP_StartIndex = MP_StartIndex + 1;
        if (MP_StartIndex > (count lxRF_MP_List) - 1) then {MP_StartIndex = 0;};

        newPreview = getText (configFile >> 'CfgVehicles' >> lxRF_MP_List#MP_StartIndex#0 >> 'editorPreview');
        curLaptop setObjectTexture [1,newPreview];
        curLaptop setObjectTexture [2,call getDisplayName];
        (uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_PylonUI_Confirm' + (format [' (%1 %2)',lxRF_MP_List#MP_StartIndex#1,localize 'STR_LXRF_M_AC_Not_EXP']));
        if (lxRF_MP_List#MP_StartIndex#1 > (player getVariable ['EXP',0])) then{(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [1,1,1,0.3];(uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_Not_NoExp');} else {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [0.95,0.98,0.6,1]};
        (uiNamespace getvariable 'ConfBut_MP') ctrlCommit 0;
    ";
    _butNext ctrlCommit 0;
};

fn_MPfreeze =
{
	if !(hasInterface) exitwith {};
	params ["_laptop"];
	player setvariable ["mpFreeze",true];
	_timer = 300;
	while {_timer > 0 && (player getVariable ["VehReq",0]) > 0} do
	{
		_laptop setVariable ["text2",format [localize "STR_LXRF_M_CASH_3Dhint_Unlocks",([_timer/60, 1] call BIS_fnc_cutDecimals)]];  //ceil (_timer / 60)
		_timer = _timer - 20;
		sleep 20;
	};
	player setvariable ["vehReq",(player getvariable ["vehReq",0])-1];
	_laptop setVariable ["text2",localize "STR_LXRF_M_AC_3DH_Veh_Subtitle"];
	player setvariable ["mpFreeze",false];
};

fn_Recruit_Browse =
{
	params ["_laptop","_player"];
	lxRF_SolCap = 4;
	//if (isMultiplayer) then {lxRF_VehCap = 5};
	curLaptop = _laptop;
    RC_StartIndex = 0;

    curLaptop setObjectTexture [1,GET_EDITOR_PREVIEW((lxRF_RecruitSol#RC_StartIndex#0))];

    getDisplayName =
    {
        _veh = lxRF_RecruitSol#RC_StartIndex#0;
        _displayName = [configFile >> "CfgVehicles" >> _veh] call BIS_fnc_displayName;
        _text = format ['%1\n\n%3\n%2 (%4)',_displayName,lxRF_RecruitSol#RC_StartIndex#1,localize "STR_LXRF_M_AC_VehReqUI_Req",localize "STR_LXRF_M_AC_Not_EXP"];
        _value = "#(rgb,512,512,3)text(1, 1,""PuristaMedium"", 0.10, ""#FFFFFF00"", ""#FFFFFFFF""," + _text + ")";
        //--- return text lxRF_RecruitSol
        _value;
    };

    curLaptop setObjectTexture [2,call getDisplayName];

    _display = createDialog ["RscDisplayEmpty"];
    waitUntil {!isnull _display};

    _butConfirm = _display ctrlCreate ["RscButton", -1];
    _butConfirm ctrlSetPosition [0.407187 * safezoneW + safezoneX,0.698 * safezoneH + safezoneY,0.165 * safezoneW,0.044 * safezoneH];
    _butConfirm ctrlSetText (localize "STR_LXRF_M_AC_PylonUI_Confirm" + (format [' (%1 %2)',lxRF_RecruitSol#RC_StartIndex#1, localize "STR_LXRF_M_AC_Not_EXP"]));
    if (lxRF_RecruitSol#RC_StartIndex#1 > player getVariable ["EXP",0]) then {_butConfirm ctrlSetTextColor [1,1,1,0.3]} else {_butConfirm ctrlSetTextColor [0.95,0.98,0.6,1]};
    _butConfirm ctrlCommit 0;
    _butConfirm buttonSetAction
    "
        if (lxRF_RecruitSol#RC_StartIndex#1 <= (player getVariable ['EXP',0])) then { if ((count (units group player)) == lxRF_SolCap) exitwith {systemchat (localize 'STR_LXRF_M_AC_Not_UnitsLimit');playsound 'additemfailed'};_veh = lxRF_RecruitSol#RC_StartIndex#0;[_veh,(getpos player),player] remoteexec ['fn_recruitAI',2];['435_RED_DONE'] spawn BIS_fnc_missionConversations;playsound 'AdditemOk';_displayName = [configFile >> 'CfgVehicles' >> _veh] call BIS_fnc_displayName;_requestor = name player;if !(isMultiplayer) then {_requestor = localize 'STR_LXRF_M_AC_Player'};player setvariable ['EXP',(player getVariable ['EXP',0]) - (lxRF_RecruitSol#RC_StartIndex#1),true];};
        if (lxRF_RecruitSol#RC_StartIndex#1 > (player getVariable ['EXP',0])) then {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [1,1,1,0.3];(uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_Not_NoExp');};
        (uiNamespace getvariable 'ConfBut_MP') ctrlCommit 0;
    ";
    uiNamespace setvariable ["ConfBut_MP",_butConfirm];

    _butPrev = _display ctrlCreate ["RscButton", -1];
    _butPrev ctrlSetPosition [0.335 * safezoneW + safezoneX,0.698 * safezoneH + safezoneY,0.0670312 * safezoneW,0.044 * safezoneH];
    _butPrev ctrlSetText "<<";
    _butPrev buttonSetAction
    "
        RC_StartIndex = RC_StartIndex - 1;
        if (RC_StartIndex < 0) then {RC_StartIndex = (count (lxRF_RecruitSol)) -1;};
        newPreview = getText (configFile >> 'CfgVehicles' >> lxRF_RecruitSol#RC_StartIndex#0 >> 'editorPreview');
        curLaptop setObjectTexture [1,newPreview];
        curLaptop setObjectTexture [2,call getDisplayName];
        (uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_PylonUI_Confirm' + (format [' (%1 %2)',lxRF_RecruitSol#RC_StartIndex#1,localize 'STR_LXRF_M_AC_Not_EXP']));
        if (lxRF_RecruitSol#RC_StartIndex#1 > (player getVariable ['EXP',0])) then {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [1,1,1,0.3];(uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_Not_NoExp')} else {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [0.95,0.98,0.6,1]};
        (uiNamespace getvariable 'ConfBut_MP') ctrlCommit 0;
    ";
    _butPrev ctrlCommit 0;

    _butNext = _display ctrlCreate ["RscButton", -1];
    _butNext ctrlSetPosition [0.577344 * safezoneW + safezoneX,0.698 * safezoneH + safezoneY,0.0670312 * safezoneW,0.044 * safezoneH];
    _butNext ctrlSetText ">>";
    _butNext buttonSetAction
    "
        RC_StartIndex = RC_StartIndex + 1;
        if (RC_StartIndex > (count lxRF_RecruitSol) - 1) then {RC_StartIndex = 0;};
        newPreview = getText (configFile >> 'CfgVehicles' >> lxRF_RecruitSol#RC_StartIndex#0 >> 'editorPreview');
        curLaptop setObjectTexture [1,newPreview];
        curLaptop setObjectTexture [2,call getDisplayName];
        (uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_PylonUI_Confirm' + (format [' (%1 %2)',lxRF_RecruitSol#RC_StartIndex#1,localize 'STR_LXRF_M_AC_Not_EXP']));
        if (lxRF_RecruitSol#RC_StartIndex#1 > (player getVariable ['EXP',0])) then{(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [1,1,1,0.3];(uiNamespace getvariable 'ConfBut_MP') ctrlSetText (localize 'STR_LXRF_M_AC_Not_NoExp');} else {(uiNamespace getvariable 'ConfBut_MP') ctrlSetTextColor [0.95,0.98,0.6,1]};
        (uiNamespace getvariable 'ConfBut_MP') ctrlCommit 0;
    ";
    _butNext ctrlCommit 0;
};

fn_ReqVeh =
{
    params ["_veh","_pos","_requestor","_price"];

    _fob = (lxRF_FOBs select {_x distance _pos < 1000})#0;

    //--- make sure that plane will spawn at place with runway
    if ("Plane" in _veh ) then
    {	//--- find closest fob with runway
    	_fob = lxRF_FOBs select {(_x distance _pos < 1000) && ((_x getVariable ["RW_C",false]) || (_x getVariable ["RW",false]))};
    	if (count _fob > 0) then {_fob = selectrandom _fob} else
    	{	//--- no closest fob - find at least some fob with runway
    		_fob =  (lxRF_FOBs select {((_x getVariable ["RW_C",false]) || (_x getVariable ["RW",false]))});
    		//--- choose random if found if not, default fob is carrier
    		if (count _fob > 0) then {_fob = selectRandom _fob} else {_fob = lxRF_Carrier};
    	};
    };

    _syncObjects = (synchronizedObjects _fob);

    _pos = objnull;
    _occupied = nil;
    _newVeh = objNull;

    if (_veh isKindOf "AIR") then
    {   //--- grab all possible pos for AIR spawn
        _possiblePoses =  _syncObjects select {_x getvariable ["air",false]};
        if (count _possiblePoses == 0) exitwith {};
        for "_i" from 0 to (count (_possiblePoses) - 1) do
        {
            //--- pos logic
            _pos =  _possiblePoses select _i;
            //--- check for objects
            _obj = nearestObjects [_pos, ["Car", "Tank","Air"], 20];
            if (count _obj == 0) exitwith
            {
            	//if (_fob getVariable ["RW_C",false]) exitwith {localize 'STR_LXRF_M_AC_Not_Rejected'};
                _safepos = [_fob, 10, 100, 20, 0, 0.4, 0] call BIS_fnc_findSafePos;
                _newVeh = createVehicle [_veh,_safepos, [], 0, "NONE"];
                _newVeh setdir getdir _pos;
                _newVeh setposasl getposasl _pos;
                _occupied = true;
            };
        };
    } else {
        //---- grab other positions for spawn for normal vehicles or just find new one
        _possiblePoses =  _syncObjects select {_x getvariable ["veh",false]};
        if (count _possiblePoses == 0) exitwith {};
        for "_i" from 0 to (count (_possiblePoses) - 1) do
        {
            //--- pos logic
            _pos =  _possiblePoses select _i;
            //--- check for objects
            _obj = nearestObjects [_pos, ["Car", "Tank","Air"], 15];
            if (count _obj == 0) exitwith
            {
                _safepos = [_fob, 10, 100, 20, 0, 0.4, 0] call BIS_fnc_findSafePos;
                _newVeh = createVehicle [_veh,_safepos, [], 0, "NONE"];
                _newVeh setdir getdir _pos;
                _newVeh setposasl getposasl _pos;
                _occupied = true;
            };
        };
    };
    //--- if UAV create crew // bruh
    if ("UAV" in _veh || "UGV" in _veh) then
    {
    	createVehicleCrew _newVeh;
    	if !("UGV" in _veh) then {[_newVeh] execFSM "playLaunchAnims.fsm";};
    };
    _terminate = nil;
    //--- no position was free, find random pos
    if (isnil "_occupied") then
    {
    	if (_fob getVariable ["RW_C",false]) exitwith
    	{
    		['REJECTED_DEFAULT'] remoteexec ["fn_ac_notification",_requestor];
    		//[(localize 'STR_LXRF_M_AC_Not_Rejected')] remoteExec ["systemchat",_requestor];
    		_requestor setvariable ['vehReq',(_requestor getvariable ['vehReq',0])-1,true];
    		_requestor setvariable ['EXP',(_requestor getvariable ['EXP',0]) + _price,true];
    		_terminate = true;
    	};
        _safepos = [_fob, 10, 150, 20, 0, 0.4, 0] call BIS_fnc_findSafePos;
        _newVeh = createVehicle [_veh,_safepos, [], 0, "NONE"];
    };
    if !(isnil "_terminate") exitwith {};

    ["430_VEH_REQ"] remoteexec ["BIS_fnc_missionConversations",_requestor];

    //['430_VEH_REQ'] spawn BIS_fnc_missionConversations;
    missionnamespace setvariable ["rqVEH",(missionnamespace getvariable ["rqVEH",0]) +1,true];

    _newVeh setvariable ["rqVEH",true,true];

    _newVeh addMPEventHandler ["MPKilled", {
		params ["_unit", "_killer", "_instigator", "_useEffects"];
		missionnamespace setvariable ["lostVeh",(missionnamespace getvariable ["lostVeh",0]) +1,true];
	}];
	//--- create map marker for while at newvehicle position
	[_newVeh,_veh] remoteexec ["fn_newVehMrk",lxRF_FriendlySide,true];
};

fn_CatapultCheck =
{
	if !(hasInterface) exitwith {};
	while {true} do
	{
		waitUntil {sleep 4; player getvariable ["Catapult",false]};
		player setVariable ["Catapult",false,true];
		[vehicle player] execFSM "playLaunchAnims.fsm";
	};
};
fn_resNav =
{//--- reset carrier navigators position
	params ["_shooter","_crewAidL","_crewAidF","_crewAidR"];

	_lxRF_catapultPosts = (getMissionLayerEntities "CatapultPoses") select 0;

	_shooter enableAI "MOVE";
	_crewAidF enableAI "MOVE";
	_shooter domove getposasl (_lxRF_catapultPosts select 0);
	_crewAidF domove getposasl (_lxRF_catapultPosts select 0);

	_failTimer = time + 7;
	waituntil {(unitready _shooter && unitready _crewAidF) || time > _failTimer};
	{
		[_x#0,_x#1] remoteexec ["switchMove",0];
		_x#0 setposasl getposasl (_lxRF_catapultPosts select _foreachindex);
		_x#0 setdir getdir (_lxRF_catapultPosts select _foreachindex);
	} foreach [[_shooter,"Acts_JetsShooterIdle"],[_crewAidL,"Acts_JetsCrewaidL_idle"],[_crewAidF,"Acts_JetsCrewaidF_idle"],[_crewAidR,"Acts_JetsCrewaidR_idle"]];
	_shooter disableAI "MOVE";
	_crewAidF disableAI "MOVE";
};

fn_newVehMrk =
{
	params ["_newVeh","_veh"];

	_newVeh_Mrk = createMarkerlocal [format ["mrk_veh_%1",time],_newVeh];
	_icon = "loc_move";
	if ("Plane" in typeof _newVeh) then {_icon = "Loc_plane"};
	if ("Heli" in typeof _newVeh) then {_icon = "Loc_Heli"};
	if ("Truck" in typeof _newVeh) then {_icon = "Loc_Truck"};
	_newVeh_Mrk setmarkertypelocal _icon;
	_newVeh_Mrk setMarkerColorlocal "ColorWhite";
	//_displayName = [configFile >> 'CfgVehicles' >> _veh] call BIS_fnc_displayName;
	//_textName = toupper _displayName;
	//_newVeh_Mrk setmarkertext _textName;

	_lower = true;
	_timer = time + 60;
	_alpha = 0;

	while {time < _timer} do
	{
		if (_lower) then {_alpha = _alpha + 0.01; if (_alpha >= 1) then {_lower = false}} else
		{
			_alpha = _alpha - 0.01;
			if (_alpha <= 0.1) then {_lower = true};
		};
		_newVeh_Mrk setMarkerAlphalocal _alpha;
		sleep 0.01;
	};

	sleep 5;
	deleteMarkerlocal _newVeh_Mrk;
};

fn_recruitAI =
{
	params ["_unit","_pos","_player"];

	_safepos = [_pos, 10, 100, 10, 0, 0.4, 0] call BIS_fnc_findSafePos;

	_FT = lxRF_FTs select {_x distance _player < 300};

	if (count _FT > 0) then {_safepos = getpos (_FT select 0)};

	_newSoldier = (group _player) createUnit [_unit, _safepos, [], 0, "FORM"];
	_newSoldier setskill 1;
	_newSoldier setskill ["spotDistance",1];

	_newSoldier enableDynamicSimulation false;
	_newSoldier addEventHandler ["GetInMan",
	{
	    params ["_unit", "_role", "_vehicle", "_turret"];
	    _vehicle enableDynamicSimulation false;
	}];

	missionnamespace setvariable ["rcSOL",(missionnamespace getvariable ["rcSOL",0]) +1,true];
};

fn_uavFollow =
{
	params ["_vehicle","_requestor"];

	if !(isnil "lxRF_RTB") exitwith {};

	if (_vehicle isEqualTo objNull) exitwith {systemchat localize "STR_LXRF_M_AC_Not_FalconDst"};
	if !(_vehicle getvariable ["isWaiting",true]) exitwith {systemchat localize "STR_LXRF_M_AC_Not_FalconUsed"};
	if (((UAVControl _vehicle) select 0) in (call bis_fnc_listPlayers)) exitwith {systemchat localize "STR_LXRF_M_AC_Not_UAVcontrolled"};
	if (_requestor getvariable ["exp",0] < lxRF_FalconCost) exitwith {["REJECTED"] call fn_ac_notification;};

	_vehicle setvariable ['isWaiting',false,true];
	_requestor setVariable ["Exp",(_requestor getvariable ["Exp",0]) - lxRF_FalconCost,true];
	playsound "RadioAmbient2"; //PLACEHOLDER
	["175_FALCON_FOLLOW"] spawn BIS_fnc_missionConversations;

	if (count crew _vehicle == 0) then
	{
		createVehicleCrew _vehicle;
	};
	crew _vehicle joinsilent _requestor;
	{
		_x setskill 1;
		_x setSkill ["aimingAccuracy", 1];
		_x setSkill ["spotDistance", 1];
	} foreach (crew _vehicle);

	_time = time + 600; //STR_LXRF_M_AC_SUP_Falcon
	/*  REASONS WHY FOLLOWER(UAV OR REAPER-2 IS RTB)
		- Time limit is up
		- Requestor is dead
		- Follower is dead - terminates script
		- All players are requested to RTB */
	waituntil {sleep 1; time > _time || !alive _requestor || !alive _vehicle || !(isnil "lxRF_RTB")};
	if !(alive _vehicle) exitwith {};

	if (alive _requestor) then {["180_FALCON_SPLIT"] spawn BIS_fnc_missionConversations;};
	(crew _vehicle) joinsilent Grpnull;
	waituntil {!(((UAVControl cursorTarget) select 0) in (call bis_fnc_listPlayers))};
	_WP = (group (crew _vehicle select 0)) addWaypoint [getpos lxRF_FOB,0];

	waituntil {_vehicle distance lxRF_FOB < 300 || !alive _vehicle};
	if !(alive _vehicle) exitwith {};
	_vehicle land "LAND";
	[_vehicle,"LAND"] remoteExec ["land", 0, TRUE];
	_vehicle setvariable ['isWaiting',true,true];
};

fn_dropMrk =
{
	params ["_finalDestination","_finalDistance","_transportVeh"];

	_mrkDrop = createMarkerlocal [format ["mrk_drop_%1%2",time,floor random 200],_finalDestination];
	_mrkDrop setMarkerShapelocal "ELLIPSE";
	_mrkDrop setmarkerbrushlocal "Border";
	_mrkDrop setMarkerColorlocal "ColorKhaki";
	_mrkDrop setMarkerSizelocal [_finalDistance, _finalDistance];

	_mrkDropText = createMarkerlocal [format ["mrk_DPoint_%1%2",time,floor random 200], [(getposasl _finalDestination select 0) +  _finalDistance*0.5,(getposasl _finalDestination select 1) + _finalDistance*0.5]];
	_mrkDropText setmarkertypelocal "mil_end_noShadow";//"hd_pickup_noShadow";
	_mrkDropText setmarkertextlocal localize "STR_LXRF_M_AC_mrk_DropZone";
	_mrkDropText setMarkerSizelocal [0.5, 0.5];
	_mrkDropText setMarkerColorlocal "ColorWhite";

	_mrks =  (driver _transportVeh) getvariable ["Drop_Mrks",[]];
	_mrks append [_mrkDrop,_mrkDropText];

	(driver _transportVeh) setvariable ["Drop_Mrks",_mrks,true];
};
fn_dropMrkDel =
{
	params ["_transportVeh","_markerOwner"];
	{deletemarkerlocal _x} foreach (_markerOwner getvariable ["Drop_Mrks",[]]);
	_markerOwner setvariable ["Drop_Mrks",[]];
};

fn_AIgetin =
{
	params ["_grp","_transportVeh","_pupPoint"];
	{
		if (_grp getvariable ["Alive",-1] == -1 && vehicle _x == _x) then  // 0 == 0
		{
			if (_x getvariable ["ambAn",false]) then
			{
				_x call BIS_fnc_ambientAnim__terminate;
			};
		};
		if (vehicle _x == _x) then
		{
			_x setBehaviour "CARELESS"; //CARELESS
			_x setSpeedMode "FULL";
			_x disableAI "AUTOCOMBAT";
			_x disableAI "COVER";
			_X disableAI "FSM";
			_x setunitpos "UP";
			_x assignAsCargo _transportVeh;
			[_x] allowGetIn true;
			[_x] orderGetIn true;
		};
		if (_x distance sp_start < 200 && !isMultiplayer) then
		{
			[_x,_transportVeh] spawn
			{
				params ["_soldier","_transportVeh"];
				sleep (random 2);
				_soldier action ["getInCargo", _transportVeh];
			};
		};
	} foreach units _grp;
	//--- add timer and then complete task  TODO: Test

	_timer = time + 60;
	waituntil
	{
		time > _timer
		||
		(count ((units _grp) select {_x in _transportVeh}) == count ((units _grp) select {alive _x}))
		||
		!(alive _transportVeh)
	};

	if !(alive _transportVeh) exitwith
	{
		if (count ((units _grp) select {alive _x}) >0) then
		{
			_pupPoint setvariable ["Transport", _grp,true];
			{
				[_x] allowGetIn false;
				[_x] orderGetIn false;
			} foreach units _grp;
		};
	};

	if (time < _timer) exitwith {};

	if (canmove _transportVeh) then
	{
		//--- AI should disembark already anyway, so terminate
		if ((driver _transportVeh) getvariable ["TR_Unload",false]) exitwith {};
		_unitsOut = (units _grp) select {vehicle _x == _x};
		{
			_x moveincargo _transportVeh;
			[_x] orderGetIn true;
		} foreach _unitsOut;
	};
};

fn_transportTeam =
{
	params ["_grp","_transportVeh","_pupPoint"];

	//--- order AI to board vehicle;
	[_grp,_transportVeh,_pupPoint] remoteexec ["fn_AIgetin",0];

	_transportTaskTitle = "";
	_transportTaskText = "";
	_convo = "";
	_finalDestination = [];
	_distanceCheck = objnull;
	_taskPos = objnull;
	_finalDistance = 200;
	_baseUA = objNull;
	_WP = _grp getVariable ["DropPosInfo",nil];
	if !(isnil "_WP") then
	{   //--- final pos defined
		if (_wp isEqualTo objnull) then
		{
			_availableBases = lxrf_bases select {!(_x getvariable ["lxrf_hostile",true]) && (_x distance (leader _grp) > 1000)};
			if (count  _availableBases > 0 ) then
			{
				_finalDestination = selectrandom _availableBases;
			};
			_distanceCheck = _finalDestination;
			_finalDistance = 500;
			_taskPos = objnull;
		}
			else
		{
			_finalDestination = _WP;
			_distanceCheck = _wp;
			_taskPos = position _finalDestination;
		};

		_transportTaskTitle = format [localize "STR_LXRF_M_AC_TaskTitle_Transport",groupId _grp];
		_transportTaskText = localize "STR_LXRF_M_AC_TaskDescription_Transport";

		_convo = "460_TR_G";
	}
	else
	{
		if (_grp getvariable ["Alive",0] > 0) then
		{ //--- MEDEVAC - NOT FINAL POINT DEFINED
			_transportTaskTitle = localize "STR_LXRF_M_AC_TaskTitle_Transport_Wounded";
			_transportTaskText =  format [localize "STR_LXRF_M_AC_TaskDescription_Transport_Wounded_B","<img image='\A3\ui_f\data\map\mapcontrol\Hospital_CA.paa' width='17' height='17'/>"]; ;
			_convo = "385_TR_MED";
			_finalDestination = objNull;
			//systemchat "MEDEVAC WORKING";

		} else {
			//--- select random final pos

			// (1) - RANDOM SELECTED BASE
			// (2) - PLAYER CHOICE (BASE)
			// (3) - SUPPORT ASSAULT

			_ranNmb = [1,2];
			//--- is any base under attack?
			_basesUnderAttack = lxRF_bases select {_x getVariable ["lxRF_UnderAttack",false]};
			if (count _basesUnderAttack > 0 ) then
			{
				_ranNmb append [3];
				_baseUA = selectrandom  _basesUnderAttack;

				_sideSectors = (synchronizedObjects _baseUA) select {!((_x getvariable ["Markers",[]]) isEqualto [])}; ///whaaaaaaaaaaaaaaat? TODO: Fix loc_Ifestonia
				if (count _sideSectors > 0) then
				{
					_baseUA = _sideSectors select 0;
				};
			};
			_ranTask = selectrandom _ranNmb;

			if !(_transportVeh isKindOf "AIR") then {_ranNmb = 3;};

			//--- check friendly bases if they have low garrison count
			_base = (lxRF_bases select {!(_x getvariable ["lxRF_Hostile",true]) && _x getVariable ["Garrison",0] <= 20});
			if (count _base == 0) then
			{//--- if they have enough garrison select random one
				_base = selectrandom (lxRF_bases select {!(_x getvariable ["lxRF_Hostile",true])});
			} else {//--- select base with low garrison count
				_base = selectrandom _base;
			};

			switch (_ranTask) do
			{
				case 1:
				{
					/* Random selected base*/
					_transportTaskTitle = format [localize "STR_LXRF_M_AC_TaskTitle_Transport",groupId _grp];
					_transportTaskText = localize "STR_LXRF_M_AC_TaskDescription_DropOff";
					_finalDestination = _base;
					_distanceCheck = _base;
					_taskpos = position _finalDestination;
					_convo = "460_TR_G";
				};
				case 2:
				{
					/* Players Choice*/
					_transportTaskTitle = format [localize "STR_LXRF_M_AC_TaskTitle_Deploy",groupId _grp];
					_transportTaskText = localize "STR_LXRF_M_AC_TaskDescription_Deploy";
					_finalDestination = objNull;
					_distanceCheck = leader _grp;
					_taskpos = objNull;
					_convo = "375_TR_DEPLOY";
				};
				case 3:
				{
					/* Support assault*/
					_transportTaskTitle = localize "STR_LXRF_M_AC_TaskTitle_Reinforce";//format ["Drop  %1 into Battle",groupId _grp];
					_transportTaskText = localize "STR_LXRF_M_AC_TaskDescription_Reinforce";
					_finalDestination =  _baseUA; ///????
					_distanceCheck = _baseUA;
					_taskpos = position _finalDestination;
					_convo = "380_TR_RF";
				};
			};
			_finalDistance = 550;
		};
	};

	//--- clear pickup point for another group
	_pupPoint setvariable ["Transport",grpnull,true];

	//--- wait till everyone is boarded
	waitUntil {count ((units _grp) select {_x in _transportVeh}) == count ((units _grp) select {alive _x})};
	sleep 1;

	[_transportVeh, "close"] spawn fn_HeliDoors;

	if (_grp getvariable ["Alive",0] > 0 && !(_finalDestination isEqualTo objnull)) then
	{
		_transportTaskTitle = localize "STR_LXRF_M_AC_TaskTitle_Transport_Wounded";
		_transportTaskText =  format [localize "STR_LXRF_M_AC_TaskDescription_Transport_Wounded","<marker name = 'lxRF_mrk_Hospital_1'>","</marker>"];
		_convo = "385_TR_MED";
		//SYSTEMCHAT "NOT RANDOMIZED DESTINATION FOR MEDEVAC";
	};

	if (count ((units _grp) select {_x getvariable ["HVT",false]}) > 0) then  //HVT
	{
		_transportTaskTitle = format [localize "STR_LXRF_M_AC_TaskTitle_Esc","HVT"];
		_transportTaskText = localize "STR_LXRF_M_AC_TaskDescription_Esc_HVT";
		_convo = "390_TR_HVT";
	};
	if (count ((units _grp) select {_x getvariable ["VIP",false]}) > 0) then //VIP
	{
		_transportTaskTitle = format [localize "STR_LXRF_M_AC_TaskTitle_Esc","VIP"];
		_transportTaskText = localize "STR_LXRF_M_AC_TaskDescription_Esc_VIP";
		_convo = "395_TR_VIP";
	};

	//--- create transport task
	_tskID = time + 1;
	[lxRF_FriendlySide, [format ["transport_%1_%2",_grp,_tskID],"LxRF_Transport_TaskList"],
	[
		_transportTaskText,
		_transportTaskTitle,
		nil
	], _taskPos ,false, 2, true,"land",FALSE] call BIS_fnc_taskCreate; /// TESTING TRANSPORT 3D ICON (11.02)

	_grp setvariable ["finalDest",[_distanceCheck,_finalDistance],true]; // 13.01.2024

	[_grp,_transportVeh,_finalDestination,_finalDistance,_tskID] execFSM "TransportTeam.fsm";

	if (!(_grp getVariable ["Ghost",false]) && ((call bis_fnc_listplayers) findif {_x in _transportVeh}) != -1 ) then
	{
		[_convo] remoteexec ["BIS_fnc_missionConversations",driver _transportVeh];
	};
};

fn_addPlayerReward =
{
	if !(hasInterface) exitwith {};
	sleep (random 2);
	waitUntil {isnil "lxrf_GetR"};
	lxrf_GetR = TRUE;
	params ["_exp","_who","_base","_reason","_value","_reason2","_value2"];

	if (isnil "_base") then {_base = ""};
	if (isnil "_reason") then {_reason = ""};
	if (isnil "_value") then {_value = ""} else {_value = format ["(+ %1)",_value]};
	if (isnil "_reason2") then {_reason2 = ""};
	if (isnil "_value2") then {_value2 = ""} else {_value2 = format ["(+ %1)",_value2]};
	if (isnil "_who") then {_who = player};

	[parseText format
	[
		"
		<t font='PuristaBold' size='1.2' color='#BDB76C' >%2</t>
		<br />
		+%1
		<br />
		<t font='PuristaBold' size='1' color='#BDB76C' >%3</t>
		<br />
		%4 %5
		<br />
		%6 %7
		",_exp,localize "STR_LXRF_M_AC_Not_EXP",_base,_reason,_value,_reason2,_value2
	], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;

	Playsound "AddItemOK";
	player setvariable ["Exp",(player getvariable ["Exp",0]) + _exp,true];
	player addrating  _exp;
	player addScore _exp;
	sleep 5;
	lxrf_GetR = nil
};

fn_SupplyRun =
{
	params ["_depotNil","_boxType","_caller"]; //"_droppoint","_requsted","_story"

	_typeofDepot = "MIXED";
	if (_boxType ==	"Box_Cargo_Medical_RF" || _boxType == "B_Slingload_01_Medevac_F") then {_typeofDepot = "Medical";};

	_closestSupplyPoints = [lxRF_SupplyPoints select {((_x getVariable ["Type","MIXED"]) == _typeofDepot)}, [], { _caller distance _x }, "ASCEND"] call BIS_fnc_sortBy;
	if (count _closestSupplyPoints > 0) then
	{
		_closestDepot = _closestSupplyPoints select 0;
		[_closestDepot,_boxType,nil,_caller] execFsm 'supplyRun.fsm';
	};
	/*_closeDepots = lxRF_SupplyPoints select {(_caller distance _x < 500) && ((_x getVariable ["Type","MIXED"]) == _typeofDepot)};
	if (count _closeDepots > 0) exitwith
	{
		_depot = selectRandom _closeDepots;
		[_depot,_boxType,nil,_caller] execFsm 'supplyRun.fsm';
	};
	//--- no depot was found
	[nil,_boxType,nil,_caller] execFsm 'supplyRun.fsm';*/
};

fn_servicesMrks =
{
	lxRF_ServicesMrk = [];
	//--- create all markers from very beginning
	{
		_base = _x;
		_supplyDepot = ((synchronizedObjects _base) select {_x getvariable ["DropPoint",false]});
		_medicPoint = ((synchronizedObjects _base) select {_x getvariable ["Lazaret",false]});
		_supportPoint = ((synchronizedObjects _base) select {_x getvariable ["Artillery",false]});
		//--- create marker for supply points
		if (count _supplyDepot > 0) then
		{
			_mrkSupplyFrame = createMarkerlocal [format ["%1_mrkSupplyFrame",_x], _supplyDepot#0];
			_mrkSupplyFrame setmarkertypelocal "loc_Frame";
			_mrkSupplyFrame setMarkerSizelocal [0.7, 0.7];
			_mrkSupplyFrame setMarkerColorlocal "ColorGrey";

			_mrkSupply = createMarkerlocal [format ["%1_mrkSupply",_x], _supplyDepot#0];
			_mrkSupply setmarkertypelocal "loc_Box";
			_mrkSupply setMarkerColorlocal "ColorWhite";
			_mrkSupply setMarkerSizelocal [0.7, 0.7];
			lxRF_ServicesMrk append [_mrkSupply,_mrkSupplyFrame];
		};
		//--- create marker for medic point
		if (count _medicPoint > 0) then
		{
			_mrkMedicFrame = createMarkerlocal [format ["%1_mrkMedicFrame",_x],_medicPoint#0];
			_mrkMedicFrame setmarkertypelocal "loc_Frame";
			_mrkMedicFrame setMarkerSizelocal [0.7, 0.7];
			_mrkMedicFrame setmarkercolorlocal "ColorGrey";

			_mrkMedic = createMarkerlocal [format ["%1_mrkMedic",_x], _medicPoint#0];
			_mrkMedic setmarkertypelocal "loc_heal";//  //hd_pickUp //loc_Frame    // //loc_wounded_rf // loc_heal
			_mrkMedic setMarkerSizelocal [0.7, 0.7];
			_mrkMedic setMarkerColorlocal "ColorWhite";
			lxRF_ServicesMrk append [_mrkMedic,_mrkMedicFrame];
		};
		if (count _supportPoint > 0) then
		{
			_mrKAmmoFrame = createMarkerlocal [format ["%1_mrKAmmoFrame",_x], _supportPoint#0];
			_mrKAmmoFrame setmarkertypelocal "loc_Frame";
			_mrKAmmoFrame setMarkerSizelocal [0.7, 0.7];
			_mrKAmmoFrame setmarkercolorlocal "ColorGrey";

			_mrkAmmo = createMarkerlocal [format ["%1_mrkAmmo",_x], _supportPoint#0];
			_mrkAmmo setmarkertypelocal "loc_artillery_rf";//  //hd_pickUp //loc_Frame //b_art //loc_artillery_rf //loc_rearm
			_mrkAmmo setMarkerSizelocal [0.7, 0.7];
			_mrkAmmo setMarkerColorlocal "ColorWhite";
			lxRF_ServicesMrk append [_mrkAmmo,_mrKAmmoFrame];//_mrkSuppFrame];//_mrkSuppFrame
		};

		_walkieTalkiemrk = createMarkerlocal [format ["%1_mrkWT",_x], _x];
		_walkieTalkiemrk setmarkertypelocal "mil_warning_noShadow";
		_walkieTalkiemrk setMarkerSizelocal [0.45, 0.45];
		//_walkieTalkiemrk setmarkercolorlocal "ColorW";
		_walkieTalkiemrk setmarkerposlocal [((getpos _base) select 0) + 100, ((getpos _base) select 1) ];
		lxRF_ServicesMrk append [_walkieTalkiemrk];

	} foreach lxRF_bases;
	//lxRF_ServicesMrk append ["lxRF_mrk_Hospital_1"];

	//--- hide all markers
	{_x setMarkerAlphalocal 0} foreach  lxRF_ServicesMrk;

	//--- refresh all markers
	while {true} do
	{
		//_allFriendlyBases = lxRF_bases select {!(_x getvariable ["lxRF_Hostile",true])};
		{
			_base = _x;
			_supplyDepot = ((synchronizedObjects _base) select {_x getvariable ["DropPoint",false]});
			_medicPoint = ((synchronizedObjects _base) select {_x getvariable ["Lazaret",false]});
			_supportPoint = ((synchronizedObjects _base) select {_x getvariable ["Artillery",false]});

			if (count _supplyDepot > 0 && !(_x getvariable ["lxRF_Hostile",true])) then
			{
				format ["%1_mrkSupply",_x] setMarkerAlphalocal 1;
				format ["%1_mrkSupplyFrame",_x] setMarkerAlphalocal 1;
				if (_base getvariable ["Supplies",0] <=60) then {format ["%1_mrkSupplyFrame",_x] setMarkerColorlocal "ColorOpfor";_base setvariable ["Report",true]} else {format ["%1_mrkSupplyFrame",_x] setmarkercolorlocal "ColorGrey"};
				if (_base getvariable ["Supplies",0] > 200) then {format ["%1_mrkSupplyFrame",_x] setMarkerColorlocal "ColorKhaki"};
				(format ["%1_mrkSupply",_x]) setmarkertextlocal (format ["  %1 %2",(floor ((((_base getvariable ["Supplies",0]) max 0)*100)/300)) min 100,"%"]); //500      100  25 X 25*500/100
			} else {
				//--- no supplydepo hide marker
				format ["%1_mrkSupply",_x] setMarkerAlphalocal 0;
				format ["%1_mrkSupplyFrame",_x] setMarkerAlphalocal 0;
			};

			if (count _medicPoint > 0 && !(_x getvariable ["lxRF_Hostile",true]))  then
			{
				format ["%1_mrkMedic",_x] setMarkerAlphalocal 1;
				format ["%1_mrkMedicFrame",_x] setMarkerAlphalocal 1;
				if (_base getvariable ["MedicSup",0] < 15) then {format ["%1_mrkMedicFrame",_x] setMarkerColorlocal "ColorOpfor"} else
				{
					if (_base getvariable ["MedicSup",0] > 100) then {format ["%1_mrkMedicFrame",_x] setMarkerColorlocal "ColorKhaki"} else {format ["%1_mrkMedicFrame",_x] setMarkerColorlocal "ColorGrey"};
				};
				if ((_base getvariable ["MedicSup",0] > 100)) then {(format ["%1_mrkMedic",_x]) setmarkertextlocal ""} else {(format ["%1_mrkMedic",_x]) setmarkertextlocal (format ["  %1 %2 ",(_base getvariable ["MedicSup",0]) max 0,"%",_base getvariable ["EvacWait",0]]);}; // | %3
			} else {
				//--- no medicpoint hide marker
				format ["%1_mrkMedic",_x] setMarkerAlphalocal 0;
				format ["%1_mrkMedicFrame",_x] setMarkerAlphalocal 0;
			};
			if (count _supportPoint > 0 && !(_x getvariable ["lxRF_Hostile",true])) then
			{
				format ["%1_mrkAmmo",_x] setMarkerAlphalocal 1;
				format ["%1_mrKAmmoFrame",_x] setMarkerAlphalocal 1;
				if ((_supportPoint#0) getvariable ["Ammo",0] < 15) then {format ["%1_mrKAmmoFrame",_x] setMarkerColorlocal "ColorOpfor"} else {format ["%1_mrKAmmoFrame",_x] setMarkerColorlocal "ColorGrey"};
				(format ["%1_mrkAmmo",_x]) setmarkertextlocal (format ["  %1",((_supportPoint#0) getvariable ["Ammo",0]) max 0]); //MISSING % (REMOVED)
			} else {
				//--- no artipoint hide markers
				format ["%1_mrkAmmo",_x] setMarkerAlphalocal 0;
				format ["%1_mrKAmmoFrame",_x] setMarkerAlphalocal 0;
			};
		} foreach lxRF_bases;

		{
			_adaBase = format ["lxRF_mrkADA_%1",_x];
			_adaBaseCount = format ["lxRF_mrkADACount_%1",_x];
			if (_x getvariable ["lxRF_Hostile",true]) then {_adaBaseCount setmarkertypelocal "Empty"} else
			{
				if (_x getvariable ["Garrison",0]< 10) then {_adaBaseCount setmarkertypelocal "group_1"} else {_adaBaseCount setmarkertypelocal "group_2"};
				if (_x getvariable ["Garrison",0]< 30) then {_x setvariable ["Report",true]};
				if (_x getvariable ["Garrison",0]> 30) then {_adaBaseCount setmarkertypelocal "group_3"};
				if (_x getvariable ["Garrison",0]> 40) then {_adaBaseCount setmarkertypelocal "group_4"};
				if (_x getvariable ["Garrison",0]> 90) then {_adaBaseCount setmarkertypelocal "group_5"};
				if (_x getvariable ["Garrison",0]> 150) then {_adaBaseCount setmarkertypelocal "group_6"};
				if (_x getvariable ["Garrison",0]> 300) then {_adaBaseCount setmarkertypelocal "group_7"};
				if (_x getvariable ["Garrison",0]> 500) then {_adaBaseCount setmarkertypelocal "group_8"};
			};

			if (_x getvariable ["lxRF_Hostile",true]) then {_adaBase setmarkertypelocal "Empty";} else //  _adaBase setmarkercolor "ColorOpfor" ;"o_unknown"
			{
				_adaBase setmarkercolorlocal "ColorKhaki";
				_adaBase setmarkertypelocal "b_hq"
				/*if (_x getvariable ["Supplies",0] < 30) then {_adaBase setmarkertype "b_inf"};
				if (_x getVariable ["Supplies",0] >= 30) then {_adaBase setmarkerType "b_motor_inf"};
				if (_x getVariable ["Supplies",0] >= 60) then {_adaBase setmarkerType "b_mech_inf"};*/
			};

			if (_x getvariable ["Report",false] && !(_x getVariable ["lxrf_hostile",true])) then
			{
				if (_x getvariable ["SITREPing",false]) exitwith {};
				//[_x] spawn fn_baseSITREP
				[_x] remoteexec ["fn_baseSITREP",lxRF_FriendlySide];
			};
		} foreach lxRF_bases;
		sleep 5;
	};
};

fn_baseSITREP =
{

	params ["_base"];
	_base setvariable ["SITREPing",true];
	//if !(_base getVariable ["SITREP",false]) exitwith {};
	_wtMarker = format ["%1_mrkWT",_base];
	_alpha = 0;
	_lower = true;

	while {(_base getvariable ["Report",true]) && !(_base getVariable ["SITREP",false]) && !(_base getvariable ["lxRF_Hostile",true]) } do
	{
		if (_lower) then {_alpha = _alpha + 0.01; if (_alpha >= 1) then {_lower = false}} else
		{
			_alpha = _alpha - 0.01;
			if (_alpha <= 0) then {_lower = true};
		};
		_wtMarker setMarkerAlphaLocal _alpha;
		sleep 0.01;
	};
	_base setvariable ["Report",false];
	_wtMarker setMarkerAlphaLocal 0;
};

fn_ranAnims =
{
	params ["_repairman"];
	_anims =
	[
		"HubBriefing_ext_Contact",
		"HubBriefing_lookAround1",
		"HubBriefing_lookAround2",
		"HubBriefing_loop",
		"HubBriefing_scratch",
		"HubBriefing_stretch",
		"HubBriefing_talkAround",
		"HubBriefing_think"
	];
	 [_repairman,selectrandom _anims] remoteExec ["switchmove", 0, false];

	while {alive _repairman} do
	{
		sleep (15 + random 10);
		if (alive _repairman) then
		{
			[_repairman,selectrandom _anims] remoteExec ["switchmove", 0, false];
		};
	};
};

fn_cheat =
{
	if !(hasInterface) exitwith {};
	disableMapIndicators [true, false, false, false];
	findDisplay 12 displayCtrl 51 ctrlAddEventHandler
	["Draw",
	{
		{
			_iconColor = [1,1,1,0.6];
			if (side group _x == lxRF_FriendlySide) then {_iconColor = [0.85,0.85,0,1] };
			_iconShape = getText (configfile >> "CfgVehicles" >> typeOf (vehicle _x) >> "icon");
			_iconSize = 24;

			_text = [configFile >> "CfgVehicles" >> typeOf vehicle _x] call BIS_fnc_displayName;//format ["%1",typeof (vehicle _x)];
			_this select 0 drawIcon
			[
				_iconShape,
				_iconColor,
				visiblePosition vehicle _x,
				_iconSize,
				_iconSize,
				getDir vehicle _x,
				_text,
				0,
				0.035,
				'PuristaBold',
				'right'
			]
		} forEach (allunits - [player]) select {alive _x};
	}];
};

fn_ac_notification =
{
	if !(hasInterface) exitwith {};
	//--- Example: ["REJECTED"] call fn_ac_notification; LOADOUT_SAVE REJECTED_DEFAULT
	params ["_reason"];

	switch (_reason) do
	{
		case "REJECTED":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_Rejected",localize "STR_LXRF_M_AC_Not_NoExp"],true, nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
			playsound "additemfailed";
		};

		case "REJ_DANGER":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_Rejected",localize "STR_LXRF_M_AC_Not_R2_DangerArea"], [getMousePosition select 0,getMousePosition select 1 , 1,1], nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
		};
		case "REAPER_CAS":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#BDB76C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_R2_Give_Orders",localize "STR_LXRF_M_AC_Not_R2_Sel_CAS"], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;
		};
		case "REAPER_ETA":
		{
			_arr =(missionNamespace getvariable ["Reaper2",[]]);
			_helo = _arr;
			[parseText format ["<t font='PuristaBold' size='1.6' color='#BDB76C' >%2</t><br />%1",format [localize "STR_LXRF_M_AC_Not_R2_ETA",(((_helo distance wpLoit)/1000)/2) toFixed 1],localize "STR_LXRF_M_AC_Not_R2_OrdersRecieved"], [getMousePosition select 0,getMousePosition select 1 , 1,1], nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
		};
		case "REAPER_LAND":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#BDB76C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_R2_Give_Orders",localize "STR_LXRF_M_AC_Not_R2_Sel_LZ"], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;
		};
		case "LOADOUT_SAVE":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#BDB76C' >%2</t><br />%1",gettext (configfile >> "CfgWeapons" >> currentweapon player >> "displayName"),localize "STR_LXRF_M_AC_Not_Loadout"], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;
		};
		case "REJECTED_ARTI":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_Rejected",localize "STR_LXRF_M_AC_Not_No_Arti"],true, nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
			playsound "additemfailed";
		};
		case "REJECTED_NO_AMMO":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_Rejected",toupper (localize "str_a3_no_ammo")],true, nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
			playsound "additemfailed";
		};
		case "NO_FAST_TRAVEL":
		{
			 [parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_Rejected",localize"STR_LXRF_M_AC_Not_No_FT"], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;
			playsound "additemfailed";
		};
		case "FAST_TRAVEL":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#BDB76C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_FT",localize "STR_LXRF_M_AC_Not_FT_Desc"], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;
		};

		case "REJECTED_FRIENDLY":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_Rejected",localize"STR_LXRF_M_AC_Not_FR_Area"], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;
			playsound "additemfailed";
		};

		case "REJECTED_DEFAULT":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t>",localize "STR_LXRF_M_AC_Not_Rejected"], true, nil, 7, 0.7, 0] spawn BIS_fnc_textTiles;
			playsound "additemfailed";
		};

		case "REJECTED_NOTASK":
		{
			[parseText format ["<t font='PuristaBold' size='1.6' color='#E13F1C' >%1</t><br />%2",localize "STR_LXRF_M_AC_Not_Rejected",localize "STR_A3_NO_TASK_ASSIGNED"],true, nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
			playsound "additemfailed";
		};//

		default
		{
			/* STATEMENT */
		};
	};
};


//----------------------------------------------------------------------------------
// EXTRACTION
//----------------------------------------------------------------------------------
fn_ReaperCAS =
{
	if !(hasInterface) exitwith {};
	_storedhelo = missionNamespace getVariable ["Reaper2",objnull];
	if (_storedhelo isEqualTo objnull) exitwith
	{
		//--- notification that helo does not exists
		systemchat localize "STR_LXRF_M_AC_Not_R2_Destroyed";
	};
	_helo = _storedhelo;
	_hCrew = crew _helo;

	//--- pilot dead - copilot taking over
	if (count (_hCrew select {alive _x}) == 1) then {(_hCrew select {alive _x})#0 action ["TakeVehicleControl", _helo];};
	//--- crew is dead
	if (count (_hCrew select {alive _x}) == 0) exitWith {};

	//--- HELO DAMAGED - mark it in map
	if !(canmove _helo) exitwith {[_helo,"FIX"] spawn fn_setLZMarker_RF; [(localize "STR_LXRF_M_AC_Not_R2_damaged")] remoteexec ["systemchat",lxRF_FriendlySide];};
	//--- HELO ALREADY TASKED
	if (_helo getVariable ["Extraction","READY"] == "CAS" && ismultiplayer) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["SRTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["MDTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	openmap true;
	['REAPER_CAS'] call fn_ac_notification;
	wpLoit = [0,0,0];
	onMapSingleClick
	{
		if ((lxRF_bases select {_x getVariable ["lxRF_Hostile",true] && !(_x getvariable ["lxRF_UnderAttack",false])})  findif {_x distance _pos < 700} != -1) exitwith //---  REAPER CANT BE SENT TO ENEMY AREA (EXCEPT UNDERATTACK BASES)
		{
			['REJ_DANGER'] call fn_ac_notification;
		};
		wpLoit = _pos;
		['REAPER_ETA'] call fn_ac_notification;
		if !(isnil "mrkLZ") then {deleteMarker "MarkerLZ"; mrkLZ = nil};
		[_pos,"WP"] spawn fn_setLZMarker_RF;
	};
	waituntil {!visibleMap};
	onMapSingleClick "";
	//[] spawn fn_baseCheck;
	["", true, nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
	if (wploit isEqualTo []) exitWith {};
	if (wploit isEqualTo [0,0,0]) exitWith {};
	_grpHeli = GROUP (_hCrew SELECT 0);
	if (count _hCrew  == 0) exitWith {};
	_heli = vehicle (leader _grpHeli);
	_heli engineOn true;
	_heli land "NONE";
	_grpHeli setBehaviour "AWARE";
	_grpHeli setCombatMode "RED";
	{_x setskill 1; _x setskill ["SpotDistance",1];_x setSkill ["aimingAccuracy", 1];} foreach units _grpHeli;
	_helo setvariable ["Extraction","CAS",true];
	//HELI_CLOSE_DOORS;
	[_helo, "close"] spawn fn_HeliDoors;
	//--- clear all current WPs
	while {(count (waypoints _grpHeli)) > 0} do
	{
		deleteWaypoint ((waypoints _grpHeli) select 0);
	};
	_wpRTB = _grpHeli addWaypoint [wpLoit,0];
	_wpRTB setwaypointtype "SAD";

	//--- NOTIFICATION WHO ORDERE CAS
	if (isMultiplayer) then {(format [localize "STR_LXRF_M_AC_Not_R2_playerRequest",name player]) remoteexec ["systemchat",lxRF_FriendlySide];};

	if (_helo getVariable ["Extraction","READY"] == "CAS") then
	{
		["150_R2_CAS"] remoteexec ["BIS_fnc_missionConversations",0];
	};
	waitUntil {_heli distance wpLoit < 300};
	_helo setvariable ["Extraction","READY",true];
};

fn_ReaperLand =
{
	if !(hasInterface) exitwith {};

	_storedhelo = missionNamespace getVariable ["Reaper2",objnull];
	if (_storedhelo isEqualTo objnull) exitwith
	{
		//--- notification that helo does not exists
		systemchat localize "STR_LXRF_M_AC_Not_R2_Destroyed";
	};
	_helo = _storedhelo;
	_hCrew = crew _helo;

	//--- pilot dead - copilot taking over - whole crew dead
	if (count (_hCrew select {alive _x}) == 1) then {(_hCrew select {alive _x})#0 action ["TakeVehicleControl", _helo];};
	if (count (_hCrew select {alive _x}) == 0) exitWith {};

	if !(alive _helo) exitwith {};
	if !(canmove _helo) exitwith {[_helo,"FIX"] spawn fn_setLZMarker_RF;[localize "STR_LXRF_M_AC_Not_R2_damaged"] remoteexec ["systemchat",west]};

	if (_helo getVariable ["Extraction","READY"] == "LAND" && isMultiplayer) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",west];};
	if (_helo getvariable ["SRTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["MDTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	openmap true;
	['REAPER_LAND'] call fn_ac_notification;
	wpLoit = [0,0,0];
	onMapSingleClick
	{
		if ((lxRF_bases select {_x getVariable ["lxRF_Hostile",true] && !(_x getvariable ["lxRF_UnderAttack",false])})  findif {_x distance _pos < 700} != -1) exitwith
		{
		   ['REJ_DANGER'] call fn_ac_notification;
		};
		wpLoit = _pos;
		['REAPER_ETA'] call fn_ac_notification;
		if !(isnil "mrkLZ") then {deleteMarker "MarkerLZ"; mrkLZ = nil};
		[_pos,"LZ"] spawn fn_setLZMarker_RF;
	};
	waituntil {!visibleMap};
	onMapSingleClick "";
	//[] spawn fn_baseCheck;
	["", true, nil, 5, 0.7, 0] spawn BIS_fnc_textTiles;
	if (wploit isEqualTo []) exitWith {};
	if (wploit isEqualTo [0,0,0]) exitWith {};
	if (wpLoit distance LxRF_Reaper2_H < 300) exitwith {[] spawn fn_ReaperRTB};
	_grpHeli = GROUP (CREW _helo SELECT 0);
	if (count crew _helo  == 0) exitWith {};
	_grpHeli setBehaviour "CARELESS";
	_grpHeli setCombatMode "WHITE";
	//HELI_CLOSE_DOORS;
	[_helo, "close"] spawn fn_HeliDoors;
	_helo engineOn true;
	_helo setvariable ["Extraction","LAND",true];
	_dynamicAirport1 = "Land_HelipadEmpty_F" createVehicle [0,0,0];
	_dynamicAirport1 setpos wpLoit;
	//--- clear all current WPs
	_helo land "NONE";
	[_helo,"NONE"] remoteExec ["land", 0, TRUE];
	while {(count (waypoints _grpHeli)) > 0} do
	{
		deleteWaypoint ((waypoints _grpHeli) select 0);
	};
	_wpRTB = _grpHeli addWaypoint [wpLoit,0];
	if (isMultiplayer) then {(format [localize "STR_LXRF_M_AC_Not_R2_playerRequest",name player]) remoteExec ["systemchat",west];};
	if (_helo getVariable ["Extraction","READY"] == "LAND") then
	{
		 ["150_R2_LAND"] remoteexec ["BIS_fnc_missionConversations",0];
	};
	waitUntil {_helo distance _dynamicAirport1 < 300 && unitready _helo};//|| (lxWS_extHelo getvariable ["Extraction","LAND"] == "RTB")
	sleep 1;
	_helo land "GET IN";
	[_helo,"GET IN"] remoteExec ["LAND", 0, TRUE];
	_helo landat _dynamicAirport1;
	["155_R2_LZ"] remoteexec ["BIS_fnc_missionConversations",0];
	waitUntil {getposatl _helo select 2 < 10};
	//HELI_OPEN_DOORS;
	[_helo, "open"] spawn fn_HeliDoors;
	_helo setvariable ["Extraction","READY",true];
	waituntil {_helo distance _dynamicAirport1 > 500};
	deleteVehicle _dynamicAirport1;
};

fn_ReaperRTB =
{
	if !(hasInterface) exitwith {};

	_storedhelo = missionNamespace getVariable ["Reaper2",objnull];
	if (_storedhelo isEqualTo objnull) exitwith
	{
		//--- notification that helo does not exists
		systemchat localize "STR_LXRF_M_AC_Not_R2_Destroyed";
	};

	_helo = _storedhelo;
	_hCrew = crew _helo;

	if (_helo getVariable ["Extraction","READY"] == "MEDEVAC" && isMultiplayer) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getVariable ["Extraction","READY"] == "SUPPLYRUN" && isMultiplayer) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["SRTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["MDTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};

	if (count (_hCrew select {alive _x}) == 1) then {(_hCrew select {alive _x})#0 action ["TakeVehicleControl", _helo];};
	if (count (_hCrew select {alive _x}) == 0) exitWith {};
	_grpHeli = GROUP (_hCrew SELECT 0);

	if (((call bis_fnc_listplayers) findif  {_x in (units _grpHeli)}) != -1) then
	{
		_grpHeli = createGroup lxRF_FriendlySide;
		_hCrew joinSilent _grpHeli;
	};

	if (count _hCrew  == 0) exitWith {};
	_grpHeli setBehaviour "CARELESS";
	_grpHeli setCombatMode "GREEN";

	if (_helo distance LxRF_Reaper2_H < 100) exitwith {};
	if !(isnil "mrkLZ") then {deleteMarker "MarkerLZ"; mrkLZ = nil};
	_helo setvariable ["Extraction","RTB",true];
	//LxRF_Reaper2_H setpos getmarkerpos "lxWS_HeloDrop_mrk";
	_helo land "NONE";
	[_helo,"NONE"] remoteExec ["land", 0, TRUE];
	//HELI_CLOSE_DOORS;
	[_helo, "close"] spawn fn_HeliDoors;
	//--- clear all current WPs
	while {(count (waypoints _grpHeli)) > 0} do
	{
		deleteWaypoint ((waypoints _grpHeli) select 0);
	};
	_wpRTB = _grpHeli addWaypoint [getpos LxRF_Reaper2_H,0];
	if (isMultiplayer) then {(format [localize "STR_LXRF_M_AC_Not_R2_RTB",name player]) remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getVariable ["Extraction","READY"] == "RTB") then
	{
		["160_R2_RTB"] remoteexec ["BIS_fnc_missionConversations",0];
	};
	waitUntil {_helo distance LxRF_Reaper2_H < 300 && unitready _helo};
	sleep 1;
	_helo land "LAND";
	[_helo,"LAND"] remoteExec ["land", 0, TRUE];

	waitUntil {getposatl _helo select 2 < 5 }; //vehicle lxws_extpilota
	//HELI_OPEN_DOORS;
	[_helo, "open"] spawn fn_HeliDoors;
	_helo setvariable ["Extraction","READY",true];
	_helo engineOn false;
	_helo setfuel 1;
	_helo setdamage 0;
	_helo setVehicleAmmo 1;
};

fn_ReaperSupplyRun =
{
	//if !(hasInterface) exitwith {};
	if ((missionnamespace getVariable ["lxRF_cursupplies",0]) == 0) exitwith { ['REJECTED_NOTASK'] call fn_ac_notification};
	if (count lxRF_curSup == 0) exitwith {['REJECTED_NOTASK'] call fn_ac_notification};

	_storedhelo = missionNamespace getVariable ["Reaper2",objnull];
	if (_storedhelo isEqualTo objnull) exitwith
	{
		//--- notification that helo does not exists
		systemchat localize "STR_LXRF_M_AC_Not_R2_Destroyed";
	};

	_helo = _storedhelo;
	_hCrew = crew _helo;
	//--- HELO ALREADY TASKED
	if (_helo getVariable ["Extraction","READY"] == "CAS" && ismultiplayer) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getVariable ["Extraction","READY"] == "SUPPLYRUN") exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getVariable ["Extraction","READY"] == "MEDEVAC") exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["SRTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["MDTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};

	//_helo land "NONE";
	//[_helo,"NONE"] remoteExec ["land", 0, TRUE];

	if (count (_hCrew select {alive _x}) == 1) then {(_hCrew select {alive _x})#0 action ["TakeVehicleControl", _helo];};
	if (count (_hCrew select {alive _x}) == 0) exitWith {};
	_grpHeli = GROUP (_hCrew SELECT 0);
	if (count _hCrew  == 0) exitWith {};

	_grpHeli setBehaviour "CARELESS";
	_grpHeli setCombatMode "GREEN";

	//-- choose available box
	_box = selectRandom lxRF_curSup;

	while {(count (waypoints _grpHeli)) > 0} do
	{
		deleteWaypoint ((waypoints _grpHeli) select 0);
	};

	["150_R2_LAND"] remoteexec ["BIS_fnc_missionConversations",0];

	_wpRTB = _grpHeli addWaypoint [getposatl _box,0];

	[_helo,_grpHeli,_box] execFSM "nm1_SupTransport.fsm";
};
fn_ReaperMEDEVAC =
{
	if !(hasInterface) exitwith {};

	_allmedevacPoints = ((lxRF_PickUpPoints select {_x  getvariable ["lazaret",false]}));
	_EvacWaiting = _allmedevacPoints select {!(_x getvariable ["Transport",grpnull] isequalto grpnull)};
	if (count _EvacWaiting == 0 ) exitwith { ['REJECTED_NOTASK'] call fn_ac_notification};

	_storedhelo = missionNamespace getVariable ["Reaper2",objnull];
	if (_storedhelo isEqualTo objnull) exitwith
	{
		//--- notification that helo does not exists
		systemchat localize "STR_LXRF_M_AC_Not_R2_Destroyed";
	};

	_helo = _storedhelo;
	_hCrew = crew _helo;

	if ((_helo getVariable ["Extraction","READY"] == "CAS" || _helo getVariable ["Extraction","READY"] == "SUPPLYRUN") && ismultiplayer) exitwith
	{
		[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];
	};
	if (_helo getvariable ["MDTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["SRTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};

	if (count (_hCrew select {alive _x}) == 1) then {(_hCrew select {alive _x})#0 action ["TakeVehicleControl", _helo];};
	if (count (_hCrew select {alive _x}) == 0) exitWith {};
	_grpHeli = GROUP (_hCrew SELECT 0);
	if (count _hCrew  == 0) exitWith {};

	_grpHeli setBehaviour "CARELESS";
	_grpHeli setCombatMode "GREEN";

	_medevacPoint = selectrandom _allmedevacPoints;
	//_medevac (lxRF_PickUpPoints select {_x  getvariable ["lazaret",false]});


	while {(count (waypoints _grpHeli)) > 0} do
	{
		deleteWaypoint ((waypoints _grpHeli) select 0);
	};

	["150_R2_LAND"] remoteexec ["BIS_fnc_missionConversations",0];

	_wpRTB = _grpHeli addWaypoint [getposatl _medevacPoint,0];

	[_helo,_grpHeli,_medevacPoint] execFSM "nm1_medevac.fsm";
};

fn_ReaperFollow =
{
	if !(hasInterface) exitwith {};
	if !(isnil "lxRF_RTB") exitwith {};
	_requestor = player;

	_storedhelo = missionNamespace getVariable ["Reaper2",objnull];
	if (_storedhelo isEqualTo objnull) exitwith
	{
		//--- notification that helo does not exists
		systemchat localize "STR_LXRF_M_AC_Not_R2_Destroyed";
	};
	_helo = _storedhelo;
	_hCrew = crew _helo;
	if (count _hCrew  == 0) exitWith {};
	_grpHeli = GROUP (_hCrew SELECT 0);

	if (_helo getvariable ["MDTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};
	if (_helo getvariable ["SRTR",false]) exitwith {[localize "STR_LXRF_M_AC_Not_R2_tasked"] remoteexec ["systemchat",lxRF_FriendlySide];};

	_helo setvariable ["Extraction","FOLLOW",true];

	["165_R2_FOLLOW"] spawn BIS_fnc_missionConversations;

	_helo land "NONE";
	[_helo,"NONE"] remoteExec ["land", 0, TRUE];

	while {(count (waypoints _grpHeli)) > 0} do
	{
		deleteWaypoint ((waypoints _grpHeli) select 0);
	};

	_hCrew joinsilent _requestor;

	{
		_x setskill 1;
		_x setSkill ["aimingAccuracy", 1];
		_x setSkill ["spotDistance", 1];
	} foreach _hCrew;

	_time = time + 600;
	/*  REASONS WHY FOLLOWER(UAV OR REAPER-2 IS RTB)
		- Time limit is up
		- Requestor is dead
		- Follower is dead - terminates script
		- All players are requested to RTB
		- player requested CAS
	*/
	waituntil
	{
		sleep 2;
		time > _time
		||
		!alive _requestor
		||
		!alive _helo
		||
		!(isnil "lxRF_RTB")
		||
		_helo getVariable ["Extraction",""] == "RTB"
		||
		_helo getvariable ["Extraction",""] == "LAND"
		||
		_helo getvariable ["Extraction",""] == "CAS"
	};

	if !(alive _helo) exitwith {};
	if
	(
		alive _requestor
		&&
		_helo getVariable ["Extraction",""] == "FOLLOW"
	) then {["170_R2_SPLIT"] spawn BIS_fnc_missionConversations;};

	_hCrew joinsilent Grpnull;
	_WP = (group (_hCrew select 0)) addWaypoint [getpos lxRF_FOB,0];

	waituntil {_helo distance lxRF_FOB < 300 || !alive _helo};
	if !(alive _helo) exitwith {};
	_helo land "LAND";
	[_helo,"LAND"] remoteExec ["land", 0, TRUE];
	_helo setvariable ['isWaiting',true,true];
};

fn_setLZMarker_RF =
{
	params ["_loc","_type"];
	mrkLZ = createMarker ["MarkerLZ", _loc];
	_icon = "";
	_text = "";
	switch (_type) do
	{
		case "LZ":
		{
			_icon = "hd_pickup";
			_text = localize "STR_LXRF_M_AC_mrk_R2_LZ";
		};
		case "WP":
		{
			_icon = "mil_marker";
			_text = localize "STR_LXRF_M_AC_mrk_R2_CAS";
		};
		case "FIX":
		{
			_icon = "hd_warning";
			_text = localize "STR_LXRF_M_AC_mrk_R2_Crash";
		};
		default
		{
			/* STATEMENT */
		};
	};
	mrkLZ setMarkerType _icon;
	mrkLZ setMarkerText _text;
	publicVariable "mrkLZ";
	_timer = time + 240;
	waitUntil {time > _timer || !(alive (missionnamespace getvariable ["Reaper2",objNull]))};
	if !(isnil "mrkLZ") then {deleteMarker "MarkerLZ"; mrkLZ = nil};
};
//----------------------------------------------------------------------------------
// SAVE LOADOUT
//----------------------------------------------------------------------------------
fn_saveLoadOut =
{
	if !(hasInterface) exitwith {};
	while {sleep 5;true} do
	{
		waituntil {sleep 1; count (lxrf_FOBs select {_x distance player > 300}) == count lxrf_FOBs};
		if (isMultiplayer) then
		{
			_loadout = getUnitLoadout player;
			player setVariable ["lxRF_Loadout",_loadout];
			["LOADOUT_SAVE"] call fn_ac_notification;
		};
		player setvariable ["lxrf_bussy",false];

		waituntil {sleep 1; (lxrf_FOBs findif {_x distance player < 300}) != -1};
	};
};

fn_FOBSetUp =
{
	if (fog > 0.3) then {280 setfog 0;300 setOvercast 0};

	{
		_soldier = _x;
		//--- find players closest fob
		_fob = (lxrf_FOBs select {_soldier distance _x  < 500}) select 0;
		_fob3D_layer =  (getMissionLayerEntities (format ["StartPos_%1",_fob])) select 0;
		_soldier setposatl getposatl (_fob3D_layer select _foreachindex);
		_soldier setdir getdir (_fob3D_layer select _foreachindex);
		_ran = selectrandom ["SitDown","Stand","RELAX"];
		[_soldier,_ran] remoteExec ["playAction", 0, false];

		if (_fob == lxRF_Carrier)  then {_fob = lxRF_FOB};
		_FTLogic = (synchronizedobjects _fob) select {_x getVariable ["FT",false]};
		if (count _FTLogic > 0) then
		{
			_FTLogic =  _FTLogic select 0;
		} else {_FTLogic = lxRF_FOB};

		if (count (units group _soldier) > 1) then
		{
			{
				_ai = _x;
				if (_ai distance _FTLogic < 300) exitwith {};
				_newPos = _FTLogic getrelpos [random 7,random 360]; //TODO: Change FT to closest
				_ai setpos _newpos;
			} foreach (((units group _soldier)) - [_soldier]);
		};
	} foreach (call bis_fnc_listPlayers);

	//--- Heal all players
	{_x setdamage 0;_x action ["nvGogglesOff", _x];} foreach (call bis_fnc_listPlayers); //_x unassignItem hmd _x

	if (!isMultiplayer) then
	{
		{
			_x setBehaviour "AWARE";
			_x setdamage 0;
			_x setunitpos "AUTO"
		} foreach units group ((call bis_fnc_listPlayers) select 0);
	};

	if !(missionNamespace getvariable ["lxRF_Falcon",objnull] isEqualTo objnull) then
	{
		_helo = missionNamespace getvariable ["lxRF_Falcon",objnull];
		[_helo] spawn fn_returnVehToFOB;
	};

	if !(missionNamespace getvariable ["Reaper2",objnull] isEqualTo objnull) then
	{
		_helo = missionNamespace getvariable ["Reaper2",objnull];
		[_helo] spawn fn_returnVehToFOB;
	};

	//--- turn off engine to all vehicles at FOB
	_veh = vehicles select {_x distance lxrf_fob < 300};
	{_x engineon false} foreach _veh;

	//--- delete dead bodies
	{deletevehicle _x} foreach allDead;
};

fn_dayClearance =
{
	_playersAI = [];
	{
		_subordinates = (units group _x);
		_playersAI append _subordinates;
	} foreach (call bis_fnc_listplayers);

	_FOBUnits = [];
	for "_i" from 0 to ((count lxrf_FOBs)-1) do
	{
		_unitsAtFOB = allunits select {_x distance (lxrf_FOBs select _i) < 500};
		_FOBUnits append _unitsAtFOB;
	};

	_uavCrew = [];
	{
		if ((vehicle _x) getvariable ["rqVEH",false]) then {_uavCrew append [_x]};
	} foreach allunits;

	_unitsToDelete = allunits - _playersAI - _FOBUnits - _uavCrew;
	{deletevehicle _x} foreach _unitsToDelete;

	//--- delete all vehicles but FOBs
	_playerVehs = vehicles select {(_x getvariable ["rqVEH",false]) && alive _x && canmove _x};
	_LapTops = (allMissionObjects "all") select {_x iskindof "Land_MultiScreenComputer_01_olive_F"};
	_FOBVehicles = [];
	for "_i" from 0 to ((count lxrf_FOBs)-1) do
	{
		_vehcsAtFOB = vehicles select {_x distance (lxrf_FOBs select _i) < 500};
		_FOBVehicles append _vehcsAtFOB;
	};
	//--- store laptops as FOB vehicle to prevent deletion
	_FOBVehicles append _LapTops;

	_vehToDelete = (vehicles - _playerVehs - _FOBVehicles - [missionNamespace getvariable ["lxRF_Falcon",objnull]] - [missionNamespace getvariable ["Reaper2",objnull]]);
	{deletevehicle _x} foreach _vehToDelete;

	_vehClasses = [];
	{
		_type = typeOf _x;
		_vehClasses append [_type];
	} foreach _playerVehs;

	missionnamespace setvariable ["lxRF_Vehs",_vehClasses,true];
};

fn_returnVehToFOB =
{
	params ["_helo"];

	_helo setVelocity [0,0,0];
	_helo setDammage 0;
	_helo allowdamage false;
	_helo engineOn false;
	_vehInit = _helo getvariable ["Init",[]];
	_pos =  _vehInit select 0;

	_helo action ["LandGear", _helo];

	_obj = nearestObjects [_pos, ["Car", "Tank","Air"], 20];
	if (count _obj > 0) then
	{
		if ((count _obj) == 1 && (_obj select 0 == _helo)) exitwith {};
		_pos = [(_obj select 0), 10, 100, 20, 0, 0.4, 0] call BIS_fnc_findSafePos;
	};

	_dir =  _vehInit select 1;
	_helo setpos _pos;
	_helo setdir _dir;
	_helo setVehicleAmmo 1;
	_helo setFuel 1;

	deleteVehicleCrew _helo;
	_helo engineOn false;
	sleep 5;
	_grp = createVehicleCrew _helo;
	_helo allowdamage true;
	[_grp] spawn fn_groupOrbat;
};

fn_createQRF_FTP =
{
	params ["_centerLogic"];
	_QRFPos = (synchronizedobjects _centerLogic) select {(_x getvariable ["QRF",false])};
	if (count _QRFPos > 0) then {lxRF_FT_Arr append _QRFPos; publicVariable "lxRF_FT_Arr"};
	_QRFPos
};

fn_brWeaps =
{
	if !(hasInterface) exitWith {};
	params ["_finalText","_nextDayDate"];
	private _createdRecord = player createDiaryRecord ["Daily_Report",[localize "STR_LXRF_M_AC_DiaryDelivery", format [localize "STR_LXRF_M_AC_DiaryDeliveryList",_finalText,"<br/>",_nextDayDate#2,_nextDayDate#1]]];
};

fn_calCurDay =
{
	_curDay = date;
	private _startTime = [] + lxRF_StartTime ;
	_startTime set [3,0] ;
	_startTime set [4,0] ;
	_result = [_startTime, _curDay, "d"] call BIS_fnc_calculateDateTime;
	_lxRF_CurDay = floor (_result max 0);

	_lxRF_CurDay
};

fn_BrStats =
{
	if !(hasInterface) exitWith {};
	if !(isnil "lxRF_DR") then {player removeDiaryRecord ["Daily_Report", lxRF_DR];};

	/*_curDay = date;
	private _startTime = [] + lxRF_StartTime ;
	_startTime set [3,0] ;
	_startTime set [4,0] ;
	_result = [_startTime, _curDay, "d"] call BIS_fnc_calculateDateTime;
	_lxRF_CurDay = floor (_result max 0);*/
	_lxRF_CurDay = [] call fn_calCurDay;

#define TEXT_SEPARATOR        ": "
#define TEXT_STYLE_LIGHT      TEXT_SEPARATOR + (format ["<font font='PuristaLight' size='15' color='#BDB76C'>%1</font>"
#define TEXT_VARIABLE(var)    (missionNamespace getvariable [var,0])]) + "<br/>"

	_statisticsText =  "<br/>" + "<br/>"
	+ localize "STR_LXRF_AC_Stats_CurDay" + TEXT_SEPARATOR
	+  (format ["<font size='15' color='#BDB76C'>%1</font>",_lxRF_CurDay]) + "<br/>"
	+ localize "STR_LXRF_AC_Stats_Bases" + TEXT_SEPARATOR
	+  (format ["<font size='15' color='#BDB76C'>%1%2</font>",floor (((count (lxrf_bases select {!(_x getvariable ["lxrf_Hostile",true])}))*100)/count lxrf_bases),"%",count (lxrf_bases select {!(_x getvariable ["lxrf_Hostile",true])}),count lxrf_bases])
	+ "<br/><br/>"
	+ localize "STR_LXRF_AC_Stats_EKills" + TEXT_SEPARATOR
	+  (format ["<font size='15' color='#BDB76C'>%1</font>",TEXT_VARIABLE("lxRF_DeadEn") //_enDead]) + "<br/>"

	+ localize "STR_LXRF_AC_Stats_AllyDeaths" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("lxRF_DeadFr")
	+ localize "STR_LXRF_AC_Stats_CivDeaths" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("lxRF_DeadC")
	+ localize "STR_LXRF_AC_Stats_Respawns" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("lxrf_RESP")
	+ localize "STR_LXRF_AC_Stats_SolRecover" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("wndR")
	+ localize "STR_LXRF_AC_Stats_MED_R" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("wndH")
	+ localize "STR_LXRF_AC_Stats_MED_D" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("medD")
	+ "<br/>"
	+ localize "STR_LXRF_AC_Stats_SolTR" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("trSOL")
	+ localize "STR_LXRF_AC_Stats_SupDel" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("bxDlv")
	+ localize "STR_LXRF_AC_Stats_SupDest" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("bxDst")
	+ localize "STR_LXRF_AC_Stats_ArtAmmo" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("bxART")
	+ localize "STR_LXRF_AC_Stats_MedsDel" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("bxMED")
	+ "<br/>"
	+ localize "STR_LXRF_AC_Stats_TskCompleted" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("tskD")
	+ localize "STR_LXRF_AC_Stats_TskFailed" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("tskF")
	+ "<br/>"
	+ localize "STR_LXRF_AC_Stats_SolRecruit" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("rcSOL")
	+ localize "STR_LXRF_AC_Stats_VehReq" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("rqVEH")
	+ localize "STR_LXRF_AC_Stats_SupReq" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("reqbx")
	+ localize "STR_LXRF_AC_Stats_VehLost" + TEXT_STYLE_LIGHT,TEXT_VARIABLE("lostVeh");

	lxRF_DR = player createDiaryRecord ["Daily_Report",[localize "STR_LXRF_M_AC_DiaryCow",_statisticsText]];
};

["Init",[true,false]] call lxRF_fnc_mapContextMenu;    // init the system
[missionNamespace,"lxRF_fnc_mapContextMenu_beforeCall",{
	params ["_map","_mPos"];
	// call things upon the context menu event is happening
	private _pos = _map ctrlMapScreenToWorld _mPos ;
	private _location = lxRF_bases findif {_x distance _pos < 500 && !(_x getvariable ["lxrf_hostile",true])};
	if (_location == -1) exitWith {
		// make it blank so it won't generate any menu
		lxRF_fnc_mapContextMenu_menu = [] ;
	} ;
	playSound (selectRandom ["TacticalPing2","TacticalPing3","TacticalPing4"]);
	_location = lxRF_bases select _location ;

	private _orbatIcon = call {
		private _supplies = _location getvariable ["Supplies",0] ;
		if (_location getvariable ["lxRF_Hostile",true]) then {
			if (_supplies <60) then {"\A3\ui_f\data\map\markers\nato\o_inf.paa"};
			if (_supplies <30) then {"\A3\ui_f\data\map\markers\nato\o_motor_inf.paa"};
			if (_supplies >=60) then {"\A3\ui_f\data\map\markers\nato\o_mech_inf.paa"};
		} else {
			if (_supplies <60) then {"\A3\ui_f\data\map\markers\nato\b_motor_inf.paa"};
			if (_supplies <=30) then {"\A3\ui_f\data\map\markers\nato\b_inf.paa"};
			if (_supplies >=60) then {"\A3\ui_f\data\map\markers\nato\b_mech_inf.paa"};
		} ;
	} ;

	_location setvariable ["Report",false];
	_location setvariable ["SITREP",true];
	(format ["%1_mrkWT",_location]) setMarkerAlphalocal 0;

	private _name = call {
		private _return = "" ;
		_return = (text nearestLocation [getPos _location,["NameCityCapital","NameCity","NameVillage"],500]) ;
		if (_return == "") exitWith {(text nearestLocation [getPos _location,"NameVillage"])} ;
		_return
	} ;

	// declaring the menu
	lxRF_fnc_mapContextMenu_menu = [
		[toUpperANSI _name,{},_orbatIcon],
		[],
		call {  // _morale
			private _morale = _location getVariable ["Morale",0] ;
			private _text = "" ;
			private _color = [] ;

			call {
				if (_morale < 25) then {
					_text = localize "STR_LXRF_M_AC_Morale_Broken" ;
					_color = [0.45,0,0,1] ;
				};
				if (_morale >= 25) then {
					_text = localize "STR_LXRF_M_AC_Morale_Low" ;
					_color = [0.25,0,0,1]};
				if (_morale > 45) then {
					_text = localize "STR_LXRF_M_AC_Morale_Decent" ;
					_color = [0,0,0,1]};
				if (_morale > 75) then {
					_text = localize "STR_LXRF_M_AC_Morale_Good" ;
					_color = [0,0,0,1]};
				if (_morale > 100) then {
					_text = localize "STR_LXRF_M_AC_Morale_High" ;
					_color = [0,0,0,1]
				};
			} ;
			[
				format ["%1: %2",localize "STR_LXRF_M_AC_Atb_Morale",_text],
				{},"\a3\ui_f\data\igui\cfg\simpletasks\types\talk_ca.paa",localize "STR_LXRF_M_AC_Atb_MoraleToolTip",true,
				_color
			]
		},
		call {  // garrison
			private _garrison = _location getVariable ["Garrison",0] ;
			private _color = call {
				if (_garrison < 10) exitwith {[0.4,0,0,1]};
				if (_garrison < 20 && _garrison >= 10) exitwith {[0.3,0,0,1]};
				if (_garrison < 30 && _garrison >= 20) exitwith {[0.2,0,0,1]};
			} ;
			[
				format ["%1: %2",localize "STR_LXRF_M_AC_Atb_Garrison",_garrison],
				{},"\a3\ui_f\data\igui\cfg\simpletasks\types\meet_ca.paa",localize "STR_LXRF_M_AC_Atb_GarrisonToolTip",true,
				_color
			]
		},
		call {  // deployed
			private _deployed = (_location getVariable ["lxRF_UnderAttack",false] || _location getVariable ["lxRF_Attacking",false]) ;
			private _number = (if (_location getVariable ["lxRF_UnderAttack",false]) then {
				// defend
				count ((_location getvariable ["Defenders",[]]) select {alive _x});
			} else {
				// attack
				count ((_location getvariable ["attackers_out",[]]) select {alive _x});
			}) ;
			[
				format ["%1: %2",localize "STR_LXRF_M_AC_Atb_InAction",_number],
				{},"\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa",localize "STR_LXRF_M_AC_Atb_DeployedToolTip",
				_deployed
			]
		},
		call {  // supplies
			private _supplies = _location getVariable ["Supplies",0] ;
			private _color = call {
				if (_supplies > 100) exitWith {[0,0,0,1]} ;
				if (_supplies > 60) exitWith {[0.25,0,0,1]} ;
				if (_supplies <= 60) exitWith {[0.45,0,0,1]} ;
				if (_supplies <= 30) exitWith {[0.65,0,0,1]} ;
			} ;
			[
				format ["%1: %2%3",localize "STR_LXRF_M_AC_Atb_Supplies",(floor (((_supplies max 0)*100)/300)) min 100,"%"],
				{},"\a3\ui_f\data\igui\cfg\simpletasks\types\box_ca.paa",localize "STR_LXRF_M_AC_Atb_SuppliesToolTip",true,
				_color
			]
		},
		[],
		call {//--- MEDICAL SUPPLIES
			private _medSupplies = (_location getvariable ["MedicSup",0]) max 0 ;
			private _color = [0,0,0,1];
			if (_medSupplies <= 30) then {_color = [0.25,0,0,1]};
			if (_medSupplies <= 20) then {_color =[0.45,0,0,1]};
			if (_medSupplies <= 10) then {_color =[0.65,0,0,1]};
			if (_medSupplies > 40) then {_color = [0,0,0,1]};
			private _healingWoundedCost = 10;
			[
				format ["%1: %2%3",localize "STR_LXRF_M_AC_Atb_Supplies",_medSupplies,"%"],
				{},"\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa",format [localize "STR_LXRF_M_AC_Atb_MedSuppliesToolTip",_healingWoundedCost,"%"],true,
				_color
			]
		},
		call {// wounded
			private _wounded = _location getvariable ["Wounded",0];
			private _color = [0,0,0,1];
			private _bool = true ;
			call {
				if (_wounded == 0) exitWith {_bool = false; _color = [0,0,0,1];};
				if (_wounded < 4) exitWith {_color = [0,0,0,1];};
				if (_wounded > 4 && _wounded < 10) exitWith {_color = [0.45,0,0,1];};
				if (_wounded > 10) exitWith {_color = [0.65,0,0,1];};
			} ;
			[
				format ["%1: %2",localize "STR_LXRF_M_AC_Atb_Wounded",_wounded],
				{},"lxrf\data_rf\img\ui\attributes\wounded_ca.paa",localize "STR_LXRF_M_AC_Atb_WoundedToolTip",_bool,_color // //a3\ui_f\data\igui\cfg\holdactions\holdaction_revivemedic_ca.paa
			]
		},
		call {
			private _medevac = _location getvariable ["EvacWait",0] > 0;
			[
				format ["%1: %2",localize "STR_LXRF_M_AC_TaskTitle_MEDEVAC",_location getvariable ["EvacWait",0]],
				{},"lxrf\data_rf\img\ui\attributes\medevac_ca.paa",localize "STR_LXRF_M_AC_Atb_MedevacToolTip",_medevac // //a3\ui_f\data\igui\cfg\actions\bandage_ca.paa
			]
		},
		[]
	] ;
}] call BIS_fnc_addScriptedEventHandler;

fn_outro =
{
	lxrf_Outro = TRUE;
	PublicVariable "lxrf_Outro";
	[] execVM "scene_ending.sqf";
};

fn_ambFight =
{
	/*
		_loc - array of ambient artilery area
		_defBase - logic object where attack is happening (main base)
	*/
	params ["_loc","_defBase"];
	waitUntil {sleep 5; (call BIS_fnc_listPlayers) findif {_x distance _defbase < 700} != -1};

	while {_defBase getVariable ["lxRF_UnderAttack",false]} do
	{
		[getpos (selectrandom _loc), "Sh_82mm_AMOS", 300, 3, (3 + (random 4)), {false}, 20, 250, 150] spawn BIS_fnc_fireSupportVirtual;
		[getpos (selectrandom _loc), "Sh_82mm_AMOS", 300, 3, (4 + (random 4)), {false}, 20, 250, 150] spawn BIS_fnc_fireSupportVirtual;
		[getpos (selectrandom _loc), "Sh_82mm_AMOS", 300, 4, (2 + (random 7)), {false}, 20, 250, 150] spawn BIS_fnc_fireSupportVirtual;
		sleep 120;
	};
};

fn_add3DHint =
{
	if !(hasInterface) exitwith {};
	params ["_object","_distance","_height","_title"]; //,"_subtitle"
	switch (_title) do
	{
		case "Rec":
		{
			_title = localize "STR_LXRF_M_AC_3DH_Rec";
			_object setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Rec_Subtitle"];
		};

		case "Veh":
		{
			_title = localize "STR_LXRF_M_AC_3DH_Veh";
			_object setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Veh_Subtitle"];
		};

		case "Va":
		{
			_title = localize "STR_LXRF_M_AC_3DH_VA";
			_object setvariable ["text2",format [localize "STR_LXRF_M_AC_3DH_Cost",lxRF_VAunlock]];
		};

		case "Heal":
		{
			_title = localize "STR_LXRF_M_AC_3DH_Heal";
			_object setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Heal_Subtitle"];
		};

		case "Service":
		{
			_title = localize "STR_LXRF_M_AC_3DH_Service";
			_object setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Service_Subtitle"];
		};

		case "FT":
		{
			_title = localize "STR_LXRF_M_AC_3DH_FastTravel";
			_object setvariable ["text2",format [localize "STR_LXRF_M_AC_3DH_Cost",lxRF_FT_Cost]];
		};
		case "UCAV":
		{
			_title = localize "STR_LXRF_M_AC_3DH_Falcon";
			_object setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Falcon_Subtitle"];
		};
		case "R2":
		{
			_title = toupper (localize "STR_LXRF_M_AC_3DH_Reaper2");
			_object setvariable ["text2", localize "STR_LXRF_M_AC_3DH_Reaper_Subtitle"];
		};
		default {};
	};
	(missionNamespace getVariable ["RF_3DHints", []]) pushBack [_object,_distance,_height,_title]; //,_subtitle
};

fn_rmv3DHint =
{
	params ["_object"];
	_index = (missionNamespace getVariable ["RF_3DHints", []]) findif  {_x select 0 == _object};
    (missionNamespace getVariable ["RF_3DHints", []]) deleteAt _index;
};

fn_mrkFOB_N =
{
	params ["_fob","_mrk"];
	_location = "";
	_namen = _fob getvariable ["Name","FOB"];
	switch _namen do
	{
		case "A":
		{
			_location = localize "STR_LXRF_M_AC_mrk_FOB_A";
		};

		case "B":
		{
			_location = localize "STR_LXRF_M_AC_mrk_FOB_B";
		};

		case "C":
		{
			_location = localize "STR_LXRF_M_AC_mrk_FOB_C";
		};
		case "D":
		{
			_location = localize "STR_LXRF_M_AC_mrk_FOB_D";
		};

		default
		{
			_location = localize "STR_LXRF_M_AC_LocationDefaultName";
		};
	};
	_location = toupper _location;
	_mrk setMarkerTextLocal _location;
};

fn_servicesCheck =
{
	params ["_defbase"];

	_FOBs = (synchronizedobjects _defbase) select {_x getVariable ["FOB",false]};

	if (count _FOBs > 0 ) then
	{
		//--- find out hostile status of conquested base
		_hostileStatus = _defbase getVariable ["lxRF_Hostile",true];
		//--- redefine base to FOB
		_defbase = _FOBs select 0;
		//--- set the same hostile status as base which was conquested
		_defbase setVariable ["lxRF_Hostile",_hostileStatus,true];

		//--- get fast travel points
		if !(_hostileStatus) then
		{	//--- FOB is friendly
			//--- create marker
			_fob_Mrk = createMarker [format ["mrk_fob_%1",_defBase],_defbase];
			_fob_Mrk setmarkertype "b_hq";
			_fob_Mrk setMarkerColor "ColorKhaki";
			//_textName = toupper (_defbase getvariable ["Name","FOB"]);
			[_defbase,_fob_Mrk] remoteexec ["fn_mrkFOB_N",0];
			//_fob_Mrk setmarkertext _textName;

			if !(_defbase in lxRF_FOBs) then
			{
				lxRF_FOBs append [_defbase];
				PublicVariable "lxRF_FOBs";
			};

			//--- assign motor pool laptop to this FOB
			_lp = _defbase getvariable ["LP",objnull];
			if !(_lp isEqualTo objnull) then
			{
				lxRF_mpLPT = lxRF_mpLPT + [_lp];
				PublicVariable "lxRF_mpLPT";

				_fob_MP = createMarker [format ["mrk_fobMP_%1",_defBase],_lp];
				_fob_MP setmarkertype "loc_Truck";
				if (_defbase getVariable ["RW_C",false]) then {_fob_MP setmarkertype "loc_Plane";};
				_fob_MP setMarkerSize [0.75,0.75];
				_fob_MP setMarkerColor "ColorWhite";
				_fob_MP setMarkerAlpha 0.6;

				//_lp setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Veh_Subtitle",true];
				[_lp,15,1.6,"Veh",_lp getvariable ["text2",""]] remoteexec ["fn_add3Dhint",lxRF_FriendlySide,true];
			};

			//--- assign recruit laptop
			_lp = _defbase getvariable ["LPC",objnull];
			if !(_lp isEqualTo objnull) then
			{
				lxRF_recLPT = lxRF_recLPT + [_lp];
				PublicVariable "lxRF_recLPT";

				_fob_RC = createMarker [format ["mrk_fobRC_%1",_defBase],_lp];
				_fob_RC setmarkertype "loc_meet";
				_fob_RC setMarkerSize [0.75,0.75];
				_fob_RC setMarkerColor "ColorWhite";
				_fob_RC setMarkerAlpha 0.6;

				//_lp setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Rec_Subtitle",true]; //TODO: Localize
				[_lp,5,1.6,"Rec",_lp getvariable ["text2",""]] remoteexec ["fn_add3Dhint",lxRF_FriendlySide,true]; //localize "STR_LXRF_M_AC_3DH_Rec"
			};

			//--- add fast travel point to FOB
			lxrf_FT_arr append [_defbase];
			PublicVariable "lxrf_FT_arr";

			if !(_defbase getVariable ["ambLife",false]) then
			{
				[_defbase] execFSM "FOB_amb.FSM";
			};
		}
		else
		{	//--- FOB is hostile
			deleteMarker (format ["mrk_fob_%1",_defBase]);
			//--- remove motor pool laptop from pool
			_lp = _defbase getvariable ["LP",objnull];
			if (_lp in lxRF_mpLPT) then
			{
				lxRF_mpLPT = lxRF_mpLPT - [_lp];
				PublicVariable "lxRF_mpLPT";

				deleteMarker (format ["mrk_fobMP_%1",_defBase]);

				[_lp] remoteexec ["fn_rmv3DHint",lxRF_FriendlySide];
			};

			//--- remove recruitmen laptop from pool
			_lp = _defbase getvariable ["LPC",objnull];
			if (_lp in lxRF_recLPT) then
			{
				lxRF_recLPT = lxRF_recLPT - [_lp];
				PublicVariable "lxRF_mpLPT";

				deleteMarker (format ["mrk_fobRC_%1",_defBase]);

				[_lp] remoteexec ["fn_rmv3DHint",lxRF_FriendlySide];
			};

			//--- remove fast travel point
			if (_defBase in lxrf_FT_arr) then
			{
				lxrf_FT_arr = lxrf_FT_arr - [_defbase];//deleteat (lxRF_FT_Arr find _defBase);
				PublicVariable "lxrf_FT_arr";
			};

			if (_defbase in lxRF_FOBs) then
			{
				lxRF_FOBs = lxRF_FOBs - [_defbase];
				publicVariable "lxRF_FOBs";
			};
		};
	};

	//--- virtual arsenal icon
	_VAs = (synchronizedobjects _defbase) select {_x getVariable ["VA",false]};
	if (count _VAs >0) then
	{
		if !(_defbase getVariable ["lxRF_Hostile",true]) then
		{
			{
				_fob_VA = createMarker [format ["mrk_fobVA_%1_%2",_defBase,_foreachindex],_x];
				_fob_VA setmarkertype "loc_rearm";
				_fob_VA setMarkerSize [0.75,0.75];
				_fob_VA setMarkerColor "ColorWhite";
				_fob_VA setMarkerAlpha 0.6;
				if !((_VAs select _foreachindex) in lxRF_VAs) then
				{
					lxRF_VAs = lxRF_VAs + [_VAs select _foreachindex];
					PublicVariable "lxRF_VAs";
				};
				//_x setvariable ["text2",format [localize "STR_LXRF_M_AC_3DH_Cost",lxRF_VAunlock],true];
				[_X,15,1.6,"Va",_x getvariable ["text2",""]] remoteexec ["fn_add3Dhint",lxRF_FriendlySide,true];
			} foreach _VAs;
		}
		else
		{
			{
				deleteMarker (format ["mrk_fobVA_%1_%2",_defBase,_foreachindex]);

				lxRF_VAs = lxRF_VAs - [_VAs select _foreachindex];
				PublicVariable "lxRF_VAs";
				[_x] remoteexec ["fn_rmv3DHint",lxRF_FriendlySide];

			} foreach _VAs;
		};
	};


	//--- heal area icon
	_heals = (synchronizedobjects _defbase) select {_x getVariable ["Heal",false]};
	if (count _heals >0) then
	{
		if !(_defbase getVariable ["lxRF_Hostile",true]) then
		{
			{
				_fob_heal = createMarker [format ["mrk_fobHeal_%1_%2",_defBase,_foreachindex],_x];
				_fob_heal setmarkertype "loc_heal";
				_fob_heal setMarkerSize [0.75,0.75];
				_fob_heal setMarkerColor "ColorWhite";
				_fob_heal setMarkerAlpha 0.6;
				if !((_heals select _foreachindex) in lxRF_Heals) then
				{
					lxRF_Heals = lxRF_Heals + [_heals select _foreachindex];
					PublicVariable "lxRF_Heals";
				};
				//_x setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Heal_Subtitle",true];
				[_X,15,1.6,"Heal",_x getvariable ["text2",""]] remoteexec ["fn_add3Dhint",lxRF_FriendlySide,true];
			} foreach _heals;
		}
		else
		{
			{
				deleteMarker (format ["mrk_fobHeal_%1_%2",_defBase,_foreachindex]);

				lxRF_Heals = lxRF_Heals - [_heals select _foreachindex];
				PublicVariable "lxRF_Heals";
				[_x] remoteexec ["fn_rmv3DHint",lxRF_FriendlySide];
			} foreach _heals;
		};
	};

	//--- service area icon
	_SAs = (synchronizedobjects _defbase) select {_x getVariable ["SA",false]};
	if (count _SAs >0) then
	{
		if !(_defbase getVariable ["lxRF_Hostile",true]) then
		{
			{
				_fob_SA = createMarker [format ["mrk_fobSA_%1_%2",_defBase,_foreachindex],_x];
				_fob_SA setmarkertype "loc_repair";
				_fob_SA setMarkerSize [0.75,0.75];
				_fob_SA setMarkerColor "ColorWhite";
				_fob_SA setMarkerAlpha 0.6;
				if !((_SAs select _foreachindex) in lxRF_RepairPoints) then
				{
					lxRF_RepairPoints = lxRF_RepairPoints + [_SAs select _foreachindex];
					PublicVariable "lxRF_RepairPoints";
				};
				//_x setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Service_Subtitle",true];
				[_X,15,1.6,"Service",_x getvariable ["text2",""]] remoteexec ["fn_add3Dhint",lxRF_FriendlySide,true];
			} foreach _SAs;
		}
		else
		{
			{
				deleteMarker (format ["mrk_fobSA_%1_%2",_defBase,_foreachindex]);
				lxRF_RepairPoints = lxRF_RepairPoints - [_SAs select _foreachindex];
				PublicVariable "lxRF_RepairPoints";
				[_x] remoteexec ["fn_rmv3DHint",lxRF_FriendlySide];
			} foreach _SAs;
		};
	};

	//--- fast travel service icon
	if (isMultiplayer) then
	{
		if (isnil "lxRF_FT_Cost") then {lxRF_FT_Cost = 100};
		_FTs = (synchronizedobjects _defbase) select {_x getVariable ["FT",false]};
		///--- create map marker for fast travel (hold action place for player)
		if (count _FTs > 0) then
		{
			if !(_defbase getVariable ["lxRF_Hostile",true]) then
			{
				{
					if (isMultiplayer) then
					{
						_fob_FT = createMarker [format ["mrk_fobFT_%1_%2",_defBase,_foreachindex],_x];
						_fob_FT setmarkertype "MemoryFragment";
						_fob_FT setMarkerSize [0.4,0.4];
						_fob_FT setMarkerColor "ColorWhite";
						_fob_FT setMarkerAlpha 0.6;
					};

					lxRF_FTs append [_x];
					PublicVariable "lxRF_FTs";

					//_x setvariable ["text2",format [ localize "STR_LXRF_M_AC_3DH_Cost",lxRF_FT_Cost],true];
					[_X,15,1.6,"FT",_x getvariable ["text2",""]] remoteexec ["fn_add3Dhint",lxRF_FriendlySide,true];
				} foreach _FTs;
			}
			else
			{
				{
					if (isMultiplayer) then
					{
						deleteMarker (format ["mrk_fobFT_%1_%2",_defBase,_foreachindex]);
					};

					lxRF_FTs = lxRF_FTs - [_x];
					PublicVariable "lxRF_FTs";
					[_x] remoteexec ["fn_rmv3DHint",lxRF_FriendlySide];
				} foreach _FTs;
			};
		};
	};

	//--- transport Point
	private	_puPoints = (synchronizedobjects _defbase) select {_x getVariable ["PickUpPoint",false] && !(_x getvariable ["Lazaret",false])};
	if (count _puPoints > 0) then
	{
		if (_defbase getVariable ["lxRF_Hostile",true]) then
		{	//--- remove services - base is hostile
			{
				//_point = _puPoints select _foreachindex;
				lxRF_RegroupPoints =  lxRF_RegroupPoints - [_x];
				//PublicVariable "lxRF_RegroupPoints";
			} foreach _puPoints;
		} else {
			//--- add services - base is friendly
			{
				lxRF_RegroupPoints =  lxRF_RegroupPoints + [_x];
				//PublicVariable "lxRF_RegroupPoints";
				//deleteMarker (format ["mrk_fobPUP_%1_%2",_defBase,_foreachindex]);
			} foreach _puPoints;
		};
	};

	//--- supply Point
	_sPoints = (synchronizedobjects _defbase) select {_x getVariable ["SPoint",false]};

	if (count _sPoints > 0) then
	{
		if (_defbase getVariable ["lxRF_Hostile",true]) then
		{	//--- remove services - base is hostile
			{
				if (_x getvariable ["Type",""] == "Medical") then {lxRF_MedicPoints = lxRF_MedicPoints - [_x]};
				lxRF_SupplyPoints =  lxRF_SupplyPoints - [_X];
				PublicVariable "lxRF_SupplyPoints";
			} foreach _sPoints;
		} else {
			//--- add services - base is friendly
			{
				if (_x getvariable ["Type",""] == "Medical") then {lxRF_MedicPoints = lxRF_MedicPoints + [_x]};
				lxRF_SupplyPoints =  lxRF_SupplyPoints + [_X];
				PublicVariable "lxRF_SupplyPoints";
			} foreach _sPoints;
		};
		//PublicVariable "lxRF_SupplyPoints";
	};

	//--- hospital point
	_hPoints = (synchronizedobjects _defbase) select {_x getVariable ["LxRF_Hospital",false]};
	if (count _hPoints > 0) then
	{
		if (_defbase getVariable ["lxRF_Hostile",true]) then
		{	//--- remove services - base is hostile
			{
				lxRF_Hospitals =  lxRF_Hospitals - [_x];
				PublicVariable "lxRF_Hospitals";
				deleteMarker (format ["mrk_hosp_%1_%2",_defbase,_foreachindex]);
			} foreach _hPoints;
		} else {
			//--- add services - base is friendly
			{
				lxRF_Hospitals =  lxRF_Hospitals + [_x];
				PublicVariable "lxRF_Hospitals";

				_hosp_Mrk = createMarker [format ["mrk_hosp_%1_%2",_defBase,_foreachindex], _hPoints select 0];
				_hosp_Mrk setmarkertype "loc_Hospital";
				_hosp_Mrk setmarkertext (localize "str_a3_cfgvehicles_land_hospital_f0");
			} foreach _hPoints;
		};
		//PublicVariable "lxRF_Hospitals";
	};
};

fn_FOBcheck =
{
	if !(hasInterface) exitwith {};
	//"hd_pickup_noShadow"; //"mil_end_noShadow";
	_sizeRTB = 75;
	_mrks = [];
	{
		_mrkDrop = createMarkerlocal [format ["mrk_RTB_%1%2",time,floor random 200],_x];
		_mrkDrop setMarkerShapelocal "ELLIPSE";
		_mrkDrop setmarkerbrushlocal "Border";
		_mrkDrop setMarkerColorlocal "ColorKhaki";
		_mrkDrop setMarkerSizelocal [_sizeRTB, _sizeRTB];

		_mrkDropText = createMarkerlocal [format ["mrk_RTBtxt_%1%2",time,floor random 200], [(getposasl _x select 0) +  _sizeRTB*0.5,(getposasl _x select 1) + _sizeRTB*0.5]];
		_mrkDropText setmarkertypelocal "mil_flag";
		_mrkDropText setmarkertextlocal localize "STR_LXRF_M_AC_SUP_R2_RTB";
		_mrkDropText setMarkerSizelocal [0.5, 0.5];
		_mrkDropText setMarkerColorlocal "ColorWhite";
		_mrks append [_mrkDropText,_mrkDrop];

		[_mrkDropText] spawn
		{
			params ["_mrkDropText"];
			_lower = true;
			_timer = time + 60;
			_alpha = 0;

			while {!isnil "lxRF_RTB"} do
			{
				if (_lower) then {_alpha = _alpha + 0.01; if (_alpha >= 1) then {_lower = false}} else
				{
					_alpha = _alpha - 0.01;
					if (_alpha <= 0.1) then {_lower = true};
				};
				_mrkDropText setMarkerAlphalocal _alpha;
				sleep 0.01;
			};
		};
	} foreach lxrf_FOBs;

	while {!isnil "lxRF_RTB"} do
	{
		sleep 5;
		_fobs = lxrf_FOBs select {_x distance player <= _sizeRTB};
		if (count _fobs > 0) then
		{	// he is at FOB
			player setvariable ["atFOB",true,true];
		} else {
			// he is not at FOB
			player setvariable ["atFOB",false,true];
		};
	};
	//--- reset for another day
	player setvariable ["atFOB",false,true];
	{deleteMarkerLocal _x} foreach  _mrks;

	_closestFOBs = lxrf_FOBs select {_x distance player < 200};
	player setvariable ["rspwnFOB", _closestFOBs select 0];

};

fn_FTcheck =
{
	if !(hasInterface) exitwith {};
	while {!isnil "lxRF_RTB"} do
	{
		waitUntil {sleep 3;(lxrf_FOBs findif {_x distance player < 700}) == -1};
		if (isnil "lxRF_RTB") exitWith {};
		_ftSP = [player,"SupportFT_RTB",nil,nil] call BIS_fnc_addCommMenuItem;
		waitUntil {sleep 3;(lxrf_FOBs findif {_x distance player < 700}) != -1};
		[player, _ftSP] call BIS_fnc_removeCommMenuItem;
	};
};

fn_taskCheck =
{
	if !(hasInterface) exitwith {};
	while {!isnil "lxRF_NoTsk"} do
	{
		sleep 5;

		_curTasks = ((player call BIS_fnc_tasksUnit) - ["LxRF_Deliver_TaskList","LxRF_Transport_TaskList"]);
		_countOfCurrentTasks = count ( _curTasks select {(_x call BIS_fnc_taskState == "CREATED") || (_x call BIS_fnc_taskState == "ASSIGNED") || (_x call BIS_fnc_taskState == "AUTOASSIGNED")});
		//if ( _countOfCurrentTasks == 0) then {_failCount = _failCount + 1;systemchat str format ["FailSafe - no task assigned check %1",_failcount]};

		if ( _countOfCurrentTasks == 0) then
		{	// no tasks
			player setvariable ["noTasks",true,true];
		} else {
			// still have some tasks
			player setvariable ["noTasks",false,true];
		};
	};
	//--- reset for another day
	player setvariable ["noTasks",false,true];
};

fn_deleteArea =
{
	params ["_center","_range"];

	//--- delete all units in obsolete area
	//_playerGroupUnits = allunits select {(leader group _x) in (call bis_fnc_listplayers)};
	_playersAI = [];
	{
		_subordinates = (units group _x);
		_playersAI append _subordinates;
	} foreach (call bis_fnc_listplayers);

	_areaUnits = ((allunits select {_x distance _center < _range}) - _playersAI - (crew (missionNamespace getvariable ["Reaper2",objnull])) - (crew (missionNamespace getvariable ["lxRF_Falcon",objnull])) - lxRF_BL_Arr );
	_uavCrew = [];
	{
		if ((vehicle _x) getvariable ["rqVEH",false]) then {_uavCrew append [_x]};
	} foreach _areaUnits;

	if (count _uavCrew > 0) then
	{
		_areaUnits = _areaUnits - _uavCrew;
	};

	{deletevehicle _x; sleep 0.3} foreach _areaUnits;

	//--- delete all vehicles in obsolete area
	_areaVehicles = (vehicles select {_x distance _center < _range});
	_LapTops = (allMissionObjects "all") select {_x iskindof "Land_MultiScreenComputer_01_olive_F"};
	_playerVehicles = [];
	{
		_vehicle = _x;
		_pl = (call bis_fnc_listplayers) findif {_x in (crew _vehicle)};
		if (_pl > -1) then {_playerVehicles append [_x]};
	} foreach _areaVehicles;

	_playerVehicles append _LapTops;

	_uavs = [];
	{
		//TODO: This checks only currently remote controled uav, check also only connected
		//if (((UAVControl _x) select 0) in (call bis_fnc_listPlayers)) then {_uavs append [_x]};
		if (_x getvariable ["rqVEH",false]) then {_uavs append [_x]};
	} foreach _areaVehicles;

	_vehToDelete = (_areaVehicles - [missionNamespace getvariable ["lxRF_Falcon",objnull]] - [missionNamespace getvariable ["Reaper2",objnull]] - _uavs - _playerVehicles - lxRF_BL_Arr);

	{deletevehicle _x;sleep 0.3} foreach _vehToDelete;
};

fn_AC_wakingup =
{
	if !(hasInterface) exitwith {};
	if (time > 60) then
    {
        _animations = selectRandom ["Acts_Flashes_Recovery_1","Acts_Flashes_Recovery_2","Acts_Getting_Up_Player"];
        [player,_animations] remoteExec ["switchmove", 0, false];

        _pos = lxRF_heal;
		private _logicsArray = lxrf_Fobs;
		if (count _logicsArray == 0) exitWith {};
		private _playerPos = player getvariable ["KIA_pos",getpos lxRF_heal];

		private _nearestLogic = lxRF_FOB;
		private _shortestDistance = 90000;

		{
		    private _logicPos = getPos _x;
		    private _distance = _playerPos distance _logicPos;

		    if (_distance < _shortestDistance) then {
		        _shortestDistance = _distance;
		        _nearestLogic = _x;
		    };
		} forEach _logicsArray;

		_sync = (synchronizedObjects _nearestLogic) select {_x getVariable ["Heal",false]};
		if (count _sync > 0) then
        {
        	_pos =  _sync select 0;
        };

        player setpos getpos _pos;
		player setdir getdir _pos;

		/*
        _savedFOB = player getVariable ["rspwnFOB",lxRF_FOB];
        _sync = (synchronizedObjects _savedFOB) select {_x getVariable ["Heal",false]};
        */
    };
};

fn_AmbientIntroduction =
{	// "B_Plane_Fighter_01_F"  "B_Heli_EC_02_RF"
   {_x enableSimulation true} foreach ((getMissionLayerEntities "3DEN_SP_START") select 0);

   // EF compatibility
   if (isClass (configfile >> "CfgPatches" >> "EF_Data")) then
   {
      private _EF = execVM "rsc\ef_compat.sqf";
      waitUntil { scriptDone _EF };

      // Workaround to spawn the ship with correct direction
      private _EF_LPD = "Land_EF_LPD_base" createVehicle [0,0,0];
      _EF_LPD setPosASL [1356.3,27619.2,1.875];
      _EF_LPD setDir 117.129;
      _EF_LPD call BIS_fnc_Destroyer01Init;
   };

   sleep 1.85;
   GHOST_A = TRUE;

   respect_5 switchmove "Acts_NATOCommanderArrival_Larkin_2";
   sleep 2;
   respect_5 switchmove "Acts_NATOCommanderArrival_Larkin_3";
   sleep 13;
   player switchmove "Acts_welcomeOnHUB05_PlayerWalk_7";
};

fn_ACSaveLoad = compile preprocessFileLineNumbers "fn_ACSaveLoad.sqf";
fn_ACLoadScreen = compile preprocessFileLineNumbers "fn_ACLoadScreen.sqf";
