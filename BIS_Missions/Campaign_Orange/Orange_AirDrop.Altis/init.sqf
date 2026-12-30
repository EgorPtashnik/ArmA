//--- Preparation
[bis_plane_intro_logic,9999] call bis_fnc_setheight;
0 fadesound 0;

//--- Randomize wind
[] spawn {
	scriptname "init.sqf: Wind dir";
	bis_windDir = selectrandom [0,45,90,135,180,225,270,315];
	bis_windStr = 1;
	0.1 setwinddir bis_windDir;
	0.1 setwindstr bis_windStr;
	"bis_windDir" setmarkerdir bis_windDir;
	waituntil {
		10 setwinddir bis_windDir;
		10 setwindstr bis_windStr;
		sleep 10;
		false
	};
};

//--- Assign team identities
{
	_x params ["_unitID","_firstName","_secondName"];
	_unit = units player select _unitID;
	//_unit setname [_firstName + " " + _secondName,_firstName,_firstName + " " + (_secondName select [0,1]) + "."];
	_unit setname [_firstName + " " + _secondName,_firstName,_secondName];
	_unit setnamesound _secondName;
} foreach [
	[1,localize "STR_A3_GreekMen_FirstNames28",localize "STR_A3_GREEKMEN_FIRSTNAMES68"],
	[2,localize "STR_A3_GreekMen_FirstNames21",localize "STR_A3_GREEKMEN_FIRSTNAMES70"],
	[3,localize "STR_A3_GreekMen_FirstNames2",localize "STR_A3_GREEKMEN_FIRSTNAMES75"]
];
group player setgroupid [gettext (configfile >> "CfgWorlds" >> "groupNameFormat"),"CompanyAlpha","Platoon2","Squad3"];

//--- Make car more vulnerable to enemy fire
bis_car addeventhandler [
	"handledamage",
	{
		params ["_unit","_selection","_damage","_shooter","_projectile"];
		if (
			side _shooter == east
			&&
			{
				_selection in [
					"motor",
					"wheel_1_1_steering",
					"wheel_1_2_steering",
					"wheel_2_1_steering",
					"wheel_1_2_steering"
				]
			}
		) then {
			_damage = switch _selection do {
				case "motor": {_damage + 0.005};
				case "wheel_1_1_steering";
				case "wheel_1_2_steering";
				case "wheel_2_1_steering";
				case "wheel_1_2_steering": {_damage * 2};
				default {_damage};
			};
		};
		_damage
	}
];

["AddUnits",[(allunits select {_x inarea bis_start}) - units player]] call BIS_fnc_moduleFriendlyFire;

bis_plane addeventhandler ["killed",{true call bis_orange_fnc_kbTell; ["loser",false] call BIS_fnc_endMission;}];

//--- Cutscene
waituntil {bis_orange_init};

_script = [] execvm "intro.sqf";

waituntil {scriptdone _script};
bis_supportCall = [] execfsm "supportCall.fsm";