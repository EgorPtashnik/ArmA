// Variables

_heli = BIS_heli;
_squadLeader = BIS_squadLeader;
_specialist = BIS_specialist;
_marksman = BIS_marksman;
_autorifleman = BIS_autorifleman;

_FIA1 = BIS_FIA1;
_officer = BIS_Guerrilla;

// Restore Anim Speeds

_specialist setAnimSpeedCoef 1;

// Eject Player

_heli lock false;

{

	_x action ["GetOut", _heli];
	unassignVehicle _x;

} forEach [

	player,
	_squadLeader,
	_marksman,
	_autorifleman

];

deleteVehicle BIS_LZsmoke;

// Remove FIA Convoy

{

	deleteVehicle _x;
	
} forEach [

	BIS_introOffroad,
	BIS_introTruck,
	BIS_introOffroadD,
	BIS_introOffroadG,
	BIS_introTruckD

];

// FIA Animations

_FIAMove = [_officer, _FIA1, _squadLeader, _specialist] spawn {

	waitUntil {

		player distance (_this select 0) < 50 OR (_this select 2) distance (_this select 0) < 50;

	};

	// Resume Animation

	(_this select 0) setAnimSpeedCoef 1; 

	// Short Pause

	sleep 3;

	// Wave to Player

	(_this select 0) switchMove "Acts_PercMstpSlowWrflDnon_handup2"; 

	// Short Pause

	sleep 4; 

	waitUntil {

		player distance (_this select 0) < 10 && (_this select 2) distance (_this select 0) < 10;

	};

	// Short Delay

	sleep 4;

	// Point in Direction of Commander

	(_this select 0) playMoveNow "Acts_Pointing_Back"; 

	// Slow Animation Speed

	(_this select 0) setAnimSpeedCoef 0.5; 

	// Short Pause

	sleep 5; 

	// Speed-Up Animation 

	(_this select 0) setAnimSpeedCoef 0.75; 

	// Talking

	(_this select 0) playMoveNow "Acts_Ambient_Agreeing"; 

	BIS_sniperActive = true;

	// Short Pause

	sleep 6;  

	// Focus on Sniper

	(_this select 0) playMoveNow "Acts_Rifle_Operations_Back"; 

	sleep 4; 

	(_this select 0) setAnimSpeedCoef 0.15; 

	sleep 15; 

	(_this select 0) setAnimSpeedCoef 0;

};

// Complete Intro 

_endIntro = [] spawn {

	// Short Pause
	
	sleep 2;
	
	BIS_introDone = true;
	
};

// Player Squad Setup

{

	_x disableAI "ANIM";
	_x setCombatMode "BLUE";
	
} forEach [

	_squadLeader,
	_marksman,
	_autorifleman,
	_specialist
	
];

// Move Marksman into Position

_marksman setPos [25539.65, 20855.818, 0];
_marksman setDir 19.5;

// Move Squad Leader into Position

_squadLeader setPos [25539.53, 20853.297, 0];
_squadLeader setDir 20;

// Move Autorifleman into Position

_autorifleman setPos [25538.938, 20854.289, 0];
_autorifleman setDir 192.468;

_marksmanMove = [_marksman] spawn {

	(_this select 0) disableAI "ANIM"; 
	(_this select 0) switchMove "Acts_SupportTeam_Front_KneelLoop"; 

	waitUntil {

		BIS_marksmanMoveUp

	}; 

	(_this select 0) disableCollisionWith player;

	(_this select 0) playMove "Acts_SupportTeam_Front_FromKneelLoop"; 

	sleep 4.4;
	
	(_this select 0) playMoveNow "amovpercmevasraswrfldf"; 

	waitUntil {

		(_this select 0) distance BIS_marksmanPosStart > 105.5

	}; 

	(_this select 0) enableCollisionWith player;

	(_this select 0) playMoveNow "AmovPercMevaSrasWrflDf_AmovPknlMstpSrasWrflDnon"; 

	sleep 2; 

	(_this select 0) switchMove "HubShootingRangeKneel_move2";

	_adjustStance = [] spawn {

		for "_i" from 1 to 50 do {  
 
			BIS_Dir = getDir BIS_marksman; 
			BIS_rotateDir = BIS_Dir + 0.3; 
			BIS_Marksman setDir BIS_rotateDir; 

			sleep 0.02; 

		};

	};

	sleep 30;

	(_this select 0) switchMove "amovpknlmstpsraswrfldnon";

};

_sfx = [] spawn {

	sleep 1;

	// Exit SFX

	playSound "Acts_SittingJumpingSaluting_out"; 
	playSound "Surrender_Fall";

	// Subtle Camera Shake

	addCamShake [4,1.5,20];

};

// Specialist Animations

_specialist action ["Eject", _heli]; 
unassignVehicle _specialist;
_specialist disableAI "ANIM"; 

// Prevent Player Reembarking

BIS_heli lock true;

_timeout = [] spawn {

	sleep 30;
	
	BIS_heli lock false;

};

_specialistAnim = [_specialist] spawn {

	// Slow Animation Speed Slightly

	(_this select 0) setAnimSpeedCoef 0.75;

	sleep 0.5; 
	
	(_this select 0) playMoveNow "AidlPercMstpSrasWrflDnon_G01_player"; 
	
	sleep 0.5; 
	
	// Restore Animation Speed
	
	(_this select 0) setAnimSpeedCoef 1; 
	
	// Holding Animation
	
	(_this select 0) playMoveNow "Acts_SupportTeam_Front_ToKneelLoop"; 
	
	sleep 2; 

	(_this select 0) playMoveNow "Acts_SupportTeam_Front_KneelLoop";

	// Exit Holding Animation
	
	waitUntil {
	
		player distance (_this select 0) > 6;
		
	};
	
	(_this select 0) playMoveNow "Acts_SupportTeam_Front_FromKneelLoop";
	
	// Short Delay
	
	sleep 2;
	
	// Execute Follow Script
	
	(_this select 0) enableAI "ANIM"; 
	
	while {
	
		!(BIS_sniperActive)
		
	} do {
	
		// Move Specialist to Player Position
	
		if (
   
			[position player, getDir player, 180, position (_this select 0)] call BIS_fnc_inAngleSector
	
		) then {
	
			player modelToWorld [0,3,0]
			
		} else {
			
				(_this select 0) move (player modelToWorld [0,-3,0])
				
		};
			
		// Delay
			
		sleep 6;
			
	}; 
	
};

// Squad Leader Movement

_squadLeaderMove = [_squadLeader, _officer, _specialist] spawn {

	// Squad Leader Animations

	(_this select 0) switchMove "Acts_SupportTeam_Back_KneelLoop";

	// Short Delay

	sleep 4;

	(_this select 0) playMove "Acts_supportTeam_Back_FromKneelLoop"; 

	// FIA Spotted

	_dialogue = [] spawn {
	
		sleep 5;
		
		["eve_fia_spotted", "showcase_future", nil, "DIRECT"] spawn BIS_fnc_kbTell;

	};
	
	// Short Delay

	sleep 2; 

	(_this select 0) playMove "AmovPercMrunSlowWrflDf";
	
	waitUntil {
	
		(_this select 0) distance (_this select 1) < 5
		
	};
	
	(_this select 0) enableAI "ANIM";
	
	// Short Pause
	
	sleep 0.25;

	waitUntil {

		player distance (_this select 1) < 8;

	};
	
	(_this select 0) switchMove "Acts_Rifle_Operations_Default";
	
	// Idle Animation
	
	(_this select 0) disableAI "ANIM"; 
	(_this select 0) playMoveNow "Acts_Ambient_Relax_2";
	
	// Pause

	sleep 1;
	
	// SITREP 
	
	["ta_point_charlie", "showcase_future", nil, "DIRECT"] spawn BIS_fnc_kbTell;
		
	// Pause
	
	sleep 11;

	// Crouch

	(_this select 0) switchMove "AmovPercMstpSlowWrflDnon_AmovPknlMstpSlowWrflDnon";
	
	(_this select 0) enableAI "ANIM"; 

	(_this select 0) setUnitPos "MIDDLE";
	
	_overwatch = [] spawn {
	
		sleep 9;
		
		// Marksman Move Up

		BIS_marksmanMoveUp = true;
		
	};

	// Short Pause

	sleep 2;

	waitUntil {

		(_this select 2) distance player > 20;

	};

	(_this select 2) disableAI "ANIM";

	(_this select 2) playMoveNow "Acts_SupportTeam_Front_ToKneelLoop";
	
};

// Autorifleman Movement

_autoriflemanMove = [_autorifleman] spawn {
	
	(_this select 0) playMove "AmovPercMevaSrasWrflDfl_AmovPknlMstpSrasWrflDnon";
	
	sleep 2;
	
	(_this select 0) switchMove "HubShootingRangeKneel_move2";
	
	(_this select 0) addEventHandler ["AnimDone", {
	
		(_this select 0) switchMove "HubShootingRangeKneel_move2";
		
	}];
	
	waitUntil {

		player distance (_this select 0) > 10

	}; 
	
	(_this select 0) removeEventHandler ["AnimDone", 0]; 
	
	(_this select 0) addEventHandler ["AnimDone", {
	
		(_this select 0) removeEventHandler ["AnimDone", 0]; 
		
		(_this select 0) switchMove "AmovPknlMstpSrasWrflDnon_AmovPercMstpSrasWrflDnon";
		
		(_this select 0) enableAI "ANIM";
		
		(_this select 0) doMove [25547.908, 20892.957, 0];
		
		_autoriflemanEndMove = [(_this select 0)] spawn {
		
			waitUntil {
		
				moveToCompleted (_this select 0)
		
			};
		
			(_this select 0) doMove [25559.2, 20930.66, 0];
		
			waitUntil {
		
				moveToCompleted (_this select 0)
		
			};
		
			(_this select 0) doMove [25570.527, 20963.547, 0];
		
			_autoriflemanSwitchStance = [(_this select 0)] spawn {
		
				// Some Delay
			
				sleep 10;
		
				(_this select 0) setUnitPos "MIDDLE";
				
			};
			
		};
	
	}];
	
};





