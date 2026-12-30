3 fadesound 0;
"BIS_memoryFragment" cuttext ["","black out",3];
3 fademusic 0;
sleep 3;

BIS_orange_MineDispenser_done = true;
cheat0 = false;
(finddisplay 46) setvariable ["BIS_cameraPlayed",nil];
(finddisplay 46) setvariable ["BIS_timelinePlayed",nil];

//--- Cleanup
clearradio;
enableradio false;
player setpos position bis_oreokastro;
sleep 0.01;
_attackers = (bis_enemies + [bis_boss]) select {!alive _x};
{
	_veh = _x;
	{_veh deletevehiclecrew _x;} foreach crew _veh;
	deletevehicle _veh;
	//_x enablesimulation false;
	//_x setpos (position _x vectoradd [0,0,10000]);
//} foreach ((entities "AllVehicles") select {!(side _x in [civilian,sideunknown]) && alive _x});
} foreach (entities "AllVehicles" - [bis_player_intro] - bis_barricadeObjects - _attackers);
player enablesimulation false;
player hideobject true;
player allowdamage false;

//--- Orange_Hiker
setdate [2035,8,20,17,2];
0 setovercast 0.3;
0 setfog [0,0.06,232];
forceweatherchange;

[bis_cam_1,bis_cam_1,3,nil,{}] call bis_orange_fnc_camera;
["Orange_Hiker"] call bis_orange_fnc_timelineIntro;

//--- Intro
"BIS_memoryFragment" cuttext ["","plain"];
0 fadesound 1;
bis_mine hideobject false;
bis_mine setposatl [getposatl bis_mine select 0,getposatl bis_mine select 1,-0.024];
bis_player_intro enablesimulation true;
bis_player_intro hideobject false;
for "_i" from 0 to 1000 do {bis_player_intro playaction "WalkF";};
[bis_cam_hiker_1,bis_cam_hiker_2,8,0.6] call bis_orange_fnc_camera;
bis_player_intro setpos getposatl bis_playerPos_1;
bis_player_intro setdir direction bis_playerPos_1;
[bis_cam_hiker_3,bis_cam_hiker_4,7,0.6] call bis_orange_fnc_camera;
[bis_cam_airdrop_1,bis_cam_airdrop_2,6,0.6,{},2] call bis_orange_fnc_camera;
[bis_cam_leaflets_1,bis_cam_leaflets_2,7,0.3,{},1.5] call bis_orange_fnc_camera;
[bis_cam_cluster_1,bis_cam_cluster_2,8,0.6,{},1.5] call bis_orange_fnc_camera;
[bis_cam_escape_1,bis_cam_escape_2,9,0.7,{},2] call bis_orange_fnc_camera;
[bis_cam_minedispenser_1,bis_cam_minedispenser_2,12,0.6,{
	cuttext ["","black in",3];
	12 fadesound 1.3;
},-1] call bis_orange_fnc_camera;

_time = time + 2;
waituntil {time > _time || bis_orange_cameraDone};

//--- Hiker's death
_mine = createvehicle ["APERSMineDispenser_Mine_Ammo",[4556.39,21515,0],[],0,"can_collide"];
_mine setdamage 1;

_time = time + 0.1;
waituntil {time > _time || bis_orange_cameraDone};
["#sfx",toupper localize "str_a3_orange_campaign_subtitle_explosion"] call bis_fnc_showSubtitle;

_birds = createagent ["ModuleAnimals_F",[4553.77,21526,0],[],0,"can_collide"];
_birds setvariable ["type","Seagull"];
_birds setvariable ["count",10];

_time = time + 5;
waituntil {time > _time || bis_orange_cameraDone};
[] call bis_fnc_showSubtitle;
cuttext ["","black out",3];
3 fadesound 0;

_time = time + 4;
waituntil {time > _time || bis_orange_cameraDone};