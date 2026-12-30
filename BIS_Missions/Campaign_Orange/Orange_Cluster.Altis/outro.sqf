cheat0 = false;

bis_musicStop = false;
addmusiceventhandler ["musicstop",{bis_musicStop = true;}];
playmusic ["LeadTrack01a_F_EXP",10];
0 fademusic 0;
3 fademusic 0.1;
3 fadesound 0.2;
sleep 3;

[bis_cam_outro_1,bis_cam_outro_2,30,0.4,
{
	0 setovercast 0.45;
	forceweatherchange;
	if (daytime < 5.8) then {skiptime (5.8 - daytime);};

	bis_outroLight = "#lightpoint" createVehicleLocal position bis_outroMiller;
	bis_outroLight setpos (position bis_outroMiller vectoradd [0,0,-12]);
	bis_outroLight setLightAmbient [1,1,1]; 
	bis_outroLight setLightColor [1,1,1]; 
	bis_outroLight setLightBrightness 1;

	//--- Show-hide layers
	{
		_x enablesimulation false;
		_x hideobject true;
	} foreach (units player + [bis_exfilCar]);
	{
		_x enablesimulation true;
		_x hideobject false;
	} foreach ((getmissionlayerentities "Outro" select 0) - [bis_cam_outro_1,bis_cam_outro_2]);

	{
		_x setpos position bis_outroCarPos;
		_x setdir direction bis_outroCarPos;
	} foreach [bis_exfilCar,bis_outroCar];

	{
		_x setvariable ["bis_loadoutCTRG",[getunitloadout _x,face _x]];
		if (_foreachindex < count units player) then {
			_xCSAT = units player select _foreachindex;
			_x setvariable ["bis_loadoutCSAT",[getunitloadout _xCSAT,face _xCSAT]];
		} else {
			_x enablesimulation false;
			_x hideobject true;
			_x setvariable ["bis_loadoutCSAT",[getunitloadout _x,face _x]];
		};
	} foreach units bis_outroMiller;

	[] spawn {

		//--- Terminate when player has no clue who CTRG are
		//--- EDIT: Nevermind, show every time. Let them google.
		if (
			false
			//getstatvalue "CompletedEPA" == 0 //--- EPA not finished
			//&&
			//getstatvalue "CompletedEPB" == 0 //--- EPB not finished
			//&&
			//getstatvalue "CompletedEPC" == 0 //--- EPC not finished
			//&&
			//getstatvalue "ExpBetterWithFriends" == 0 //--- Haven't finished Apex in MP
			//&&
			//getstatvalue "AchExpLoneWolf" == 0 //--- Haven't finished Apex in SP
			//&&
			//getstatvalue "ExpBiggerPicture" == 0 //--- Haven't finished Apex chronologically
		) exitwith {};

		{
			private _effect = createvehicle ["#particlesource",getposatl _x,[],0,"can_collide"];
			_effect setDropInterval 0.01;
			_x setvariable ["bis_effect",_effect];
		} foreach units bis_outroMiller;
		_fnc_setEffect = {
			_params = [
				["\A3\data_f\ParticleEffects\Universal\Refract",1,0,1,0],
				"",
				"Billboard",
				1,
				0.2,
				[0,0,0.5],
				[0,0,4],
				1,
				1.275,
				1,
				0,
				[1.5],
				[[0,0,0,0.0],[0,0,0,0.5],[0,0,0,0.0]],
				[1],
				0.1,
				0.05,
				"",
				"",
				"",
				0,
				false,
				0,
				[]
			];
			_params set [4,if (_this) then {0.3} else {0}];
			{
				(_x getvariable ["bis_effect",objnull]) setParticleParams _params;
			} foreach units bis_outroMiller;
		};

		_fnc_setLoadout = {
			_loadoutVar = "bis_loadoutCSAT";
			if (_this) then {_loadoutVar = "bis_loadoutCTRG";};
			{
				_loadout = _x getvariable _loadoutVar;
				_x setunitloadout (_loadout select 0);
				_x setface (_loadout select 1);
			} foreach units bis_outroMiller;
			bis_exfilCar hideobject _this;
			bis_outroCar hideobject !_this;
			{_x enablesimulation false;} foreach [bis_exfilCar,bis_outroCar];
		};
		false call _fnc_setLoadout;
		sleep 17.5;
		playsound ["Orange_PeriodSwitch_Disabled_01",true];
		true call _fnc_setEffect;
		for "_i" from 0 to 4 do {
			true call _fnc_setLoadout;
			sleep 0.01;
			false call _fnc_setLoadout;
			sleep 0.01;
		};
		true call _fnc_setLoadout;
		false call _fnc_setEffect;
		sleep 7;
		playsound ["Orange_PeriodSwitch_Disabled_01",true];
		true call _fnc_setEffect;
		for "_i" from 0 to 4 do {
			false call _fnc_setLoadout;
			sleep 0.01;
			true call _fnc_setLoadout;
			sleep 0.01;
		};
		false call _fnc_setLoadout;
		false call _fnc_setEffect;
	};
	bis_kb = ["Outro"] spawn bis_fnc_missionConversations;
},2] call bis_orange_fnc_camera;
deletevehicle bis_outroLight;
waituntil {(scriptdone bis_kb && bis_musicStop) || bis_orange_cameraDone};