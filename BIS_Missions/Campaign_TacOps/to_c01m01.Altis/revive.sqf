_raneny = _this select 0;
_damage = _this select 2;
_hotovo = false;


if (_damage > 0.1) then
{
	["CONCEPT: Since now you can revive your AI team mates if they got injured."] call BIS_fnc_TO_DevNote;
	_raneny allowdamage false;
	_raneny setUnconscious true;
	_raneny setdamage 0.7;
	_raneny setcaptive true;

[
		_raneny,
		"Revive",
		"\a3\Ui_f\data\IGUI\Cfg\Cursors\unitBleeding_ca.paa",
		"\a3\Ui_f\data\IGUI\Cfg\HoldActions\holdAction_revive_ca.paa",
		"player distance _target < 2 && alive _target && lifeState _target == 'INCAPACITATED'",
		"cursortarget == _target",
		{player playaction "medicStart"},
		{},
		{
			player playaction "medicStop";
			_target setUnconscious false;
			_target setcaptive false;
			_target setdamage 0;
			_target allowdamage true;
		},
		{player playaction "medicStop";},
		[],
		5,
		nil,
		true,
		false
	] call BIS_fnc_holdActionAdd;
} else {_raneny setdamage 0;};