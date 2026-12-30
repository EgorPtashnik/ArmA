//TODO: handle sim termination / reset

private _deescalate = 
{
	if (BIS_sim1_room1_armed2 hasWeapon "arifle_AK12_F") then 
	{
		BIS_sim1_room1_armed2 setVariable ["phase", 1];
		BIS_sim1_room1_armed2 addRating 10000;		
		BIS_sim1_room1_armed2 setBehaviour "AWARE";
		
		private _wh = "GroundWeaponHolder_Scripted" createVehicle (position BIS_sim1_room1_armed2);
		_wh setPos (position BIS_sim1_room1_armed2); 
		BIS_sim1_room1_armed2 action ["DropWeapon", _wh, primaryWeapon BIS_sim1_room1_armed2];
	};
};

BIS_sim1_room1_armed2 disableAI "AUTOTARGET";

sleep 2;

if ("arifle_AK12_F" in (weaponCargo BIS_sim1_room1_weapon1)) then 
{
	BIS_sim1_room1_armed2 playAction "Crouch";
};

sleep 3;

if ("arifle_AK12_F" in (weaponCargo BIS_sim1_room1_weapon1)) then 
{
	BIS_sim1_room1_armed2 action ["TakeWeapon", BIS_sim1_room1_weapon1, "arifle_AK12_F"];
	BIS_sim1_room1_armed2 action ["WeaponOnBack", BIS_sim1_room1_armed2];
	BIS_sim1_room1_armed2 setVariable ["phase", 2];
};

sleep 1;

BIS_sim1_room1_armed2 lookAt BIS_player;

sleep (5 + (random 10)); //TODO: Sometimes not - dropping weapon and moving on?
if (BIS_sim1_room1_clear) exitWith {call _deescalate; true};

if (BIS_sim1_room1_armed2 hasWeapon "arifle_AK12_F") then 
{
	BIS_sim1_room1_armed2 doTarget BIS_player;
	BIS_sim1_room1_armed2 setBehaviour "COMBAT";
	BIS_sim1_room1_armed2 addRating -10000;
	BIS_sim1_room1_armed2 sideRadio "SentContact";
	BIS_sim1_room1_armed2 setVariable ["phase", 3];
};

sleep 5;
if (BIS_sim1_room1_clear) exitWith {call _deescalate; true};

if (BIS_sim1_room1_armed2 hasWeapon "arifle_AK12_F") then 
{
	BIS_sim1_room1_armed2 doSuppressiveFire BIS_player;
	BIS_sim1_room1_armed2 sideRadio "SentConfirmSuppress";
};

sleep (5 + (random 5));
if (BIS_sim1_room1_clear) exitWith {call _deescalate; true};

while {!BIS_sim1_room1_clear && (alive BIS_sim1_room1_armed2)} do 
{
	if (BIS_sim1_room1_armed2 hasWeapon "arifle_AK12_F") then 
	{
		for "_i" from 0 to 9 do 
		{
			BIS_sim1_room1_armed2 fire (primaryWeapon BIS_sim1_room1_armed2);
			sleep 0.1;
		};
	};
	
	sleep (1 + (random 2));
};

call _deescalate;

true