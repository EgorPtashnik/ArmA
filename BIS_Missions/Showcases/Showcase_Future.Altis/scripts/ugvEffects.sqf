/*

// deleteVehicle BIS_stomperLight;
 
BIS_stomperLight = "#lightpoint" createVehicle [0,0,0];     
BIS_stomperLight setLightBrightness 4;    
BIS_stomperLight setLightAmbient [0.5,0,0];     
BIS_stomperLight setLightColor [5,0,0];     
BIS_stomperLight lightAttachObject [BIS_ugvAttachment, [1.185,-2.145,1.145]];     
BIS_stomperLight setLightAttenuation [0.05,0.5,0.5,0.5,0.015,0.055];   
BIS_stomperLight setLightDayLight true; 
 
// deleteVehicle BIS_stomperLightGlow;
  
BIS_stomperLightGlow = "#lightpoint" createVehicle [0,0,0];    
BIS_stomperLightGlow setLightBrightness 1.15;   
BIS_stomperLightGlow setLightAmbient [0.5,0,0];    
BIS_stomperLightGlow setLightColor [5,0,0];    
BIS_stomperLightGlow lightAttachObject [BIS_ugvAttachment, [1.1885,-2.065,-0.955]]; 
BIS_stomperLightGlow setLightAttenuation [0.15,2,2,2,1,3];  
BIS_stomperLightGlow setLightDayLight true; 

// deleteVehicle BIS_stomperLightGreenButton;

BIS_stomperLightGreenButton = "#lightpoint" createVehicle [0,0,0];      
BIS_stomperLightGreenButton setLightBrightness 100;     
BIS_stomperLightGreenButton setLightAmbient [0,3.5,0];      
BIS_stomperLightGreenButton setLightColor [0,5,0];      
BIS_stomperLightGreenButton lightAttachObject [BIS_ugvAttachment, [1.1405,-2,1.0085]];   
BIS_stomperLightGreenButton setLightAttenuation [0.01,1,10.5,10.5,0.001,0.05];    
BIS_stomperLightGreenButton setLightDayLight true;

// deleteVehicle BIS_stomperLightRedButton;

BIS_stomperLightGreenButton = "#lightpoint" createVehicle [0,0,0];      
BIS_stomperLightGreenButton setLightBrightness 100;     
BIS_stomperLightGreenButton setLightAmbient [0,3.5,0];      
BIS_stomperLightGreenButton setLightColor [0,5,0];      
BIS_stomperLightGreenButton lightAttachObject [BIS_ugvAttachment, [1.1925,-2,1.0085]];   
BIS_stomperLightGreenButton setLightAttenuation [0.01,1,10.5,10.5,0.001,0.05];    
BIS_stomperLightGreenButton setLightDayLight true;

// deleteVehicle BIS_stomperLightRedButton;

BIS_stomperLightRedButton = "#lightpoint" createVehicle [0,0,0];      
BIS_stomperLightRedButton setLightBrightness 2;     
BIS_stomperLightRedButton setLightAmbient [3.5,0,0];      
BIS_stomperLightRedButton setLightColor [5,0,0];      
BIS_stomperLightRedButton lightAttachObject [BIS_ugvAttachment, [1.1405,-2.1,1.0085]];;   
BIS_stomperLightRedButton setLightAttenuation [0.01,1,10.5,10.5,0.001,0.05];     
BIS_stomperLightRedButton setLightDayLight true; 

*/

// deleteVehicle BIS_ugvSmoke;

BIS_ugvSmoke = "#particlesource" createVehicle [1,1,1]; 
BIS_ugvSmoke setParticleClass "WreckSmokeSmall"; BIS_ugvSmoke attachTo [BIS_ugv, [0.85,-1.45,-0.705]];
BIS_ugvSmokeSound = createSoundSource ["Sound_SmokeWreck1", [0,0,0], [], 0]; 
BIS_ugvSmokeSound attachTo [BIS_ugv, [0.85,-1.45,-0.705]];

// deleteVehicle BIS_ugvSparks;

BIS_ugvSparks = "#particlesource" createVehicle [1,1,1]; 
BIS_ugvSparks setParticleClass "AvionicsSparks"; 
BIS_ugvSparks attachTo [BIS_ugv, [1.15,-2.05,-100]];

// deleteVehicle BIS_ugvSparksSmoke;

BIS_ugvSparksSmoke = "#particlesource" createVehicle [1,1,1]; 
BIS_ugvSparksSmoke setParticleClass "AvionicsSmoke"; 
BIS_ugvSparksSmoke attachTo [BIS_ugv, [1.15,-2.05,-100]];



_sparks = [] spawn {

	while {

		((alive BIS_ugv) OR !(BIS_ugvDisabled))

	} do {

	sleep 5 + (random 5);

	BIS_ugvSparks attachTo [BIS_ugv, [1.15,-2.05,-0.95]];
	BIS_ugvSparksSmoke attachTo [BIS_ugv, [1.15,-2.05,-0.95]];

	BIS_ugv say3D "electricity_loop";

	sleep 1;

	BIS_ugvSparks attachTo [BIS_ugv, [1.15,-2.05,-100]];

	sleep 1;

	BIS_ugvSparks attachTo [BIS_ugv, [1.15,-2.05,-0.95]];
	BIS_ugvSparksSmoke attachTo [BIS_ugv, [1.15,-2.05,-100]];

	sleep 1;

	BIS_ugvSparks attachTo [BIS_ugv, [1.15,-2.05,-0.95]];

	sleep 1;

	BIS_ugvSparks attachTo [BIS_ugv, [1.15,-2.05,-100]];

	};
};
