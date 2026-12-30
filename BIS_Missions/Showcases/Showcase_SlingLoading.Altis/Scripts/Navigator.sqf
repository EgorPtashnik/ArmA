/* Navigator turning to helicopter while navigating

Parameters
 - Helicopter
 - Navigator
 - Cargo name
 - number 0 > Start navigator, 1 > End navigator (for condition to end the turning)

*/

_heli = _this select 0;
_navigator = _this select 1;
_cargo = _this select 2;
_index = _this select 3;

{_navigator disableAI _x} forEach ["move","target","autotarget","FSM"];

// Condition cargo is unhooked and player is closer than 175 to navigator
If (_index == 0) Then 

  {
    While {(_heli distance _cargo > 10) and (_heli  distance _navigator < 175)} Do 
      {
        _navigator setDir ([_navigator,_heli] call BIS_fnc_dirTo);
        sleep 0.1;
      };
  };

// Condition cargo is hooked and player is closer than 175 to navigator
If (_index == 1) Then 

  {
    While {(_heli distance _cargo < 15) and (_heli distance _navigator < 175)} Do 
      {
        _navigator setDir ([_navigator,_heli] call BIS_fnc_dirTo);
        sleep 0.1;
      };
  };

