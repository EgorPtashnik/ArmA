waituntil {bis_orange_init};
bis_spotted = false;
bis_strikeCalled = false;
bis_IDAPWorkerMove = false;
{vehicle _x enablesimulation false;} foreach units player;
0 fadesound 0;
enablesentences false;

BIS_mapCar_1 setdamage 0.8;
BIS_mapCar_1 enablesimulation true;

//--- Assign team identities
_name = name player;
{
	_x setname [_name,_name,_name];
} foreach units player;
group player setgroupid [localize "STR_A3_CfgFactionClasses_OPF_F0"];

//--- Light on IDAP worker
bis_idapworker_light = "#lightpoint" createVehicleLocal [position bis_idapworker select 0,position bis_idapworker select 1,-12];
bis_idapworker_light setLightBrightness 1; 
bis_idapworker_light setLightAmbient [0.9,1,1]; 
bis_idapworker_light setLightColor [0.9,1,1];

//--- Remove the window block IDAP worker in TI
{bis_c11 sethitpointdamage [_x,1];} foreach (getAllHitPointsDamage bis_c11 select 0);
bis_c11_window hideobject true;

//--- Randomize animations of IDAP worker
bis_idapworker addeventhandler [
	"animDone",
	{
		(_this select 0) setvariable ["BIS_playAnim",format ["Acts_TreatingWounded0%1",ceil random 6]];
	}
];
//--- Force kill IDAP worker when his building is damaged
bis_c11 addeventhandler [
	"handledamage",
	{
		if (!bis_IDAPWorkerMove && {(_this select 1) == "glass_2" && (_this select 2) >= 1}) then {
			bis_idapworker setdamage 1;
		};
		_this select 2
	}
];

//--- Remove interior of C5, it blocks IDAP worker's pathfinding
{deletevehicle _x;} foreach ((getmissionlayerentities "C5" select 0) - [BIS_C5]);

//--- Building damage
true call bis_orange_fnc_houseHandleDamage;
addmissioneventhandler [
	"buildingchanged",
	{
		params ["_houseOld","_houseNew","_isRuin"];
		if (_houseOld == bis_s10) then {
			//--- Kill enemies garrissoned inside
			{_x setdamage 1} foreach ((getmissionlayerentities "Recon Garrison" select 0));

			//--- Kill sniper on the water tower and collapse the building
			bis_shooter_2 setdamage 1;
			[] spawn {
				scriptname "init.sqf: Water tower collapse";
				_pos = getposatl bis_s10_watertower;
				for "_i" from 0 to 10 step 0.15 do {
					bis_s10_watertower setposatl (_pos vectoradd [0,0,-_i]);
					_time = time + 0.01;
					waituntil {time > _time};
				};
			};
		};
	}
];

//--- Building non-damage
{
	_x allowdamage false;
} foreach (bis_oreokastro nearobjects ["PowerLines_Small_base_F",150]);

[] spawn {
	scriptname "init.sqf Battle";
	waituntil {!isnil {list BIS_Oreo} && {count list BIS_Oreo > 0 && bis_orange_cameraDone}};
	{_x enablesimulation true; _x hideobject false;} foreach list BIS_Oreo;
	while {!bis_strikeCalled} do {
		{
			_pos = _x getvariable ["pos",[]];
			if (count _pos > 0) then {
				_x enablesimulation (random 1 > 0.75);
				_x setvehicleammo 1;
				_x setpos [
					(_pos select 0) - 5 + random 10,
					(_pos select 1) - 5 + random 10,
					0
				];
				_x setdir (direction _x + 180);
			};
			sleep (5 + random 5);
		} foreach list BIS_Oreo;
	};
};

//--- Visible FIA shooters
bis_target_1 setvariable ["bis_pos",position bis_target_1];
bis_shooters = [bis_shooter_1,bis_shooter_2,bis_shooter_3];
{
	_x setbehaviour "combat";
	_x dowatch bis_target_1;
	_x dotarget bis_target_1;
	_x setvariable ["bis_unitpos",unitpos _x];
} foreach bis_shooters;
[] spawn {
	scriptname "init.sqf Shooters";
	while {!bis_strikeCalled} do {
		bis_target_1 setpos ((bis_target_1 getvariable ["bis_pos",position bis_target_1]) getpos [random 150,random 360]);
		{
			if (random 1 > 0.333) then {
				if (unitpos _x == "down") then {
					_x setunitpos (_x setunitpos (_x getvariable ["bis_unitpos","middle"]));
					sleep 2;
				};
				_x dowatch bis_target_1;
				_x dotarget bis_target_1;
				_x setvehicleammo 1;
				for "_i" from 1 to (1 + random 5) do {
					_x fire currentweapon _x;
					sleep 0.1;
				};
			} else {
				_x setunitpos "down";
			};
			sleep (random 10);
		} foreach bis_shooters;
	};
	{
		_x setunitpos (_x setunitpos (_x getvariable ["bis_unitpos","middle"]));
	} foreach bis_shooters;
	{_x setdamage 1} foreach list BIS_Oreo;
};

//--- Flares
[] spawn {
	scriptname "init.sqf Flares";
	waituntil {(position player select 2) < 24};
	while {!triggeractivated BIS_overwatch} do {
		_pos = [position bis_flarePos select 0,position bis_flarePos select 1,70 + random 20];
		_flare = createvehicle ["F_40mm_White",_pos,[],150,"none"];
		_flare setvelocity [random 2,random 2,20];
		_flare setpos _pos;
		sleep (60 + random 60);
	};
};

//--- Destroy the tree upon neraby explosion
BIS_treeMan addeventhandler [
	"killed",
	{
		[] spawn {
			sleep 1;
			bis_tree attachto [bis_treeAnchor];
			bis_tree setdir 0;
			for "_i" from 0 to 90 step 2 do {
				[bis_treeAnchor,-_i,0] call bis_fnc_setpitchbank;
				_time = time + 0.025;
				waituntil {time > _time};
			};
		};
	}
];

[] spawn {
	scriptname "init.sqf: Alarm";
	_soldiers = (getmissionlayerentities "FIA Castle" select 0) select {_x iskindof "man"};
	{
		_x setbehaviour "safe";
		_x allowfleeing 0;
		_x addeventhandler [
			"fired",
			{
				if (isnil "bis_fired") then {
					bis_fired = true;
					["Castle_Fired"] spawn bis_fnc_missionConversations;
					if !(bis_spotted) then {
						["Castle_Alarm"] spawn bis_fnc_missionConversations;
						["BIS_alarm","FAILED",true] call bis_fnc_taskSetState;
					};
				};
				bis_spotted = true;
			}
		];
		_x addeventhandler [
			"killed",
			{
				if (isnil "bis_killed") then {
					bis_killed = true;
					["Castle_KIA"] spawn bis_fnc_missionConversations;
				};
			}
		];
		_x setskill 0.2;
	} foreach _soldiers;

	//--- Shared group
	_grp = creategroup west;
	_wp1 = _grp addwaypoint [position bis_castle,64];
	_wp2 = _grp addwaypoint [position bis_castle,64];
	_wp3 = _grp addwaypoint [position bis_castle,64];
	_wp3 setwaypointtype "cycle";

	while {count _soldiers > 0} do {
		{
			_soldier = _x;
			_targets = _soldier targets [false,100,[east,civilian],1];
			if (
				bis_spotted
				||
				{
					{
						side _x == east
						||
						{side _x == civilian && {!alive _x && {_x iskindof "man"}}}
					} count _targets > 0
				}
			) then {
				["",_soldier] call bis_orange_fnc_playAnim;
				_soldiers set [_foreachindex,objnull];
				_soldier setbehaviour "aware";
				_soldier globalradio "SentEndangered";
				_soldier setskill 0.5;
				[_soldier] joinsilent _grp;
				if (_soldier in [bis_towerGuard]) then {_soldier disableai "path";};
				_soldier spawn {
					scriptname format ["init.sqf: %1",_this];
					sleep (10 + random 10);
					if (alive _this) then {
						_this globalradio "SentEndangered";
						if (!bis_spotted) then {
							["Castle_Alarm"] spawn bis_fnc_missionConversations;
							["BIS_alarm","FAILED",true] call bis_fnc_taskSetState;
						};
						bis_spotted = true;
					};
				};
			};
			sleep 0.01;
		} foreach _soldiers;
		_soldiers = _soldiers - [objnull];
	};	
};

//--- Mortar
[] spawn {
	scriptname "init.sqf: Mortar";
	sleep 1;
	bis_mortarG disableai "autocombat";
	bis_mortarG setbehaviour "safe";
	#define COND	(alive bis_mortarG && alive bis_mortar && behaviour bis_mortarG == "safe")
	while {COND} do {
		bis_mortar setvehicleammo 1;
		bis_mortar doArtilleryFire [position BIS_Oreo,"8Rnd_82mm_Mo_shells",1];
		_time = time + 10 + random 10;
		waituntil {time > _time || {!COND}};
	};
	bis_mortar setvehicleammo 0;
	bis_mortar setvehicleammo 0.07;
	sleep (1 + random 2);
	unassignvehicle bis_mortarG;
	[bis_mortarG] ordergetin false;
};

//--- Use Apex NVGs
if (395180 in getDLCs 1) then {
	{
		_x addweapon "O_NVGoggles_hex_F";
	} foreach (units player + units bis_playerIntro);
};

//--- ORBAT tweaks
[configfile >> "CfgORBAT" >> "BIS" >> "I_C_3",nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,[["I_APC_Wheeled_03_cannon_F",3,1]]] call bis_fnc_ORBATSetGroupParams;
[configfile >> "CfgORBAT" >> "BIS" >> "I_D_2",nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,[["I_MBT_03_cannon_F",3,1]]] call bis_fnc_ORBATSetGroupParams;
[configfile >> "CfgORBAT" >> "BIS" >> "I_AAF",nil,nil,nil,nil,nil,nil,nil,1.5] call bis_fnc_ORBATSetGroupParams;

//--- Cutscene
_script = [] execvm "intro.sqf";
waituntil {scriptdone _script};

{vehicle _x enablesimulation true;} foreach units player;
0 fadesound 1;