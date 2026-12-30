cheat0 = false;

#define DURATION	(24+6)

/*
"Acts_TreatingWounded06"
"Acts_CivilInjuredGeneral_1"
"Acts_SittingWounded_loop"
*/
2 fademusic 0.1;
[] spawn {sleep (DURATION - 10.4); bis_forceChurchBell = true;};
[bis_cam_outroEscaped_1,bis_cam_outroEscaped_2,DURATION,0.6,
{
	(DURATION - 2) fademusic 0;
	(DURATION - 2) fadesound 0;
	{
		_x enablesimulation false;
		_x hideobject true;
	} foreach [player,bis_medic];
	{
		_x enablesimulation true;
		_x hideobject false;
	} foreach [bis_playerOutroEscaped,bis_medicOutroEscaped];
	bis_playerOutroNeutralized setunitloadout getunitloadout player;

	bis_kb = ["Outro_Unarmed"] spawn bis_fnc_missionConversations;
},2] call bis_orange_fnc_camera;
waituntil {scriptdone bis_kb};