player enablesimulation false;
0 fadesound 0;

//--- Newsroom
_sound = objnull;
"BIS_timeline" cuttext ["","black in",1e10];
[bis_cam_1,bis_cam_1,1,nil,{}] call bis_orange_fnc_camera;
[bis_cam_1,bis_cam_1,3,nil,{
	player unlinkitem "ItemRadio";
	bis_orange_enableSubtitles = false;
	//bis_kb = ["Hiker_Black"] spawn bis_fnc_missionConversations;
	playsound ["Orange_Intro_Newsroom",true];
	waituntil {
		_sound = (([0,0,0] nearObjects ["#soundonvehicle",10])) param [0,objnull];
		!isnull _sound
	};
	sleep 0.5;
	["#sfx",toupper localize "STR_A3_Orange_Campaign_subtitle_chatter"] call bis_fnc_showSubtitle;
	sleep 2;
	"intro" cuttext [ 
		format [
			"<t shadow='2' font='RobotoCondensedBold'><t size='1.8'>%1</t><br /><t size='1.2'>%2</t></t></t>",
			toupper localize "str_cfg_titles_bislogo",
			toupper localize "str_maintitles_02"
		], 
		"plain", 
		2, 
		false, 
		true 
	];
},-1] call bis_orange_fnc_camera;
waituntil {isnull _sound || bis_orange_cameraDone};
player linkitem "ItemRadio";
bis_orange_enableSubtitles = true;
[bis_cam_1,bis_cam_1,3,nil,{
	_kb = ["Hiker_Intro"] spawn bis_fnc_missionConversations;
	sleep 3;
	3 fadesound 1;
}] call bis_orange_fnc_camera;

//--- Intro
0 fadesound 1;
bis_player_intro enablesimulation true;
bis_player_intro hideobject false;
for "_i" from 0 to 1000 do {bis_player_intro playaction "WalkF";};

"BIS_timeline" cuttext ["","black in"];
[bis_cam_1,bis_cam_2,8,0.6,{},2] call bis_orange_fnc_camera;
bis_player_intro setpos getposatl bis_playerPos_1;
bis_player_intro setdir direction bis_playerPos_1;
[bis_cam_3,bis_cam_4,6,0.6] call bis_orange_fnc_camera;
[bis_cam_5,bis_cam_6,6,0.7] call bis_orange_fnc_camera;
[bis_cam_7,bis_cam_8,6,0.3] call bis_orange_fnc_camera;
[[bis_cam_9_internal,bis_cam_9_external],player,6] call bis_orange_fnc_camera;

deletevehicle bis_player_intro;
"intro" cuttext ["","plain"];