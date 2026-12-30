params [["_victory",false]];
BIS_victory = _victory;

#include "\a3\Missions_F_Tacops\Functions\fn_TO_AnimatedOpening.inc"
#include "Outro_c03_m03.sqf";

/*
	Required variables:
	- BIS_to_m3_nDead_AAF
	- BIS_to_m3_nDead_NATO
	- BIS_to_nInjured (original injured)
	- BIS_to_rescuedInjured
	- BIS_to_m3_nDead_AAF
	- BIS_to_injuredCaptured
	- BIS_to_nInjured_2
	- BIS_to_nInjured
*/

if (BIS_to_nInjured_2 > BIS_to_nInjured) then {
	BIS_to_nInjured_2 = BIS_to_nInjured;
};


// Put all strings together

private _hours = date select 3;
if (_hours <= 9) then {
	_hours = format ["0%1", _hours];
};
private _minutes = date select 4;
if (_minutes <= 9) then {
	_minutes = format ["0%1", _minutes];
};

BIS_to_capturedTime = format ["%1:%2", _hours, _minutes];
private _timeToCapture  = numberToDate [2035, (dateToNumber date) - (dateToNumber [2035,8,9,4,40])];
BIS_to_timeToCapture = format [localize "STR_A3_TO_C03m03_outroText01", _timeToCapture select 3, _timeToCapture select 4];

private _str1 =  format [localize "STR_A3_TO_C03m03_outroText02a", BIS_to_capturedTime, BIS_to_timeToCapture];
if (!_victory) then {
	_str1 = format [localize "STR_A3_TO_C03m03_outroText02b", BIS_to_capturedTime, BIS_to_timeToCapture];
};
private _str2 = format [localize "STR_A3_TO_C03m03_outroText03", BIS_to_m3_nDead_AAF, BIS_to_m3_nDead_NATO];
private _str4 = localize "STR_A3_TO_C03m03_outroText04";
private _str5 = localize "STR_A3_TO_C03m03_outroText05";

private _str6 = localize "STR_A3_TO_C03m03_outroText06a";
if ({alive _x} count units BIS_groupAlpha > 0) then {
	_str6 = localize "STR_A3_TO_C03m03_outroText06b";
};
private _str7 = localize "STR_A3_TO_C03m03_outroText07b";
if ({alive _x} count units BIS_groupAlpha > 2) then {
	_str7 = localize "STR_A3_TO_C03m03_outroText07a";
};

private _str8 = format [localize "STR_A3_TO_C03m03_outroText08a", BIS_to_nInjured, floor (BIS_to_nInjured / 2)];
if (!BIS_to_injuredCaptured) then {
	if (BIS_to_nInjured_2 != 1) then {
  		_str8 = format [localize "STR_A3_TO_C03m03_outroText08b", BIS_to_nInjured_2];
	} else {
		_str8 = localize "STR_A3_TO_C03m03_outroText08c";
	};
};
private _str9 = localize "STR_A3_TO_C03m03_outroText09";


player allowDamage false;
private _codeInterrupt =
{
 	titleCut ["", "BLACK FADED", 10e10];
	[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
	[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
	[MODE_DESTROY] call bis_fnc_animatedScreen;
};

[ _timeline, 0, "LeadTrack04_F_Tacops", _codeInterrupt, _codeInterrupt ] spawn BIS_fnc_eventTimeline;