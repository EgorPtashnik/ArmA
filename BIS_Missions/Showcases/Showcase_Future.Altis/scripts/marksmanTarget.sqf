// Variables

_sniper = BIS_sniper1;
_marksman = BIS_marksman;

// Check Response Type

if (BIS_sniperSpottedPlayer) then {

	// Glassed
	
	["eve_sniper_spotted_player_in", "showcase_future"] call BIS_fnc_kbTell;
	
	["eve_sniper_spotted", "showcase_future"] call BIS_fnc_kbTell;

} else {

	if (BIS_sniperSpotted) then {
	
		// Spotted by Marksman
	
	} else {
	
		// Position Given
	
		["eve_sniper_spotted_in", "showcase_future"] call BIS_fnc_kbTell;
	
		["eve_sniper_spotted", "showcase_future"] call BIS_fnc_kbTell;
		
	}

};

_marksman addEventHandler ["Fired", {

	_killshot = [(_this select 0), (_this select 6)] spawn {

		// Remove Projectile 
	
		deleteVehicle (_this select 1); 
	
		sleep 0.25;

		// Remove EventHandler
	
		(_this select 0) removeEventHandler ["FIRED", 0]; 

	};
	
}];

//  Ensure Marksman is at Shooting Position

waitUntil {

	_marksman distance BIS_marksmanPosStart > 105.5

}; 

// EventHandler and Animation

_marksman enableAI "ANIM"; 
_marksman doTarget _sniper;
_marksman reveal [_sniper, 4]; 

// Short Pause for Acquisition

sleep 2;

if (alive _sniper) then {

	// Take Shot

	_marksman forceWeaponFire [weaponState _marksman select 1, weaponState _marksman select 2];

	sleep 0.25;

	// Add Dummy Projectile
	
	_bullet = "B_762x51_Ball" createVehicle [25719.566, 21137.95, 4.276]; 

	_bullet setVelocity [0,0,-1000]; 

	sleep 0.25;

	// Guarantee Kill
	
	_sniper setHit ["HEAD", 2];
	
	sleep 0.5;
	
	// Kill Confirmed
	
	BIS_sniperKilled = true;
	
} else {

	BIS_sniperKilledPlayer = true;
	
};




