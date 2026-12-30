waituntil {bis_orange_init};
bis_showHud = [true,false,false,false,false,true,false,true];
showhud bis_showHud;
enableWeaponDisassembly false;
setTimeMultiplier 0.1;
bis_orange_hub_init = false;

//--- Move to start position
_previousMission = missionnamespace getvariable ["BIS_previousMission","Orange_Hiker"];
_startLogic = missionnamespace getvariable [format ["bis_%1_start",_previousMission],player];
player setposatl getposatl _startLogic;
player setdir direction _startLogic;

group player setgroupid [localize "STR_a3_cfgfactionclasses_civ_idap_f0"];

//--- Create scenario trigger task
[
	"BIS_Orange",
	nil,
	"Orange_Investigate",
	nil,
	if (_previousMission == "orange_minedispenser" || _previousMission == "") then {"succeeded"} else {nil},
	nil,
	false,
	nil,
	"Default"
] call bis_fnc_setTask;

//--- Hide outro entities
if (_previousMission == "Orange_MineDispenser") then {
	{
		_x hideobject true;
		_x enablesimulation false;
	} foreach (getmissionlayerentities "outro" select 0);
} else {
	bis_outroVan deletevehiclecrew (driver bis_outroVan);
	{
		deletevehicle _x;
	} foreach (getmissionlayerentities "outro" select 0);
};

//--- Move Hiker to correct position
bis_hiker setpos BIS_hikerPos;
bis_hiker setdir 0; 
bis_hiker switchmove "Mortar_01_F_Dead";
bis_hikerWallet setpos (BIS_hikerPos getpos [0.5,150]);
bis_fragment_HikerDead setpos BIS_hikerPos;

//--- Restore dead bodies
_deadMineDispenser = [];
{
	_x params ["_type","_pos","_dir"];
	_isWest = _type iskindof "B_Soldier_base_F";
	if (!_isWest || {_isWest && BIS_missionID < 6}) then { //--- FIA everytime, NATO only before The Major
		_dead = createvehicle [_type,_pos,[],0,"can_collide"];
		_dead setdir _dir;
		//--- Brother
		//if (_type == "B_G_Story_Guerilla_01_F") then {
		//	_dead setidentity "Orange_FIA";
		//	_dead setunitloadout [[],[],[],["U_BG_Guerilla2_3",[["FirstAidKit",1],["30Rnd_556x45_Stanag",1,30],["MiniGrenade",1,1]]],["V_Pocketed_olive_F",[["30Rnd_556x45_Stanag",1,30],["Chemlight_blue",1,1]]],["B_Messenger_Olive_F",[]],"H_Hat_Safari_olive_F","",[],["ItemMap","","ItemRadio","ItemCompass","ItemWatch",""]];
		//};
		//--- Major
		if (_type == "I_Story_Officer_01_F") then {
			_dead setidentity "Orange_Officer";
			_dead setunitloadout [[],[],[],["U_I_OfficerUniform",[["FirstAidKit",1]]],["V_BandollierB_oli",[["SmokeShell",1,1]]],[],"H_HeadBandage_stained_F","",[],["ItemMap","ItemGPS","ItemRadio","ItemCompass","ItemWatch",""]];
			[_dead,""] call bis_fnc_setunitinsignia;
			[_dead,"AAF_3rdRegiment"] call bis_fnc_setunitinsignia;
			
		};
		//--- NATO
		if (_isWest) then {[_dead,"111thID"] call bis_fnc_setunitinsignia;};

		_dead setdamage 1;
		removeallweapons _dead;
		[position _dead] call bis_fnc_flies;
		_deadMineDispenser pushback _dead;
	};
} foreach BIS_deadMineDispenser;
[_deadMineDispenser,"Hub_Post"] call bis_orange_fnc_register;

//--- Define church polygon
//_churchPolygon = [];
{
	//_churchPolygon pushback [direction _x,position _x];
	deletevehicle _x;
} foreach (getmissionlayerentities "ChurchPolygon" select 0);
//_churchPolygon sort false;
//_churchPolygon = _churchPolygon apply {_x select 1};

//--- Process all mines (not in the first hub instance)
BIS_minesDisarmed = BIS_minesDisarmed apply {[_x select 0,_x select 1]};
BIS_minesRevealed = BIS_minesRevealed apply {[_x select 0,_x select 1]};
BIS_allMines = []; //--- All mines in the scenario, including previously disarmed ones

if (bis_missionID > 1) then {
	{
		_pos2D = [getposatl _x select 0,getposatl _x select 1];
		if (_pos2D distancesqr [0,0,0] > 1000) then { //--- Filter out original UXOs
			BIS_allMines pushback _pos2D;
			if ({_pos2D distance _x < 0.75} count BIS_minesDisarmed > 0) then {
				deletevehicle _x; //--- Delete previously deactivated / detonated mine
			} else {
				if ({_pos2D distance _x < 0.75} count BIS_minesRevealed > 0) then {
					playerside revealmine _x; //--- Reveal previously revealed mine
				};
			};
		};
	} foreach allmines;
};

addmissioneventhandler [
	"ended",
	{
		BIS_minesRevealed = (detectedmines playerside) apply {[getposatl _x select 0,getposatl _x select 1]};
		savevar "BIS_minesRevealed";

		_allActiveMines = allmines select {mineActive _x} apply {[getposatl _x select 0,getposatl _x select 1]};
		BIS_minesDisarmed = BIS_allMines select {_mine = _x; {_mine distance _x < 0.2} count _allActiveMines == 0}; //--- All mines minus still active ones
		savevar "BIS_minesDisarmed";
	}
];

//--- Save revealed mines persistently on death, so they can be restroed upon load
player addeventhandler [
	"killed",
	{
		[] call compile preprocessfilelinenumbers "onPauseScript.sqf";
	}
];
addmissioneventhandler [
	"loaded",
	{
		//--- Restore session variables and erase them afterwards
		_strID = str BIS_missionID;
		{
			missionnamespace setvariable [_x,uinamespace getvariable [_x + _strID,missionnamespace getvariable _x]];
			uinamespace setvariable [_x + _strID,nil];
		} foreach [
			"BIS_minesRevealed",
			"BIS_nextMemoryFragment",
			"BIS_memoryFragmentsDone"
		];

		//--- Refresh revealed mines (not when still checking the road)
		if (bis_missionID > 1 || {bis_missionID == 1 && "BIS_findExplosives" call bis_fnc_taskExists}) then {
			{
				_pos2D = [getposatl _x select 0,getposatl _x select 1];
				if (_pos2D distancesqr [0,0,0] > 1000) then { //--- Filter out original UXOs
					if ({_pos2D distance _x < 0.2} count BIS_minesRevealed > 0 && {mineactive _x}) then {
						playerside revealmine _x; //--- Reveal previously revealed mine
					};
				};
			} foreach allmines;
		};

		//--- Refresh fragments
		[["Loaded"]] call bis_orange_fnc_memoryFragment;

		//--- Shared with init
		#include "initLoaded.sqf"
	}
];
#include "initLoaded.sqf"

//--- Mark church mines with flags
_flags = [];
{
	if ((_x select 2) < 0.1) then {
		_ran = 0 random [_x select 0,_x select 1];
		_flag = createvehicle ["FlagMarker_01_F",(_x getpos [0.2 + 0.1 * _ran,360 * _ran]) vectoradd [0,0,-0.3 - random 0.2],[],0,"can_collide"];
		_flag setdir (180 * _ran);
		//[_flag,-0.2 - random 0.2] call bis_fnc_setHeight;
		_flags pushback _flag;
	};
} foreach BIS_minesMineDispenser;
[_flags,"Hub_Post"] call bis_orange_fnc_register;

//--- Fill body bags
_bags = [];
for "_i" from 1 to bis_missionID do {
	_bag = missionnamespace getvariable [format ["bis_bodybag_%1",_i],objnull];
	_pos = getposatl _bag;
	_pos set [2,(_pos select 2) - 0.05];
	_bagFull = createvehicle ["Land_Bodybag_01_black_F",_pos,[],0,"can_collide"];//createsimpleobject ["Land_Bodybag_01_black_F",_pos];
	_bagFull setvectordirandup [vectordir _bag,vectorup _bag];
	_bagFull enablesimulation false;
	_bags pushback _bagFull;
	deletevehicle _bag;

	_bagTrigger = createtrigger ["EmptyDetector",_pos];
	_bagTrigger settriggerarea [0.5,1.2,direction _bagFull,true];
	_bagTrigger settriggeractivation ["anyplayer","present",false];
	_bagTrigger settriggerstatements ["this","'Bodybags' call bis_fnc_missionConversations;",""];
	_bags pushback _bagTrigger;
};
[_bags,"Hub_Post"] call bis_orange_fnc_register;

//--- Move NATO guy to the latest body bag
if (count _bags > 0) then {
	_bag = _bags select (count _bags - 1);
	_bagDir = direction _bag;
	bis_mort_2 setpos (_bag getpos [1.7,_bagDir + 20]);
	bis_mort_2 setdir (_bagDir + 170);
	bis_mort_2 dowatch _bag;
	["Acts_AidlPercMstpSnonWnonDnon_warmup_4_loop",bis_mort_2,true] call bis_orange_fnc_playAnim;
};

//--- Disarmed mines on the blanket
if (bis_orange_escape_done) then {
	_mines = [];
	{
		_mine = createsimpleobject ["A3\Weapons_F_Orange\Explosives\APERSmineDispenser_AP.p3d",getposasl bis_mineblanket];
		_mine attachto [bis_mineblanket,_x select 0];
		[_mine,_x select 1] call bis_fnc_setObjectRotation;
		_mines pushback _mine;
	} foreach [
		[[0,0,0],[0,5,-45]],
		[[0.1,-0.3,0.02],[0,-5,-45]],
		[[0,-0.2,-0.015],[45,-2,-45]],
		[[0,-0.1,0.06],[0,35,45]],
		[[0.1,0.2,0.06],[135,45,15]]
	];
	[_mines,"Hub_Post"] call bis_orange_fnc_register;

	//--- Move NATO EOD outside the church area
	detach bis_eod_blufor;
	bis_eod_blufor setpos (bis_mineblanket getpos [1.5,280]);
	bis_eod_blufor setdir 85;
	["Acts_AidlPercMstpSnonWnonDnon_warmup_2_loop",bis_eod_blufor] call bis_orange_fnc_playAnim;
};

//--- Make explosions lethal
player addeventhandler [
	"handledamage",
	{
		_damage = _this select 2;
		_class = _this select 4;
		if (_class iskindof "TimeBombCore" && _damage > 0.1) then {player setdamage 1; _damage} else {0}
	}
];

//--- Inventory
player addeventhandler [
	"inventoryopened",
	{
		_return = false;
		_container = _this select 1;

		if (!BIS_periodIsPost || BIS_isSwitchingPeriod) then {
			animationstate player spawn {player playmovenow _this;};
			if (!BIS_isSwitchingPeriod && savingEnabled) then {[true,true] spawn bis_orange_fnc_switchperiod;};
			_return = true;
		} else {
			if (_container iskindof "UAV_06_base_F") then {
				_container animatesource ["Inventory_door",0.25];
			};
			if (_container iskindof "Man") then {_return = true;}; //--- Disable looting (ToDO; Explain to player)
		};
		_return
	}
];
player addeventhandler [
	"inventoryclosed",
	{
		_container = _this select 1;
		if (_container iskindof "UAV_06_base_F") then {_container animatedoor ["Inventory_door",0];};
	}
];
player addeventhandler [
	"put",
	{
		_object = _this select 1;
		if (_object iskindof "weaponholder") then {
			[_object,"Hub_Post"] call bis_orange_fnc_register;
		};
	}
];

//--- Drones persistence
{
	if ((_x select 1) == 0) then {
		_drone = _x select 0;
		_drone animatesource ["Utility_drone",1];
		_drone animatesource ["Antimine_drone",1];
		_drone setobjectmaterial [0,"A3\Drones_F\Air_F_Gamma\UAV_02\Data\UAV_02_destruct.rvmat"];
		{_drone deletevehiclecrew _x} foreach crew _drone;
	};
} foreach [
	[bis_drone1,bis_drone1_alive],
	[bis_drone2,bis_drone2_alive]
];
group bis_drone1 setgroupid [localize "STR_A3_Orange_Hub_drone1_name"];
group bis_drone2 setgroupid [localize "STR_A3_Orange_Hub_drone2_name"];

//--- Initialize memory fragments (cannot be done directly in their init fields because some variables are not initialized yet)
[["Init"]] call bis_orange_fnc_memoryFragment;

//--- Hint about memory fragments
if (count BIS_memoryFragmentsDone == 0) then {
	[] spawn {
		scriptname "init.sqf: Memory fragments hint";
		waituntil {
			sleep 0.1;
			_cursorobject = cursorobject;
			{
				_x distance player < 6 && {_x == _cursorobject || {(_x getvariable ["bis_condition",""]) == ""}} //--- Pure distance for post-Hiker fragments, they are all in exterior
			} count BIS_memoryFragments > 0;
			//cursorobject distance player < 6 && {cursorobject in BIS_memoryFragments}
		};
		[["Orange","MemoryFragment"],nil,nil,nil,nil,true,true,nil,false] call bis_fnc_advHint;
		playsound ["Orange_PeriodSwitch_Notification",true];
		if (count BIS_memoryFragmentsDone == 0) then {"Memory_Fragment" call bis_fnc_missionConversations;};
	};
};

//--- Hints about mines
/* Disabled, messes up with other hints
if (count BIS_mineHints < 5) then {
	[] spawn {
		scriptname "init.sqf: Mines hint";

		waituntil {
			_obj = cursorobject;
			if (_obj minedetectedby playerside && {_obj distance player < 7}) then {
				_hint = switch (typeof _obj) do {
					case ("APERSMine_Range_Ammo"): {"apmine"};
					case ("APERSBoundingMine_Range_Ammo"): {"apboundingmine"};
					case ("ATMine_Range_Ammo"): {"atmine"};
					case ("BombCluster_01_UXO1_Ammo_F");
					case ("BombCluster_01_UXO2_Ammo_F");
					case ("BombCluster_01_UXO3_Ammo_F");
					case ("BombCluster_01_UXO4_Ammo_F"): {"uxo_west"};
					case ("BombCluster_02_UXO1_Ammo_F");
					case ("BombCluster_02_UXO2_Ammo_F");
					case ("BombCluster_02_UXO3_Ammo_F");
					case ("BombCluster_02_UXO4_Ammo_F"): {"uxo_east"};
					case ("BombCluster_03_UXO1_Ammo_F");
					case ("BombCluster_03_UXO2_Ammo_F");
					case ("BombCluster_03_UXO3_Ammo_F");
					case ("BombCluster_03_UXO4_Ammo_F"): {"uxo_guer"};
					default {""};
				};
				if !(_hint in BIS_mineHints) then {
					hint "";
					[["Hidden",_hint],nil,nil,nil,nil,true,true] call bis_fnc_advHint;
					BIS_mineHints pushback _hint;
				};
			};
			sleep 0.1;
			count BIS_mineHints == 5
		};
	};
};
*/

//--- Make all people invincible (except of player)
{
	{
		_x addeventhandler ["handledamage",{0}];
	} foreach units _x;
} foreach (allgroups - [group player]);

//--- Set NATO soldier names
{
	{
		_x setname localize "STR_A3_Orange_Campaign_CfgIdentities_NATOSoldier_name"
	} foreach units _x;
} foreach (allgroups select {side _x == west});

//--- Restore user markers
{
	_marker = createmarker [_x select 0,_x select 1];
	_marker setmarkertype (_x select 2);
	_marker setmarkercolor (_x select 3);
	_marker setmarkertext (_x select 4);
} foreach BIS_userMarkers;

//--- Open doors
{
	_house = _x;
	{_house animate [_x,1,true];} foreach animationnames _house;
} foreach (
	((nearestterrainobjects [bis_oreokastro,["House","Wall"],200]) select {count animationnames _x > 0 && {(_x getvariable ["bis_layer",""]) == ""}})
	-[BIS_A2_PostWar,BIS_A3_PostWar]
);

//--- Initialize time switching
waituntil {!isnull (finddisplay 46)};
[true,true] call BIS_orange_fnc_switchPeriod;
waituntil {!BIS_isSwitchingPeriod};

//--- Dark and silence, but not in debug mode
if (_previousMission != "") then {
	cuttext ["","black in",1e10];
	0 fadesound 0;
};

//--- Execute flow specific to previously played scenario
{
	_isMissionCurrent = _x == _previousMission;
	bis_fnc_missionFlow_fsm = [_isMissionCurrent] execfsm format ["%1.fsm",_x];
	if (_isMissionCurrent) exitwith {};
} foreach bis_orange_missions;

//--- Conversations about blocked scenario triggers
if (isnil "Orange_AirDrop") then {
	[] spawn {
		scriptname "orange_leaflets_blocked";
		waituntil {
			(BIS_A3_PostWar animationsourcephase "Door_1_locked_source") > 0
			||
			(BIS_A3_PostWar animationsourcephase "Door_3_locked_source") > 0
		};
		[["Blocked",[bis_orange_leaflets_trigger]]] call bis_orange_fnc_memoryFragment;
	};
};
bis_stairsUXO = objnull;
if (isnil "Orange_Cluster") then {
	[] spawn {
		scriptname "orange_escape_blocked";
		sleep 1;
		bis_stairsUXO = (position bis_triggerStairsUXO nearobjects ["UXO1_Ammo_Base_F",5]) param [0,objnull];
		//--- Handled in a trigger now
		//waituntil {
		//	sleep 0.1;
		//	player distance _stairsUXO < 6 && {_stairsUXO in detectedMines playerside}
		//};
		//[["Blocked",[bis_orange_escape_trigger]]] call bis_orange_fnc_memoryFragment;
	};      
};

//--- Hide commanding menu
[] spawn {
	scriptname "Hide commanding menu";
	waituntil {
		if (commandingmenu != "") then {showcommandingmenu ""};
		sleep 0.1;
		false;
	};
};


bis_orange_hub_init = true;