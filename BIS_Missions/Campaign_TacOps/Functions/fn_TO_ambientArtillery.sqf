scriptname "BIS_fnc_ambientArtillery";
/*
	Author: Martin Hájek, modified by Riccardo Argiolas

	Description:
	Creates an artillery unit that fires at specified targets

 	Parameters:
 	Select 0 - OBJECT: gameLogic where the artillery unit has to be spawned
	Select 1 - ARRAY: array of gameLogic objects which will be targeted by the artillery
	Select 2 - NUMBER: how much time should the artillery wait between firing rounds
	Select 3 - NUMBER: maximum extra time added to the _waitTime variable (randomized)
	Select 4 - NUMBER: number of shells which will be fired
	Select 5 - STRING: type of artillery unit which will be spawned
	Select 6 - STRING: type of artillery shell which will be fired

	Returns:
	none
*/

params
[
	["_artyPosition", 		objNull, 						[objNull] 	],
	["_targetPositions", 	[], 							[[]] 		],
	["_waitTime", 			40, 							[0] 		],
	["_waitRandom", 		30, 							[0] 		],  
	["_numberOfShells", 	4, 								[0] 		],
	["_artyType", 			"O_T_MBT_02_arty_ghex_F", 		[""] 		],
	["_shellsType", 		"32Rnd_155mm_Mo_shells", 		[""] 		]       
];

if(isNull _artyPosition) exitWith {};

_arty = _artyType createVehicle (position _artyPosition);
createVehicleCrew _arty;
sleep 10;

{
	//if it's an object use the getPos command
	if (_x isEqualType objNull) then 
	{
		_arty doArtilleryFire[getPos _x, _shellsType, _numberOfShells];
	}
	else //else it's probably a position already, no need for get pos
	{
		_arty doArtilleryFire[_x, _shellsType, _numberOfShells];
	};

	_arty addMagazineTurret [_shellsType,[-1]];

	sleep (_waitTime + random _waitRandom);

} forEach _targetPositions;

//delete artillery crew
{
	deleteVehicle _x;
}forEach crew _arty;

//delete actual artillery vehicle
deleteVehicle _arty;

{deleteVehicle _x} forEach _targetPositions;