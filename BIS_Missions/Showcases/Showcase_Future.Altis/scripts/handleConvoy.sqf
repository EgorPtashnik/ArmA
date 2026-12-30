// Variables

_offroad = BIS_convoyOffroad;
_van = BIS_convoyVan;
_suv = BIS_convoySUV;

_ambientOffroad = BIS_ambientOffroad;
_ambientVan = BIS_ambientVan;
_ambientSUV = BIS_ambientSUV;

{

	_x setUnloadInCombat [false, false];
	_x setVehicleLock "LOCKED";

} forEach [_offroad, _van, _suv];

// Collision Prevention

BIS_fnc_handleConvoy = {  

	params ["_convoyGroup",["_convoySpeed",50],["_convoySeparation",15]]; 
	_convoyGroup setFormation "COLUMN"; 
	{
		(vehicle _x) limitSpeed _convoySpeed*1.15;
	
	} forEach (units _convoyGroup);
	
	(vehicle leader _convoyGroup) limitSpeed _convoySpeed; 

	while {
	
		sleep 10; 
		true
		
	} do {  
  
		{ 
   
			(vehicle _x) setConvoySeparation _convoySeparation; 
   
			if (speed vehicle _x < 5) then { 
    
				(vehicle _x) doFollow (leader _convoyGroup); 
   
			};
			
		} forEach (units _convoyGroup)-(crew (vehicle (leader _convoyGroup)));  
 
	};  
};

// Execute Function

_handleConvoy = [group _offroad, 70, 15] spawn BIS_fnc_handleConvoy;

// Cancel UnitPlay

{

	_x setvariable ["BIS_fnc_unitPlay_terminate", true];

} forEach [

	_ambientOffroad,
	_ambientVan,
	_ambientSUV

];

// Delete Cutscene Convoy

{

	deleteVehicle _x;

} forEach

(getMissionLayerEntities "Convoy" select 0);

// Pause for Player to Stage Ambush

sleep 85;

// Reposition Marker

_reposMarker = [] spawn {

	sleep 30;
	
	["BIS_tskConvoy", BIS_convoyVan, true] call BIS_fnc_taskSetDestination;

};

// Reposition Convoy and Start Movement

{

	_x enableSimulation true;
	_x hideObject false;

} forEach [

	_offroad,
	_van,
	_suv

] + units BIS_grpConvoy + units BIS_grpOffroad + units BIS_grpVan + units BIS_grpSUV;

sleep 5;

// Refresh Simulation Fail Safe for Movement 

{

	_x enableSimulation true;

} forEach [

	_offroad,
	_van,
	_suv

];

sleep 5;

// Add Hit EventHandlers

{

	_x addEventHandler ["HIT", {
	
		// Detect Enemy Fire
		
		if (side (_this select 1) isEqualTo WEST) then {

			// Scramble Units
			
			_vehicleHit = [] execVM "scripts\convoyEngaged.sqf";
		
			{
		
				_x removeEventHandler ["HIT", 0];
			
			} forEach [
		
				BIS_convoyOffroad, BIS_convoyVan, BIS_convoySUV
		
			];
			
		};
		
	}];
	
} forEach [
		
		BIS_convoyOffroad, BIS_convoyVan, BIS_convoySUV
		
];
