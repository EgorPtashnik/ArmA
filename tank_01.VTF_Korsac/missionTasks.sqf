case "MountTank": {
    if (_taskState == "") then{

		[_taskID, "getin"] call BIS_fnc_taskSetType;
        [
            EP_Player, _taskID, [
                "Встретьте свою команду и займите место внутри подготовленного Т-90СМ.",
                "Заберите Т-90СМ"
            ],
            getPosATL EP_Tank,
            true
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task0": {
    if (_taskState == "") then{

		[_taskID, "danger"] call BIS_fnc_taskSetType;
        [
            EP_Player, _taskID, [
                "Солдаты РФ продвигаются вглубь деревни, выбивая противника с позиций. Поддержите их танковым огнем и захватите позицию.",
                "Поддержите пехоту в деревне"
            ],
            markerPos "mrk_Task0",
            true
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task1A": {
    if (_taskState == "") then{

		[_taskID, "attack"] call BIS_fnc_taskSetType;
        [
            EP_Player, _taskID, [
                "Группа Штык-6 попала в засаду под огонь БТРов противника. Отправляйтесь на подмогу и нейтрализуйте бронетехнику.",
                "Уничтожьте БТРы"
            ],
            markerPos "Task1A",
            true
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task1B": {
    if (_taskState == "") then{

		[_taskID, "repair"] call BIS_fnc_taskSetType;
        [
            EP_Player, _taskID, [
                "Один из танков Молот получил серьезные повреждения и потерял мобильность.<br/>Немедленно отправляйтесь <marker name='mrk_Task1B'>туда</marker> и окажите поддержку.",
                "Помогите восстановить Т-90"
            ],
            objNull,
            true
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task1C": {
    if (_taskState == "") then{

		[_taskID, "destroy"] call BIS_fnc_taskSetType;
        [
            EP_Player, _taskID, [
                "ПВО противника обнаружено в районе аэродрома. Нейтрализация позволит получить воздушную поддержку ВВС России.",
                "Уничтожить ПВО"
            ],
            markerPos "mrk_Task1C",
            true
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};

case "Task2": {
    if (_taskState == "") then {
		[_taskID, "attack"] call BIS_fnc_taskSetType;
        [
            EP_Player, _taskID, [
                "Бронетехника противника начала наступление с востока! присоеденитесь к обороняющимся силам и отразите штурм.",
                "Отразить атаку противника"
            ],
            markerPos "Task2",
            true
        ] call BIS_fnc_taskCreate;
    } else {
        [_taskID, _this] call BIS_fnc_taskSetState;
    };
};