//fire from mortar

_mortar = _this select 0;
BIS_mortarDone = false;
_randomAmmountOfFires = (3 + floor random 2);
If (count crew _mortar != 0) then
{
	for "_i" from 0 to _randomAmmountOfFires do
	{
		[_mortar, "mortar_82mm"] call BIS_fnc_fire;
		sleep (2 + floor random 5);
		If (_randomAmmountOfFires == _i) exitWith {BIS_mortarDone = true ; _mortar addMagazine "8Rnd_82mm_Mo_shells" ; reload _mortar};
	};


};

