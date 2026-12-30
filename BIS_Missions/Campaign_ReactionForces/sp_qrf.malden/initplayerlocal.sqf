player setUnitTrait ["explosiveSpecialist",true];
player setUnitTrait ["engineer",true];
lxRF_UAVorbat = []; // uav enemy soldiers

waituntil {!isnil "FnDone"};

#include "initBriefing.sqf"

player addEventHandler ["Fired", {addCamShake [0.9, 0.5,20];}];

//setPlayerRespawnTime 10e10;

if (didJIP) then
{
	player spawn fn_wakingup;
	if !(isnil "lxRF_VIPsecured") then {[["AmbientTrack01_RF"],0.6,7] spawn fn_MusicFade};
} else {
	//if (didJIP) exitwith {};
	[] spawn fn_missionIntro;
};
/*
"colorCorrections" ppEffectAdjust [1,1, 0, [0,0, 0, 0.0], [0.65, 0.45, 0.25, 0.6],  [0.5, 0.5, 0.5, 0]];
"colorCorrections" ppEffectCommit 0;
"colorCorrections" ppEffectEnable true;
*/
//
if !(isMultiplayer) then
{
	[] spawn {
		lxRF_Player = player;
		while { true } do
		{
			waitUntil { lxRF_Player != player };
			if (!alive lxRF_Player ) then
			{//--- play music again for new unit
				// its SP so no need to remoteexec
				[["AmbientTrack01_RF","AmbientTrack02a_RF"],0.6,6] spawn fn_MusicFade;
				//--- todo - readd hitmarker module
				//--->
			};
			group player selectLeader player;
			lxRF_Player = player;
		};
	};
};

[] spawn
{
	while {true} do
	{
		waituntil {lifeState player == "INCAPACITATED"};
		player allowDamage false;
		waituntil {lifeState player != "INCAPACITATED"};
		player allowDamage true;
	};
};