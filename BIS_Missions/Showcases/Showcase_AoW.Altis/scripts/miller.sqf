// Miller in Sight!

waitUntil {

	currentWeapon player == "binocular" && {cameraView == "Gunner"} && acos ((AGLToASL positionCameraToWorld [0,0,0] vectorFromTo AGLToASL positionCameraToWorld [0,0,0.2]) vectorDotProduct (eyePos player vectorFromTo getPosASL BIS_Miller)) < 0.5 && lineIntersects [eyePos player, aimPos BIS_miller, player, BIS_miller] && !(worldToScreen ASLToAGL getPosASL BIS_miller isEqualTo [])
	
}; 
	
// Short Pause
	
sleep 1; 
	
// Still Looking?
	
if (

	currentWeapon player == "binocular" && {cameraView == "Gunner"} && acos ((AGLToASL positionCameraToWorld [0,0,0] vectorFromTo AGLToASL positionCameraToWorld [0,0,0.2]) vectorDotProduct (eyePos player vectorFromTo getPosASL BIS_Miller)) < 0.5 && lineIntersects [eyePos player, aimPos BIS_miller, player, BIS_miller] && !(worldToScreen ASLToAGL getPosASL BIS_miller isEqualTo [])

) then {

	_lowerBinocs = [] spawn {
	
		// Slowly lower Binoculars
		
		BIS_miller setAnimSpeedCoef 0.1; 
		BIS_miller switchMove "AwopPknlMstpSoptWbinDnon_AfdsPknlMstpSrasWrflDnon"; 
		
		// Short Pause
		
		sleep 1.5; 
		
		BIS_miller setAnimSpeedCoef 0.01; 
		
		// Short Pause
		
		sleep 1;
		
		// Check for Achievement

		// Only Award Achievement if Not Yet Unlocked

		if ((getStatValue "AoWRenaissanceMan") == 0) then {
	
			setStatValue ["AoWRenaissanceMan", 1];
	
		};

		sleep 1;
		
		// Slowly Raise Binoculars
		
		BIS_miller setAnimSpeedCoef -0.1; 
		BIS_miller playMove "AwopPknlMstpSoptWbinDnon_AfdsPknlMstpSrasWrflDnon";
		
	};
	
} else {
	
	_spotMiller = [] execVM "scripts\Miller.sqf";
	
};
	
