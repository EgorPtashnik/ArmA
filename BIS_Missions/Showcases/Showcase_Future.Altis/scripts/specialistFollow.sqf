BIS_specialist enableAI "ALL";

BIS_specialist setCombatMode "WHITE"; 

BIS_specialist playMoveNow "acts_supportTeam_front_fromKneelLoop";
	
while {
	
	alive player
		
} do {
	
	// Move Specialist to Player Position
	
	if (player distance BIS_prisonerAttachment2 > 30) then {
	
		BIS_specialist move (player modelToWorld [0,-3,0]);

	};
	
	// Check Stance 

	if (stance player isEqualTo "CROUCH") then {

		BIS_specialist setUnitPos "MIDDLE";

	} else {

		if (stance player isEqualTo "PRONE") then {

			BIS_specialist setUnitPos "DOWN"

		} else {

			if (stance player isEqualTo "STAND") then {
		
				BIS_specialist setUnitPos "UP";

			};

		};

	};
			
	// Delay
			
	sleep 3;

	// Check Stance Again

	if (stance player isEqualTo "CROUCH") then {

		BIS_specialist setUnitPos "MIDDLE";

	} else {

		if (stance player isEqualTo "PRONE") then {

			BIS_specialist setUnitPos "DOWN"

		};

	};

	// Delay

	sleep 3;

	// Exit Loop?

	if (BIS_nearUgv) exitWith {BIS_specialist move position BIS_specialistMovepoint1};

};
