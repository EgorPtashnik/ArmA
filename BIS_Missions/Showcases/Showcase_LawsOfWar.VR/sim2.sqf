//Explosives container
clearMagazineCargo BIS_sim2_ammo1;

BIS_instructorPlatform = "Land_VR_CoverObject_01_kneelLow_F" createVehicle (position BIS_sim2_instructor_op1);
BIS_instructorPlatform setObjectMaterial [1, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
BIS_instructorPlatform setObjectTexture [1, BIS_textureCivilian];

[BIS_instructorPlatform, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [2, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;
[BIS_sim2_instructor1, BIS_instructorPlatform, BIS_sim2_instructor_op1, "InBaseMoves_HandsBehindBack1", nil, true] spawn BIS_moveInstructor;

{
	BIS_player reveal _x;
} forEach [BIS_sim2_instructor1, BIS_terminal_sim2, BIS_instructorPlatform];

BIS_player setCaptive true;

{
	_x setObjectMaterial [1, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [1, BIS_textureDefault];
} forEach 
(
	((getMissionLayerEntities "BIS_sim2_layer_tunnel") select 0) + 
	((getMissionLayerEntities "BIS_sim2_OP1A") select 0) + 
	((getMissionLayerEntities "BIS_sim2_OP1B") select 0) + 
	((getMissionLayerEntities "BIS_sim2_OP2A") select 0) + 
	((getMissionLayerEntities "BIS_sim2_OP2B") select 0) + 
	[BIS_sim2_gate1, BIS_sim2_gate2, BIS_sim2_WP1AObj, BIS_sim2_WP2AObj]
);

//Mine fields
BIS_sim2_dispenser1 = "APERSMineDispenser_Ammo_Scripted" createVehicle (markerPos "BIS_marker_sim2_dispenser1");
BIS_sim2_dispenser1 setDir (markerDir "BIS_marker_sim2_dispenser1");

BIS_triggerFakeMine = 
{
	scriptName "Sim 2 - Trigger fake mine";

	sleep (_this getVariable ["delay", 0]);

	//Delete SSO
	deleteVehicle (_this getVariable ["SSO", objNull]);

	//Use actual explosive
	private _mine = createMine [_this getVariable ["type", "APERSMine"], position _this, [], 0];
	_mine setDamage 1;

	deleteVehicle _this; //Trigger
};

BIS_createFakeMines = 
{
	private _pos = _this param [0, position BIS_player, [[]]];
	private _radius = _this param [1, 25, [0]];
	
	//nearestObjects doesn't detect mines :-/
	//TODO: ensure UXO remains found via these parent classes
	private _mines = _pos nearObjects ["APERSBoundingMine_Range_Ammo", _radius];
	_mines append (_pos nearObjects ["APERSMine_Range_Ammo", _radius]);
	
	private _fakeMines = [];
	
	{
		//Defused UXO leaves behind inert / invisible mines, so we filter those
		if (mineActive _x) then 
		{
			//Create Super Simple Object
			private _sso = createSimpleObject [(getModelInfo _x) select 1, getPosWorld _x];
			_sso setDir (direction _x);
			
			//Create trigger
			private _trigger = createTrigger ["EmptyDetector", position _x];
			
			//TODO: If we go this way, actually read values from mine trigger config?
			//TODO: Also deal with pressure weight?
			private _type = "APERSMine";
			private _triggerRadius = 1;
			private _triggerDelay = 0;
			switch (typeOf _x) do 
			{
				case "APERSMine_Range_Ammo": 
				{
					_triggerRadius = 1;
					_triggerDelay = 0.2;
					_type = "APERSMine";
				};
				case "APERSBoundingMine_Range_Ammo": 
				{
					_triggerRadius = 3;
					_triggerDelay = 1;
					_type = "APERSBoundingMine";
				};
				case "BombCluster_03_UXO1_Ammo_F": 
				{
					_triggerRadius = 2;
					_triggerDelay = 0;
					_type = "BombCluster_03_UXO1_F";
				};
				case "BombCluster_03_UXO2_Ammo_F": 
				{
					_triggerRadius = 1;
					_triggerDelay = 0;
					_type = "BombCluster_03_UXO2_F";
				};
				case "BombCluster_03_UXO3_Ammo_F": 
				{
					_triggerRadius = 0.1;
					_triggerDelay = 0;
					_type = "BombCluster_03_UXO3_F";
				};
				case "BombCluster_03_UXO4_Ammo_F": 
				{
					_triggerRadius = 3;
					_triggerDelay = 12;
					_type = "BombCluster_03_UXO4_F";
				};
			};
			
			_trigger setTriggerArea [_triggerRadius, _triggerRadius, 0, false, 2];
			_trigger setTriggerActivation ["ANY", "PRESENT", false];
			_trigger setTriggerStatements ["this", "thisTrigger spawn BIS_triggerFakeMine", ""];
			
			_trigger setVariable ["type", _type];
			_trigger setVariable ["delay", _triggerDelay];
			_trigger setVariable ["SSO", _sso];
			
			_fakeMines pushBack _trigger;
			
			//Delete real mine
			deleteVehicle _x;
		};
	} forEach _mines;
	
	_fakeMines
};

BIS_clearCraters = 
{
	private _pos = _this param [0, position BIS_player, [[]]];
	private _radius = _this param [1, 25, [0]];
	
	{
		hideObject _x; //deleteVehicle doesn't work
	} forEach (_pos nearObjects ["#crater", _radius]);
};

//Start sim
sleep 4;
[] execFSM "sim2.fsm";

true