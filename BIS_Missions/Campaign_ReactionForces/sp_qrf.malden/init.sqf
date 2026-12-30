// Disable saving in MP
if (isMultiplayer) then {enableSaving [false, false]};
_handle = execVM "functions.sqf";
waitUntil {scriptdone _handle};
FnDone = TRUE;
waituntil {!(isNull (findDisplay 46))};
