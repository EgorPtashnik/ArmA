/**
	Display subtitles with radio effect or NOT radio effect

	Last parameter of speaker array is delay before next line will start

	false at then end is whether it is radio transmission or simple dialog between people

	Examples:
	[[
		[unit1, "SUBTITLES", 4],
		[unit2, "SUBTITLES", 4]
	], false] spawn EP_fnc_comms;

	[[
		[unit1, "RADIO CALLOUT", 4],
		["OVERLORD", "STRING FALLBACK STILL WORKS", 4]
	], true] spawn EP_fnc_comms;
*/

params [
	"_lines",
	["_isRadio", true],
	["_notRadioSound", "readoutClick"]
];

//Spawn missionConversations _this is just string
waitUntil {!(missionNamespace getVariable ["EP_commsRunning", false])};

//Set variable check to wait for current comms to complete
missionNamespace setVariable ["EP_commsRunning", true];

//Check default variables
if (isNil "EP_commsSoundIn") then {EP_commsSoundIn = ["epin1", "epin1b", "epin1c"]};
if (isNil "EP_commsSoundOut") then {EP_commsSoundOut = ["epout1", "epout2", "epout3"]};

private _display = (uiNamespace getVariable "EP_Subtitles");
if (isNil "_display") then {
	"EP_Subtitles" cutRsc ["EP_Subtitles", "PLAIN"];
	_display = (uiNamespace getVariable "EP_Subtitles");
};
private _ctrl = _display displayCtrl 101;

//Show subtitles
_ctrl ctrlSetFade 0;
_ctrl ctrlCommit 0.2;

//Loop through lines
private _log = [];
private ["_char", "_characters", "_charArray", "_subtitles"];
{
	//Extract variables
	_x params [
		"_speaker",
		"_text",
		["_pause", 2],
		["_soundIn", EP_commsSoundIn],
		["_soundOut", EP_commsSoundOut]
	];

	private _unitSpeaking = objNull;
	private _speakerTitle = "";

	// Resolve speaker object vs string
	if (_speaker isEqualType objNull) then {
		_unitSpeaking = _speaker;
		_speakerTitle = name _unitSpeaking;
	} else {
		if (_speaker isEqualType []) then {
			_unitSpeaking = _speaker # 1;
			_speakerTitle = _speaker # 0;
		} else {
			_speakerTitle = _speaker;
		};
	};

	// Format title based on _isRadio when a valid unit object is provided
	if !(isNull _unitSpeaking) then {
		if (_isRadio) then {
			_speakerTitle = format ["%1-%2", groupId (group _unitSpeaking), groupId _unitSpeaking];
		} else {
			_speakerTitle = name _unitSpeaking;
		};
	};

	if (_isRadio) then {
		playSoundUI [selectRandom _soundIn];

		EP_commsNoiseScript = ["noise5_1", "noise5_2", "noise5_3"] spawn {
			while {true} do {EP_commsNoise = playSoundUI [(selectRandom _this)]; sleep 5};
		};
	} else {
		playSoundUI [_notRadioSound];
	};

	_subtitles = parseText format [
		"<t color='#FFFFFF' font='RobotoCondensedBold'>%1:<br/></t> <t font='RobotoCondensedBold' color='#FFFFFF'>%2</t>",
		_speakerTitle, ""
	];

	_ctrl ctrlSetStructuredText _subtitles;

	sleep 0.5;

	_charArray = _text splitString "";
	_characters = "";

	if !(isNull _unitSpeaking) then {
		_unitSpeaking setRandomLip true;
	};

	for "_i" from 0 to (count _charArray - 1) do {
		_char = _charArray # _i;
		_characters = _characters + _char;

		playSoundUI ["typeSound", 0.8];
		
		_subtitles = parseText format [
			"<t color='#FFFFFF' font='RobotoCondensedBold'>%1:<br/></t> <t font='RobotoCondensedBold' color='#FFFFFF'>%2</t>",
			_speakerTitle, _characters
		];
		_ctrl ctrlSetStructuredText _subtitles;

		switch _char do {
			case " ": {sleep 0.1};

			case ",": {sleep 0.3};
			case ".": {
				private _nextChar = _charArray select (_i + 1);
				if (!isNil "_nextChar" && {_nextChar != " "}) then {sleep 0.06} else {sleep 0.5};
			};

			case "!";
			case "?": {
				private _nextChar = _charArray select (_i + 1);
				if (!isNil "_nextChar" && {_nextChar != " "}) then {sleep 0.06} else {sleep 0.5};
			};

			default {sleep 0.06};
		};
	};

	if (_isRadio) then {
		terminate EP_commsNoiseScript;
		stopSound EP_commsNoise;
		playSoundUI [selectRandom _soundOut];
	};

	if !(isNull _unitSpeaking) then {
		_unitSpeaking setRandomLip false;
	};

	_log pushBack format [
		"<t color='#FFFFFF' font='RobotoCondensedBold'>%1:<br/></t><t font='RobotoCondensedBold' color='#D0D0D0'>%2</t><br/><br/>",
		toUpper _speakerTitle, _characters
	];
	sleep _pause;

} forEach _lines;

//Add to LOG diary
if (!(player diarySubjectExists "log")) then {
	player createDiarySubject ["log", "LOG"];
};

private _logTypeText = "Радиопереговоры";
if !(_isRadio) then {_logTypeText = "Диалог"};
player createDiaryRecord [
	"log", 
	[
		format ["%1: %2", [dayTime, "HH:MM"] call BIS_fnc_timeToString, _logTypeText],
		_log joinString ""
	]
];

_ctrl ctrlSetFade 1;
_ctrl ctrlCommit 0.2;
missionNamespace setVariable ["EP_commsRunning", false];
