// Variables

_ugv = BIS_ugv;

_target1 = BIS_target1;
_target2 = BIS_target2;
_target3 = BIS_target3;
_target4 = BIS_target4;
_target5 = BIS_target5;
_target6 = BIS_target6;
_target7 = BIS_target7;
_target8 = BIS_target8;

// Start UGV

_ugv engineOn true;
_ugv enableSimulation true;
_ugv allowDamage true;

// Random Firing Cycle

_firing = selectRandomWeighted [1, 0.025, 2, 0.025, 3, 0.15, 4, 0.2, 5, 0.05, 6, 0.05, 7, 0.2, 8, 0.05, 9, 0.05, 10, 0.2, 11, 0.05, 12, 0.05];

// Random Pause

_delay = selectRandomWeighted [1, 0.1, 2, 0.25, 3, 0.35, 4, 0.1, 5, 0.1, 6, 0.05, 7, 0.025, 8, 0.025]; 

// Random Target

_target = selectRandomWeighted [

	player, 	0.25, 
	_target1, 	0.1, 
	_target2, 	0.1, 
	_target3, 	0.1, 
	_target4, 	0.1, 
	_target5, 	0.1, 
	_target5, 	0.1, 
	_target6, 	0.1, 
	_target7, 	0.1, 
	_target8, 	0.05
]; 

_targetPlayer = selectRandomWeighted [

	player, 	1, 
	_target1, 	0.05, 
	_target2, 	0.05, 
	_target3, 	0.05, 
	_target4, 	0.05, 
	_target5, 	0.05, 
	_target5, 	0.05, 
	_target6, 	0.05, 
	_target7, 	0.05, 
	_target8, 	0.1
]; 



// Random Target Aquisition

_acquisition = selectRandomWeighted [0.5, 0.1, 1, 0.1, 1.5, 0.2, 2, 0.1, 2.5, 0.1, 3, 0.1, 3.5, 0.1, 4, 0.2];  

_cycle = [_ugv, _target, _acquisition, _firing, _targetPlayer] spawn {

	// Random Firing

	if (player distance (_this select 0) > 25) then {

		(_this select 0) doTarget (_this select 1);
		(_this select 0) reveal [(_this select 1), (_this select 2)];

		for "_i" from 1 to ((_this select 3)) do {
			(_this select 0) action ["UseWeapon", (_this select 0), gunner (_this select 0), 0];
			sleep 0.125;
		};
	} else {

		(_this select 0) doTarget (_this select 4);
		(_this select 0) reveal [(_this select 4), (_this select 2)];

		for "_i" from 1 to ((_this select 3)) do {
			(_this select 0) action ["UseWeapon", (_this select 0), gunner (_this select 0), 0];
			sleep 0.125;
		};
	};
};

waitUntil {
	scriptDone _cycle;
};

sleep _delay;

// Repeat Cycle

if ((alive _ugv) && !(BIS_ugvDisabled)) then {

	_repeatCycle = [] execVM "scripts\ugvAttack.sqf";

};