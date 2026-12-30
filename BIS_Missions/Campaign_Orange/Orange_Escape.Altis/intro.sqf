bis_forceChurchBell = true;
bis_kb = scriptnull;
playmusic "AmbientTrack01a_F";
0 fademusic 0.15;
[nil,{
	bis_kb = ["Timeline"] spawn bis_fnc_missionConversations;
}] call bis_orange_fnc_timelineIntro;
waituntil {scriptdone bis_kb || bis_orange_timelineDone};

0 fadesound 0;
14 fadesound 0.5;

//--- FIA
[bis_cam_1,bis_cam_2,10,0.6,
{
	{
		_x setvariable ["bis_pos",[position _x,direction _x]];
		_x enablesimulation true;
		_x addPrimaryWeaponItem "acc_flashlight";
	} foreach units bis_introGrp2;
	bis_introGrp2 enableGunLights "forceOn";

	{_x enablesimulation true;} foreach units bis_introGrp1;
	["Intro"] spawn bis_fnc_missionConversations;
}] call bis_orange_fnc_camera;

//--- AAF
_fogparams = fogparams;
[bis_cam_3,bis_cam_4,9,0.6,
{
	0 setfog [1,0.1,320];
	8 setfog _fogparams;
	{
		_x setbehaviour "combat";
		_x setpos ((_x getvariable "bis_pos") select 0);
		_x setdir ((_x getvariable "bis_pos") select 1);
		{
			for "_i" from 0 to _foreachindex do {_x playaction "FastF";};
			for "_i" from 0 to 10 do {_x playaction "WalkF";};
		} foreach units bis_introGrp2;
		//for "_i" from 0 to 10 do {_x playaction "WalkF";};
	} foreach units bis_introGrp2;
}] call bis_orange_fnc_camera;
0 setfog _fogparams;

//--- Player
{
	{deletevehicle _x;} foreach units _x;
	deletegroup _x;
} foreach [bis_introGrp1,bis_introGrp2];

2 fademusic 0;
[[bis_cam_internal,bis_cam_external],player,9,nil,{

	{
		_x enablesimulation true;
		_x hideobject false;
		_x allowdamage true;
	} foreach bis_soldiers;

	player allowdamage true;
	player setdamage 0.582525;
	player sethitpointdamage ["HitLegs",1];

	playsound "combat_deafness";
	0 fadesound 0;
	10 fadesound 1;

}] call bis_orange_fnc_camera;



//"Acts_CivilInjuredLegs_1"