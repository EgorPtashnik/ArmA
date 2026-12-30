params ["_obj", "_state"];

private _obj = _this#0;
private _state = _this#1;

switch _state do
{
   case "open": { _state = 1; };
   case "close": { _state = 0; };
};

_obj animateDoor ["door_cargo_left", _state];
sleep 0.5;
_obj animateDoor ["door_cargo_right", _state];

