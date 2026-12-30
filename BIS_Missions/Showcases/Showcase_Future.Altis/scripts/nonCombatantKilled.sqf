// Set Variable

if (BIS_IHLViolation2) then {
	
	["nonCombatants", false, 2] call BIS_fnc_endMission;
	
} else {
	
	if (BIS_IHLViolation1) then {
		
		BIS_IHLViolation2 = true;
		
	} else {
		
		BIS_IHLViolation1 = true;
		
		["ex_non_combatant_killed", "showcase_future", nil, "SIDE"] spawn BIS_fnc_KBTell;
		
	};
	
};


