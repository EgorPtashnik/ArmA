//Room 1 init
[BIS_player, 10] call BIS_fnc_traceBullets;

BIS_instructorPlatform = "Land_VR_CoverObject_01_kneelLow_F" createVehicle (position BIS_sim1_instructor_op1);
BIS_instructorPlatform setObjectMaterial [1, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
BIS_instructorPlatform setObjectTexture [1, BIS_textureCivilian];

[BIS_instructorPlatform, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [1, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;
[BIS_sim1_instructor1, BIS_instructorPlatform, BIS_sim1_instructor_op1, "Acts_CivilListening_1", nil, true] spawn BIS_moveInstructor;

BIS_sim1_room2_dispenser = "APERSMineDispenser_Ammo_Scripted" createVehicle (position BIS_sim1_room2_dispenser_helper);
BIS_sim1_room2_dispenser setDir (direction BIS_sim1_room2_dispenser_helper);

{
	BIS_player reveal _x;
} forEach [BIS_sim1_instructor1, BIS_terminal_sim1, BIS_instructorPlatform];

//Color all airlocks
{
	_x setObjectMaterial [1, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [1, BIS_textureError];
} forEach [BIS_sim1_room0_gate1, BIS_sim1_room1_gate1, BIS_sim1_room1_gate2, BIS_sim1_room1_gate2, BIS_sim1_room2_gate1, BIS_sim1_room2_gate2, BIS_sim1_room3_gate1, BIS_sim1_room3_gate2];

//Color all civilian structures
{
	_x setObjectMaterial [0, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [0, BIS_textureCivilian];
	_x setObjectMaterial [2, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [2, BIS_textureCivilian];
	_x setObjectMaterial [3, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [3, BIS_textureCivilian];
	_x setObjectMaterial [4, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [4, BIS_textureCivilian];
	_x setObjectMaterial [5, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [5, BIS_textureCivilian];
} forEach [BIS_sim1_house1, BIS_sim1_house2, BIS_sim1_house3, BIS_sim1_house3_1, BIS_sim1_house3_2, BIS_sim1_house3_3, BIS_sim1_house3_4, BIS_sim1_house3_5, BIS_sim1_house3_6, BIS_sim1_house4, BIS_sim1_house5, BIS_sim1_house6, BIS_sim1_house7, BIS_sim1_house8, BIS_sim1_house9, BIS_sim1_house10, BIS_sim1_house11, BIS_sim1_house12, BIS_sim1_house13, BIS_sim1_house14, BIS_sim1_house15];

//Color all military structures
{
	_x setObjectMaterial [0, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [0, BIS_textureOPFOR];
	_x setObjectMaterial [2, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [2, BIS_textureOPFOR];
	_x setObjectMaterial [3, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [3, BIS_textureOPFOR];
	_x setObjectMaterial [4, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [4, BIS_textureOPFOR];
	_x setObjectMaterial [5, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [5, BIS_textureOPFOR];
} forEach [BIS_sim1_military1, BIS_sim1_military2, BIS_sim1_military3, BIS_sim1_military4, BIS_sim1_military5, BIS_sim1_military6, BIS_sim1_military7, BIS_sim1_military8, BIS_sim1_military9, BIS_sim1_military10, BIS_sim1_military11, BIS_sim1_military12, BIS_sim1_military13, BIS_sim1_military14, BIS_sim1_military15, BIS_sim1_military16, BIS_sim1_military17, BIS_sim1_military18, BIS_sim1_military19];

//Start sim
sleep 4;
[] execFSM "sim1.fsm";

true