[nil,{
	["Timeline"] spawn bis_fnc_missionConversations;
}] call bis_orange_fnc_timelineIntro;

//--- Stavrou speech
[bis_cam_1,bis_cam_2,10,0.6,
{
	playmusic ["LeadTrack01a_F_EPB",1];
	0 fademusic 0.15;
	bis_stavrou setrandomlip true;
	["Acts_C_in1_briefing",bis_stavrou] call bis_orange_fnc_playAnim;
	["Intro"] spawn bis_fnc_missionConversations;
}] call bis_orange_fnc_camera;

//--- Barricade
[bis_cam_3,bis_cam_4,7,0.6,
{
}] call bis_orange_fnc_camera;

//--- Drone POV
"chromaberration" ppeffectenable true;
"chromaberration" ppeffectadjust [0.006,0.006,true];
"chromaberration" ppeffectcommit 0;
"dynamicblur" ppeffectenable true;
"dynamicblur" ppeffectadjust [0.005];
"dynamicblur" ppeffectcommit 0;
2 fadesound 1;
[bis_cam_5,bis_cam_6,5,1,
{
},0] call bis_orange_fnc_camera;
"chromaberration" ppeffectenable false;
"dynamicblur" ppeffectenable false;

//--- Leaflets
0 fadesound 0.5;
[bis_cam_8,bis_cam_9,7,0.6,
{
	_dir = direction bis_drone;
	bis_drone enablesimulation true;
	bis_drone attachto [bis_oreokastro];
	bis_drone setdir _dir;
	[] spawn {
		sleep 5;
		bis_drone animatesource ["leaflet_door",1];
		sleep 0.2;
		bis_drone fire "Bomb_Leaflets";
		bis_dropLeaflets = true;
		player switchmove "amovpercmstpslowwrfldnon";
	};
}] call bis_orange_fnc_camera;

//--- Closing shot
1 fadesound 1;
detach bis_drone;
if !(bis_dropLeaflets) then {
	bis_drone enablesimulation true;
	bis_drone fire "Bomb_Leaflets";
};
bis_drone stop false;
{deletevehicle _x} foreach (units bis_stavrou);
player hideobject false;
[[bis_cam_internal,bis_cam_external],player,10,nil,
{
}] call bis_orange_fnc_camera;

0 fadesound 1;