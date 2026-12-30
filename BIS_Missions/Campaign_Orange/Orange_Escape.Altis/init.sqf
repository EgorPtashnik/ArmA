#define SPOT_DISTANCE		20
#define SPOT_DISTANCE_VEST	-20
#define SPOT_DISTANCE_UNIFORM	-15
#define SPOT_DISTANCE_HEADGEAR	-5

bis_hasWeapon = false;
bis_isTarget = false;
bis_isTargetTimeout = scriptnull;
bis_isTargetDisableDistance = 0; // When player puts down his weapon, he needs to move this far [m] to turn civilian again. Increased after each AAF kill.
bis_isTargetDisableDistanceIncrement = 7; // Distance limit increase after each AAF kill. Irreversible.
bis_killCount = 0; // Current kill count
bis_killCountLimit = 3; // When higher than this value, player is marked as enemy permanently
bis_aaf = getmissionlayerentities "AAF Soldiers" select 0;
bis_fia = getmissionlayerentities "FIA Guerrillas" select 0;
bis_soldiers = bis_aaf + bis_fia;

//BIS_deadCluster = [["C_IDAP_Man_AidWorker_04_F",[4603.38,21385.5,0],0]];

//--- Restore dead bodies
bis_IDAPWorker = objnull;
{
	_dead = createvehicle [_x select 0,_x select 1,[],0,"can_collide"];
	_dead setdir (_x select 2);
	_dead setdamage 1;
	_dead setidentity "Orange_IDAPWorker1";
	removeallweapons _dead;
	removeheadgear _dead;
	if ((_x select 0) == "C_IDAP_Man_AidWorker_04_F") then {
		bis_IDAPWorker = _dead;
		bis_triggerIDAPWorker setpos position _dead;
	};
} foreach BIS_deadCluster;
if (isnull bis_IDAPWorker) then {deletevehicle bis_triggerIDAPWorker;};

//--- Get allowed civilian uniforms
bis_allowedUniforms = [uniform player,uniform bis_IDAPWorker];
bis_allowedUniforms pushbackunique "";

//--- Took a weapon - turn into enemy
player addeventhandler [
	"Take",
	{
		if (primaryweapon player != "" || secondaryweapon player != "" || handgunweapon player != "") then {
			[player] joinsilent (creategroup west);
			bis_hasWeapon = true;
			bis_isTarget = true;
			terminate bis_isTargetTimeout;

			[
				"BIS_fight",
				true,
				"BIS_fight",
				nil,
				"ASSIGNED",
				nil,
				true,
				nil,
				"attack"
			] call bis_fnc_setTask;
			["BIS_church","CANCELED",false] call bis_fnc_taskSetState;

			//--- Play different conversation on each attempt
			if (isnil "bis_hasWeaponOnce") then {
				bis_hasWeaponOnce = true;
				_attemptsArmed = uinamespace getvariable ["BIS_Orange_Escape_attemptsArmed",-1];
				_attemptsArmed = _attemptsArmed + 1;
				uinamespace setvariable ["BIS_Orange_Escape_attemptsArmed",_attemptsArmed];
				if (_attemptsArmed >= 0) then {
					[["Armed_1","Armed_2","Armed_3","Armed_4","Armed_5"] select (_attemptsArmed min 4)] spawn bis_fnc_missionConversations;
				};
			};
		};
	}
];

//--- Dropped the weapon - turn back to civilian, unless he killed someone
player addeventhandler [
	"Put",
	{
		if (alive player && bis_hasWeapon && (bis_killCount <= bis_killCountLimit) && {!(primaryweapon player != "" || secondaryweapon player != "" || handgunweapon player != "")}) then {

			bis_hasWeapon = false;
			[
				"BIS_church",
				true,
				"BIS_church",
				nil,
				"ASSIGNED",
				nil,
				true,
				nil,
				"heal"
			] call bis_fnc_setTask;
			["BIS_fight","CANCELED",false] call bis_fnc_taskSetState;

			if (isnil {missionnamespace getvariable "BIS_Orange_Escape_Weapon_Dropped"}) then {
				missionnamespace setvariable ["BIS_Orange_Escape_Weapon_Dropped",true];
				["Weapon_Dropped"] spawn bis_fnc_missionConversations;
			};

			//--- Turn player friendly once he moves away from the weapon. Instant if he didn't kill anyone yet.
			terminate bis_isTargetTimeout;
			bis_isTargetTimeout = _this spawn {
				_pos = position (_this select 1);
				waituntil {player distance _pos > bis_isTargetDisableDistance || player distance bis_medic < 4 || !bis_isTarget};
				if (bis_isTarget) then {
					[player] joinsilent (creategroup civilian);
					bis_isTarget = false;
				};
			};
		};
	}
];

//--- Init soldiers' waypoints
_townPos = position bis_town;
{
	_group = group _x;
	if (_x == leader _x) then {
		if (side _x == west) then {
			_wp1 = _group addwaypoint [position _x,0];
			_wp2 = _group addwaypoint [_townPos getpos [random 100,random 360],0];
			_wpC = _group addwaypoint [waypointposition _wp1,0];
			_wpC setwaypointtype "cycle";
			{
				_x setskill 0.4;
				_x setskill ["aimingAccuracy",0.4];
				_x allowfleeing 0;
				_x removeitem "FirstAidKit";
				_x removemagazines "MiniGrenade";
				_x removemagazines "HandGrenade";
			} foreach units _group;
		} else {
			_wp1 = _group addwaypoint [_townPos getpos [random 100,random 360],0];
			_wp2 = _group addwaypoint [_townPos getpos [random 100,random 360],0];
			_wpC = _group addwaypoint [waypointposition _wp1,0];
			_wpC setwaypointtype "cycle";
			{
				_x dofire player;
				_x setskill 0.2;
				_x setskill ["aimingAccuracy",0.1];
				_x allowfleeing 0;
				_x removeitem "FirstAidKit";
				_x removemagazines "HandGrenade";
				_x removemagazines "MiniGrenade";
				_x addPrimaryWeaponItem "acc_flashlight";
				_x kbaddtopic ["BIS_Custom","custom.bikb",""];
			} foreach units _group;
			_group enableGunLights "forceOn";
		};
	};

	_x enablesimulation false;
	_x hideobject true;
	_x allowdamage false; //--- Invincible for intro scene
	_x addeventhandler [
		"killed",
		{
			if ((_this select 1) == player) then {
				bis_killCount = bis_killCount + 1;
				{_x dofire player;} foreach bis_aaf;
				bis_isTargetDisableDistance = bis_isTargetDisableDistance + bis_isTargetDisableDistanceIncrement;
				if (isnil {(finddisplay 46) getvariable "BIS_Orange_Escape_First_Blood"}) then {
					(finddisplay 46) setvariable ["BIS_Orange_Escape_First_Blood",true];
					["First_Blood"] spawn bis_fnc_missionConversations;
				};
			};

			//--- Reduce ammo
			(_this select 0) setvehicleammo (0.4 + random 0.6);
		}
	];
} foreach bis_soldiers;

[] spawn {
	_time = time + 20;
	_FIAKilled = false;
	waituntil {bis_orange_cameraDone};
	while {alive player} do {


		if (bis_isTarget) then {

			//--- Reveal for everyone when having a weapon
			if (time > _time) then {
				{
					_x reveal player;
					_x domove (player getpos [10,random 360]);
				} foreach bis_soldiers;
				_time = time + 20;
			};
		} else {

			//--- Make a target when standing near FIA member
			_nearSoldiers = (nearestobjects [position player,["Man"],7] - [player]) select {alive _x && {side _x == west}};
			if (count _nearSoldiers > 0) then {

				//--- Near FIA - join his side to be target of AAF
				_nearSide = side group (_nearSoldiers select 0);
				if (side group player != _nearSide) then {
					[player] joinsilent (creategroup _nearSide);

					if (isnil {uinamespace getvariable "BIS_Orange_Escape_Near_FIA"}) then {
						uinamespace setvariable ["BIS_Orange_Escape_Near_FIA",true];
						["Near_FIA"] spawn bis_fnc_missionConversations;
					};
				};
			} else {

				//--- Innocent civilian
				if (side group player != civilian) then {
					[player] joinsilent (creategroup civilian);
				};

				//--- Nearby AAF to identify player
				_spotDistance = SPOT_DISTANCE;
				if !(vest player in [""]) then {_spotDistance = _spotDistance + SPOT_DISTANCE_VEST;};
				if !(uniform player in bis_allowedUniforms) then {_spotDistance = _spotDistance + SPOT_DISTANCE_UNIFORM;};
				if !(headgear player in ["","H_Cap_red"]) then {_spotDistance = _spotDistance + SPOT_DISTANCE_HEADGEAR;};
				{
					_x dowatch objnull;
					if (random 1 > 0.25) then {
						_sentence = selectrandom [
							["CeaseFire","veh_infantry_civilian_s"],
							["StayAlert","veh_infantry_civilian_p"],
							["veh_infantry_civilian_s","DoNotFire"],
							["veh_infantry_civilian_p"]
						];
						_x kbtell [player,"BIS_Custom","Custom",["Param",{},"",_sentence],"DIRECT"];
					};
				} foreach ((nearestobjects [position player,["Man"],_spotDistance]) select {side _x == resistance && {assignedtarget _x == player}});
			};

			//--- All FIA dead, make friendly to AAF
			if (!_FIAKilled && {{alive _x} count bis_fia == 0}) then {
				_FIAKilled = true;
				{_x dowatch objnull;} foreach bis_aaf;
				["FIA_Killed"] spawn bis_fnc_missionConversations;
			};
		};
		sleep 1;
	};
};

//--- Hint about alternative playthrough
uinamespace setvariable ["BIS_Orange_Escape_Loaded",0];
addmissioneventhandler [
	"loaded",
	{
		_loaded = uinamespace getvariable ["BIS_Orange_Escape_Loaded",0];
		_loaded = _loaded + 1;
		uinamespace setvariable ["BIS_Orange_Escape_Loaded",_loaded];
		if (_loaded == 10) then {
			[
				if (primaryweapon player != "" || secondaryweapon player != "" || handgunweapon player != "") then {
					"Armed_Loaded"
				} else {
					"Unarmed_Loaded"
				}
			] spawn bis_fnc_missionConversations;
		};
	}
];

//--- Disable time acceleration
BIS_acctime = false;
addmissioneventhandler [
	"eachframe",
	{
		if (acctime != 1) then {
			setacctime 1;
			if !(BIS_acctime) then {
				BIS_acctime = true;
				["Acctime"] spawn bis_fnc_missionConversations;
			};
		};
	}
];

//--- Post-process
"colorcorrections" ppeffectenable true;
"colorcorrections" ppeffectadjust [0.8,1,0,[0,0,0,0],[1,1,1,0.8],[0.2,0.2,0.2,1]];
"colorcorrections" ppeffectcommit 0;

//--- Lingering smoke
#define RGB	0.6,0.6,0.6
bis_smoke = createvehicle ["#particlesource",position player,[],0,"can_collide"];
bis_smoke attachto [player,[0,0,0]];
bis_smoke setparticleparams [
	["\A3\data_f\ParticleEffects\Universal\Universal",16,12,13,0],
	"",
	"Billboard",
	1,
	7,
	[0,0,2],
	[-0.2,0,0],
	1,
	1.275,
	1,
	0,
	[5],
	[[RGB,0.0],[RGB,0.4],[RGB,0.2],[RGB,0.1],[RGB,0.0]],
	[1000],
	1,
	0,
	"",
	"",
	player,
	0,
	false,
	0,
	[]
];
bis_smoke setparticlerandom [
	0,
	[15,15,2],
	[0.2,0,0.2],
	3,
	0,
	[0.07,0.07,0.07,0],
	0.2,
	0.05,
	1,
	0
];
bis_smoke setDropInterval 0.05;

#define RGB	0.3,0.3,0.3
bis_dust = createvehicle ["#particlesource",position player,[],0,"can_collide"];
bis_dust attachto [player,[0,0,0]];
bis_dust setparticleparams [
	["\A3\data_f\ParticleEffects\Universal\Universal",16,12,13,0],
	"",
	"Billboard",
	1,
	7,
	[0,0,1],
	[-0.2,0,-0.1],
	1,
	1.275,
	1,
	0,
	[0.02],
	[[RGB,0.0],[RGB,0.8],[RGB,0.8],[RGB,0.8],[RGB,0.0]],
	[1000.1],
	1,
	0,
	"",
	"",
	player,
	0,
	false,
	0,
	[]
];
bis_dust setparticlerandom [
	0,
	[5,5,1],
	[-0.2,0,0.1],
	3,
	0.01,
	[0.05,0.05,0.05,0.05],
	0,
	0,
	1,
	0
];
bis_dust setDropInterval 0.05;

//--- Turn off streelamps
{_x setdamage 0.91;} foreach nearestobjects [bis_oreokastro,["Lamps_base_F","PowerLines_Small_base_F"],150];

//--- Light on weapon
bis_weapon_light = "#lightpoint" createVehicleLocal [position bis_weapon select 0,position bis_weapon select 1,0];
bis_weapon_light setLightBrightness 0.13;
bis_weapon_light setLightAmbient [0.9,1,1];
bis_weapon_light setLightColor [0.9,1,1];

//--- Light on start pos
bis_start_light = "#lightpoint" createVehicleLocal (getposatl player vectoradd [0,0,2]);
bis_start_light setposatl (getposatl player vectoradd [0,0,1.4]);
bis_start_light setLightBrightness 0.2;
bis_start_light setLightAmbient [0.9,1,1];
bis_start_light setLightColor [0.9,1,1];

0 fadesound 0;
waituntil {bis_orange_init};

//--- Church bells
bis_forceChurchBell = false;
[] spawn {
	scriptname "MissionFlow: Church bells";
	sleep 9;
	while {true} do {
		_n = if (bis_forceChurchBell) then {4} else {4 + random 2};
		for "_i" from 1 to _n do {
			if (bis_forceChurchBell) then {
				playsound ["ChurchBell",true];
			} else {
				playsound3d ["A3\Sounds_F\environment\structures\church\bell_small.wss",bis_o1,false,getposasl bis_o1,1,1];
			};
			sleep (2.2 + random 0.4);
		};
		bis_forceChurchBell = false;
		_time = time + 30 + random 30;
		waituntil {time > _time || bis_forceChurchBell};
	};
};

//--- Damage buildings
{
	_x enablesimulation true;
	_x setDamage [1,false];
} foreach (getMissionLayerEntities "Cars" select 0);
{
	_x setDamage [0.5,false];
} foreach (((getMissionLayerEntities "Compositions" select 0) select {_x iskindof "house"}) + nearestterrainobjects [position BIS_A3,["House"],25]);
{
	_x setHitPointDamage ["Hitzone_1_hitpoint",1];
} foreach [BIS_S5, BIS_S6, BIS_S10, BIS_C10];
{
	if (random 1 > 0.5) then {_x hideobject true;};
} foreach (getMissionLayerEntities "Walls" select 0);

bis_mapCar_1 setdamage [1,false];
bis_mapCar_1 enablesimulation true;

//--- Tree
bis_tree attachto [bis_treeAnchor];
bis_tree setdir 0;
[bis_treeAnchor,-90,0] call bis_fnc_setpitchbank;

//--- Cutscene
_script = [] execvm "intro.sqf";