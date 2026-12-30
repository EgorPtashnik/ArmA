#define FADE_TIME  3
#define SENTENCE_DELAY 8

lxRF_EndDay = [] call fn_calCurDay;

fn_showEndingSlide = {
   _sentences = _this;
   {
      [
         "<t align = 'center' font='PuristaMedium' size='0.65'>" + (format [localize _x, lxRF_EndDay]) + "</t>",
         0,
         0.01 + (_forEachIndex * 0.2),
         8 + (SENTENCE_DELAY * ((count _sentences) - 1 - _forEachIndex)),
         FADE_TIME,
         0,
         (3030 + _forEachIndex)
      ] spawn bis_fnc_dynamicText;
      sleep SENTENCE_DELAY;
   } forEach _sentences;
};

activateKey "lxrf_AirControl_Altis_KeyDone";

enableEnvironment false;
6 fadeSound 0;
titleCut ["", "BLACK OUT", 5];

sleep 5;

// Create camera facing upwards
private ["_camera"];
_camera = "Camera" camCreate [10,10,10];
_camera cameraEffect ["INTERNAL", "BACK"];

_camera camPreparePos markerpos "marker_4";

_camera camPrepareFOV 0.5;
_camera camCommitPrepared 0;

sleep 1;

5 fadeMusic 1;
clearRadio;

// Change music for the credits
[] spawn {
   playMusic "TitleTrack01_RF";
   sleep 162;
   lxRF_OutroMusicDone = true;
};

sleep 2;

/*
   Variables:

   missionnamespace getvariable ["lxRF_curDay",0];             (number)
   Ghost Wins (HVT_TSK)    true/false

   missionnamespace getvariable ["lxRF_DeadFr",0];    high/low
   missionnamespace getvariable ["lxRF_DeadC",0];     high/low

   0 - LOW
   1 - HIGH
*/
_frDead = missionnamespace getvariable ["lxRF_DeadFr",0];
_civDead = missionnamespace getvariable ["lxRF_DeadC",0];

lxRF_NATO_Casualties = 0;
lxRF_CIV_Casualties = 0;

if (_frDead > 1000) then {lxRF_NATO_Casualties = 1};
if (_civDead > 500) then {lxRF_CIV_Casualties = 1};

_slides = [] spawn {
   //--- Ghost completes their objective
   if (HVT_TSK) then {
      //-- Few NATO soldiers and civilians died
      if ((lxRF_NATO_Casualties == 0) && (lxRF_CIV_Casualties == 0)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01A_01", "STR_LXRF_AC_Outro_02A_01", "STR_LXRF_AC_Outro_02C_02", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };

      //-- High NATO casualties
      if ((lxRF_NATO_Casualties == 1) && (lxRF_CIV_Casualties == 0)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01A_01", "STR_LXRF_AC_Outro_02B_01", "STR_LXRF_AC_Outro_03A_01", "STR_LXRF_AC_Outro_04A_01", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };

      //-- High CIV casualties
      if ((lxRF_NATO_Casualties == 0) && (lxRF_CIV_Casualties == 1)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01A_01", "STR_LXRF_AC_Outro_02B_01", "STR_LXRF_AC_Outro_03B_01", "STR_LXRF_AC_Outro_04A_01", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };

      //-- High CIV AND NATO casualties
      if ((lxRF_NATO_Casualties == 1) && (lxRF_CIV_Casualties == 1)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01A_01", "STR_LXRF_AC_Outro_02B_01", "STR_LXRF_AC_Outro_03C_01", "STR_LXRF_AC_Outro_04A_01", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };
   }

   //--- Ghost failed their objective
   else {
      //-- Few NATO soldiers and civilians died
      if ((lxRF_NATO_Casualties == 0) && (lxRF_CIV_Casualties == 0)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01C_01", "STR_LXRF_AC_Outro_02C_01", "STR_LXRF_AC_Outro_02A_02", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };

      //-- High NATO casualties
      if ((lxRF_NATO_Casualties == 1) && (lxRF_CIV_Casualties == 0)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01C_01", "STR_LXRF_AC_Outro_02D_01", "STR_LXRF_AC_Outro_03A_01", "STR_LXRF_AC_Outro_04A_01", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };

      //-- High CIV casualties
      if ((lxRF_NATO_Casualties == 0) && (lxRF_CIV_Casualties == 1)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01C_01", "STR_LXRF_AC_Outro_02D_01", "STR_LXRF_AC_Outro_03B_01", "STR_LXRF_AC_Outro_04A_01", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };

      //-- High CIV AND NATO casualties
      if ((lxRF_NATO_Casualties == 1) && (lxRF_CIV_Casualties == 1)) exitWith {
         ["STR_LXRF_AC_Outro_00", "STR_LXRF_AC_Outro_01C_01", "STR_LXRF_AC_Outro_02D_01", "STR_LXRF_AC_Outro_03C_01", "STR_LXRF_AC_Outro_04A_01", "STR_LXRF_AC_Outro_05"] call fn_showEndingSlide;
      };
   };
};
waitUntil { scriptDone _slides };

sleep 8;

// SHOW CREDITS
_credits = [] spawn lxRF_fnc_credits;
waitUntil { scriptDone _credits };
//hint "credits done!";

// SHOW LOGO
["<t shadow='false'><img size='9' color='#ffffff' image='\lxrf\data_rf\Logos\arma3_lxrf_logoTitle_ca.paa'/>",0,0.1,999,1,0,3033] spawn bis_fnc_dynamicText;
sleep 2;

waitUntil { !isNil "lxRF_OutroMusicDone" };
//hint "music done!";

// Logo fadeout
["<t shadow='false'><img size='9' color='#ffffff' image='\lxrf\data_rf\Logos\arma3_lxrf_logoTitle_ca.paa'/>",0,0.1,4,1,0,3034] spawn bis_fnc_dynamicText;
sleep 2;
[" ", 0, 0.5, 5, 0, 0, 3033] spawn bis_fnc_dynamicText;
sleep 8;

// Terminate camera
_camera cameraEffect ["TERMINATE", "BACK"];
camDestroy _camera;

// End campaign
endMission "END_WIN";
