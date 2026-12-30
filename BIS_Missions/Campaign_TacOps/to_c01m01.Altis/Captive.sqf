_target = _this select 0;

_target setcaptive true;
_target switchmove "Acts_AidlPsitMstpSsurWnonDnon01";
removeAllWeapons _target;
[
	_target,
	localize "STR_a3_to_c01m01_ha_untide",
	"A3\Ui_f\data\IGUI\Cfg\HoldActions\holdAction_unbind_ca.paa",
	"A3\Ui_f\data\IGUI\Cfg\HoldActions\holdAction_unbind_ca.paa",
	"cursortarget == _target && player distance _target < 4 && alive _target",
	"player distance _target <4 && alive _target",
	{
		player playaction "medicStart";
		if (isnil "TOLH_UntideFirst") then {["ta_captives_rescued_in"] spawn BIS_fnc_missionConversations;};
	},
	{
		if (_this select 4 == 12) then {}
	},
	{
		TOLH_UntideFirst = TRUE;
		player playaction "medicStop";
		_target setunitpos "MIDDLE";
		_target playmove "Acts_AidlPsitMstpSsurWnonDnon_out";
		_target allowfleeing 0;
		_target setcaptive false;
		_target setbehaviour "AWARE";
		BIS_Hades_Untided = BIS_Hades_Untided + 1;
		if (BIS_Hades_Untided == count (bis_objectsRescue select {_x iskindof "MAN" && alive _x})) then
		{
			["BIS_AT_3", "Succeeded"] call BIS_fnc_taskSetState;
			["ta_captives_rescued_out"] spawn BIS_fnc_missionConversations;
			profilenamespace setvariable ["TO_Captives",TRUE];
		};
		[_target] spawn
		{
			sleep 3;
			(_this select 0) domove getmarkerpos "BIS_weapons_mrk";
			waituntil {(_this select 0) distance markerpos "BIS_weapons_mrk" < 3};
			(_this select 0) addmagazine "30Rnd_762x39_mag_F";
			(_this select 0) addmagazine "30Rnd_762x39_mag_F";
			(_this select 0) addweapon "arifle_AKM_F";
			sleep 2;
			(_this select 0) setunitpos "AUTO";
			[_this select 0] joinsilent player;
			//_this select 0 addEventHandler  ["hit", {_this execVM "Revive.sqf";}];
		};
	},
	{player playaction "medicStop";},
	[],
	5,
	nil,
	true,
	false
] call BIS_fnc_holdActionAdd;
