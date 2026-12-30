// Variables

_farmUnits = [

	BIS_farmer,
	BIS_farmOfficer,
	BIS_farmCrew1,
	BIS_farmCrew2,
	BIS_farmCrew3,
	BIS_farmSoldier1,
	BIS_farmSoldier2,
	BIS_farmSoldier3,
	BIS_farmSoldier4,
	BIS_farmSoldier5,
	BIS_farmSoldier6,
	BIS_farmSoldier7,
	BIS_farmSoldier8,
	BIS_farmSoldier9,
	BIS_farmSoldier10,
	BIS_farmSoldier11,
	BIS_farmSoldier12,
	BIS_farmSoldier13,
	BIS_farmSoldier14,
	BIS_farmSoldier15

];

// Disable AI

{

	_x disableAI "ANIM";
	_x hideObject true;
	_x enableSimulation false;
	
} forEach _farmUnits;

waitUntil {player distance BIS_attachmentFarm < 1200};

// Disable AI

{

	_x hideObject false;
	_x enableSimulation true;
	
} forEach _farmUnits;

// Play Animations

BIS_farmer switchMove "Acts_StandingSpeakingUnarmed"; 
BIS_farmer attachTo [BIS_attachmentFarm, [-21,14,0]]; 
BIS_farmer setDir 50; 

BIS_farmOfficer playMove "Acts_Ambient_Defensive"; 
BIS_farmOfficer attachTo [BIS_attachmentFarm, [-20.15,14.95,0]]; 
BIS_farmOfficer setDir 220; 

_farmOfficerAnim = [] spawn {

	sleep 5.9; 
	
	BIS_farmOfficer playMove "Acts_Peering_Back"; 
	
	sleep 6; 
	
	BIS_farmOfficer playMove "Acts_Pointing_Back"
	
}; 

BIS_farmSoldier1 switchMove "Acts_AidlPercMstpSloWWrflDnon_warmup_1_loop";

BIS_farmSoldier2 switchMove "Acts_Ambient_Shoelaces"; 
BIS_farmSoldier2 attachTo [BIS_attachmentFarm, [10,-0.5,0]]; 

BIS_farmSoldier3 switchMove "Acts_Helping_Wake_Up_2"; 
BIS_farmSoldier3 attachTo [BIS_attachmentFarm, [10.7,0.9,-0.01]]; 
BIS_farmSoldier3 setDir 220;

BIS_farmSoldier4 switchMove "Acts_Commenting_On_Fight_loop"; 
BIS_farmSoldier4 attachTo [BIS_attachmentFarm, [-7,20,0.1]]; 
BIS_farmSoldier4 setDir 300;

BIS_farmSoldier5 switchMove "Acts_ComingInSpeakingWalkingOut_4"; 
BIS_farmSoldier5 attachTo [BIS_attachmentFarm, [-8.19,19,0.13]];

BIS_farmSoldier6 switchMove "Acts_Stargazer"; 
BIS_farmSoldier6 attachTo [BIS_attachmentFarm, [-1,26,1.98]]; 
BIS_farmSoldier6 setDir 60;

BIS_farmSoldier7 switchMove "LHD_krajPaluby"; 
BIS_farmSoldier7 attachTo [BIS_attachmentFarm, [-20,4,0]]; 
BIS_farmSoldier7 setDir 280;

BIS_farmSoldier8 switchMove "Acts_Executioner_standing"; 

_farmSoldier1Anim = [] spawn {

	sleep 6; 
	BIS_farmSoldier8 switchMove "Acts_Executioner_Squat"
	
}; 

BIS_farmSoldier8 attachTo [BIS_attachmentFarm, [-53,6,-0.4]];

BIS_farmSoldier9 switchMove "passenger_flatground_3_Idle_Pistol_Idling"; 
BIS_farmSoldier9 attachTo [BIS_attachmentFarm, [-20.5,-5.1,0]]; 
BIS_farmSoldier9 setDir 340;

BIS_farmSoldier10 switchMove "passenger_flatground_2_Idle_Pistol_Idling"; 
BIS_farmSoldier10 attachTo [BIS_attachmentFarm, [-21.05,-5.5,0.05]]; 
BIS_farmSoldier10 setDir 340;

BIS_farmSoldier11 switchMove "Acts_welcomeOnHUB05_AIWalk_3"; 
BIS_farmSoldier11 attachTo [BIS_attachmentFarm, [-32.05,-5.5,0]]; 
BIS_farmSoldier11 setDir 340;

BIS_farmSoldier12 switchMove "Acts_welcomeOnHUB05_PlayerWalk_3";
BIS_farmSoldier12 attachTo [BIS_farmSoldier11, [-0.25,-1.5,0]]; 
BIS_farmSoldier12 setDir 340; 

BIS_farmSoldier12 addEventHandler ["AnimDone", {

	BIS_farmSoldier12 switchMove "Acts_welcomeOnHUB05_PlayerWalk_4"; 
	
}];

BIS_farmSoldier13 switchMove "InBaseMoves_patrolling1"; 

BIS_farmSoldier14 switchMove "AmovPercMwlkSlowWrflDf_v2";

BIS_farmSoldier15 switchMove "Acts_millerCamp_B"; 

BIS_farmCrew1 switchMove "Acts_AidlPercMstpSnonWnonDnon_warmup_2_loop"; 
BIS_farmCrew1 attachTo [BIS_attachmentFarm, [15,10.7,1.975]]; 
BIS_farmCrew1 setDir 230; 

BIS_farmCrew2 switchMove "Acts_Watching_Fire_Loop"; 
BIS_farmCrew2 attachTo [BIS_attachmentFarm, [12,9,0.12]]; 
BIS_farmCrew2 setDir 50;

BIS_farmCrew3 switchMove "InBaseMoves_Lean1"; 
BIS_farmCrew3 attachTo [BIS_attachmentFarm, [15,14.2,0.14]];
BIS_farmCrew3 setDir 270;

BIS_deadGoat attachTo [BIS_deadGoatPos, [0.4,0,0]];
BIS_deadGoat switchMove "Goat_dead"; 
BIS_goat attachTo [BIS_goatPos, [0,2.6,0]]; 
BIS_goat setDir 180;

// Short Pause

sleep 2;

// Disable AI for Optimization

{

	detach _x;
	
} forEach [

	BIS_farmer,
	BIS_farmOfficer,
	BIS_farmCrew2,
	BIS_farmSoldier4,
	BIS_farmSoldier5,
	BIS_farmSoldier7,
	BIS_farmSoldier8,
	BIS_farmSoldier11,
	BIS_farmSoldier13,
	BIS_farmSoldier14,
	BIS_farmSoldier15

];

waitUntil {player distance BIS_attachmentFarm > 1300};

{

	deleteVehicle _x;

} forEach (getMissionLayerEntities "Farm_Composition" select 0);