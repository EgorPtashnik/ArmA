bis_minesDispersed = false;
bis_sendHeli = false;
bis_brotherEncountered = false;
bis_brotherExecuted = false;

//--- Set group ID
group player setgroupid [localize "STR_A3_Orange_MineDispenser_sunray"];

//--- Decrease rounds player carries
_loadout = getunitloadout player;
(_loadout select 0 select 4) set [1,17];
player setunitloadout _loadout;
player addmagazine ["30Rnd_556x45_Stanag",9];

//--- Add extra rounds to major's backpack and decrease his rifle ammo
_loadout = getunitloadout bis_boss;
(_loadout select 0 select 4) set [1,20];
(_loadout select 5 select 1 select 2) set [2,11];
bis_boss setunitloadout _loadout;

{[_x,"AAF_3rdRegiment"] call bis_fnc_setUnitInsignia;} foreach units player;

//--- Disable major's damage, he sometimes randomly die at the start
bis_bossDamageCoef = 0.25;
bis_boss allowdamage false;
bis_boss addeventhandler [
	"handleDamage",
	{
		params ["_unit","_selection","_damage","_shooter","_projectile"];
		_damageNow = if (_selection == "") then {damage _unit} else {_unit gethit _selection};

		if (_projectile == "" || {_projectile iskindof "MineBase" || {_unit distance _shooter > 100}}) then {
			_damageNow //--- Always survive stepping on a mine
		} else {
			if (_shooter == player) then {
				_damage
			} else {
				if (_projectile iskindof "Grenade") then {
					if (_damage > 10) then {_damage} else {_damageNow} //--- Survive grenade unless it's really close
				} else {
					_damageNow + bis_bossDamageCoef * (_damage - _damageNow) //--- Reduce received damage
				}
			}
		}
	}
];

0 fadesound 0;
enableSentences false;

//--- Hide church markers
{_x setmarkeralpha 0;} foreach (getmissionlayerentities "Church Markers" select 1);

//--- Turn off streelamps
{_x setdamage 0.91;} foreach nearestobjects [bis_oreokastro,["Lamps_base_F","PowerLines_Small_base_F"],150];

//--- Initialize attackers
{
	_x allowfleeing 0;
	_x removeweapon "binocular";
	_x addeventhandler [
		"killed",
		{
			_leader = _this select 0;

			//--- Decrease ammo value
			_ammo = if (side _leader == west) then {0.75 + random 0.25} else {0.2 + random 0.1};
			_leader setvehicleammo _ammo;

			//--- Remove grenades, so player cannot use them for executions
			_leader removemagazines "HandGrenade";
			_leader removemagazines "MiniGrenade";
		}
	];
} foreach (units BIS_attackersFIA + units BIS_attackersNATO);

//--- EXFIL heli crew invulnerable to AI fire
{
	_x addeventhandler [
		"handledamage",
		{
			if (isplayer (_this select 3)) then {_this select 2} else {0}
		}
	];
} foreach crew bis_exfilHeli;

//--- Cutscene
waituntil {bis_orange_init};

_script = [] execvm "intro.sqf";
waituntil {scriptdone _script};

//0 fadesound 1;
enableSentences true;
bis_boss allowdamage true;

//--- Disable all mines and UXOs
{_x enablesimulation false;} foreach allmines;