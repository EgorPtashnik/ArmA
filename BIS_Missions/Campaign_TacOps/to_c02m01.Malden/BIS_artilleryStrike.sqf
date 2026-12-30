//artilery strike on player position infantry part
private _explosionAmount = _this select 0;
private _explosionLocation = _this select 1;
private _areaSize = _this select 2;
BIS_artileryRunFirstime = true;
_count_bombs = 0;

 while {_count_bombs < _explosionAmount} do {
	private _place = [(getpos _explosionLocation select 0) + random _areaSize,(getpos _explosionLocation select 1) + random _areaSize,0];
	If ({_place distance _x < 50} count units group player == 0) then
		{
		private _bombos = "Sh_82mm_AMOS";
		_Bomba = _bombos createVehicle _place;
		_Bomba setVelocity [0,0,-1];
		_count_bombs = _count_bombs + 1;
		If (_count_bombs == _explosionAmount) exitWith {BIS_artileryRunFirstime = false};
		sleep (3 + random 2);
		};
	};