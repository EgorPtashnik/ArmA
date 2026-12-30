// Variables

_captor1 = BIS_introCaptor1;
_captor2 = BIS_introCaptor2;
_captor3 = BIS_introCaptor3;
_captor4 = BIS_introCaptor4;

_prisoner1 = BIS_introPrisoner1;
_prisoner2 = BIS_introPrisoner2;
_prisoner3 = BIS_introPrisoner3;
_prisoner4 = BIS_introPrisoner4;
_prisoner5 = BIS_introPrisoner5;

{

	_x setAnimSpeedCoef 0;

} forEach [

_captor1,
_captor2,
_captor3,
_captor4,
_prisoner1,
_prisoner2,
_prisoner3,
_prisoner4,
_prisoner5

];

// Attachments

_prisoner1 attachTo [BIS_introPrisonerAttachment, [-4,2,0.2]]; 
_prisoner4 attachTo [BIS_introPrisonerAttachment, [-3.5,1.5,0.15]]; 

_captor1 attachTo [BIS_introPrisonerAttachment, [-3.5,1.5,0.15]]; 
_captor3 attachTo [_prisoner5, [0,-2,0]];
_captor4 attachTo [_prisoner5, [-0.5,-3,0]];

_adjustDir = [] spawn {

	sleep 2;
	
	BIS_introprisoner1 setDir 240;  
	BIS_introprisoner4 setDir 340; 
	BIS_introcaptor1 setDir 340; 

};

// Prisoner Animations

_prisoner1 switchMove "Acts_Abuse_abuser"; 
_prisoner2 switchMove "TestSurrender";
_prisoner3 switchMove "TestSurrender";
_prisoner4 switchMove "Acts_Abuse_abuser"; 
_prisoner5 switchMove "AmovPercMlmpSnonWnonDf";

// Captor Animations

_captor1 switchMove "Acts_Abuse_abusing"; 
_captor2 switchMove "Acts_AidlPercMstpSloWWrflDnon_warmup_2_loop"; 
_captor3 switchMove "AmovPercMwlkSlowWrflDf_v3";
_captor4 switchMove "AmovPercMwlkSlowWrflDf_v2";

detach _prisoner1;
detach _prisoner4; 
detach _captor1;

waitUntil {

	player distance BIS_introPrisonerAttachment < 600

};

{

	_x setAnimSpeedCoef 1;

} forEach [

_captor1,
_captor2,
_captor3,
_captor4,
_prisoner2,
_prisoner3,
_prisoner4,
_prisoner5

];

waitUntil {

	player distance BIS_introPrisonerAttachment > 700

};

{

	deleteVehicle _x;

} forEach [

_captor1,
_captor2,
_captor3,
_captor4,
_prisoner1,
_prisoner2,
_prisoner3,
_prisoner5,
BIS_introPrisonerAttachment,
BIS_introPrisonerVan

];