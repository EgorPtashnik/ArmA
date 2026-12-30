// Variables

_boat = BIS_escapeBoat;
_escaper1 = BIS_escaper1;
_escaper2 = BIS_escaper2;
_escaper3 = BIS_escaper3;

_destroyer = BIS_destroyer;
_patrolBoat1 = BIS_pursuitBoat1;
_patrolBoat2 = BIS_pursuitBoat2;

_timeline = BIS_destroyerTimeline;

_pos = BIS_boatPos;

// Turn Boat Engines On

{

	_x engineOn true;
	_x hideObject false;
	_x enableSimulation true;
	player action ["engineOn", _x];

} forEach [

	_boat,
	_patrolBoat1,
	_patrolBoat2

];

{

	_x enableSimulation true;
	_x hideObject false;

} forEach [

	_escaper1,
	_escaper2,
	_escaper3

];

sleep 3;

// Wait for Player to Approach

waitUntil {

	player distance _pos < 90;

};

_musicOutro = [] spawn {0 fadeMusic 0.35; playMusic "eventTrack03a_F_EPA"; sleep 35; 1 fadeMusic 0; sleep 1; playMusic ""; 0 fadeMusic 0.5;};

["ta_on_beach", "showcase_future"] spawn BIS_fnc_KBTell;

// Short Pause

sleep 1;

// Send Boats

_boatPursuit1 = [_patrolBoat1, boatMovement02, [],true,nil,0] spawn BIS_fnc_unitPlay;
_boatPursuit2 = [_patrolBoat2, boatMovement03, [],true,nil,0] spawn BIS_fnc_unitPlay;
_boatEscape = [_boat, boatMovement01, [],true,nil,nil] spawn BIS_fnc_unitPlay;

// Send Destroyer

addMissionEventHandler ["EachFrame", {[BIS_destroyer] call BIS_fnc_Destroyer01PosUpdate;}];
_destroyer setPosASL [24873.674, 24685.76, 123.825]; 
_destroyer setDir 310;
[BIS_destroyerTimeline] call BIS_fnc_timeline_play; 

sleep 25;

// Complete Final Task

["BIS_tskEscape", "SUCCEEDED"] call BIS_fnc_missionTasks;
	
sleep 5;

// Check for Achievement

// Only Award Achievement if Not Yet Unlocked

if ((getStatValue "AoWPicturePerfect") == 0) then {

	// Any Casualties?
	
	if (alive BIS_hostage && alive BIS_bravoGrenadier && alive BIS_bravoAutorifleman && alive BIS_bravoRifleman) then {
	
		setStatValue ["AoWPicturePerfect", 1];
	
	};
	
};

sleep 5;

BIS_outroDone = true;