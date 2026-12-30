/*
	Author: Thomas Ryan
	Modified by: Lexx

	Description:
	Show the intro video.

	Parameters:
		_this select 0: STRING - Path to quotation video file.
		_this select 1: STRING - String, localized or not, used for subtitles.
*/

lxRF_fnc_introVids_playing = false;
lxRF_fnc_introVids_sound = false;

// Disable saving, disable HUD and make the screen black
"lxRF_fnc_introVids_disabledSave" call BIS_fnc_disableSaving;
showHUD false;
["lxRF_fnc_introVids_blackScreen", false] call BIS_fnc_blackOut;

//#define skipSubtitle 	if !(isNil 'lxRF_fnc_introVid_skip') then {breakOut 'AAN_intro'; titleText ["", "PLAIN"]}
#define skipSubtitle 	if !(isNil 'lxRF_fnc_introVid_skip') then {[_ctrl, " ", 0.1] spawn _showSubtitle; breakOut 'AAN_intro'; }
#define Subtitle(x,y) 	skipSubtitle; titleText [x call BIS_fnc_localize, "PLAIN"]; sleep (y)
#define TIME_SKIP	0.5

_this spawn {
	disableSerialization;
	scriptName "lxRF_fnc_introVids";

   /*
      This is quickly added to get that shit to work in SP. Will likely need tweaks for MP later.
   */
   // START
   {_x setPlayerVoNVolume 0} foreach allplayers;
   player enableSimulation false;
   enableEnvironment [false,false];
   0 fadeSound 1;
   // END

	waitUntil {!(isNull ([] call BIS_fnc_displayMission))};

	/*if (!(isNil {uiNamespace getVariable "lxRF_fnc_introVid_skipEH"})) then {
		([] call BIS_fnc_displayMission) displayRemoveEventHandler ["KeyDown", uiNamespace getVariable "lxRF_fnc_introVid_skipEH"];
		uiNamespace setVariable ["lxRF_fnc_introVid_skipEH", nil];
	};*/

	// Allow the quotation to be skipped
	bis_cameraSkipTimer = 0;
	//private ["_skipEH"];
	/*_skipEH = ([] call BIS_fnc_displayMission) displayAddEventHandler [
		"KeyDown",
		{
         //--- Allowed keys
         _key = _this select 1;
         _shift = _this select 2;
         _ctrl = _this select 3;
         _alt = _this select 4;
         _AllowedActions = (	actionkeys "personView" +
                        actionkeys "ingamePause" +
                        actionkeys "MoveForward" +
                        actionkeys "MoveBack" +
                        actionkeys "TurnLeft" +
                        actionkeys "TurnRight" +
                        actionkeys "MoveLeft" +
                        actionkeys "MoveRight");
         if ( (_key in _AllowedActions) || (_shift || _alt) ) ExitWith {false};

         //--- Cutscene terminated, remove the handler
         if (savingEnabled) exitwith {
            (_this select 0) displayremoveeventhandler ["keydown",(_this select 0) getvariable ["BIS_skipKeyDown",-1]];
            (_this select 0) setvariable ["BIS_skipKeyDown",nil];
            false;
         };

         //--- Show controls hint
         if (bis_cameraSkipTimer == 0) then {
            "BIS_skip" cuttext [
               format [
                  "<t size='1.25'>%2 <t color = '%1'>%3</t> %4</t>",
                  (["GUI", "BCG_RGB"] call BIS_fnc_displayColorGet) call BIS_fnc_colorRGBtoHTML,
                  toupper localize "STR_A3_ApexProtocol_notification_Skip0",
                  toupper localize "STR_A3_ApexProtocol_notification_Skip1",
                  toupper localize "STR_A3_ApexProtocol_notification_Skip2"
               ],
               "plain down",
               1,
               false,
               true
            ];
         };

         if (_key in actionkeys "action") then {
            bis_cameraSkipTimer = (bis_cameraSkipTimer max 0) + 1 / diag_fps;
            if (bis_cameraSkipTimer > TIME_SKIP) then {
               ([] call BIS_fnc_displayMission) displayRemoveEventHandler ['KeyDown', uiNamespace getVariable 'lxRF_fnc_introVid_skipEH'];
               uiNamespace setVariable ['lxRF_fnc_introVid_skipEH', nil];

               playSound ['click', true];

               lxRF_fnc_introVid_skip = true;
            };
         } else {
            bis_cameraSkipTimer = 0;
         };
			((_this select 1) != 1)
		}
	];*/

	// "official" implementation of hold to skip
	[[] call BIS_fnc_displayMission, 57, 1, {
		if (lxRF_fnc_introVids_playing) then {
			missionNamespace setVariable ["lxRF_fnc_introVid_skip", true] ;

			// delete hold to advance text
			private _layer = missionNamespace getVariable ["BIS_layerKeyHold", -1];
			_layer cutText ["", "PLAIN"];
		} ;
	}] call BIS_fnc_holdKey;

	//uiNamespace setVariable ["lxRF_fnc_introVid_skipEH", _skipEH];

	if (isNil "lxRF_fnc_introVid_skip") then {
		// Create camera
		private ["_camera"];
		_camera = "Camera" camCreate position vehicle player;
		_camera cameraEffect ["INTERNAL", "BACK"];

		// Set position
		private ["_pos"];
		_pos = [vehicle player, 1, direction vehicle player] call BIS_fnc_relPos;
		_pos set [2, 1];

		_camera camPreparePos _pos;

		// Set target
		private ["_target"];
		_target = [vehicle player, 50, direction vehicle player] call BIS_fnc_relPos;
		_target set [2, 1];

		_camera camPrepareTarget _target;
		_camera camCommitPrepared 0;

		_camera camPreload 3;

		// Wait for scene to preload
		waitUntil {camPreloaded _camera || !(isNil "lxRF_fnc_introVid_skip")};

		// Destroy camera
		_camera cameraEffect ["TERMINATE", "BACK"];
		camDestroy _camera;

		[] spawn {
			scriptName "lxRF_fnc_introVids: sound control";

			waitUntil {lxRF_fnc_introVids_playing || !(isNil "lxRF_fnc_introVid_skip")};

			if (isNil "lxRF_fnc_introVid_skip") then {
				private ["_time"];
				_time = time + 2;

				waitUntil {time >= _time || !(isNil "lxRF_fnc_introVid_skip")};
			};

			// Fade in the sound
			enableEnvironment true;
			7 fadeSound 1;
			lxRF_fnc_introVids_sound = true;
		};

		if (isNil "lxRF_fnc_introVid_skip") then {
			private "_DisableGameElements";
			_DisableGameElements =
			{
				private ["_handler", "_displaynumber"];
				_displaynumber = [] call BIS_fnc_DisplayMission;

				// Remove eventhandler if it exists (only happens when restarting)
				if (!(isNil {uiNamespace getVariable "lxRF_fnc_introVids_keyHandler"})) then {
					_displaynumber displayRemoveEventHandler ["KeyDown", uiNamespace getVariable "lxRF_fnc_introVids_keyHandler"];
					uiNamespace setVariable ["lxRF_fnc_introVids_keyHandler", nil];
				};

				_handler = _displaynumber displayAddEventHandler
				[
					"KeyDown",
					"
						private ['_actions', '_nrofactions', '_returnvalue', '_actionKeys' ];
						_returnvalue = _false;
						_actions = [ 'showmap', 'TimeDec', 'TimeInc', 'Gear', 'Throw', 'Fire', 'ReloadMagazine', 'SwitchWeapon', 'Diary' ];

						_actionKeys = [];
						{
							_actionkeys = _actionkeys + actionKeys _x;
						} forEach _actions;

						if( (_this select 1) in _actionKeys ) then { _returnvalue = true };
						_returnvalue
					"
				];

				uiNamespace setVariable ["lxRF_fnc_introVids_keyHandler", _handler];
			};

			private "_EnableGameElements";
			_EnableGameElements =
			{
				private [ "_displaynumber" ];
				 _displaynumber = [] call BIS_fnc_DisplayMission;
				_displaynumber displayRemoveEventHandler [ "keydown", uiNamespace getVariable "lxRF_fnc_introVids_keyHandler" ];
				uiNamespace setVariable ["lxRF_fnc_introVids_keyHandler", nil];
			};

			// Disable actions and reset time
			call _DisableGameElements;
			setAccTime 1;

			private ["_video", "_string"];
			_video = _this param [0, "", [""]];
			_string = _this param [1, "", [""]];

			// Play AAN video
			private ["_introVid"];
			_introVid = ["\lxrf\data_videos_rf\data\ac_intro.ogv", nil, nil, "lxRF_fnc_introVid_skip"] spawn BIS_fnc_playVideo;
			lxRF_fnc_introVids_playing = true;

         if (getSubtitleOptions select 0) then {
				scopeName "AAN_intro";

				// Display subtitles
				private ["_subtitles"];
				_subtitles = [] spawn {
					disableSerialization;
					scriptName "scene_intro.sqf: _subtitles";

					private ["_layer"];
					_layer = "BIS_A_in_intro_subtitles" call BIS_fnc_rscLayer;
					_layer cutRsc ["RscDynamicText", "PLAIN"];

					// Set up text control
					private ["_display", "_ctrl"];
					_display = uiNamespace getVariable "BIS_dynamicText";
					_ctrl = _display displayCtrl 9999;

					_ctrl ctrlSetFade 1;

					_ctrl ctrlSetPosition [
						0 * safeZoneW + safeZoneX,
						0.1 * safeZoneH + safeZoneY,
						safeZoneW,
						safeZoneH
					];

					_ctrl ctrlCommit 0;

					private ["_showSubtitle"];
					_showSubtitle = {
						disableSerialization;

						private ["_ctrl", "_subtitle", "_duration"];
						_ctrl = _this select 0;
						_subtitle = _this select 1;
						_duration = _this select 2;

						scriptName format ["fn_intro_video.sqf: _showSubtitle - [%1, %2, %3]", _ctrl, _subtitle, _duration];

						// Localize, compose and parse the subtitle
						private ["_localized", "_composed", "_parsed"];
						_localized = _subtitle call BIS_fnc_localize;
						_composed = "<t size = '0.5'>" + _localized + "</t>";
						_parsed = parseText _composed;

						// Show subtitle
						_ctrl ctrlSetStructuredText _parsed;
						_ctrl ctrlSetFade 0;
						_ctrl ctrlCommit 0.1;

						sleep _duration;

						// Fade subtitle
						_ctrl ctrlSetFade 1;
						_ctrl ctrlCommit 0.1;

						waitUntil { ctrlCommitted _ctrl};
					};

					skipSubtitle;
					sleep 3;

					skipSubtitle;
					[_ctrl, "STR_LXRF_M_AC_Intro_01", 9.5] spawn _showSubtitle;
					sleep 10;

					skipSubtitle;

               _str = localize "STR_LXRF_M_AC_Intro_02" + " " + localize "STR_LXRF_M_AC_Intro_03";
					[_ctrl, _str, 4.5] spawn _showSubtitle;
					sleep 5;

					skipSubtitle;
					[_ctrl, "STR_LXRF_M_AC_Intro_04", 11.0] spawn _showSubtitle;
					sleep 11.5;

					skipSubtitle;
					[_ctrl, "STR_LXRF_M_AC_Intro_05", 2.5] spawn _showSubtitle;
					sleep 3.0;

					skipSubtitle;
					[_ctrl, "STR_LXRF_M_AC_Intro_06", 8.0] spawn _showSubtitle;
					sleep 8.5;

					skipSubtitle;
					[_ctrl, "STR_LXRF_M_AC_Intro_07", 6.5] spawn _showSubtitle;
					sleep 7;

					skipSubtitle;
					[_ctrl, "STR_LXRF_M_AC_Intro_08", 4.5] spawn _showSubtitle;
					sleep 5;

					skipSubtitle;
					[_ctrl, "STR_LXRF_M_AC_Intro_09", 10.0] spawn _showSubtitle;
					sleep 10.5;

					skipSubtitle;
               private ["_finalSub"];
               _finalSub = [] spawn { sleep 10; };
					[_ctrl, "STR_LXRF_M_AC_Intro_10", 10] spawn _showSubtitle;
					sleep 10;

               ["", ""] call lxRF_fnc_showSubtitle; // cleanup

					waitUntil {scriptDone _finalSub || !(isNil "lxRF_fnc_introVid_skip")};
				};

				waitUntil {scriptDone _subtitles || !(isNil "lxRF_fnc_introVid_skip")};
			};
			//--- Subtitles END

         cutText ["", "BLACK FADED", 1024];
         "BIS_skip" cuttext ["","plain"];

			waitUntil {scriptDone _introVid || !(isNil "lxRF_fnc_introVid_skip")};
			0 fadeSound 0;
         ["", ""] call lxRF_fnc_showSubtitle; // cleanup
			// Enable actions
			call _EnableGameElements;
		};

      //openMap true;
      //player selectDiarySubject "Diary";
      //cutText ["", "BLACK IN", 1];

		private ["_time"];
		_time = time + 0.5;

		waitUntil {time >= _time || !(isNil "lxRF_fnc_introVid_skip")};

		// remove Space to advance text anyways
		private _layer = missionNamespace getVariable ["BIS_layerKeyHold", -1];
		_layer cutText ["", "PLAIN"];
		// and terminate watching script too
		([] call BIS_fnc_displayMission) displayRemoveEventHandler ["KeyDown", uiNamespace getVariable ["BIS_fnc_holdKey_spaceEH",-1]] ;
		([] call BIS_fnc_displayMission) displayRemoveEventHandler ["KeyUp", uiNamespace getVariable ["BIS_fnc_holdKey_spaceUpEH",-1]] ;

		// Remove skip eventhandler if necessary
		/*if (!(isNil {uiNamespace getVariable "lxRF_fnc_introVid_skipEH"})) then {
			([] call BIS_fnc_displayMission) displayRemoveEventHandler ["KeyDown", uiNamespace getVariable "lxRF_fnc_introVid_skipEH"];
			uiNamespace setVariable ["lxRF_fnc_introVid_skipEH", nil];
		};*/

		// Enable saving and HUD
      if !(isMultiplayer) then { "lxRF_fnc_introVids_disabledSave" call BIS_fnc_enableSaving; };
		//SHOWHUD [true,true,true,true,true,true,true,true,true,true];
		 0 fadeSound 0;

		// Fade in
		"lxRF_fnc_introVids_blackScreen" call BIS_fnc_blackIn;

		lxRF_fnc_introVids_playing = false;

		// Remove subtitles if skipped
		if (!(isNil "lxRF_fnc_introVid_skip")) then {
			titleText ["", "PLAIN DOWN"];
			//systemchat "test title";

			private ["_layer"];
			_layer = "BIS_A_in_intro_subtitles" call BIS_fnc_rscLayer;
			_layer cutRsc ["RscDynamicText", "PLAIN"];
		};
	};

   /*
      This is quickly added to get that shit to work in SP. Will likely need tweaks for MP later.
   */
   // START
   //player enableSimulation true;
   {_x setPlayerVoNVolume 1} foreach allplayers;
   0 fadeSound 0;
   // END
   player setvariable ["lxRF_introDone",true,true]; //MP HANDLING
   //waitUntil { !(visibleMap) };
   sleep 4;
   lxRF_IntroDone = true;
   enableEnvironment [true,true];
};