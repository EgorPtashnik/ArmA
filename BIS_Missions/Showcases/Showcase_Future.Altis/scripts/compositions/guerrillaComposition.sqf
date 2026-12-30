// Variables

_quad = BIS_quad;
_driver = BIS_quadDriverKIA;
_attachment = BIS_marksmanPosEnd;
_FIA1 = BIS_FIA1;
_officer = BIS_Guerrilla;

_FIA2 = BIS_guerrillaOfficer;
_FIA3 = BIS_FIA3;
_attachmentCistern = BIS_pinnedAttachment;

// Composition #1

_driver attachTo [BIS_marksmanPosEnd, [-3,-0.85,0.0665]];
_driver switchMove "Acts_StaticDeath_10"; 
_driver disableAI "ANIM"; 
detach _driver; 
_driver setDir 260;

_quad attachTo [_attachment, [0,-0.45,0.455]];
_quad setDir 160;
_quad setVectorUp [-90,-40,1];

// Composition #2

_FIA2 switchMove "Acts_Waking_Up_Player"; 

_FIA2 attachTo [_attachmentCistern, [0,0.585,0]]; 
_FIA2 setDir 170;
_FIA3 switchMove "Acts_TreatingWounded05";
_FIA3 attachTo [_attachmentCistern, [0.7,0.405,0.025]]; 
_FIA3 setDir 250;

// Short Pause for Animation

sleep 0.5;

_driver setHit ["HEAD", 2];
_driver enableSimulation false;

// FIA Contacts

{
	_x disableAI "ANIM";

} forEach [_officer, _FIA1];

// Animations 

_FIA1 attachTo [BIS_officerAttachment, [-0.6,0.285,0.1]]; 
_FIA1 setDir 200;
_FIA1 switchMove "passenger_flatground_1_Idle_Idling"; 

_officer setDir 200;
_officer switchMove "Acts_Ambient_Shoelaces";
_officer setAnimSpeedCoef 1; 

// Short Pause

sleep 7; 

// Pause Animation

_officer setAnimSpeedCoef 0; 
