// Assemble Displays

BIS_composition1 setDir 90; 
BIS_composition2 setDir 90; 

BIS_display = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Diorama_Base_01_Simple.p3d", getPos BIS_composition1];

BIS_cube = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Felt_Cube_Simple.p3d", getPos BIS_composition1];

BIS_display attachTo [BIS_composition1, [0,0.5,0.45]]; 
BIS_coffin attachTo [BIS_composition1, [-0.4,0.15,0]]; 
BIS_wreath attachTo [BIS_composition1, [0.45,-0.5,0.405]]; 
BIS_wreath setDir 105; 
BIS_wreath setObjectScale 0.75;  
BIS_cube attachTo [BIS_composition1, [-0.15,1.615,-0.055]]; 
BIS_cube setDir 45; 
BIS_frame attachTo [BIS_cube, [0.025,0,0.425]];  
BIS_frame setDir 140; 
BIS_frame setVectorUp [0.24,0.2,1];
BIS_frame setObjectScale 1.65;
[BIS_composition1, [-0.435,-0.4,0.4]];  
BIS_flowers setDir 355;  
BIS_flowers setVectorUp [0.2,0.25,1];

// Eddie in Coffin

BIS_eddie animate ["arm3_Forward", 0.8];
BIS_eddie animate ["arm2_Forward", 0.975];  
BIS_eddie attachTo [BIS_coffin, [0,0.1,-0.1]]; 
BIS_eddie setVectorUp [0,0.3,-1]; 
BIS_eddie setObjectScale 0.85;
//Removing all actions
BIS_eddie enableWeaponDisassembly false;
BIS_eddie setFuel 0;
BIS_eddie enableSimulation false;
BIS_eddie setDamage 1;
BIS_eddie setDamage 0;
BIS_coffin lockInventory true;
BIS_screwdriver attachTo [BIS_coffin, [0.175,0.35,-0.0925]]; 
BIS_screwdriver setDir 315;

BIS_display2 = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Diorama_Base_02_Simple.p3d", getPos BIS_composition2];

BIS_displaySupport = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Diorama_Support_01_Simple.p3d", getPos BIS_composition2];

BIS_display2 attachTo [BIS_composition2, [0,0.5,0.45]];  
BIS_stomper attachTo [BIS_display2, [-0.24,0.15,0.265]]; 
BIS_stomper setDir 340; 
BIS_stomper enableSimulation false; 
BIS_stomper setObjectScale 0.5; 

BIS_displaySupport attachTo [BIS_composition2, [-0.3,-0.75,0.225]]; 
BIS_falcon enableSimulation false; 
BIS_falcon attachTo [BIS_displaySupport, [0,0,0.5]]; 
BIS_falcon setDir 310; 
BIS_falcon setObjectScale 0.15; 

BIS_stomper animateSource ["Turret", 0]; 
BIS_stomper animateSource ["MainTurret", rad 50, true]; 
BIS_stomper animateSource ["MainGun", rad 5, true]; 

// Assemble Small Displays

// deleteVehicle BIS_smallDisplayDiorama1;
BIS_smallDisplayDiorama1 = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Felt_Cube_Large_Simple.p3d", getPos BIS_smallDisplay1];
BIS_smallDisplayDiorama1 attachTo [BIS_smallDisplay1, [0,0,0.025]]; 
BIS_smallDisplayDiorama1 setDir 45; 
BIS_smallDisplayDiorama1 setObjectScale 1; 


BIS_ctrgModel attachTo [BIS_smallDisplay1, [0.05,0,0.485]]; 
BIS_smallDisplay1 enableSimulation false; 
BIS_ctrgModel switchMove "Acts_Breakout_Rifleman_5"; 
BIS_displayBase1 attachTo [BIS_smallDisplay1, [0,0,0.485]]; 
BIS_ctrgModel setDir 270; 
BIS_displayBase1 setObjectScale 0.3; 
BIS_ctrgModel setObjectScale 0.75; 

// deleteVehicle BIS_smallDisplayDiorama2;

BIS_smallDisplayDiorama2 = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Felt_Cube_Large_Simple.p3d", getPos BIS_smallDisplay2];
BIS_smallDisplayDiorama2 attachTo [BIS_smallDisplay2, [0,0,0.025]]; 
BIS_smallDisplayDiorama2 setDir 45; 
BIS_smallDisplayDiorama2 setObjectScale 1;  

BIS_viperModel attachTo [BIS_smallDisplay2, [0,0,0.485]]; 
BIS_smallDisplay2 enableSimulation false; 
BIS_viperModel switchMove "Acts_NATOCommanderArrival_Larkin_7"; 
BIS_displayBase2 attachTo [BIS_smallDisplay2, [0,0,0.485]]; 
BIS_viperModel setDir 40; 
BIS_displayBase2 setObjectScale 0.3; 
BIS_viperModel setObjectScale 0.75; 

// deleteVehicle BIS_smallDisplayDiorama3;

BIS_smallDisplayDiorama3 = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Felt_Cube_Large_Simple.p3d", getPos BIS_smallDisplay3];
BIS_smallDisplayDiorama3 attachTo [BIS_smallDisplay3, [0,0,0.025]]; 
BIS_smallDisplayDiorama3 setDir 45; 
BIS_smallDisplayDiorama3 setObjectScale 1; 

// deleteVehicle BIS_smallDisplaySupport1;
BIS_smallDisplaySupport1 = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Diorama_Support_01_Simple.p3d", getPos BIS_smallDisplay3];

BIS_smallDisplaySupport1 attachTo [BIS_smallDisplayDiorama3, [0,0,0.95]];  
BIS_smallDisplaySupport1 setObjectScale 1; 
BIS_sentinel attachTo [BIS_smallDisplaySupport1, [0,0,0.6]]; 
BIS_sentinel setDir 280; BIS_sentinel setVectorUp [0.075,-0.055,1]; 
BIS_sentinel setObjectScale 0.125; 
BIS_sentinel lockInventory true; 
BIS_smallDisplayDiorama3 enableSimulation false; 
BIS_sentinel engineOn false;

// deleteVehicle BIS_smallDisplayDiorama4;

BIS_smallDisplayDiorama4 = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Felt_Cube_Large_Simple.p3d", getPos BIS_smallDisplay4];
BIS_smallDisplayDiorama4 attachTo [BIS_smallDisplay4, [0,0,0.025]]; 
BIS_smallDisplayDiorama4 setDir 45; 
BIS_smallDisplayDiorama4 setObjectScale 1; 

// deleteVehicle BIS_smallDisplaySupport2;
BIS_smallDisplaySupport2 = createSimpleObject ["a3\Missions_F_AoW\Data\Objects\Diorama_Support_01_Simple.p3d", getPos BIS_smallDisplay4];

BIS_smallDisplaySupport2 attachTo [BIS_smallDisplayDiorama4, [0,0,0.95]];  
BIS_smallDisplaySupport2 setObjectScale 1; 
 
BIS_greyhawk attachTo [BIS_smallDisplaySupport2, [0,0.05,0.65]]; 
BIS_greyhawk setDir 340; 
BIS_greyhawk setVectorUp [0.175,-0.055,1]; 
BIS_greyhawk setObjectScale 0.2; 
BIS_greyhawk lockInventory true; 
BIS_smallDisplayDiorama4 enableSimulation false; 
BIS_greyhawk engineOn false; 
BIS_smallDisplay4 enableSimulation false;

// Slightly Scale Chair for Character Clipping

BIS_chair attachTo [BIS_idapWorker1, [0,-0.085,0.465]]; 
BIS_chair setDir 180; 
BIS_chair setObjectScale 0.925;

_eddieAnimFix = [] spawn {

	sleep 5;
	
	BIS_composition1 enableSimulation false;
	
};
