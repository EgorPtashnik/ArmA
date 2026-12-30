{_x enablesimulation false; _x hideobject true;} foreach (getmissionlayerentities "Mission" select 0);
_bossPos = position bis_boss;
//{_x enablesimulation false;} foreach units player;

bis_playMusic = false;
[nil,{
	[] spawn {
		sleep 1;
		["Timeline"] spawn bis_fnc_missionConversations;
		sleep 10;
		bis_playMusic = true;
		playmusic ["LeadTrack01a_F",0];
		0 fademusic 0.2;
		4 fademusic 0.05;
	};
}] call bis_orange_fnc_timelineIntro;

//--- NATO
bis_script = scriptnull;
[bis_cam_1,bis_cam_2,10,0.4,{
	["Intro"] spawn bis_fnc_missionConversations;
	bis_script = [] spawn {
		sleep 0;
		1 fadesound 0.1;
		bis_introPlane1 enablesimulation true;
		sleep 1;
		bis_introPlane2 enablesimulation true;
		sleep 1;
		bis_introPlane1 selectweapon "Missile_AGM_02_Plane_CAS_01_F";
		bis_introPlane1 fire "Missile_AGM_02_Plane_CAS_01_F";

		if !(bis_playMusic) then {
			playmusic ["LeadTrack01a_F",5];
			0 fademusic 0.2;
			4 fademusic 0.05;
		};

		sleep 1;
		_time = time + 1;
		waituntil {
			driver bis_introPlane2 forceweaponfire ["CMFlareLauncher","Burst"];
			sleep 0.1;
			time > _time
		};
		bis_introPlane3 enablesimulation true;
		sleep 2;
		bis_introTarget1 setdamage 1;
		sleep 1;
		bis_introTarget2 setdamage 1;
	};
}] call bis_orange_fnc_camera;
terminate bis_script;
{
	_veh = _x;
	{_veh deletevehiclecrew _x;} foreach crew _veh;
	deletevehicle _veh;
} foreach [bis_introPlane1,bis_introPlane2];

//--- Captured CSAT
0 fadesound 0.05;
{vehicle _x enablesimulation true;} foreach units bis_introArmor1;
bis_introPlane3 setpos (bis_introArmor3 modeltoworld [50,-500,50]);
bis_introPlane3 domove (bis_introArmor3 modeltoworld [50,2000,0]);
bis_introPlane3 setdir direction bis_introArmor3;
bis_introPlane3 setvelocitymodelspace [0,100,0];
bis_introPlane3 enablesimulation false;
[bis_cam_3,bis_cam_4,10,0.4,{
	[] spawn {
		sleep 2;
		bis_introPlane3 enablesimulation true;
	};
}] call bis_orange_fnc_camera;
{
	_veh = _x;
	{_veh deletevehiclecrew _x;} foreach crew _veh;
	deletevehicle _veh;
} foreach [bis_introPlane3];

//--- Gavras
bis_introBoss switchmove "Acts_ComingInSpeakingWalkingOut_7";
bis_introBoss playmove "Acts_ComingInSpeakingWalkingOut_8";
bis_introBoss playmove "Acts_ComingInSpeakingWalkingOut_9";
bis_introBoss playmove "Acts_ComingInSpeakingWalkingOut_10";
[bis_cam_5,bis_cam_6,14,0.6,{
	[] spawn {
		sleep 6;
		bis_introBoss setrandomlip true;
		sleep 6;
		{
			_x enableai "move";
			_x domove position player;
		} foreach [bis_introSurvivor1,bis_introSurvivor2];
	};
}] call bis_orange_fnc_camera;

//--- Guerrillas
bis_introSurvivor1 setpos [4666.34,22233.5,0];
bis_introSurvivor2 setpos [4663.98,22239.4,0];
bis_introBoss setpos [4665.54,22252.6,0];
bis_introPlayer setpos [4662.68,22261.8,0];
bis_introBrother dowatch bis_introSurvivor1;
bis_introBrother dotarget bis_introSurvivor1;
bis_introBrother dofire bis_introSurvivor1;
{
	["",_x] call bis_orange_fnc_playAnim;
	_x setdir (170 + 5 * _foreachindex);
	_x switchaction "FastF";
	for "_i" from 0 to 20 do {_x playaction "FastF";};
} foreach units bis_introBoss;
[bis_cam_7,bis_cam_8,7,0.5,{
	[] spawn {
		sleep 5;
		bis_introBrother fire currentweapon bis_introBrother;
		sleep 0.1;
		bis_introBrother fire currentweapon bis_introBrother;
		sleep 0.2;
		bis_introBrother fire currentweapon bis_introBrother;
		bis_introHeli setvariable ["BIS_fnc_unitPlay_terminate",true];
		bis_boss enablesimulation true;
		player enablesimulation true;
	};
	_data = call compile preprocessfilelinenumbers "UnitPlay\introHeliX.sqf";
	[bis_introHeli,_data] spawn bis_fnc_unitplay;
}] call bis_orange_fnc_camera;

//--- To player
{
	_veh = _x;
	{_veh deletevehiclecrew _x;} foreach crew _veh;
	deletevehicle _veh;
} foreach ((getmissionlayerentities "Intro" select 0) - (getmissionlayerentities "IntroCamera" select 0));
{
	_x enablesimulation true;
	_x hideobject false;
} foreach (getmissionlayerentities "Mission" select 0);
bis_heli enablesimulation false;
[] spawn {
	bis_introHeli getvariable ["BIS_fnc_unitPlay_terminate",nil];
	_data = call compile preprocessfilelinenumbers "UnitPlay\introHeli.sqf";
	_unitPlay = [bis_introHeli,_data] call bis_fnc_unitplay;
	{bis_introHeli deletevehiclecrew _x;} foreach crew bis_introHeli;
	deletevehicle bis_introHeli;
	bis_heli enablesimulation true;
};
0 fadesound 0.05;
15 fadesound 1;

bis_boss enablesimulation true;
bis_boss setpos _bossPos;
bis_boss setdir 219.057;
bis_boss switchaction "FastF";
bis_boss playaction "FastF";
player enablesimulation true;
player setdir 221.349;
player setstamina 20;
for "_i" from 0 to 2 do {player playaction "FastF";};
[[bis_cam_internal,bis_cam_external],[bis_cam_internal_1,bis_cam_external_1],5,nil,{
	for "_i" from 0 to 6 do {player playaction "FastF";};
}] call bis_orange_fnc_camera;
[positionCameraToWorld [0,0,0],(positionCameraToWorld [0,0,0]) getdir (positionCameraToWorld [0,0,1000])] call bis_fnc_log;

{deletevehicle _x;} foreach (getmissionlayerentities "IntroCamera" select 0);
