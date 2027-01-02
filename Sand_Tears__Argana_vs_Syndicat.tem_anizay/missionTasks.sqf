case "List": {
    if (_taskState == "") then{
		[_taskID, "whiteboard"] call BIS_fnc_taskSetType;
        [
            EP_Player,
            _taskID,
            ["Перечень задач в рамках операции", "Задания"],
            objNull,
            "CREATED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, "SUCCEEDED"] call BIS_fnc_taskSetState;
    };
};

case "Main": {
    if (_taskState == "") then {
		[_taskID, "kill"] call BIS_fnc_taskSetType;
        private _text = format [
            "%1<br/>%2",
            "По данным разведки, в районе точки <marker name='mrk_Nova'>Нова</marker> закрепилась вооруженная бандгруппа, представляющая угрозу для безопасности сектора.",
            "Необходимо выдвинуться в указанный район, обнаружить и <font color='#ff4d4d'>полностью уничтожить</font> силы противника."
        ];

        [
            EP_Player,
            [_taskID, "List"],
            [_text, "Ликвидировать Бандитов"],
            objNull,
            "CREATED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Heli": {
    if (_taskState == "") then {
		[_taskID, "heli"] call BIS_fnc_taskSetType;

        [
            EP_Player,
            [_taskID, "List"],
            ["Валькирия-2 транспортирует вас к позициям Арганы недалеко от сектора, захваченного бандитами.", "Сесть в вертолет"],
            EP_Krokodil,
            "ASSIGNED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Scout": {
    if (_taskState == "") then {
		[_taskID, "scout"] call BIS_fnc_taskSetType;
        private _pos = markerPos "wp_Scout04";
        _pos set [2, 10];
        [
            EP_Player,
            [_taskID, "List"],
            ["Проведите разведку позиций противника вместе со своим командиром.", "Разведуйте позиции бандитов"],
            _pos,
            "ASSIGNED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };

};

case "Civilians": {
    if (_taskState == "") then{
		[_taskID, "meet"] call BIS_fnc_taskSetType;
        private _text = format [
            "%1<br/>%2",
            "Командованию крайне важно сохранить доверие местных жителей. В районе проведения операции остается мирное население.",
            "Необходимо <font color='#ff4d4d'>избегать огня по гражданским лицам и не допустить потерь среди них</font> в ходе боев."
        ];

        [
            EP_Player,
            [_taskID, "List"],
            [_text, "Мирное Население"],
            objNull,
            "CREATED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, "FAILED"] call BIS_fnc_taskSetState;
    };
};

case "Captives": {
    if (_taskState == "") then {
		[_taskID, "kill"] call BIS_fnc_taskSetType;
        private _text = format [
            "%1<br/>%2",
            "Мирные жители были захвачены в плен и связаны.",
            "Освободите гражданских, чтобы они могли пригнуться от перекрестного огня!"
        ];

        [
            EP_Player,
            [_taskID, "List"],
            [_text, "Освободить заложников"],
            objNull,
            "CREATED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

