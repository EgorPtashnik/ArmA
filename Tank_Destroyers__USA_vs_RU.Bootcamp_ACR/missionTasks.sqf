case "Task_Nebratka": {
    if (_taskState == "") then{

		[_taskID, "destroy"] call BIS_fnc_taskSetType;
        private _text = format [
            "%1<br/>%2",
            "В районе деревни <marker name='EP_Nebratka'>Небратка</marker> обнаружен вражеский БТР.",
            "Нейтрализуйте технику противника пока он не нанес критические потери отрядам США в секторе."
        ];

        [
            EP_Player, _taskID, [_text, "Уничтожить БТР"],
            objNull,
            "CREATED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task_Belma": {
    if (_taskState == "") then{

		[_taskID, "destroy"] call BIS_fnc_taskSetType;
        private _text = format [
            "%1<br/>%2",
            "В районе деревни <marker name='EP_Belma'>Бельма</marker> обнаружен вражеский БТР.",
            "Нейтрализуйте технику противника пока не пострадал наш БТР в районе."
        ];

        [
            EP_Player, _taskID, [_text, "Уничтожить БТР"],
            objNull,
            "CREATED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task_Airport": {};