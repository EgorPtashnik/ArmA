scriptname "BIS_fnc_ambientFirefight";
/*
	Author: Martin Hájek, modified by Riccardo Argiolas 

	Description:
	Creates two invincible units that shoot at each other indefinitely

 	Parameters:
 	Select 0 - OBJECT: gameLogic where the units have to be spawned
	Select 1 - NUMBER: how much should the fight last (ie how much befire spawned units are destroyed)
	Select 2 - NUMBER: if player is within this distance from the firefight then script is stopped and units are destroyed
	Select 3 - CODE: code to be exectued should the player get within _destroyDistance (previous parameter)
	Select 4 - ARRAY: first unit array
		Select 0 - STRING: unit class to spawn
		Select 1 - STRING: what magazines should be given to this unit periodically (so he doesn't run out of them)
	Select 5 - ARRAY: second unit array
		Select 0 - STRING: unit class to spawn
		Select 1 - STRING: what magazines should be given to this unit periodically (so he doesn't run out of them)

	Returns:
	none
*/

params
[
	["_position",				objNull, 	[objNull] 	],
	["_timeToLive",				-1, 		[0]			],
	["_destroyDistance",		150,		[0]			],
	["_destroyDistanceCode",	nil,		[{}]		],
	["_westArray",				[],			[]			],
	["_eastArray",				[],			[]			]     
];

_westArray params
[
	["_side1Model",		"B_soldier_AR_F",						""			],
	["_side1Mag",		"100Rnd_65x39_caseless_mag_Tracer",		""			]
];
_eastArray params
[
	["_side2Model",		"O_Soldier_AR_F",						""			],
	["_side2Mag",		"150Rnd_762x54_Box_Tracer",				""			]
];

if(isNull _position) exitWith {};

private _westGroup = createGroup [west, true];
private _eastGroup = createGroup [east, true];

//create unit, invincible, with low aiming skills, and disable the AI
private _westUnit = _westGroup createUnit [_side1Model, getPos _position, [], 0, "NONE"];
_westUnit allowDamage false;
_westUnit setSkill 0.1;
_westUnit setSkill ["aimingAccuracy",0.02];
_westUnit disableAI "ALL";
{_westUnit removeMagazine _x} forEach magazines _westUnit;

//same for OPFOR
private _eastUnit = _eastGroup createUnit [_side2Model, getPos _position vectorAdd [0, 5, 0], [], 0, "NONE"];
_eastUnit allowDamage false;
_eastUnit setSkill 0.1;
_eastUnit setSkill ["aimingAccuracy",0.02];
_eastUnit disableAI "ALL";
_eastUnit setDir 180;
{_eastUnit removeMagazine _x} forEach magazines _eastUnit;

//if timeToLive is not -1 then calculate when the unit will die
if(_timeToLive > 0) then 
{
	_timeToLive = _timetoLive + time;
};

while {(_timeToLive < 0) || (time < _timeToLive)} do
{
	sleep 2;

	//give it some randomness
	if(random 10 < 5) then
	{
		//enable the AI (so it starts shooting) but keep movement disabled
		_westUnit enableAI "ALL";
		_westUnit disableAI "PATH";
		//add a magazine
		_westUnit addMagazine _side1Mag;
		_westUnit doTarget _eastUnit;
	}
	else
	{
		//disable the AI
		_westUnit disableAI "ALL";
	};
	
	sleep 1;

	if(random 10 < 5) then
	{
		_eastUnit enableAI "ALL";
		_eastUnit disableAI "PATH";
		_eastUnit addMagazine _side2Mag;
		_eastUnit doTarget _westUnit;
	}
	else
	{
		_eastUnit disableAI "ALL";
	};

	sleep 1;

	//check if player is withing the destroy distance
	if(player distance _westUnit < _destroyDistance) then
	{
		//unit manager has to end now
		_timeToLive = time;

		if(!isNil "_destroyDistanceCode") then
		{
			[] spawn _destroyDistanceCode;
		};
	};
};

deleteVehicle _westUnit;
deleteVehicle _eastUnit;