// Variables

private _officer = BIS_officer1;
private _commander = BIS_officer2;
private _attacker = BIS_chapelDefender;
private _smokeGrenade = BIS_smokeGrenadeChapel;
private _attachment = BIS_prisonerAttachment2;

// Officer Animations

_officer hideObject false;
_officer attachTo [_attachment, [-0.1,-1.4,-0.08]]; 
_officer disableAI "ANIM"; 
_officer switchMove "Acts_StaticDeath_11"; 
_officer setDir 101; 
_officer setVectorUp [-0.05,0,1];

_commander hideObject false;
_commander switchMove "Acts_SittingWounded_out";  
_commander attachTo [_attachment, [2.7,-2,0]];
_commander setDir 290;

playSound3D ["A3\dubbing_radio_f\data\gre\Male05GRE\radioProtocolGRE\combat\130_Com_Reply\NoCanDo_2.ogg", _attacker, false, getPosASL _attacker, 0.25];

sleep 1;

// Detach Units

detach _commander;
detach _officer;

// Gun Shot

playSound3D ["A3\Sounds_F\weapons\acpc2\acpc2_1.wss", _officer, false, getPosASL _officer, 3];

// Pause

sleep 9;

// Wait Until Player is Close

waitUntil {

	player distance _attacker < 30

};

_attacker hideObject false;
_attacker enableSimulation true;

_attacker playActionNow "PutDown";
_attacker setunitpos "middle";

sleep 0.5;

_attacker selectWeapon "APERSMineDispenserMuzzle"; 
_attacker fire [

	"APERSMineDispenserMuzzle", 
	"APERSMineDispenserMuzzle", 
	"APERSMineDispenser_Mag" 

];

// Short Pause

sleep 0.5;

// Fire Dispenser

_attacker action ["TouchOff", _attacker];

_attacker disableAI "ANIM";

// Short Pause

sleep 2;

// Battle Cry

playSound3D ["A3\dubbing_radio_f\data\gre\Male04GRE\RadioProtocolGRE\combat\200_combatShouts\EndangeredE_3.ogg", _attacker, false, getPosASL _attacker, 0.75];

_attacker playMoveNow "AmovPercMevaSrasWrflDf_AmovPknlMstpSrasWrflDnon";

sleep 2;

_attacker enableAI "ANIM";

// Final Gunshot

[_officer, _commander] spawn {

	waitUntil {

		player distance (_this select 0) < 9;

	};

	playSound3D ["A3\Sounds_F\weapons\acpc2\acpc2_2.wss", (_this select 0), false, getPosASL (_this select 0), 4];
	
	// Death Animations
	
	(_this select 1) switchMove "Acts_SittingWounded_out";  
	
	(_this select 1) setAnimSpeedCoef 0.5;

};

sleep 10;

// Clear Smoke

deleteVehicle _smokeGrenade;

// Reset Wind

sleep 5;

setWind [1.5, -1.5, true];


