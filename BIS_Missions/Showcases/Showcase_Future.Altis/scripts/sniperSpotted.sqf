// Define Boolean Array

BIS_sniperRandom = selectRandom [true, false, false, false, false, false, false, false];
BIS_sniperLessRandom = selectRandom [true, false, false, false, false, false];

// First Shot?

if !(BIS_sniperFirstShot) then {

	// Sniper Not Spotted First Time

	BIS_sniperFirstShot = true;
	
	if (alive player) then {
	
		["eve_player_under_fire", "showcase_future", ["showcase_future_064_eve_player_under_fire_Player_0", "showcase_future_064_eve_player_under_fire_Player_0"], "DIRECT"] call BIS_fnc_KBTell;

		["eve_player_under_fire", "showcase_future", ["showcase_future_064_eve_player_under_fire_Player_1", "showcase_future_064_eve_player_under_fire_Marksman_0"], "SIDE"] call BIS_fnc_KBTell;
	
	};
	
} else {

	if !(BIS_sniperSecondShot) then {

		if (alive player) then {
		
			BIS_sniperSecondShot = true;
			
			["eve_player_under_fire_twice", "showcase_future"] call BIS_fnc_KBTell;
			
		};

		// Randomize Sniper Spotting on Second Shot

	} else {

		if !(BIS_sniperThirdShot) then {
		
			BIS_sniperSpotted = BIS_sniperRandom;

			BIS_sniperThirdShot = true;
			
		} else {

			// Sniper Spotted by Marksman

			BIS_sniperSpotted = BIS_sniperLessRandom;
			
		};

	};

};


