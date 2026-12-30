/*

   Create a new fireplace
   
   Example:
      MODULE_FIRE_02A = [CAR_1, 0.3, 2.5] call fn_spawnFire;
*/

params ["_pos", "_intensity", "_area"];

private _pos = _this select 0;
private _intensity = _this select 1;
private _area = _this select 2;

// Cleanup
if (alive _unit) then { deleteVehicle _unit; };

// Create wildfire module
private _logicGroup = createGroup sideLogic;
private _unit = _logicGroup createUnit ["Module_WildFire_RF", _pos, [], 0, "NONE"];
_unit setPos _pos;
_unit setVariable ["BIS_fnc_initModules_disableAutoActivation", false, true];
_unit setVariable ["lxRF_FireIntensity", _intensity];
_unit setVariable ["lxRF_FireArea", _area];


_unit