scriptname "BIS_fnc_ambientFlares";
/*
	Author: Martin Hájek, modified by Riccardo Argiolas

	Description:
	Creates flares at specified position (height is set to 200)

 	Parameters:
 	Select 0 - ARRAY: array of gameLogic objects where the flares will be spawned
	Select 1 - NUMBER: how much time before the next flare is fired
	Select 2 - NUMBER: maximum extra time added to the _waitTime variable (randomized)
	Select 3 - STRING: type of flare which will be spawned

	Returns:
	none
*/

params
[
	["_positions", 		[], 				[[]] 	],
	["_waitTime", 		50, 				[0] 	],  
	["_waitRandom", 	40, 				[0] 	], 
	["_flareType", 		"F_40mm_white", 	[""] 	]      
];

{
	_pos = _x;

	//if it's an object use the getPos command
	if (_x isEqualType objNull) then {
		_pos = getPos _x;
	};

	_pos set [2, 200];
	private _obj = _flareType createvehicle _pos;
	_obj setVelocity [0,0,-10];

	sleep (_waitTime + random _waitRandom);
	deleteVehicle _x;
} forEach _positions;