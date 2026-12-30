 
BIS_holdActionSFX = (getArray (configFile >> "CfgSounds" >> "Orange_Action_Wheel" >> "sound")) param [0, ""];  
BIS_holdActionSFX = BIS_holdActionSFX + ".wss"; 
BIS_holdActionProgress =   
  
{  
  
 private _progressTick = _this select 4;  
   
 if ((_progressTick % 2) == 0) exitwith {};   
   
 private _coef = _progressTick / 24;  
   
 playSound3D [BIS_holdActionSFX, player, false, getPosASL player, 1, 0.9 + 0.2 * _coef];  
  
}; 
  
// Flag Marker #1

[ 
 
 BIS_flagPos1,  
 localize "STR_A3_Showcase_Future_HoldAction_Inspect",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "((player distance BIS_flagPos1 < 5) && ([position player, getDir player, 90, position BIS_flagPos1] call BIS_fnc_inAngleSector))",  
 "((player distance BIS_flagPos1 < 5) && ([position player, getDir player, 90, position BIS_flagPos1] call BIS_fnc_inAngleSector))",  
 {},  
 BIS_holdActionProgress,  
 { 

_test = [] spawn {
player action ["TAKEFLAG", BIS_flag1];

_flagSpark = "#particlesource" createVehicleLocal getPos player; 
_flagSpark setParticleClass "DustMan"; 
_flagSpark attachTo [BIS_flag1, [0,0,-0.5]]; 

sleep 0.5;
BIS_flag1 say3d "place_flag";

[BIS_flag1_timeline] call BIS_fnc_timeline_play;

sleep 1; {if (typeOf _x == "#particlesource") then {deleteVehicle _x}} forEach (BIS_flag1 nearObjects 2);

BIS_flagPos1 setDamage 1;

};
  
   },  
 {},  
 [],  
 1,  
 nil,  
 true,  
 false 
 
] call BIS_fnc_holdActionAdd;

// Flag Marker #2

[ 
 
 BIS_flagPos2,  
 localize "STR_A3_Showcase_Future_HoldAction_Inspect",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "((player distance BIS_flagPos2 < 5) && ([position player, getDir player, 90, position BIS_flagPos2] call BIS_fnc_inAngleSector))",  
 "((player distance BIS_flagPos2 < 5) && ([position player, getDir player, 90, position BIS_flagPos2] call BIS_fnc_inAngleSector))",  
 {},  
 BIS_holdActionProgress,  
 { 

_test = [] spawn {
player action ["TAKEFLAG", BIS_flag2];

_flagSpark = "#particlesource" createVehicleLocal getPos player; 
_flagSpark setParticleClass "DustMan"; 
_flagSpark attachTo [BIS_flag2, [0,0,-0.5]]; 

sleep 0.5;
BIS_flag2 say3d "place_flag";

[BIS_flag2_timeline] call BIS_fnc_timeline_play;

sleep 1; {if (typeOf _x == "#particlesource") then {deleteVehicle _x}} forEach (BIS_flag2 nearObjects 2);

BIS_flagPos2 setDamage 1;

};
  
   },  
 {},  
 [],  
 1,  
 nil,  
 true,  
 false 
 
] call BIS_fnc_holdActionAdd;

// Flag Marker #3

[ 
 
 BIS_flagPos3,  
 localize "STR_A3_Showcase_Future_HoldAction_Inspect",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "((player distance BIS_flagPos3 < 5) && ([position player, getDir player, 90, position BIS_flagPos3] call BIS_fnc_inAngleSector))",  
 "((player distance BIS_flagPos3 < 5) && ([position player, getDir player, 90, position BIS_flagPos3] call BIS_fnc_inAngleSector))",  
 {},  
 BIS_holdActionProgress,  
 { 

_test = [] spawn {
player action ["TAKEFLAG", BIS_flag3];

_flagSpark = "#particlesource" createVehicleLocal getPos player; 
_flagSpark setParticleClass "DustMan"; 
_flagSpark attachTo [BIS_flag3, [0,0,-0.5]]; 

sleep 0.5;
BIS_flag3 say3d "place_flag";

[BIS_flag3_timeline] call BIS_fnc_timeline_play;

sleep 1; {if (typeOf _x == "#particlesource") then {deleteVehicle _x}} forEach (BIS_flag3 nearObjects 2);

BIS_flagPos3 setDamage 1;

};
  
   },  
 {},  
 [],  
 1,  
 nil,  
 true,  
 false 
 
] call BIS_fnc_holdActionAdd;

// Flag Marker #4

[ 
 
 BIS_flagPos4,  
 localize "STR_A3_Showcase_Future_HoldAction_Inspect",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "((player distance BIS_flagPos4 < 5) && ([position player, getDir player, 90, position BIS_flagPos4] call BIS_fnc_inAngleSector))",  
 "((player distance BIS_flagPos4 < 5) && ([position player, getDir player, 90, position BIS_flagPos4] call BIS_fnc_inAngleSector))",  
 {},  
 BIS_holdActionProgress,  
 { 

_test = [] spawn {
player action ["TAKEFLAG", BIS_flag4];

_flagSpark = "#particlesource" createVehicleLocal getPos player; 
_flagSpark setParticleClass "DustMan"; 
_flagSpark attachTo [BIS_flag4, [0,0,-0.5]]; 

sleep 0.5;
BIS_flag4 say3d "place_flag";

[BIS_flag4_timeline] call BIS_fnc_timeline_play;

sleep 1; {if (typeOf _x == "#particlesource") then {deleteVehicle _x}} forEach (BIS_flag4 nearObjects 2);

BIS_flagPos4 setDamage 1;

};
  
   },  
 {},  
 [],  
 1,  
 nil,  
 true,  
 false 
 
] call BIS_fnc_holdActionAdd;

// Flag Marker #5

[ 
 
 BIS_flagPos5,  
 localize "STR_A3_Showcase_Future_HoldAction_Inspect",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa",  
 "((player distance BIS_flagPos5 < 5) && ([position player, getDir player, 90, position BIS_flagPos5] call BIS_fnc_inAngleSector))",  
 "((player distance BIS_flagPos5 < 5) && ([position player, getDir player, 90, position BIS_flagPos5] call BIS_fnc_inAngleSector))",  
 {},  
 BIS_holdActionProgress,  
 { 

_test = [] spawn {
player action ["TAKEFLAG", BIS_flag5];

_flagSpark = "#particlesource" createVehicleLocal getPos player; 
_flagSpark setParticleClass "DustMan"; 
_flagSpark attachTo [BIS_flag5, [0,0,-0.5]]; 

sleep 0.5;
BIS_flag5 say3d "place_flag";

[BIS_flag5_timeline] call BIS_fnc_timeline_play;

sleep 1; {if (typeOf _x == "#particlesource") then {deleteVehicle _x}} forEach (BIS_flag5 nearObjects 2);

BIS_flagPos5 setDamage 1;

};
  
   },  
 {},  
 [],  
 1,  
 nil,  
 true,  
 false 
 
] call BIS_fnc_holdActionAdd;