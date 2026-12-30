#include "\a3\Missions_F_Tacops\Functions\fn_TO_AnimatedOpening.inc"
if !(cheat2) then
{
	if (!isnil "BIS_SNIPER_MISSION") then
	{
		[player,supportFireSn1] call BIS_fnc_removeCommMenuItem;
		[player,supportFireSn2] call BIS_fnc_removeCommMenuItem;
		[player,supportFireSn3] call BIS_fnc_removeCommMenuItem;
	};
	if (!isnil "BIS_MECHANIZED_MISSION") then
	{
		[player,supportFireMch1] call BIS_fnc_removeCommMenuItem;
		[player,supportFireMch2] call BIS_fnc_removeCommMenuItem;
		[player,supportFireMch3] call BIS_fnc_removeCommMenuItem;
	};
};

10 fadeSound 0;
10 fademusic 1;
enableSentences false;
player allowdamage false;
player setCaptive true;
showmap false;
clearRadio;

titleCut ["", "BLACK FADED", 10e10];

#include "Outro_c01_m02.sqf";
_d = [ _timeline, 0, "EventTrack03b_F_Tacops" ] spawn BIS_fnc_AnimatedOpening;
