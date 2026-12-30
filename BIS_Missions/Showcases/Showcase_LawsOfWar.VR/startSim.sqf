private _sim = (_this select 3) param [0, 0, [0]]; //TODO: convert to normal params now addAction is not needed?
private _started = missionNamespace getVariable ["BIS_startedSim" + (str _sim), false];
private _monitor = [BIS_monitor1, BIS_monitor2, BIS_monitor3] select (_sim - 1);

if (!_started && !BIS_exit) then 
{
	BIS_player say3D "Orange_Start_Sim";

	BIS_startedSim = _sim;
	missionNamespace setVariable ["BIS_startedSim" + (str _sim), true];
	BIS_endedSim = -1;
	BIS_startedOutroSim = false;
	
	BIS_guide = [BIS_sim1_instructor1, BIS_sim2_instructor1, BIS_sim3_instructor1] select (_sim - 1); //Different entities share one actor
	
	BIS_hintPool = BIS_hintPool - [4 + _sim]; //Remove hint about this sim from the pool
	
	"BIS_Fades" cutText ["", "BLACK OUT", 0.2];
	private _effectID = 1 + (floor (random 3));
	private _videoFile = "A3\Missions_F_Bootcamp\video\VR_GenericTransition_" + (str _effectID) + ".ogv";
	private _video = [_videoFile] spawn BIS_fnc_playVideo;
	playSound ("Transition" + (str _effectID));
	sleep 1;

	BIS_player enableSimulation false;
	
	2 fadeSound 0;
	2 fadeSpeech 0;
	
	"" call BIS_fnc_showSubtitle;
	
	private _titleImage = ["A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\noncombatants_CA", "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\mines_CA", "A3\Missions_F_Orange\Data\Img\Showcase_LawsOfWar\strikes_CA"] select (_sim - 1);
	private _title = toUpper ([localize "STR_A3_Orange_Showcase_LawsOfWar_sim1_title", localize "STR_A3_Orange_Showcase_LawsOfWar_sim2_title", localize "STR_A3_Orange_Showcase_LawsOfWar_sim3_title"] select (_sim - 1));
	_title = "<t color='#215762'>" + _title + "</t>";
	
	private _handle = ["<t align='center' size='5' shadow='0'><img image='" + _titleImage + "' /></t><br />" + (toUpper (localize "STR_A3_Orange_Showcase_LawsOfWar_sim_start")) + "<br />" + _title, 0, 0.3, 2, 0.5, 0, 1000] spawn BIS_fnc_dynamicText;

	_handle = [] execVM ("sim" + (str _sim) + ".sqf");

	private _marker = ("BIS_marker_sim" + (str _sim));
	private _pos = markerPos _marker;
	if (_sim == 3) then {_pos set [2, 24.5];};
	BIS_player setPos _pos; //TODO: safety
	BIS_player setDir (markerDir _marker);
	BIS_player playActionNow "PlayerStand";

	BIS_player forceAddUniform "U_I_Protagonist_VR";
	BIS_player addGoggles "G_Goggles_VR";
	BIS_player addVest "V_PlateCarrierIA2_dgtl";
	for "_i" from 1 to 3 do {BIS_player addItemToVest "FirstAidKit";};

	if (_sim in [1, 2]) then 
	{
		BIS_player addBackpack "I_Fieldpack_oli_LAT";
		clearAllItemsFromBackpack BIS_player;
	};
	if (_sim == 1) then 
	{
		for "_i" from 1 to 3 do {BIS_player addItemToUniform "30Rnd_556x45_Stanag";};
		for "_i" from 1 to 3 do {BIS_player addItemToUniform "9Rnd_45ACP_Mag";};
		
		for "_i" from 1 to 6 do {BIS_player addItemToVest "30Rnd_556x45_Stanag";};
		for "_i" from 1 to 2 do {BIS_player addItemToVest "9Rnd_45ACP_Mag";};
		for "_i" from 1 to 2 do {BIS_player addItemToVest "HandGrenade";};	
		for "_i" from 1 to 5 do {BIS_player addItemToVest "1Rnd_HE_Grenade_shell";};
		
		for "_i" from 1 to 2 do {BIS_player addItemToBackpack "NLAW_F";};

		BIS_player addWeapon "arifle_Mk20_GL_F";
		BIS_player addWeapon "launch_NLAW_F";
	};
	if (_sim == 2) then 
	{
		BIS_player addWeapon "arifle_Mk20_F";
		BIS_player addPrimaryWeaponItem "acc_flashlight";
	};
	if (_sim in [1, 2]) then 
	{
		BIS_player addPrimaryWeaponItem "optic_ACO_grn";
		BIS_player addWeapon "hgun_ACPC2_F";
		
		BIS_player switchMove "amovpercmstpslowwrfldnon";
		//BIS_player action ["WeaponOnBack", BIS_player];

		BIS_player addHeadgear "H_HelmetIA";
	};
	if (_sim == 3) then 
	{
		BIS_player addItemToVest "Laserbatteries";
		BIS_player addWeapon "Laserdesignator_03";
		
		BIS_player addHeadgear "H_Booniehat_dgtl";
	};
	
	BIS_playerSimLoadout = getUnitLoadout BIS_player;
	
	//We don't want these mines restored on respawn
	if (_sim == 2) then 
	{
		for "_i" from 1 to 2 do {BIS_player addItemToBackpack "APERSBoundingMine_Range_Mag";};
		for "_i" from 1 to 4 do {BIS_player addItemToBackpack "APERSMine_Range_Mag";};
	};

	sleep 0.5;
	
	//TODO: Handle performance issue better?
	if (_sim == 3) then 
	{
		setDate [2035, 9, 25, 17, 48];
		0 setFog [0.8, 0.2, 6];
	} 
	else 
	{
		setDate [2035, 9, 25, 12, 15];
		0 setFog [0, 0, 0];
	};	
	0 setOvercast 0;
	
	sleep 3.5;

	[] spawn BIS_simZoneRestriction;
	[] spawn BIS_simGearRestriction;
	
	if (!isNull BIS_instructorBlocker1) then 
	{
		BIS_Instructor switchMove "";
		deleteVehicle BIS_instructorBlocker1;
	};
	
	//Fairly rare 'Easter Egg'
	if (!BIS_updateStation && ((random 1) >= 0.8)) then 
	{
		BIS_updateStation = true;
		
		_monitor setObjectTexture [0, "A3\missions_f_orange\data\img\Showcase_LawsOfWar\monitor_vr_updating_na_CO"];
		_monitor setVariable ["BIS_updateStation", true];
	} 
	else 
	{
		_monitor setObjectTexture [0, "A3\missions_f_orange\data\img\Showcase_LawsOfWar\monitor_vr_sim" + (str _sim) + "_na_CO"];
	};

	1 call BIS_ambientSFX;
	enableEnvironment [false, true];
	enableRadio true;
	2 fadeSound 1;
	2 fadeSpeech 1;
	BIS_player allowDamage true;
	selectNoPlayer; //Reset view
	selectPlayer BIS_player;	
	BIS_player enableSimulation true;
	
	"BIS_Fades" cutText ["", "BLACK IN", 1];
	"BIS_Effects" cutRsc ["RscStatic", "PLAIN"];
	playSound "RscDisplayCurator_visionMode";

	if (!BIS_finishedIntro) then {["BIS_intro", "CANCELED"] call BIS_fnc_missionTasks;};

	private _task = "BIS_sim" + (str _sim);
	waitUntil {[_task] call BIS_fnc_taskExists};
	[_task, "ASSIGNED"] call BIS_fnc_missionTasks;
	
	sleep 1;
	
	"BIS_RscVRMeta" cutRsc ["RscVRMeta", "PLAIN"];
} 
else 
{
	private _sentence = "";
	if (_monitor getVariable ["BIS_updateStation", false]) then 
	{
		_sentence = "showcase_lawsofwar_013_hub_hints_INSTRUCTOR_2"
	} 
	else 
	{
		_sentence = selectRandom ["showcase_lawsofwar_013_hub_hints_INSTRUCTOR_0", "showcase_lawsofwar_013_hub_hints_INSTRUCTOR_1", "showcase_lawsofwar_013_hub_hints_INSTRUCTOR_3"];
	};
	private _handle = ["hub_hints", "showcase_lawsofwar", [_sentence, true], "DIRECT"] spawn BIS_fnc_kbTell;
};

true