//Player
BIS_player setCaptive true;

BIS_instructorPlatform = "Land_VR_CoverObject_01_kneelLow_F" createVehicle (position BIS_sim3_instructor_op1);
BIS_instructorPlatform setObjectMaterial [1, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
BIS_instructorPlatform setObjectTexture [1, BIS_textureCivilian];

[BIS_instructorPlatform, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [3, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;
[BIS_sim3_instructor1, BIS_instructorPlatform, BIS_sim3_instructor_op1, "HubBriefing_talkAround", nil, true] spawn BIS_moveInstructor;

{
	BIS_player reveal _x;
} forEach [BIS_sim3_instructor1, BIS_terminal_sim3, BIS_instructorPlatform];

//Color all civilian structures
{
	/*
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
	*/
	_x setObjectMaterial [1, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
	_x setObjectTexture [1, BIS_textureCivilian];
} forEach ((getMissionLayerEntities "BIS_sim3_town") select 0);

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
} forEach [BIS_sim3_military1, BIS_sim3_military2, BIS_sim3_military3, BIS_sim3_military4, BIS_sim3_military5, BIS_sim3_military6];

BIS_sim3_convoy_start = true;
BIS_sim3_convoy_safe = false;

BIS_sim3_supportProviders = [];
BIS_sim3_supportTypes = [];

private _entities = list BIS_sim3_entities;
//TODO: privatize?
BIS_sim3_civilians = [];
BIS_sim3_civilianVehicles = [BIS_sim3_vehicleCiv1, BIS_sim3_vehicleCiv2, BIS_sim3_vehicleCiv3, BIS_sim3_vehicleCiv4, BIS_sim3_vehicleCiv5, BIS_sim3_vehicleCiv6, BIS_sim3_vehicleCiv7, BIS_sim3_vehicleCiv8, BIS_sim3_vehicleCiv9];
BIS_sim3_hostiles = [];
BIS_sim3_hostileVehicles = [BIS_sim3_convoy1, BIS_sim3_convoy2, BIS_sim3_vehicle1];
{
	if ((typeOf _x) == "C_Soldier_VR_F") then {BIS_sim3_civilians append [_x]};
	if ((typeOf _x) == "O_Soldier_VR_F") then {BIS_sim3_hostiles append [_x]};
} forEach _entities;

{
	BIS_sim3_civilians append (crew _x);
} forEach BIS_sim3_civilianVehicles;

{
	BIS_sim3_hostiles append (crew _x);
} forEach BIS_sim3_hostileVehicles;

//Start sim
sleep 4;
[] execFSM "sim3.fsm";

true
