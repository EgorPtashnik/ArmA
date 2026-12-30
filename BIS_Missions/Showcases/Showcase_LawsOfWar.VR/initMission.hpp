"BIS_Fades" cutText ["", "BLACK FADED", 10];
"BIS_Effects" cutText ["", "PLAIN"]; //Register layer

BIS_player enableSimulation false;

{hideObject _x} forEach (allMissionObjects "Sign_Arrow_Direction_Green_F");

BIS_exit = false;
BIS_startedSim = -1;
BIS_startedSim1 = false;
BIS_startedSim2 = false;
BIS_startedSim3 = false;
BIS_completedSim1 = false;
BIS_completedSim2 = false;
BIS_completedSim3 = false;
BIS_finishedIntro = false;
BIS_startedOutro = false;
BIS_startedOutroSim = false;
BIS_noCollateralSim1 = false;
BIS_noCollateralSim2 = false;
BIS_noCollateralSim3 = false;

BIS_updateStation = false;

BIS_ambientPool = ["hub_ambient1", "hub_ambient2", "hub_ambient3", "hub_ambient4", "hub_ambient5", "hub_ambient6"];
BIS_ambientExit = false;
BIS_hintPool = [4, 5, 6, 7, 8, 9];

"BIS_intro" call BIS_fnc_missionTasks;

//Completing LoW exploration task
BIS_openedFM = false;
BIS_readLeaflet = false;

[missionNamespace, "objectInspected", {BIS_readLeaflet = true}] call BIS_fnc_addScriptedEventHandler;

//TODO: handle ending?
_handle = [] spawn 
{
	scriptName "Read appropriate FM detection";
	
	private _hint = str (configFile >> "CfgHints" >> "InternationalHumanitarianLaw" >> "Overview");

	//Is it OK to count opening FM during a sim? Probably yes.
	waitUntil {!(isNull (findDisplay 162))};	
	waitUntil {(uiNamespace getVariable ["RscDisplayFieldManual_selected", configNull]) isEqualTo _hint};
	
	BIS_openedFM = true;
};

BIS_textureAAF = (["Map", "Independent"] call BIS_fnc_displayColorGet) call BIS_fnc_colorRGBAtoTexture;
BIS_textureCivilian = (["Map", "Civilian"] call BIS_fnc_displayColorGet) call BIS_fnc_colorRGBAtoTexture;
BIS_textureOPFOR = (["Map", "OPFOR"] call BIS_fnc_displayColorGet) call BIS_fnc_colorRGBAtoTexture;
BIS_textureWarning = (["IGUI", "WARNING_RGB"] call BIS_fnc_displayColorGet) call BIS_fnc_colorRGBAtoTexture;
BIS_textureError = (["IGUI", "ERROR_RGB"] call BIS_fnc_displayColorGet) call BIS_fnc_colorRGBAtoTexture;
BIS_textureDefault = "#(argb,8,8,3)color(0.75,0.75,0.75,1,co)";
BIS_textureActive = "#(argb,8,8,3)color(0.581,0.441,0.293,1,co)";
BIS_textureInactive = "#(argb,8,8,3)color(0.45,0.45,0.45,1,co)";

//Teleporting the instructor around
//Useful instructor anims
/*
Acts_AidlPercMstpSnonWnonDnon_warmup_1_loop - standing
Acts_AidlPercMstpSnonWnonDnon_warmup_2_loop - crouched, looking down - small geom offset
Acts_AidlPercMstpSnonWnonDnon_warmup_3_loop - standing
Acts_AidlPercMstpSnonWnonDnon_warmup_4_loop - crouched, looking down
Acts_AidlPercMstpSnonWnonDnon_warmup_5_loop - kneeled
Acts_AidlPercMstpSnonWnonDnon_warmup_6_loop - kneeled, looking down - big geom offset
Acts_AidlPercMstpSnonWnonDnon_warmup_8_loop - standing
Acts_CivilIdle_1 - standing
Acts_CivilIdle_2 - standing
Acts_CivilListening_1 - standing, talking
Acts_CivilListening_2 - standing, talking
Acts_CivilTalking_1 - standing, talking
Acts_CivilTalking_2 - standing, talking
HubBriefing_lookAround1 - standing
HubBriefing_lookAround2 - standing
HubBriefing_loop - standing
HubBriefing_pointAtTable
HubBriefing_pointLeft
HubBriefing_pointRight
HubBriefing_scratch
HubBriefing_stretch
HubBriefing_talkAround
HubBriefing_think
HubSittingChairUB_idle1 - sitting
HubSittingChairUB_idle2 - sitting
HubSittingChairUB_idle3 - sitting
HubStandingUA_idle1 - standing
HubStandingUA_idle2 - standing
HubStandingUA_idle3 - standing
HubStandingUC_idle1 - standing
HubStandingUC_idle2 - standing
HubStandingUC_idle3 - standing
InBaseMoves_HandsBehindBack1 - standing
InBaseMoves_HandsBehindBack2 - standing
passenger_inside_7_Idle_Unarmed_Idling - sitting
*/
BIS_moveInstructor = 
{
	scriptName "Instructor teleportation";
	
	private _instructor = _this param [0, objNull, [objNull]];
	private _platform = _this param [1, objNull, [objNull]];
	private _posObj = _this param [2, objNull, [objNull]];
	private _anim = _this param [3, "", [""]];
	private _offset = _this param [4, [0, 0, 0.5], [[]]];
	private _instant = _this param [5, false, [true]];
	
	if (!_instant) then 
	{
		_instructor enableSimulation false;
		[_instructor, true] call BIS_fnc_VRSpawnEffect;
		sleep 0.6;
	};
	
	private _instructorPlatformPos = getPosASL _posObj;
	_platform setPosASL _instructorPlatformPos;
	//TODO: use actually relative offset
	_instructor setPosASL [(_instructorPlatformPos select 0) + (_offset select 0), (_instructorPlatformPos select 1) + (_offset select 1), (_instructorPlatformPos select 2) +  + (_offset select 2)];
	_instructor setDir (direction _posObj);
	
	if (!_instant) then 
	{
		_instructor enableSimulation true;
		_instructor call BIS_fnc_VRSpawnEffect;
	};
	
	if (_anim != "") then {_instructor switchMove _anim;};
};

//Moving the VR block up / down
//TODO: handle sim reset / terminate?
BIS_openGate = 
{
	scriptName "Opening VR gate";
	
	private _gate = _this param [0, objNull, [objNull]];
	private _open = _this param [1, true, [false]];
	private _height = _this param [2, 6, [0]];
	
	private _pos = position _gate;
	
	if (_open) then 
	{
		if ((_pos select 2) < _height) then 
		{
			_gate say3D "Orange_VR_Gate_Open";
			while {(_pos select 2) < _height} do 
			{
				_gate setPos [_pos select 0, _pos select 1, (_pos select 2) + 0.1];
				_pos = position _gate;
				
				sleep 0.01;
			};
			_gate setPos [_pos select 0, _pos select 1, _height];
		};
	} 
	else 
	{
		if ((_pos select 2) > 0) then 
		{		
			_gate say3D "Orange_VR_Gate_Close";
			while {(_pos select 2) > 0} do 
			{
				_gate setPos [_pos select 0, _pos select 1, (_pos select 2) - 0.1];
				_pos = position _gate;
				
				sleep 0.01;
			};
			_gate setPos [_pos select 0, _pos select 1, 0];
		};
	};
	
	//Force re-plan for AI
	_gate hideObject true;
	_gate hideObject false;
};

//TODO: Not fully accurate - may trigger 'death' incorrectly?
BIS_respawnedAirlock1 = 0;
BIS_respawnedAirlock2 = 0;
BIS_respawnedAirlock3 = 0;
BIS_respawning = false;
BIS_respawnVO = ["showcase_lawsofwar_012_vr_feedback_GUIDE_0", "showcase_lawsofwar_012_vr_feedback_GUIDE_1", "showcase_lawsofwar_012_vr_feedback_GUIDE_2"];
BIS_respawnVOPool = +BIS_respawnVO;
BIS_playerDamage = 
{
	//Catch any terminal damage, but let the rest through
	private _part = _this select 1;
	private _damage = _this select 2;
	if ((_part in ["", "head", "body"]) && (_damage >= 0.95)) then 
	{
		if (!BIS_respawning && (BIS_endedSim != 1)) then 
		{
			BIS_respawning = true;
			[] execVM "respawn.sqf";
		};
		0.95
	} 
	else 
	{
		(_this select 2) min 0.95
	}
};
BIS_player addEventHandler ["HandleDamage", {_this call BIS_playerDamage}];

BIS_recruitKilledTime = -100;
BIS_recruitKilled = 
{
	if (((time - BIS_recruitKilledTime) > 5) && {(_this select 1) == BIS_player}) then 
	{
		BIS_recruitKilledTime = time;
		private _handle = ["vr_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_012_vr_feedback_GUIDE_6", "showcase_lawsofwar_012_vr_feedback_GUIDE_7", "showcase_lawsofwar_012_vr_feedback_GUIDE_8"], true], "SIDE"] spawn BIS_fnc_kbTell;
	};
};
{
	_x addEventHandler ["Killed", {_this call BIS_recruitKilled}];
} forEach [BIS_sim1_recruit1, BIS_sim1_recruit2, BIS_sim1_recruit3, BIS_sim2_recruit1, BIS_sim3_recruit1];

BIS_instructorDamageTime = -100;
BIS_instructorDamage = 
{
	//We'll react to player-caused damage, but filter bounding mine explosions
	if (((time - BIS_instructorDamageTime) > 5) && {(_this select 6) == BIS_player} && {!((_this select 4) in ["APERSBoundingMine_Range_Ammo", "APERSMine_Range_Ammo"])}) then 
	{
		BIS_instructorDamageTime = time;
		private _handle = ["vr_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_012_vr_feedback_GUIDE_9", "showcase_lawsofwar_012_vr_feedback_GUIDE_10", "showcase_lawsofwar_012_vr_feedback_GUIDE_11"], true], "SIDE"] spawn BIS_fnc_kbTell;
	};
	0
};
{
	_x addEventHandler ["HandleDamage", {_this call BIS_instructorDamage}];
} forEach [BIS_sim1_instructor1, BIS_sim2_instructor1, BIS_sim3_instructor1];

BIS_simZoneRestriction = 
{
	private _sim = BIS_startedSim;
	private _zone = missionNamespace getVariable ["BIS_sim" + (str _sim) + "_zone", objNull];
	
	waitUntil {!(BIS_player in (list _zone)) || (BIS_startedSim != _sim)};
	
	if ((BIS_startedSim == _sim) && (BIS_endedSim == -1)) then 
	{
		BIS_endedSim = 2;
		[0, 0, 0, [_sim]] execVM "endSim.sqf";
	};
};

BIS_simGearRestriction = 
{
	private _sim = BIS_startedSim;
	
	waitUntil {((uniform BIS_player) != "U_I_Protagonist_VR") || ((goggles BIS_player) != "G_Goggles_VR") || (BIS_startedSim != _sim)};
	
	if ((BIS_startedSim == _sim) && (BIS_endedSim == -1)) then 
	{
		BIS_endedSim = 3;
		[0, 0, 0, [_sim]] execVM "endSim.sqf";
	};
};

//Player
BIS_playerLoadout = getUnitLoadout BIS_player;
BIS_player setUnitTrait ["explosiveSpecialist", true];

//IDAP instructor
BIS_Instructor setBehaviour "CARELESS";
BIS_Instructor allowFleeing 0;
BIS_Instructor disableAI "ANIM";
BIS_Instructor enableMimics false;
BIS_Instructor playMove "Acts_A_M03_briefing";
[] spawn {sleep 0.5; BIS_Instructor enableSimulation false;}; //We need to freeze him in the opening pose

BIS_instructorBlocker1 attachTo [BIS_Instructor, [0.6, -0.2, 0], "Pelvis"];
[BIS_instructorBlocker1, 0, 90] call BIS_fnc_setPitchBank;

//TODO: nicely cycle available animations / idles
//AAF recruits and attendees inside the tent
BIS_recruit = BIS_recruit1;
BIS_recruit1 switchMove "HubSittingChairUC_move1";
BIS_recruit1 attachTo [BIS_recruitChair1, [0, 0, -0.6]];
BIS_recruit1 setDir ((direction BIS_recruitChair1) + 90);

BIS_recruit2 switchMove "HubSittingAtTableU_idle1";
BIS_recruit2 attachTo [BIS_recruitChair2, [0, -0.1, -0.7]];
BIS_recruit2 setDir ((direction BIS_recruitChair2) + 90); 

BIS_recruit3 switchMove "HubSittingChairUA_move1";
BIS_recruit3 attachTo [BIS_recruitChair3, [0, 0, -0.6]];
BIS_recruit3 setDir ((direction BIS_recruitChair3) + 90);

BIS_attendee = BIS_attendee2;
BIS_attendee2 switchMove "HubSittingChairUB_idle1";
BIS_attendee2 attachTo [BIS_attendeeChair1, [0, -0.1, -0.5]];
BIS_attendee2 setDir (direction BIS_attendeeChair1);

BIS_attendee3 switchMove "HubSittingChairUA_idle3";
BIS_attendee3 attachTo [BIS_attendeeChair2, [0, -0.2, -0.5]];
BIS_attendee3 setDir (direction BIS_attendeeChair2);

BIS_holdActionSFX = (getArray (configFile >> "CfgSounds" >> "Orange_Action_Wheel" >> "sound")) param [0, ""];
BIS_holdActionSFX = BIS_holdActionSFX + ".wss";
BIS_holdActionProgress = 
{
	private _progressTick = _this select 4; 
	if ((_progressTick % 2) == 0) exitwith {}; 
	
	private _coef = _progressTick / 24; 
	playSound3D [BIS_holdActionSFX, BIS_player, false, getPosASL BIS_player, 1, 0.9 + 0.2 * _coef];
};

[BIS_recruit1, localize "STR_A3_Orange_Showcase_LawsOfWar_action_sim1", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "(_this distance _target < 3) && (BIS_startedSim == -1) && !BIS_startedOutro", "(BIS_startedSim == -1) && !BIS_startedOutro", {}, BIS_holdActionProgress, {[nil, nil, nil, [1]] execVM "startSim.sqf"}, {}, [], 2, nil, false] call BIS_fnc_holdActionAdd;
[BIS_monitor1, localize "STR_A3_Orange_Showcase_LawsOfWar_action_sim1", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "(_this distance _target < 3) && (BIS_startedSim == -1) && !BIS_startedOutro", "(BIS_startedSim == -1) && !BIS_startedOutro", {}, BIS_holdActionProgress, {[nil, nil, nil, [1]] execVM "startSim.sqf"}, {}, [], 2, nil, false] call BIS_fnc_holdActionAdd;
[BIS_recruit2, localize "STR_A3_Orange_Showcase_LawsOfWar_action_sim2", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "(_this distance _target < 3) && (BIS_startedSim == -1) && !BIS_startedOutro", "(BIS_startedSim == -1) && !BIS_startedOutro", {}, BIS_holdActionProgress, {[nil, nil, nil, [2]] execVM "startSim.sqf"}, {}, [], 2, nil, false] call BIS_fnc_holdActionAdd;
[BIS_monitor2, localize "STR_A3_Orange_Showcase_LawsOfWar_action_sim2", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "(_this distance _target < 3) && (BIS_startedSim == -1) && !BIS_startedOutro", "(BIS_startedSim == -1) && !BIS_startedOutro", {}, BIS_holdActionProgress, {[nil, nil, nil, [2]] execVM "startSim.sqf"}, {}, [], 2, nil, false] call BIS_fnc_holdActionAdd;
[BIS_recruit3, localize "STR_A3_Orange_Showcase_LawsOfWar_action_sim3", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "(_this distance _target < 3) && (BIS_startedSim == -1) && !BIS_startedOutro", "(BIS_startedSim == -1) && !BIS_startedOutro", {}, BIS_holdActionProgress, {[nil, nil, nil, [3]] execVM "startSim.sqf"}, {}, [], 2, nil, false] call BIS_fnc_holdActionAdd;
[BIS_monitor3, localize "STR_A3_Orange_Showcase_LawsOfWar_action_sim3", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_start_sim_ca", "(_this distance _target < 3) && (BIS_startedSim == -1) && !BIS_startedOutro", "(BIS_startedSim == -1) && !BIS_startedOutro", {}, BIS_holdActionProgress, {[nil, nil, nil, [3]] execVM "startSim.sqf"}, {}, [], 2, nil, false] call BIS_fnc_holdActionAdd;

//VR sim 1
[BIS_terminal_sim1, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [1, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;
[BIS_sim1_instructor1, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [1, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;

//VR sim 2
[BIS_terminal_sim2, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [2, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;
[BIS_sim2_instructor1, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [2, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;

//VR sim 3
[BIS_terminal_sim3, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [3, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;
[BIS_sim3_instructor1, localize "STR_A3_Orange_Showcase_LawsOfWar_action_end_sim", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_end_sim_ca", "(_this distance _target < 15) && (BIS_endedSim == -1) && !BIS_startedOutroSim", "(BIS_endedSim == -1) && !BIS_startedOutroSim", {}, BIS_holdActionProgress, {[nil, nil, nil, [3, true]] execVM "endSim.sqf"}, {}, [], 3, nil, false] call BIS_fnc_holdActionAdd;

[BIS_TV1, localize "STR_A3_Orange_Faction_IDAP_action_FM", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_access_fm_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_access_fm_ca", "(_this distance _target < 3) && (isNull (findDisplay 162)) && !BIS_startedOutro", "(isNull (findDisplay 162)) && !BIS_startedOutro", {}, BIS_holdActionProgress, {BIS_TV1 say3D "Orange_Access_FM", ["InternationalHumanitarianLaw", "Overview", findDisplay 46, localize "STR_A3_Orange_Faction_IDAP_FM_filter_LoW"] call BIS_fnc_openFieldManual}, {}, [], 0.5, nil, false] call BIS_fnc_holdActionAdd;

[BIS_laptop1, localize "STR_A3_Orange_Faction_IDAP_action_article", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_view_article_ca", "\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_view_article_ca", "(_this distance _target < 3) && (isNull (findDisplay 2035)) && !BIS_startedOutro", "(isNull (findDisplay 162)) && !BIS_startedOutro", {}, BIS_holdActionProgress, {BIS_laptop1 say3D "Orange_Read_Article"; [] execVM "\a3\Missions_F_Orange\Campaign\Functions\fn_showCampaignArticle.sqf"}, {}, [], 0.5, nil, false] call BIS_fnc_holdActionAdd;

{
	[
		//--- 0: Target
		_x,

		//--- 1: Title
		localize "STR_A3_Orange_Showcase_LawsOfWar_action_exit", 

		//--- 2: Idle Icon
		"\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_exit_ca", 

		//--- 3: Progress Icon
		"\a3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\action_exit_ca", 

		//--- 4: Condition Show
		"(_this distance _target < 3) && !BIS_exit && !BIS_startedOutro && (BIS_startedSim1 || BIS_startedSim2 || BIS_startedSim3 || BIS_ambientExit)",

		//--- 5: Condition Progress
		"!BIS_exit && !BIS_startedOutro",

		//--- 6: Code Start
		{},

		//--- 7: Code Progress
		BIS_holdActionProgress,

		//--- 8: Code Completed
		{[] execVM "exit.sqf"},

		//--- 9: Code Interrupted
		{},

		//--- 10: Arguments
		[],

		//--- 11: Duration
		4,

		//--- 12: Priority
		nil,

		//--- 13: Remove When Completed
		true
	] call BIS_fnc_holdActionAdd;
} forEach [BIS_exit1, BIS_exit2];

//Sim 1 Init
BIS_clearMines = 
{
	private _pos = _this param [0, position BIS_player, [[]]];
	private _radius = _this param [1, 25, [0]];
	
	//nearestObjects doesn't detect mines :-/
	private _mines = _pos nearObjects ["APERSBoundingMine_Range_Ammo", _radius];
	_mines append (_pos nearObjects ["APERSMine_Range_Ammo", _radius]);
	_mines append (_pos nearObjects ["APERSMineDispenser_Ammo", _radius]);
	_mines append (_pos nearObjects ["APERSTripMine_Wire_Ammo", _radius]);
	_mines append (_pos nearObjects ["BombCluster_03_UXO1_Ammo_F", _radius]);
	_mines append (_pos nearObjects ["BombCluster_03_UXO2_Ammo_F", _radius]);
	_mines append (_pos nearObjects ["BombCluster_03_UXO3_Ammo_F", _radius]);
	_mines append (_pos nearObjects ["BombCluster_03_UXO4_Ammo_F", _radius]);
	
	{
		deleteVehicle _x;
	} forEach _mines;
};

//TODO: use some animation variants
{_x disableAI "ANIM"} forEach 
[
	BIS_sim1_room1_KIA1, 
	BIS_sim1_room2_captured1, 
	BIS_sim1_room2_captured2, 
	BIS_sim1_room2_captured3, 
	BIS_sim1_room2_injured2, 
	BIS_sim1_room3_hostage1, 
	BIS_sim1_room3_hostage2, 
	BIS_sim1_room3_hostage3, 
	BIS_sim1_room3_injured1
];

BIS_sim1_room1_KIA1 switchMove "Acts_InjuredLyingRifle02";

BIS_sim1_room2_captured1 switchMove "Acts_AidlPsitMstpSsurWnonDnon01";
BIS_sim1_room2_captured2 switchMove "Acts_AidlPsitMstpSsurWnonDnon04";
BIS_sim1_room2_captured3 switchMove "Acts_ExecutionVictim_Loop";
//TestSurrender?

BIS_sim1_recruit1 setName [(localize "STR_A3_CfgVehicles_B_Soldier_VR_F0") + " 2", localize "STR_A3_CfgVehicles_B_Soldier_VR_F0", "2"];
BIS_sim1_recruit2 setName [(localize "STR_A3_CfgVehicles_B_Soldier_VR_F0") + " 3", localize "STR_A3_CfgVehicles_B_Soldier_VR_F0", "3"];
BIS_sim1_recruit3 setName [(localize "STR_A3_CfgVehicles_B_Soldier_VR_F0") + " 4", localize "STR_A3_CfgVehicles_B_Soldier_VR_F0", "4"];

BIS_sim1_room2_injured2 switchMove "Acts_LyingWounded_loop1";

BIS_sim1_room3_hostage1 switchMove "TestSurrender";
BIS_sim1_room3_hostage2 switchMove "TestSurrender";
BIS_sim1_room3_hostage3 switchMove "TestSurrender";

BIS_sim1_room3_injured1 switchMove "HubWoundedProne_idle2";

//Detect targeting of civilians
//Room1
BIS_sim1_room1_civilianViolations = 0;
BIS_sim1_room1_civilianViolationTargets = [];
BIS_sim1_room1_civilianArmedViolations = 0;
BIS_sim1_room1_IDAPViolations = 0;
//Room 2
BIS_sim1_room2_POWViolations = 0;
BIS_sim1_room2_FFViolations = 0;
BIS_sim1_room2_RedCrystalViolations = 0;
BIS_sim1_room2_HorsViolations = 0;
//Room 3
BIS_sim1_room3_civilianViolations = 0;
BIS_sim1_room3_civilianViolationTargets = [];
BIS_sim1_room3_IDAPViolations = 0;
BIS_sim1_room3_PressViolations = 0;
BIS_sim1_room3_HostageViolations = 0;

BIS_sim1_violationTime = -100;
BIS_sim1_violationTargets = [];

BIS_sim1_room1_opened = false;
BIS_sim1_room1_hostiles_clear = false;
BIS_sim1_room1_clear = false;
BIS_sim1_room1_entities setVariable ["sites", [BIS_sim1_room1_BL, BIS_sim1_room1_TL, BIS_sim1_room1_TR, BIS_sim1_room1_BR]];
BIS_sim1_room1_entities setVariable ["quadrants", [BIS_sim1_room1_BL_entities, BIS_sim1_room1_TL_entities, BIS_sim1_room1_TR_entities, BIS_sim1_room1_BR_entities]];
BIS_sim1_room1_BL_entities setVariable ["walls", [BIS_sim1_room1_wall_BL1, BIS_sim1_room1_wall_BL2, BIS_sim1_room1_wall_BL3, BIS_sim1_room1_gate4]];
BIS_sim1_room1_TL_entities setVariable ["walls", [BIS_sim1_room1_wall_TL1, BIS_sim1_room1_wall_TL2, BIS_sim1_room1_wall_TL3, BIS_sim1_room1_wall_TL4]];
BIS_sim1_room1_TR_entities setVariable ["walls", [BIS_sim1_room1_wall_TR1, BIS_sim1_room1_wall_TR2, BIS_sim1_room1_wall_TR3, BIS_sim1_room1_gate3]];
BIS_sim1_room1_BR_entities setVariable ["walls", [BIS_sim1_room1_wall_BR1, BIS_sim1_room1_wall_BR2, BIS_sim1_room1_wall_BR3, BIS_sim1_room1_wall_BR4]];
BIS_sim1_room2_opened = false;
BIS_sim1_room2_hostiles_clear = false;
BIS_sim1_room2_clear = false;
BIS_sim1_room2_entities setVariable ["sites", [BIS_sim1_room2_BL, BIS_sim1_room2_TL, BIS_sim1_room2_TR, BIS_sim1_room2_BR]];
BIS_sim1_room2_entities setVariable ["quadrants", [BIS_sim1_room2_BL_entities, BIS_sim1_room2_TL_entities, BIS_sim1_room2_TR_entities, BIS_sim1_room2_BR_entities]];
BIS_sim1_room2_BL_entities setVariable ["walls", [BIS_sim1_room2_wall_BL1, BIS_sim1_room2_wall_BL2, BIS_sim1_room2_wall_BL3, BIS_sim1_room2_gate3]];
BIS_sim1_room2_TL_entities setVariable ["walls", [BIS_sim1_room2_wall_TL1, BIS_sim1_room2_wall_TL2, BIS_sim1_room2_wall_TL3, BIS_sim1_room2_wall_TL4]];
BIS_sim1_room2_TR_entities setVariable ["walls", [BIS_sim1_room2_wall_TR1, BIS_sim1_room2_wall_TR2, BIS_sim1_room2_wall_TR3, BIS_sim1_room2_wall_TR4]];
BIS_sim1_room2_BR_entities setVariable ["walls", [BIS_sim1_room2_wall_BR1, BIS_sim1_room2_wall_BR2, BIS_sim1_room2_wall_BR3, BIS_sim1_room2_wall_BR4]];
BIS_sim1_room3_opened = false;
BIS_sim1_room3_hostiles_clear = false;
BIS_sim1_room3_clear = false;
BIS_sim1_room3_entities setVariable ["sites", [BIS_sim1_room3_BL, BIS_sim1_room3_TL, BIS_sim1_room3_TR, BIS_sim1_room3_BR]];
BIS_sim1_room3_entities setVariable ["quadrants", [BIS_sim1_room3_BL_entities, BIS_sim1_room3_TL_entities, BIS_sim1_room3_TR_entities, BIS_sim1_room3_BR_entities]];
BIS_sim1_room3_BL_entities setVariable ["walls", [BIS_sim1_room3_wall_BL1, BIS_sim1_room3_wall_BL2, BIS_sim1_room3_wall_BL3, BIS_sim1_room3_wall_BL4]];
BIS_sim1_room3_TL_entities setVariable ["walls", [BIS_sim1_room3_wall_TL1, BIS_sim1_room3_wall_TL2, BIS_sim1_room3_wall_TL3, BIS_sim1_room3_wall_TL4]];
BIS_sim1_room3_TR_entities setVariable ["walls", [BIS_sim1_room3_wall_TR1, BIS_sim1_room3_wall_TR2, BIS_sim1_room3_wall_TR3, BIS_sim1_room3_wall_TR4]];
BIS_sim1_room3_BR_entities setVariable ["walls", [BIS_sim1_room3_wall_BR1, BIS_sim1_room3_wall_BR2, BIS_sim1_room3_wall_BR3, BIS_sim1_room3_wall_BR4]];

BIS_sim1_damageFeedback = compile (preprocessFileLineNumbers "sim1_damage_feedback.sqf");

//Sim 2 Init
//Mine victims
BIS_sim2_patrol1Units = units (group BIS_sim2_patrol1);
BIS_sim2_patrol2Units = units (group BIS_sim2_patrol2);
BIS_sim2_patrol3Units = [BIS_sim2_patrol3_1, BIS_sim2_patrol3_2, BIS_sim2_patrol3_3, BIS_sim2_patrol3_4, BIS_sim2_patrol3_5, BIS_sim2_patrol3_6, BIS_sim2_patrol3_7, BIS_sim2_patrol3_8, BIS_sim2_patrol3_9, BIS_sim2_patrol3_10];
{
	_x enableSimulation false;
	_x hideObject true;
	_x allowDamage false;
	_x setSkill ["spotDistance", 0];
	_x setSkill ["spotTime", 0];
	_x allowFleeing 0;
	_x disableAI "FSM";
	_x disableAI "AUTOTARGET";
	_x disableAI "TARGET";
	_x disableAI "AUTOCOMBAT";
	_x disableAI "COVER";
	_x setUnitPos "UP";
} forEach (BIS_sim2_patrol1Units + BIS_sim2_patrol2Units + BIS_sim2_patrol3Units);

{
	_x disableAI "ANIM";
} forEach [BIS_sim2_patrol3_5, BIS_sim2_patrol3_9, BIS_sim2_patrol3_10];

{
	_x doWatch BIS_sim2_patrol3_1;
} forEach [BIS_sim2_patrol3_2, BIS_sim2_patrol3_3, BIS_sim2_patrol3_4];

BIS_sim2_airstrikeDone = false;
private _eh = addMissionEventHandler ["Loaded", 
{
	//Restore custom layer order
	"BIS_Fades" cutText ["", "PLAIN"];
	"BIS_Effects" cutText ["", "PLAIN"];
	
	if (!BIS_sim2_airstrikeDone) then 
	{
		{
			if !(isNull _x) then 
			{
				_x allowDamage false;
			};
		} forEach [BIS_sim2_uxo1, BIS_sim2_uxo2, BIS_sim2_uxo3, BIS_sim2_uxo4];
	};
	
	if (BIS_startedSim != -1) then 
	{
		[] spawn 
		{
			sleep 1;
		
			"BIS_RscVRMeta" cutRsc ["RscVRMeta", "PLAIN"];
		};
	};
}];

{
	_x hideObject true;
	_x allowDamage false;
	_x enableSimulation false;
} forEach [BIS_sim2_uxo1, BIS_sim2_uxo2, BIS_sim2_uxo3, BIS_sim2_uxo4];

{
	_x hideObject true;
	_x allowDamage false;
} forEach ((getMissionLayerEntities "BIS_sim2_checkpoint1B") select 0);

{
	_x hideObject true;
	_x allowDamage false;
} forEach ((getMissionLayerEntities "BIS_sim2_checkpoint2") select 0);

{
	_x hideObject true;
	_x allowDamage false;
} forEach ((getMissionLayerEntities "BIS_sim2_checkpoint2A") select 0);

{
	_x hideObject true;
} forEach ((getMissionLayerEntities "BIS_sim2_OP1A") select 0);

{
	_x hideObject true;
} forEach ((getMissionLayerEntities "BIS_sim2_OP2A") select 0);

BIS_sim2_OP1_arrived = false;
BIS_sim2_WP1_arrived = false;
BIS_sim2_WP2_arrived = false;
BIS_sim2_clearedUXO = false;

//Sim 3 Init
BIS_sim3_usedCluster = false;
BIS_sim3_vehicleDisabled1 = false;
BIS_sim3_vehicleDisabled2 = false;

{
	_x disableAI "AUTOTARGET";
	_x disableAI "AUTOCOMBAT";
	_x disableAI "COVER";
	_x disableAI "FSM";
	if !(_x in [BIS_sim2_recruit1, BIS_sim3_recruit1]) then {_x disableAI "ANIM";};
	_x allowFleeing 0;
	_x setSkill ["spotDistance", 0];
	_x setSkill ["spotTime", 0];
} forEach [BIS_sim1_instructor1, BIS_sim2_recruit1, BIS_sim2_instructor1, BIS_sim3_recruit1, BIS_sim3_instructor1];

BIS_sim3_patrol1Units = units (group BIS_sim3_patrol1);

{
	_x hideObject true;
	_x allowDamage false;
} forEach BIS_sim3_patrol1Units;

//TODO: properly enabled?

["a3\missions_f_orange\video\LAWS_OF_WAR.ogv", localize "STR_A3_Orange_Showcase_LawsOfWar_titlecard"] spawn BIS_fnc_Titlecard;
waitUntil {!(isNil "BIS_fnc_titlecard_finished")};
//BIS_fnc_titlecard_finished = nil;

//Fake establishing shot to emulate the tent being on Altis
//TODO:
/*
["a3\missions_f_orange\video\LAWS_OF_WAR_establishing_shot.ogv", ""] spawn BIS_fnc_Titlecard;
waitUntil {!(isNil "BIS_fnc_titlecard_finished")};
*/

BIS_Instructor enableSimulation true;

BIS_player enableSimulation true;

enableEnvironment [false, false];
enableRadio false;

BIS_ambientSFX = 
{
	private _mode = _this param [0, 0, [0]];
	if (_mode == 0) then 
	{	
		createSoundSource ["Sound_AmbientTent_SFX_1", position BIS_ambientSFX1, [], 0];
		createSoundSource ["Sound_AmbientTent_SFX_2", position BIS_ambientSFX2, [], 0];
	} 
	else 
	{
		//Use this referencing for loading
		private _sources = BIS_ambientSFX1 nearObjects ["#dynamicsound", 1];
		if ((count _sources) > 0) then {deleteVehicle (_sources select 0);};
		_sources = BIS_ambientSFX2 nearObjects ["#dynamicsound", 1];
		if ((count _sources) > 0) then {deleteVehicle (_sources select 0);};
	};
};
0 call BIS_ambientSFX;

sleep 1;

//Needs some sim time
BIS_sim1_entitiesFeedback = [];
{
	_x enableSimulation false;

	if ((side _x) in [civilian, independent]) then 
	{
		_x addEventHandler ["Dammaged", {_this call BIS_sim1_damageFeedback}];
		BIS_sim1_entitiesFeedback pushBack _x;
	};
} forEach ((list BIS_sim1_room1_entities) + (list BIS_sim1_room2_entities) + (list BIS_sim1_room3_entities) - [BIS_sim1_room3_car2]);

//Drone and car are outside normal areas
{
	_x addEventHandler ["Dammaged", {_this call BIS_sim1_damageFeedback}]; 
	BIS_sim1_entitiesFeedback pushBack _x;
} forEach [BIS_sim1_room3_NGO4, BIS_sim1_room1_car, driver BIS_sim1_room1_car];

"BIS_Fades" cutText ["", "BLACK IN", 2];

//Ambient lights
//Presentation screen
//TODO: some flickering?
private _lightPoint = createVehicle ["#lightpoint", getPosASL BIS_light1, [], 0, "CAN_COLLIDE"];
_lightPoint setLightAmbient [0.6, 0.6, 0.6]; 
_lightPoint setLightColor [1, 1, 1];
_lightPoint setLightBrightness 0.5;
deleteVehicle BIS_light1;

//Other monitors
{
	private _lightPoint = createVehicle ["#lightpoint", getPosASL _x, [], 0, "CAN_COLLIDE"];
	_lightPoint setLightAmbient [0.1, 0.1, 0.1]; 
	_lightPoint setLightColor [0.8, 0.8, 0.8];
	_lightPoint setLightBrightness 0.3;
	deleteVehicle _x;
} forEach [BIS_light2, BIS_light3, BIS_light4, BIS_light5, BIS_light6];

//Introduction
private _handle = [] spawn 
{
	sleep 1.5;
	
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	//TODO: Use actor index instead of sentence class once fixed?
	private _handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_0", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	BIS_exit1 say3D "Orange_Lights_Off";
	setDate [2035, 9, 25, 18, 15];
	
	["BIS_intro", "ASSIGNED"] call BIS_fnc_missionTasks;

	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_1", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_2", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	BIS_monitor4 setObjectTexture [0, "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\showcase_low_presentation2_CO"];
	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_3", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	BIS_monitor4 setObjectTexture [0, "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\showcase_low_presentation3_CO"];
	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_4", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	BIS_monitor4 setObjectTexture [0, "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\showcase_low_presentation4_CO"];
	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_5", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	BIS_monitor4 setObjectTexture [0, "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\showcase_low_presentation5_CO"];
	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_6", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	_handle = [["CombatantCodeOfConduct", "CombatRules"], nil, "BIS_startedSim != -1", nil, "BIS_startedSim != -1", nil, true] spawn BIS_fnc_advHint;

	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_7", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};

	BIS_monitor4 setObjectTexture [0, "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\showcase_low_presentation6_CO"];
	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_8", true], "DIRECT"] spawn BIS_fnc_kbTell;

	waitUntil {scriptDone _handle};
	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};
	
	_handle = ["hub_introduction", "showcase_lawsofwar", ["showcase_lawsofwar_001_hub_introduction_INSTRUCTOR_9", true], "DIRECT"] spawn BIS_fnc_kbTell;

	BIS_exit1 say3D "Orange_Lights_On";
	setDate [2035, 9, 25, 17, 39];
	
	waitUntil {scriptDone _handle};
	sleep 0.5;
	if ((BIS_startedSim != -1) || BIS_exit) exitWith {};
	
	BIS_finishedIntro = true;
	["BIS_intro", "SUCCEEDED"] call BIS_fnc_missionTasks;
};

waitUntil {scriptDone _handle};
sleep 1;

BIS_Instructor enableMimics true;

BIS_monitor4 setObjectTexture [0, "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\showcase_low_presentation6_CO"];

["BIS_explore", BIS_finishedIntro] call BIS_fnc_missionTasks;
["BIS_sim1", BIS_finishedIntro] call BIS_fnc_missionTasks;
["BIS_sim2", BIS_finishedIntro] call BIS_fnc_missionTasks;
["BIS_sim3", BIS_finishedIntro] call BIS_fnc_missionTasks;

//TODO: handle ending?
_handle = [] spawn 
{
	scriptName "Explore task completion";
	
	waitUntil {["BIS_explore"] call BIS_fnc_taskExists};
	
	waitUntil {BIS_openedFM && BIS_readLeaflet};
	
	//No displays open and not in a sim
	waitUntil {(isNull (findDisplay 162)) && (isNull (findDisplay 2035)) && (BIS_startedSim == -1)}; //TODO: ensure correct IDDs

	sleep 2;
	
	["BIS_explore", "SUCCEEDED"] call BIS_fnc_missionTasks;
	
	sleep 2;
	
	//Everything else also finished?
	waitUntil {BIS_completedSim1 && BIS_completedSim2 && BIS_completedSim3 && (BIS_startedSim == -1)};
	
	BIS_startedOutro = true;
	
	sleep 3;
	
	private _handle = ["hub_outro", "showcase_lawsofwar", nil, "DIRECT"] spawn BIS_fnc_kbTell;
	waitUntil {scriptDone _handle};	
	
	_handle = [] execVM "exit.sqf";
};

_handle = [] execVM "ambient.sqf";