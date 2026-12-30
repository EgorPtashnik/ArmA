[nil,{
	["Timeline"] spawn bis_fnc_missionConversations;
}] call bis_orange_fnc_timelineIntro;
[bis_cam_1,bis_cam_2,7,0.6,
{
	["Intro"] spawn bis_fnc_missionConversations;
	0 fademusic 0.35;
	playmusic "EventTrack02a_F_EPA";
}] call bis_orange_fnc_camera;
[bis_cam_3,bis_cam_4,8,0.6] call bis_orange_fnc_camera;
[bis_cam_7,bis_cam_8,6,0.6,{
	[bis_plane_intro_logic,0] call bis_fnc_setheight;
	0 setfog [1,1,350];
	0 fadesound 0;
	1 fadesound 0.03;
}] call bis_orange_fnc_camera;
[bis_cam_5,bis_cam_6,6,0.7,{}] call bis_orange_fnc_camera;
{bis_plane_intro deletevehiclecrew _x} foreach crew bis_plane_intro;
deletevehicle bis_plane_intro;
[[bis_cam_internal,bis_cam_external],player,6,nil,{
	[bis_plane_intro_logic,9999] call bis_fnc_setheight;
	bis_plane_intro_logic setdir 0;
	0 setfog [0,0,0];
	0 fadesound 0;
	3 fadesound 1;
}] call bis_orange_fnc_camera;
0 fadesound 1;

//--- Cleanup
{
	deletevehicle _x;
} foreach [
	bis_plane_intro,
	bis_plane_intro_logic,
	BIS_cargo_intro_1,
	BIS_cargo_intro_2,
	BIS_cargo_intro_3,
	BIS_cargo_intro_4
];