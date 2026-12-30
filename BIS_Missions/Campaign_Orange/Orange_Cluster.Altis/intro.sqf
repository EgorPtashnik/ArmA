bis_kb = scriptnull;
[nil,{
	bis_kb = ["Timeline"] spawn bis_fnc_missionConversations;
}] call bis_orange_fnc_timelineIntro;
waituntil {scriptdone bis_kb || bis_orange_timelineDone};

{vehicle _x hideobject true;} foreach units player;

//--- Wrecks
bis_introLight = "#lightpoint" createVehicleLocal [4513.65,21349.9,0];
bis_introLight setLightBrightness 0.4;
bis_introLight setLightAmbient [0.9,1,1];
bis_introLight setLightColor [0.9,1,1];
[bis_cam_1,bis_cam_2,9,0.6,
{
	playmusic "LeadTrack06b_F_EPC";
	0 fademusic 0.1;
	15 fadesound 0.1;
	["Intro"] spawn bis_fnc_missionConversations;
},2] call bis_orange_fnc_camera;

//--- VTOL exterior
0 fadesound 0;
7 fadesound 0.05;
_fogparams = fogparams;
0 setfog [1,0.2,340];
bis_introLight attachto [bis_introVTOL,[0,10,3]];
bis_introLight setLightAmbient [0.137255,0.196078,0.286275];
bis_introLight setLightColor [0.137255,0.196078,0.286275];
bis_introLight setLightBrightness 0.8;
[bis_cam_3,bis_cam_4,6,0.6,
{
}] call bis_orange_fnc_camera;

//--- VTOL interior
bis_introLight attachto [bis_introVTOL,[0,2,0]];
bis_introLight setLightBrightness 0.42;
bis_introLight setLightAmbient [1,0,0];
bis_introLight setLightColor [1,0,0];
[bis_cam_5,bis_cam_6,11,0.6,
{
	playsound ["RadioAmbient8",true];
	[] spawn {
		sleep 4;
		bis_introVTOL animatedoor ["Door_1_source",1];
		sleep 5;
		bis_introLight setLightBrightness 0.1;
		bis_introLight setLightAmbient [1,1,1];
		bis_introLight setLightColor [1,1,1];
		bis_playerIntro say "FD_Course_Active_F";
		sleep 0.24;
		bis_introLight setLightBrightness 0.42;
		bis_introLight setLightAmbient [0,1,0];
		bis_introLight setLightColor [0,1,0];
		//sleep 1;
		//bis_playerIntro playmovenow "Acts_JetsMarshallingClear_out";
		//bis_playerIntro removeeventhandler ["animDone",bis_playerIntro_1 getvariable ["BIS_playAnim_animDone",-1]];
		//sleep 0.3;
		//bis_playerIntro_1 playmovenow "Acts_AidlPercMstpSnonWnonDnon_warmup_2_out";
		//bis_playerIntro_1 removeeventhandler ["animDone",bis_playerIntro_1 getvariable ["BIS_playAnim_animDone",-1]];
		//sleep 0.3;
		//bis_playerIntro_2 playmovenow "Acts_AidlPercMstpSnonWnonDnon_warmup_8_out";
		//bis_playerIntro_2 removeeventhandler ["animDone",bis_playerIntro_1 getvariable ["BIS_playAnim_animDone",-1]];
	};
}] call bis_orange_fnc_camera;
0 setfog _fogparams;

{
	if (typeof _x != "Sign_Arrow_Direction_Green_F") then {
		_veh = _x;
		{_veh deletevehiclecrew _x;} foreach crew _x;
		deletevehicle _x;
	};
} foreach (getmissionlayerentities "Intro" select 0);
deletevehicle bis_introLight;

//--- Castle
[bis_cam_7,bis_cam_8,13,0.6,
{
},2] call bis_orange_fnc_camera;

//--- Player
{vehicle _x hideobject false;} foreach units player;
{_x enablesimulation true; _x hideobject false;} foreach list BIS_Oreo;
_cameraTargetDis = if (difficultyoption "thirdPersonView" > 0) then {15} else {10};
[[bis_cam_internal,bis_cam_external],player,7,nil,{
	
	[] spawn {
		sleep 5;
		{vehicle _x enablesimulation true;} foreach (units player - [player]);
	};
}] call bis_orange_fnc_camera;