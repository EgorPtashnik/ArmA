cheat0 = false;
bis_orange_outro = true;

{
	_x enablesimulation true;
	_x hideobject false;
} foreach ((getmissionlayerentities "Outro" select 0) select {typeof _x != "Sign_Arrow_Direction_Green_F"});

0 setwindstr 0.3;
_flarePos = bis_cam_outro_1 getpos [100,direction bis_cam_outro_1];
_flarePos set [2,90];
_flare = createvehicle ["F_40mm_White",_flarePos,[],0,"can_collide"];
_flare spawn {
	while {!isnull _this} do {
		_this setvelocity [0,0,-2];
		sleep 0.1;
	};
};
bis_outroFlare = _flare;

	playmusic ["EventTrack02_F_EPA",4];
	0 fademusic 0;
	0.5 fademusic 0.1;

[bis_cam_outro_1,bis_cam_outro_2,19,0.5,
{
	//playmusic ["EventTrack02_F_EPA",7];
	//0 fademusic 0;
	//0.5 fademusic 0.1;
	24 fadesound 0;
	0 setovercast 0;
	forceWeatherChange;
	bis_kb = ["Outro"] spawn bis_fnc_missionConversations;
	if (isnil "bis_flare") then {bis_outroFlare say3D ["SN_Flare_Fired_4",1000,1];};
},3] call bis_orange_fnc_camera;
waituntil {scriptdone bis_kb};