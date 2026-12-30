cheat0 = false;

#define DURATION	(24+7)
(DURATION - 2) fademusic 0;
(DURATION - 2) fadesound 0;
[] spawn {sleep (DURATION - 10.4); bis_forceChurchBell = true;};
[bis_cam_outroNeutralized_1,bis_cam_outroNeutralized_2,DURATION,0.6,
{
	player enablesimulation false;
	player hideobject true;
	bis_playerOutroNeutralized enablesimulation true;
	bis_playerOutroNeutralized hideobject false;
	bis_playerOutroNeutralized setunitloadout getunitloadout player;
	if (primaryweapon bis_playerOutroNeutralized == "") then {bis_playerOutroNeutralized addweapon "arifle_TRG20_F";};

	{_x setdamage 1;} foreach (bis_aaf + bis_fia);

	bis_kb = ["Outro_Armed"] spawn bis_fnc_missionConversations;
},2] call bis_orange_fnc_camera;
waituntil {scriptdone bis_kb};