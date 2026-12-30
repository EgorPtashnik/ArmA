// Variables

_campUnits = [

	BIS_campWorker1,
	BIS_campWorker2,
	BIS_campWorker3,
	BIS_campWorker4,
	BIS_campWorker5,
	BIS_campWorker6,
	BIS_campCivilian1,
	BIS_campCivilian2,
	BIS_campCivilian3,
	BIS_campCivilian4,
	BIS_campCivilian5,
	BIS_campCivilian6
];

// Disable AI

{

	_x disableAI "ANIM";
	_x hideObject true;
	_x enableSimulation false;
	
} forEach _campUnits;

waitUntil {player distance BIS_attachmentCamp < 1200};

{

	_x hideObject false;

} forEach (getMissionLayerEntities "Camp_Composition" select 0);

waitUntil {player distance BIS_attachmentCamp < 700};

// Disable AI

{

	_x hideObject false;
	_x enableSimulation true;
	_x enableMimics false;
	
} forEach _campUnits;

// Play Animations

BIS_campWorker1 switchMove "HubSittingChairUA_move1"; 
BIS_campWorker1 attachTo [BIS_attachmentCamp, [-3.4,7,0.1]]; 
BIS_campWorker1 setDir 270; 

BIS_campWorker2 switchMove "HubStandingUC_idle2"; 
BIS_campWorker2 attachTo [BIS_attachmentCamp, [-4.4,7,0.1]]; 
BIS_campWorker2 setDir 70;

BIS_campWorker3 switchMove "HubSpectator_walkU";

BIS_campWorker4 switchMove "HubSittingChairUB_move1"; 
BIS_campWorker4 attachTo [BIS_attachmentCamp, [0,-7.9,0]];

BIS_campWorker5 switchMove "Acts_CivilListening_1"; 
BIS_campWorker5 attachTo [BIS_attachmentCamp, [0,-5.5,0]]; 
BIS_campWorker5 setDir 150;

BIS_campWorker6 switchMove "Acts_CivilListening_2"; 
BIS_campWorker6 attachTo [BIS_attachmentCamp, [29.5,-57.25,-0.625]];
BIS_campWorker6 setDir 50;

BIS_campCivilian1 switchMove "InBaseMoves_repairVehicleKnl"; 
BIS_campCivilian1 attachTo [BIS_attachmentCamp, [-12.1,-49,0.04]]; 
BIS_campCivilian1 setDir 320;

BIS_campCivilian2 switchMove "InBaseMoves_assemblingVehicleErc";
BIS_campCivilian2 attachTo [BIS_attachmentCamp, [13.5,-30.85,0.04]];
BIS_campCivilian2 setDir 45;

BIS_campCivilian3 switchMove "HubSittingChairUB_move1"; 
BIS_campCivilian3 attachTo [BIS_attachmentCamp, [30.75,-56.25,-0.63]]; 
BIS_campCivilian3 setDir 225;

BIS_campCivilian4 switchMove "Acts_LyingWounded_loop2"; 
BIS_campCivilian4 attachTo [BIS_attachmentCamp, [26.15,-60.85,-0.14]];
BIS_campCivilian4 setDir 315;

BIS_campCivilian5 switchMove "Acts_LyingWounded_loop3"; 
BIS_campCivilian5 attachTo [BIS_attachmentCamp, [24.45,-62.35,-0.1]];
BIS_campCivilian5 setDir 320;

BIS_campCivilian6 switchMove "HubSpectator_walkU"; 

// Short Pause

sleep 2;

// Disable AI for Optimization

{

	detach _x;
	
} forEach [

	BIS_campWorker2,
	BIS_campWorker5,
	BIS_campWorker6
];

waitUntil {player distance BIS_attachmentCamp > 700};

{

	deleteVehicle _x;

} forEach (getMissionLayerEntities "Camp_Composition" select 0);