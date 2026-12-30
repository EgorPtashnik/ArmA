params ["_artillery","_pos",["_numRounds", 3],["_spread",50]];

if (isNil "_artillery") exitWith {debugLog "No artillery avaliable."};

for "_i" from 1 to _numRounds do {
	sleep 3;

	// randomize pos a bit
	private _randomX = 2 * (random _spread) - _spread;
	private _randomY = 2 * (random _spread) - _spread;
	private _finalpos = [(_pos select 0) + _randomX, (_pos select 1) + _randomY, 0];

	_artillery doArtilleryFire [_finalpos, "8Rnd_82mm_Mo_shells", 1];
};