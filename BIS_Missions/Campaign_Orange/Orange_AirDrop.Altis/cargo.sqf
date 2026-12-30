_crate = _this;
_crateVar = vehiclevarname _crate;

scriptname format ["Mission Flow: %1",_crateVar];

_time = time + 60;

waituntil {
	(position _crate select 2) < 1 //--- On the ground
	||
	time > _time //--- Timeout
};
_posDrop = position _crate;
_posPrev = _posDrop;

//--- Move to ground after timeout
if (time > _time) then {
	[_crate,0] call bis_fnc_setheight;
	{deletevehicle _x;} foreach (position _crate nearentities ["Parachute_02_base_F",10]);
};

sleep 1;

waituntil {
	_posPrev = position _crate;
	sleep 0.01;
	vectormagnitude velocitymodelspace _crate < 0.01 //--- Stopped moving
	||
	_posDrop distance _crate > 5 //--- Moved too far
	||
	surfaceiswater position _crate
};
sleep 0.1;

_crate setvariable ["BIS_landed",true];

//--- Expand the area to cover the crate
_areaBuffer = 250;
_marker = "bis_fnc_moduleCoverMap_border";
_markerPos = markerpos _marker;
_markerPosX = _markerPos select 0;
_markerPosY = _markerPos select 1;
_markerSize = markersize _marker;
_markerSizeX = _markerSize select 0;
_markerSizeY = _markerSize select 1;
_xMin = _markerPosX - _markerSizeX;
_xMax = _markerPosX + _markerSizeX;
_yMin = _markerPosY - _markerSizeY;
_yMax = _markerPosY + _markerSizeY;

//--- Check if some crate is outside
_pos = position _crate;
_posX = _pos select 0;
_posY = _pos select 1;
if (_posX < _xMin + _areaBuffer) then {_xMin = _posX - _areaBuffer;};
if (_posX > _xMax - _areaBuffer) then {_xMax = _posX + _areaBuffer;};
if (_posY < _yMin + _areaBuffer) then {_yMin = _posY - _areaBuffer;};
if (_posY > _yMax - _areaBuffer) then {_yMax = _posY + _areaBuffer;};

//--- Update only when necessary
_markerSizeX = (_xMax - _xMin) / 2;
_markerSizeY = (_yMax - _yMin) / 2;
if (_markerSize distance [_markerSizeX,_markerSizeY] > 1) then {
	bis_coverMap setpos [_xMin + _markerSizeX,_yMin + _markerSizeY];
	bis_coverMap setvariable ["objectArea",[_markerSizeX,_markerSizeY,0,true]];
	[bis_coverMap,[],true] call bis_fnc_moduleCoverMap;
	BIS_refreshZoneRestriction = true;
};

//--- Evaluate
if (surfaceiswater _pos) then {

	//--- In the sea
	[_crateVar,"FAILED",true] call bis_fnc_taskSetState;
	_crate setvariable ["BIS_destroyed",true];
	_crate setvariable ["BIS_inspected",true];
	_marker = createmarker [_crateVar,_pos];
	_marker setmarkershape "icon";
	_marker setmarkertype "hd_destroy";
	_marker setmarkercolor "colorred";
	_marker setmarkersize [1,1];
	_marker setmarkerdir ((floor random 4) * 90 + 40 + random 10);

	if (isnil "BIS_cargoDrowned") then {
		BIS_cargoDrowned = true;
		["CargoDrowned"] call bis_fnc_missionConversations;
	};

} else {

	//--- Mark the approximate position
	_markerSize = 64;
	_marker = createmarker [_crateVar,_crate getpos [random _markerSize / 2,random 360]];
	_marker setmarkershape "ellipse";
	_marker setmarkerbrush "solid";
	_marker setmarkercolor "colorgreen";
	_marker setmarkersize [_markerSize,_markerSize];

	if (_posDrop distance _crate > 3) then {

		#define COLOR	0.246275,0.227451,0.203922
		#define SIZE	4

		_effect = createvehicle ["#particlesource",_pos,[],0,"can_collide"];
		_effect setparticleparams [
			//["\A3\data_f\ParticleEffects\Universal\Universal",16,7,48,1],
			//["\A3\data_f\ParticleEffects\Universal\Universal",16,12,13,0],
			["\A3\data_f\ParticleEffects\Universal\Universal",16,12,1,8],
			"",
			"Billboard",
			1,
			2,
			[0,0,0],
			[velocity _crate select 0,velocity _crate select 1,(velocity _crate select 2) * 0.2],
			0,
			0.05,
			0.04,
			0.025,
			[SIZE,SIZE,SIZE,SIZE,SIZE * 1.1,SIZE * 1.2,SIZE * 1.3,SIZE * 1.4,SIZE * 1.5,SIZE * 1.6],
			[[COLOR,0],[COLOR,1.0],[COLOR,1.0],[COLOR,0.6],[COLOR,0.3],[COLOR,0.3],[COLOR,0.2],[COLOR,0.2],[COLOR,0.1],[COLOR,0]],
			[10],//[1000],//[0.5,0.3],
			0.2,
			0.1,
			"",
			"",
			"",
			0,
			false,
			0,
			[]
		];
		_effect setparticlerandom [
			2.5,
			[0,0,0],
			[1,1,1],
			20,
			0.3,
			[0,0,0,0.3],
			0.2,
			0.05,
			360,
			0
		];
		_effect setdropinterval 0.01;
		//_effect setParticleClass "VehExpSmokeSmall";

		_time = time + 0.3;
		waituntil {
			_effect setpos position _crate;
			time > _time
		};

		//--- Destroyed
		_crate setvariable ["BIS_destroyed",true];
		_crate enablesimulation false;
		_crate hideobject true;

		//--- Create a ruin
		_classCenter = "";
		_classRubble = "";
		_countRubble = 30;
		_countX = 3;
		_countY = 2;
		_countZ = 4;
		switch typeof _crate do {
			case "CargoNet_01_box_F": {
				//_classCenter = "Land_PaperBox_01_open_empty_F";
				_classCenter = "Land_Pallet_F";
				_classRubble = "Land_WaterBottle_01_pack_F";
				_countRubble = 60;
				_countX = 4;
				_countY = 4;
				_countZ = 3;
			};
			case "C_IDAP_supplyCrate_F": {
				_classCenter = "Land_Pallet_F";
				_classRubble = "Land_PaperBox_01_small_destroyed_white_IDAP_F";
				_countRubble = 6;
				_countX = 2;
				_countY = 1;
				_countZ = 2;
			};
			case "Land_FoodSacks_01_cargo_white_idap_F": {
				_classCenter = "Land_Pallet_F";
				_classRubble = "Land_FoodSack_01_dmg_white_idap_F";
			};
			case "Land_FoodSacks_01_cargo_brown_idap_F": {
				_classCenter = "Land_Pallet_F";
				_classRubble = "Land_FoodSack_01_dmg_brown_idap_F";
			};
		};

		_centerPos = position _crate;
		_centerPos set [2,0];
		_center = createvehicle [_classCenter,_centerPos,[],0,"can_collide"];
		//_center setvectordirandup [vectordir _crate,vectorup _crate];
		_center setdir direction _crate;
		_center setpos _centerPos;
		_center enablesimulation false;

		_velocity = (vectornormalized ((position _crate) vectordiff _posPrev)) vectormultiply 5;
		//_velocity = velocitymodelspace _crate;
		_rubbleSizeX = 1.8;
		_rubbleSizeY = 1.8;
		_rubbleSizeZ = 1;
		_rubblePosStart = (boundingcenter _center) vectoradd [-_rubbleSizeX / 2,-_rubbleSizeY / 2,0];
		for "_z" from 0 to (_countZ - 1) do {
			for "_y" from 0 to (_countY - 1) do {
				for "_x" from 0 to (_countX - 1) do {
					_rubblePos = _center modeltoworld (
						_rubblePosStart vectoradd [
							_x / _countX * _rubbleSizeX,
							_y / _countY * _rubbleSizeY,
							_z / _countZ * _rubbleSizeZ
						]
					);
					_rubble = createvehicle [_classRubble,_rubblePos,[],0,"can_collide"];
					_rubble setpos _rubblePos;
					_rubble setvectordirandup [vectordir _center,vectorup _center];
					_rubble setvelocity velocity _crate;
					//_rubble setvelocitymodelspace [0,0,0];
					//_rubble spawn {sleep 1; _this setvelocity [0,0,0]};
					_rubble setvelocitymodelspace _velocity;
				};
			};
		};
		sleep 0.2;
		deletevehicle _effect;

		//--- Distance inspection
		waituntil {player distance _crate < 15};
		[_crateVar,"FAILED",true] call bis_fnc_taskSetState;
		_crate setvariable ["BIS_inspected",true];
		_marker = vehiclevarname _crate;
		_marker setmarkerpos position _crate;
		_marker setmarkershape "icon";
		_marker setmarkertype "hd_destroy";
		_marker setmarkercolor "colorred";
		_marker setmarkersize [1,1];
		_marker setmarkerdir ((floor random 4) * 90 + 40 + random 10);

		[vehiclevarname _crate + "_destroyed"] call bis_fnc_missionConversations;
	} else {

		//--- Add action for inspecting
		[
			//--- 0: Target
			_crate,

			//--- 1: Title
			localize "str_a3_orange_airdrop_inspect",

			//--- 2: Idle Icon
			"\A3\Ui_f\data\IGUI\Cfg\HoldActions\holdAction_connect_ca.paa",

			//--- 3: Progress Icon
			"\A3\Ui_f\data\IGUI\Cfg\HoldActions\holdAction_connect_ca.paa",

			//--- 4: Condition Show
			"vehicle _this == _this && {_this distance _target < 5}",

			//--- 5: Condition Progress
			nil,

			//--- 6: Code Start
			{},

			//--- 7: Code Progress
			{
			},

			//--- 8: Code Completed
			{
				_crate = _this select 0;
				[vehiclevarname _crate,"SUCCEEDED",true] call bis_fnc_taskSetState;
				_crate setvariable ["BIS_inspected",true];
				deletevehicle (_crate getvariable ["bis_smoke",objnull]);
				_marker = vehiclevarname _crate;
				_marker setmarkerpos position _crate;
				_marker setmarkershape "icon";
				_marker setmarkertype "hd_destroy";
				_marker setmarkersize [1,1];
				_marker setmarkerdir ((floor random 4) * 90 + 40 + random 10);

				[vehiclevarname _crate] spawn bis_fnc_missionConversations;
			},

			//--- 9: Code Interrupted
			{
			},

			//--- 10: Arguments
			[_crate],

			//--- 11: Duration
			2,

			//--- 12: Priority
			nil,

			//--- 13: Remove When Completed
			true
		] call bis_fnc_holdActionAdd;


		//--- Create smoke
		waituntil {player inarea _marker};
		_smoke = createvehicle ["SmokeShellGreen_Infinite",position _crate,[],0,"can_collide"];
		_crate setvariable ["bis_smoke",_smoke];
	};
};