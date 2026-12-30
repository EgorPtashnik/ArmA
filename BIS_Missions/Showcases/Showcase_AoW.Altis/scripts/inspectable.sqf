// hint str ((_this select 3) select 0) select 0;
// 	hint str (((_this select 3) select 1) select 0);

params [
	["_object",objnull,[objnull]],
	["_textureData","",["",[],true]],
	["_text","",[""]],
	["_sound","",[""]]
];

//--- Inspect directly
if (_textureData isequaltype true) exitwith {
	disableserialization;
	private _data = _object getvariable ["bis_fnc_initInspectable_data",[]];
	missionnamespace setvariable ["RscDisplayRead_data",_data];
	([] call bis_fnc_displayMission) createdisplay "RscDisplayRead";
	[missionnamespace,"objectInspected",[_object] + _data] spawn bis_fnc_callScriptedEventHandler;
};

//--- Add action
_textureData params [
	["_texture","",[""]],
	["_textureIndex",0,[0]],
	["_textureRatio",-1,[0]]
];
if (_textureIndex >= 0) then {_object setobjecttexture [0,_texture];};

_object setvariable ["bis_fnc_initInspectable_data",[_texture,_text,_sound,_textureRatio]];

//--- Add action
if (isnil {_object getvariable "bis_fnc_initInspectableAoW_actionID"}) then {
	private _actionID = [
		//--- 0: Target
		_object,

		//--- 1: Title
		localize "STR_A3_Functions_F_Orange_Examine",

		//--- 2: Idle Icon
		"\a3\Ui_f\data\IGUI\Cfg\HoldActions\holdAction_search_ca.paa",

		//--- 3: Progress Icon
		"\a3\Ui_f\data\IGUI\Cfg\HoldActions\holdAction_search_ca.paa",

		//--- 4: Condition Show
		"_this distance _target < 3",

		//--- 5: Condition Progress
		nil,

		//--- 6: Code Start
		{},

		//--- 7: Code Progress
		{
			_progressTick = _this select 4;
			if (_progressTick % 2 == 0) exitwith {};
			playsound3d [((getarray (configfile >> "CfgSounds" >> "Orange_Action_Wheel" >> "sound")) param [0,""]) + ".wss",player,false,getposasl player,1,0.9 + 0.2 * _progressTick / 24];
		},

		//--- 8: Code Completed
		{[_this select 0, true] call bis_fnc_initInspectable; BIS_labelArray append [BIS_labelRead]; _reAddLabel = [((_this select 3) select 0), (((_this select 3) select 1) select 0), ((_this select 3) select 2)] spawn {[_this select 0, _this select 1, _this select 2] call BIS_fnc_initInspectable;}
		
		},

		//--- 9: Code Interrupted
		{},

		//--- 10: Arguments
		[_object, _textureData, _text],

		//--- 11: Duration
		0.5,

		//--- 12: Priority
		nil,

		//--- 13: Remove When Completed
		true
	] call bis_fnc_holdActionAdd;
	_object setvariable ["bis_fnc_initInspectableAoW_actionID",_actionID];
};
