// Lock Heli Positions

{

	BIS_heli lockCargo [_x, true]; 

} forEach [

0, 1, 2, 3, 4

];

// LZ Animations

{ 
 
	(_x select 0) disableAI "ALL"; 
	(_x select 0) switchMove (_x select 1); 
	(_x select 0) attachTo [BIS_bravoAttachment, (_x select 2)]; 
	(_x select 0) setDir (_x select 3); 
	(_x select 0) disableAI "RadioProtocol";
	(_x select 0) enableSimulation true;
	(_x select 0) hideObject false;
 
} forEach [ 
 
	[BIS_bravoRifleman, "viper_crouchLoop", [-5,-2,0], 310],  
	[BIS_bravoAutorifleman, "viperSgt_crouchLoop", [1,3,0], 330],  
	[BIS_bravoGrenadier, "HubStanding_idle1", [7.25,0.85,0], 240],  
	[BIS_bravoSoldier1, "InBaseMoves_patrolling2", [16.5,-5.5,0.075], 230],  
	[BIS_bravoSoldier2, "Acts_AidlPercMstpSloWWrflDnon_warmup_8_loop", [18,-6.25,0.105], 150],  
	[BIS_bravoSoldier3, "Acts_AidlPercMstpSloWWrflDnon_warmup_2_loop", [1.5,-17,0], 120],  
	[BIS_bravoSoldier4, "Acts_GetAttention_Loop", [7,3,0.015], 180],  
	[BIS_bravoSoldier5, "Acts_AidlPercMstpSloWWrflDnon_warmup_3_loop", [20.5,-0.5,0.125], 0],  
	[BIS_bravoSoldier6, "Acts_AidlPercMstpSloWWrflDnon_warmup_1_loop", [19.5,3,0.125], 0],  
	[BIS_ambientFIA1, "Acts_Briefing_SC_StartLoop", [22,3,0.11], 120],  
	[BIS_ambientFIA2, "HubSittingChairC_move1", [21.5,4.95,0.125], 220],  
	[BIS_ambientCivilian, "HubStandingUC_idle2", [20,4,0.125], 180],  
	[BIS_ambientPrisoner1, "Acts_ExecutionVictim_Loop", [21,1,0.12], 0],  
	[BIS_ambientPrisoner2, "Acts_ExecutionVictim_Loop", [21.85,0.45,0.12], 0]  

]; 

// Reveal Composition

{

	_x hideObject false;

} forEach (getMissionLayerEntities "Bravo_Team" select 0);
 
// Short Pause

sleep 2;

// Detach Units for Optimization and Phsyics

{

	detach _x;

} forEach [

	BIS_bravoRifleman,
	BIS_bravoAutorifleman, 
	BIS_bravoGrenadier,
	BIS_bravoSoldier1, 
	BIS_bravoSoldier2,
	BIS_bravoSoldier3,
	BIS_bravoSoldier4,
	BIS_bravoSoldier5,
	BIS_bravoSoldier6,
	BIS_ambientPrisoner1,
	BIS_ambientPrisoner2,
	BIS_ambientFIA1,
	BIS_ambientFIA2,
	BIS_ambientCivilian

];

// Handle Animation Speeds

BIS_ambientPrisoner1 setAnimSpeedCoef 0.25;
BIS_bravoGrenadier setAnimSpeedCoef 0.25;

// Wait Until Helicopter is Near

waitUntil {

	BIS_heli distance BIS_bravoGrenadier < 150;

};

// Handle Grenadier Animations

BIS_bravoGrenadier setAnimSpeedCoef 1;

BIS_bravoGrenadier enableAI "ANIM";

sleep 2;

BIS_bravoGrenadier disableAI "ANIM";

BIS_bravoGrenadier playMove "acts_millerChooper_in";

BIS_bravoGrenadier setAnimSpeedCoef 1;

sleep 4;

BIS_bravoGrenadier playMoveNow "acts_millerChopper_loop";

sleep 5;

BIS_bravoGrenadier switchMove "acts_millerChopper_out";

sleep 4;

BIS_bravoGrenadier enableAI "ANIM";

// Move Squad into Helicopter

waitUntil {

	player in BIS_heli;
	
};

{

	BIS_heli lockCargo [_x, false]; 

} forEach [

0, 1, 2, 3, 4

];

{

	_x removeEventHandler ["AnimDone", 0];
	
} forEach [

	BIS_bravoAutorifleman,
	BIS_bravoRifleman

];

BIS_specialist moveInCargo [BIS_heli, 2];
BIS_bravoGrenadier moveInCargo [BIS_heli, 0]; 
BIS_bravoAutorifleman moveInCargo [BIS_heli, 4];
BIS_bravoRifleman moveInCargo [BIS_heli, 3];

// Disable Voices

{
	_x setSpeaker "NoVoice"
	
} forEach [

	BIS_bravoGrenadier,
	BIS_bravoAutorifleman,
	BIS_bravoRifleman

];

// Disable FFV

{
	
	BIS_heli enablePersonTurret [[_x], false];
	
} forEach [0, 1, 2, 3, 4, 5];

// Short Pause

sleep 5;

// Complete Fifth Task

["BIS_tskMove", "SUCCEEDED"] call BIS_fnc_missionTasks;