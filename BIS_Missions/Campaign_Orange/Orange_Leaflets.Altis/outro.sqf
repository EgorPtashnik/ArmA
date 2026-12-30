cheat0 = false;

playmusic "LeadTrack03a_F_EPB";
0 fademusic 0.15;
2 fadesound 0;

[bis_cam_outro_1,bis_cam_outro_2,10,0.6,
{
	bis_player enablesimulation false;
	bis_player hideobject true;
	bis_playerOutro enablesimulation true;
	bis_playerOutro hideobject false;
	bis_playerOutro setunitloadout getunitloadout bis_player;
	bis_kb = ["Outro"] spawn bis_fnc_missionConversations;
},2] call bis_orange_fnc_camera;
waituntil {scriptdone bis_kb};