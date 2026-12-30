cheat0 = false;

/*
bis_orange_end = true;
[bis_cam_outro_1,bis_cam_outro_2,35,0.6,
{
	//--- Change environment
	true call bis_orange_fnc_switchPeriod;
	setdate [2036,5,20,16,0];
	0 setfog 0;
	0 setovercast 0.3;
	0 setrain 0;
	forceWeatherChange;
	BIS_PP_ColorCorrectionsPost ppeffectadjust [1,1,-0.02,[0,1,1,0.02],[1,1,1,1],[1,0,0,1]];
	BIS_PP_ColorCorrectionsPost ppeffectcommit 0;
	BIS_PP_ColorCorrectionsPost ppeffectenable true;

	//--- Hide Hub compositions
	{
		{
			deletevehicle _x;
		} foreach (getmissionlayerentities _x select 0);
	} foreach [
		"Hub_Pre",
		"Hub_Post",
		"Orange_AirDrop",
		"Orange_Leaflets",
		"Orange_Escape",
		"Orange_Cluster",
		"Orange_MineDispenser",
		"Orange_Hiker"
	];
	//--- Hide some shared compositions
	moveout player;
	{
		_x hideobject true;
		_x enablesimulation false;
	} foreach (
		(nearestTerrainObjects [position bis_mapCar_1,[],2]) +
		(nearestTerrainObjects [position bis_digger,[],10]) +
		[
			player,
			BIS_N7_PostWar,
			BIS_S10_PostWar,
			BIS_C5_PostWar
		]
	);
	BIS_N7_Outro = createvehicle ["Land_i_House_Big_02_V2_F",position BIS_N7,[],0,"can_collide"];
	BIS_N7_Outro setposatl getposatl BIS_N7;
	BIS_N7_Outro setdir direction BIS_N7;

	//--- Show outro composition
	{
		_x hideobject false;
		_x enablesimulation true;
	} foreach (
		((getmissionlayerentities "outro" select 0) select {typeof _x != "Sign_Arrow_Direction_Green_F"}) + 
		[
			BIS_C5
		]
	);
	createvehicle ["Land_ClutterCutter_large_F",position bis_dirtPatch,[],0,"can_collide"];

	//--- Memorial
	{
		_obj = createsimpleobject [_x select 0,agltoasl (bis_memorial modeltoworld (_x select 1))];
		_obj setdir (_x select 2);
	} foreach [
		["A3\plants_f\Clutter\c_StrPlantGreenShrub.p3d",[-0.7,+1.0,-0.02],270],
		["A3\plants_f\Clutter\c_StrPlantGreenShrub.p3d",[-1.0,-0.8,-0.12],180],
		["A3\plants_f\Clutter\c_StrPlantGreenShrub.p3d",[+0.7,-0.9,0.0],90],
		["A3\plants_f\Clutter\c_StrPlantGreenShrub.p3d",[+0.7,+0.9,0.1],0]
	];

	//sleep 2;

	[] call bis_orange_fnc_initKB;
	bis_kb = ["Outro"] spawn bis_fnc_missionConversations;
},2] call bis_orange_fnc_camera;
*/

bis_orange_end = true;
//[] call bis_orange_fnc_initKB;
true call bis_orange_fnc_kbTell;
"BIS_cameraBlack" cuttext ["","black out",2];
//2 fadesound 0;
sleep 3;

[bis_cam_outro_3,bis_cam_outro_4,28,0.6,
{
	moveout player;
	sleep 0.1;
	{
		_x hideobject true;
		_x enablesimulation false;
	} foreach (getmissionlayerentities "Orange_Leaflets_Post" select 0);

	//--- Show outro composition
	{
		_x hideobject false;
		_x enablesimulation true;
	} foreach ((getmissionlayerentities "outro" select 0) select {typeof _x != "Sign_Arrow_Direction_Green_F"});
	bis_outroVanD forcespeed (40 / 3.6);

	bis_kb = ["Outro"] spawn bis_fnc_missionConversations;
},3] call bis_orange_fnc_camera;

//--- Title card
3 fadesound 0;
_time = time + 2;
waituntil {time > _time || bis_orange_cameraDone};
setviewdistance 1;
0 setfog [1,0,1];
_script = [true] spawn bis_orange_fnc_titleCard;
waituntil {scriptdone _script || bis_orange_cameraDone};