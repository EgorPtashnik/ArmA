if (EP_DEBUG) exitWith {EP_IntroDone = true};

//******************************
//Establishing shot
//******************************
private _estShotPos = markerPos "StartFOB";
[
    _estShotPos, 
    'Восточная Европа, ВПП "Заря"',
    50,
    100,
    70,
    round random 1,
    [ 
        ["a3\ui_f\data\map\markers\nato\o_maint.paa", [0,1,0,0.5], _estShotPos, 1, 1, 0, "", 0]
    ], 
    0, 
    true, 
    4     
] call BIS_fnc_establishingShot;

waitUntil {!isNil "BIS_missionStarted"};

EP_Player switchMove "HubSpectator_walk";

sleep 2;
playMusic "EventTrack03a_F_Tacops";

"Intro01" spawn BIS_fnc_missionConversations;

sleep 12;

EP_Player playMoveNow "amovpercmstpslowwrfldnon";

sleep 2;

[
	[
		["ВПП ЗАРЯ,", "<t align = 'left' shadow = '1' size = '0.7' font='PuristaBold'>%1</t>"],
		["Подготовка техники", "<t align = 'left' shadow = '1' size = '0.7' font='PuristaMedium'>%1</t><br/>", 10],
		["Майор Сергей Чеванцем, Молот-3", "<t align = 'left' shadow = '1' size = '0.7' font='PuristaMedium'>%1</t><br/>", 10],
		[format ["%1, %2", "Апрель, 2019", [dayTime, "HH:MM"] call BIS_fnc_timeToString], "<t align = 'left' shadow = '1' size = '0.7' font='PuristaMedium'>%1</t><br/>", 10]
	],
    1, 1
] spawn BIS_fnc_typeText;

sleep 2;

EP_IntroDone = true;
