// Variables

_looter1 = BIS_looter1;
_looter2 = BIS_looter2;
_looter3 = BIS_looter3;
_runner = BIS_looterRunner;

_chaser1 = BIS_chaser1;
_chaser2 = BIS_chaser2;

_shotgun = BIS_shotgun;

_looterPos1 = BIS_looterPos1;
_looterPos2 = BIS_looterPos2;

{

	_x enableSimulation true;
	_x hideObject false;

} forEach [

	_looter1,
	_looter2,
	_runner,
	_chaser1,
	_chaser2

]; 

// Send First Runner

BIS_looterRunner switchMove "AmovPercMevaSnonWnonDf";

// Short Pause

sleep 1;

_AAFfiring_1 = [_chaser1] spawn {

	// Short Pause

	sleep 2; 

	// Fire Shots at Looters

	for "_i" from 0 to 5 do {

		(_this select 0) forceWeaponFire [weaponState (_this select 0) select 1, weaponState (_this select 0) select 2]; 

		sleep 0.25 + (random 2);

	}

}; 

_AAFfiring_2 = [_chaser1] spawn {

	// Short Pause

	sleep 6;  

	for "_i" from 0 to 2 do {

		(_this select 0) forceWeaponFire [weaponState (_this select 0) select 1, weaponState (_this select 0) select 2]; 

		sleep 0.25 + (random 2)

	};

}; 

// Send Other Runners

_looter1 playMoveNow "AmovPercMevaSlowWrflDf"; 
_looter2 playMove "AmovPercMevaSlowWpstDf";

// Short Pause
 
sleep 1; 

_warningShout = [] spawn {

	if (
			
		[position player, getDir player, 90, position BIS_looterRunner] call BIS_fnc_inAngleSector
			
	) then {

		// Warning

		["eve_looters", "showcase_future"] call BIS_fnc_KBTell;

	};
};

_chaser1 playMove "AmovPercMtacSrasWrflDf"; 

// Short Pause for Desync

sleep 0.5; 

// Send AAF Pursuers

_chaser2 playMove "AmovPercMrunSrasWrflDf"; 

sleep 0.5; 

// Car Alarm After Firing

["play", BIS_hatchbackAlarm] spawn BIS_fnc_carAlarm; 

// Short Pause

sleep 1; 

// One Runner Down

BIS_looter2 setHit ["HEAD", 2];

waitUntil {
	
	_looter1 distance _looterPos1 < 2
	
};

// Second Runner Down

_looter1 playMove "AmovPercMrunSlowWrflDf_AmovPpneMstpSrasWrflDnon"; 

// Short Pause

sleep 2; 

// Looter Crawls Away, Bleeding

removeAllWeapons _looter1; 
_looter1 switchMove "ApanPpneMrunSnonWnonDf"; 
_looter1 setAnimSpeedCoef 0.5; 
_looter1 setBleedingRemaining 30;  
_looter1 setDamage 0.25; 

_looter1 addEventHandler ["Killed", {nul = [] execVM "scripts\nonCombatantKilled.sqf"}];

_shotgun hideObject false; 

_stopCrawl = [_looter1] spawn {

	private _timeout = time + 30;
	
	waitUntil { 
	
		time >= _timeout OR player distance (_this select 0) < 3 
		
	}; 
	
	// Stop Looter
	
	(_this select 0) playMove "ApanPpneMstpSnonWnonDnon_G01";
	
}; 

// One Last Surprise

waitUntil {
	
	((!alive BIS_chaser1) && (!alive BIS_chaser2))
	
}; 

_looter3 hideObject false; 
_looter3 enableSimulation true;

// Side Step 

_looter3 playMove "AadjPercMwlkSrasWrflDl_left"; 

// Short Pause

sleep 2.5; 

// Last Looter Attacks

_looter3 playMove "AmovPercMevaSrasWrflDf";

waitUntil {
	
	_looter3 distance _looterPos2 < 2;
	
};

// Exit Building and Kneel

_looter3 playMoveNow "AmovPercMevaSrasWrflDf_AmovPknlMstpSrasWrflDnon"; 

// Short Pause

sleep 1.5; 

// Reveal and Target Player

_looter3 enableAI "ANIM"; 
_looter3 doTarget player; 
_looter3 reveal [player, 4];

waitUntil {

	!alive _looter3 && !alive _chaser1 && !alive _chaser2

};

sleep 1;

// Report Looters

["eve_encounter_report_looters", "showcase_future"] call BIS_fnc_KBTell