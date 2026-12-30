/*
Parameters:
Select 0 = OBJECT or POSITION: Where artillery will fire
Select 1 = STRING: Type of ammo will be used
Select 2 = NUMBER: Max distance from the target where can shell be spawn
Select 3 = NUMBER: Delay between shots
Select 4 = NUMBER: Protection radius around player and his squad members, where shell can't be spawn (can´t be lower then max distance from the target where can shell be spawned)
Select 5 = NUMBER: How much the area will be reduced after each shot.
Select 6 = CODE: Condition for ending artillery fire
Select 7 = STRING: Variable with will count how many times shell was created

Example:
_n = [player,"Sh_155mm_AMOS",500,2,30,0,{alive target},"BIS_countIt"] execVM "BIS_artilleryStrikeNew.sqf"

*/
params
[
	["_target",objNull,[[],objNull]],
	["_typeOfAmmo","Sh_82mm_AMOS",[""]],
	["_radius",500,[999]],
	["_delay",10,[999]],
	["_protectionRadius",0,[999]],
	["_changeRadius",0,[999]],
	["_conditionToEnd",{false},[{}]],
	["_countExplosions","BIS_countExplosions",[""]]
];
call compile format ["%1=0", _countExplosions];

// Loop with bombing area
while  _conditionToEnd do
{
	private _place = [_target,_radius] call BIS_fnc_randomPosTrigger;
	if ({_place distance _x < _protectionRadius} count units group player == 0) then
	{
		private _shell = _typeOfAmmo createVehicle _place;
		_shell setVelocity [0,0,-1];
		call compile format ["%1=%1 + 1", _countExplosions];
		if (_changeRadius > 0) then
		{
			if (_radius > 0) then {_radius = _radius - _changeRadius};
		};
		if (!isNil _conditionToEnd and _conditionToEnd) exitWith {};
	};
	sleep _delay;
};
