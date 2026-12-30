lxRF_DisableHelicopter = {
   private ["_handler", "_displaynumber"];
   _displaynumber = [] call BIS_fnc_DisplayMission;

   // Remove eventhandler if it exists (only happens when restarting)
   if (!(isNil {uiNamespace getVariable "lxRF_fnc_Helicopter_keyHandler"})) then {
      _displaynumber displayRemoveEventHandler ["KeyDown", uiNamespace getVariable "lxRF_fnc_Helicopter_keyHandler"];
      uiNamespace setVariable ["lxRF_fnc_Helicopter_keyHandler", nil];
   };

   _handler = _displaynumber displayAddEventHandler
   [
      "KeyDown",
      "
         private ['_actions', '_nrofactions', '_returnvalue', '_actionKeys', '_shift', '_alt', '_ctrl' ];
         _shift = _this select 2;
            _ctrl = _this select 3;
            _alt = _this select 4;
         _returnvalue = _false;
         _actions = [
            'HeliUp',
            'HeliCollectiveRaise',
            'vehicleTurbo',
            'engineToggle'
         ];

         _actionKeys = [];
         {
            _actionkeys = _actionkeys + actionKeys _x;
         } forEach _actions;

         if( (_this select 1) in _actionKeys || (_ctrl) ) then { _returnvalue = true };
         _returnvalue
      "
   ];
   uiNamespace setVariable ["lxRF_fnc_Helicopter_keyHandler", _handler];
};

lxRF_EnableHelicopter = {
   private [ "_displaynumber" ];
   _displaynumber = [] call BIS_fnc_DisplayMission;
   if (!(isNil {uiNamespace getVariable "lxRF_fnc_Helicopter_keyHandler"})) then
   {
      _displaynumber displayRemoveEventHandler [ "keydown", uiNamespace getVariable "lxRF_fnc_Helicopter_keyHandler" ];
      uiNamespace setVariable ["lxRF_fnc_Helicopter_keyHandler", nil];
   };
};

private _fadeSpeed = 1;
private _fadeVolume = 0;

private _volumeSound = soundVolume;
private _volumeMusic = musicVolume;
private _volumeRadio = radioVolume;

enableRadio false;
player enableSimulation false;

cuttext ["","black out",_fadeSpeed];

call lxRF_DisableHelicopter;

HELI engineOn false;

_fadeSpeed fadeSound _fadeVolume;
//_fadeSpeed fadeMusic 0;
_fadeSpeed fadeRadio 0;

sleep _fadeSpeed;
sleep 6;

[ [localize "STR_LXRF_M_CIV02_NotificationWait"] ] spawn BIS_fnc_typeText;

sleep 1;
skipTime 0.5;	//add 30 minutes


// Move everyone inside the helicopter
{
   _x moveInCargo HELI;
} forEach units Grp_EMS;
PATIENT moveInCargo [HELI, 7];

FIRST_RESPONDER moveInDriver FIRST_RESPONDER_CAR;

sleep 5;

cuttext ["","black in",_fadeSpeed * 3];

HELI engineOn true;

call lxRF_EnableHelicopter;

_fadeSpeed fadeSound _volumeSound;
//_fadeSpeed fadeMusic _volumeMusic;
_fadeSpeed fadeRadio _volumeRadio;

player enableSimulation true;
enableRadio true;
sleep _fadeSpeed;

//-- Civ car starts driving away
private _wp = group FIRST_RESPONDER addWaypoint [getMarkerPos "lxRF_WorldBorder_6", 0];
group FIRST_RESPONDER setSpeedMode "LIMITED";
