BIS_player setCaptive true;
BIS_player addRating (50 - (rating BIS_player));
BIS_player enableSimulation false;

private _abort = true;
private _respawnMarker = "";
private _respawnHeight = 0;
switch BIS_startedSim do 
{
	case 1: 
	{
		if (BIS_sim1_room1_opened) then 
		{
			_abort = false;
			
			if (BIS_sim1_room2_clear) then 
			{
				_respawnMarker = "BIS_marker_sim1_respawn3";
				BIS_sim1_room3_gate1 setObjectTexture [1, BIS_textureActive];
				BIS_respawnedAirlock3 = 1;
			} 
			else 
			{
				if (BIS_sim1_room1_clear) then 
				{
					_respawnMarker = "BIS_marker_sim1_respawn2";
					BIS_sim1_room2_gate1 setObjectTexture [1, BIS_textureActive];
					BIS_respawnedAirlock2 = 1;
				} 
				else 
				{
					_respawnMarker = "BIS_marker_sim1_respawn1";
					BIS_sim1_room1_gate1 setObjectTexture [1, BIS_textureActive];
					BIS_respawnedAirlock1 = 1;
				};
			};
		};
	};
	case 2: 
	{
		_abort = false;
	
		if (BIS_sim2_airstrike) then 
		{
			_respawnMarker = "BIS_marker_sim2_respawn2";
		} 
		else 
		{
			_respawnMarker = "BIS_marker_sim2_respawn1";
		};
	};
	case 3: 
	{
		_abort = false;
		_respawnMarker = "BIS_marker_sim3";
		_respawnHeight = 24.5;
	};
};

if (_abort) then 
{
	BIS_endedSim = 1;
	[0, 0, 0, [BIS_startedSim]] execVM "endSim.sqf";
} 
else 
{
	2 fadeSound 0;
	"BIS_Fades" cutText ["", "BLACK OUT", 0.1];
	"BIS_RscVRMeta" cutText ["", "PLAIN"];
	private _effectID = 1 + (floor (random 3));
	private _videoFile = "A3\Missions_F_Bootcamp\video\VR_GenericTransition_" + (str _effectID) + ".ogv";
	playSound "Simulation_Fatal";
	sleep 0.1;
	
	private _VOLine = selectRandom BIS_respawnVOPool;
	BIS_respawnVOPool = BIS_respawnVOPool - [_VOLine];
	if ((count BIS_respawnVOPool) == 0) then {BIS_respawnVOPool = +BIS_respawnVO;}; //Here there is a chance to have 2 in a row, but no big deal
	private _handle = ["vr_feedback", "showcase_lawsofwar", [_VOLine, true], "SIDE"] spawn BIS_fnc_kbTell;
	
	sleep 0.3;
	
	private _video = [_videoFile] spawn BIS_fnc_playVideo;
	
	sleep 0.6;
	
	0 = [localize "STR_A3_Orange_Showcase_LawsOfWar_died", 0, 0.4, 5, 0.5, 0, 1000] spawn BIS_fnc_dynamicText;
	
	waitUntil {scriptDone _handle};
	sleep 1;

	BIS_player enableSimulation true;
	selectNoPlayer; //In some cases you go into limbo (car collision) + resets view
	selectPlayer BIS_player;
	
	private _respawnMarkerPos = markerPos _respawnMarker;
	BIS_player setPos [_respawnMarkerPos select 0, _respawnMarkerPos select 1, _respawnHeight];
	BIS_player setDir (markerDir _respawnMarker);

	sleep 0.5;
	
	BIS_player switchMove "";
	BIS_player setFatigue 0;
	BIS_player setDamage 0;
	BIS_player setCaptive false;
	(group BIS_player) selectLeader BIS_player;
	
	private _addMineDetector = "MineDetector" in (items BIS_player);
	private _addToolKit = "ToolKit" in (items BIS_player);
	
	BIS_player setUnitLoadout BIS_playerSimLoadout;
	if ((BIS_startedSim == 2) && BIS_sim2_airstrike) then 
	{
		if (_addMineDetector) then {BIS_player addItem "MineDetector";};
		if (_addToolKit) then {BIS_player addItemToBackpack "ToolKit";};
		BIS_player action ["GunLightOn", BIS_player];
	};
	
	4 fadeSound 1;
	"BIS_Fades" cutText ["", "BLACK IN", 1];
	"BIS_Effects" cutRsc ["RscStatic", "PLAIN"];
	playSound "RscDisplayCurator_visionMode";
	
	sleep 1;
	
	"BIS_RscVRMeta" cutRsc ["RscVRMeta", "PLAIN"];
};

BIS_respawning = false;

true