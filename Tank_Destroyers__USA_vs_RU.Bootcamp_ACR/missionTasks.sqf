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
            "ASSIGNED"
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task_Airport": {};

case "Task_Belma": {};