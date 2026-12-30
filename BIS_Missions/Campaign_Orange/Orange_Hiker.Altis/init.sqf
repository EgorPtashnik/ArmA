waituntil {bis_orange_init};

BIS_EOD setidentity "Orange_EOD_Unknown";
BIS_Journalist setidentity "Orange_Journalist_Unknown";

BIS_playTime = 1985;

[bis_church] spawn bis_fnc_crows;

{deletevehicle _x;} foreach (allmines select {_x distance bis_church < 50}); //--- Delete church mines so player cannot reveal them
{_x enablesimulation false;} foreach (allmines - [bis_mine]); //--- Disable other mines so player cannot step on them

bis_orange_draw append [
	["\a3\Missions_F_Orange\Data\Img\Orange_Leaflets\minefield_ca.paa",[0,0,1,1],position bis_church,3,3,90,""]
];

//--- Make explosions lethal
player addeventhandler [
	"hitpart",
	{
		_source = (_this param [0,[]]) param [2,objnull];
		if (_source iskindof "MineCore") then {player setdamage 1;};
	}
];

player addeventhandler [
	"handledamage",
	{
		params ["_unit","_selection","_damage","_shooter","_projectile"];
		if (_shooter == player) then {
			_damage min 0.7 //--- Cap the fall damage
		} else {
			_damage
		};
	}
];

[] execvm "intro.sqf";