case "Comms_Nebratka_Start": {
    [[
        ["HQ", "Коготь, прием. Вы приближаетесь к деревне Небратка. По нашим данным на территории работает БТР-100 русских...", 2],
        ["HQ", "Найдите и уничтожьте его немедленно! Это переломит баланс сил в секторе на нашу сторону. Как приняли?", 4],
        [[name leader player, leader player], "Вас понял. Работаем. Конец связи."]
    ]] call EP_fnc_comms;
};

case "Comms_Nebratka_Success": {
    private _comms = [[[name leader player, leader player], "HQ, прием. Вывели БТР противника из строя. Жду указаний.", 4]];
    switch true do {
        case !(["Task_Belma"] call BIS_fnc_taskExists): {
            _comms pushBack ["HQ", "Отлично. Направляйтесь к деревне Бельма на востоке. Наши отряды связаны боем с пехотой противника. Возможно появление техники. Конец связи.", 3]
        };
        case !(["Task_Airport"] call BIS_fnc_taskExists): {
            _comms pushBack ["HQ", "Хорошая работа. Продвигайтесь в сторону аэропорта. Вблизи обнаружены множественные единицы бронетехники. Поторопитесь! Конец связи.", 3]
        };
        default {_comms pushBack ["HQ", "Принято, ожидайте.", 3]};
    };

    [_comms] call EP_fnc_comms;
};

case "Comms_Nebratka_Fail": {
    [[
        ["HQ", "Коготь, HQ. Сектор потерян. Немедленно убирайтесь оттуда, потери слишком велики. Нам необходимо перегруппироваться перед следующей атакой. Конец связи.", 2]
    ]] call EP_fnc_comms;
};



case "Comms_Belma_Start": {
    [[
        ["HQ", "Внимание. В деревне Бельма обнаружен БТР противника.", 2],
        ["HQ", "Необходимо уничтожить его до того, как он вступит в бой с нашей единицей техники в районе.", 4],
        [[name leader player, leader player], "Принято, HQ. Движемся как можем. Конец связи."]
    ]] call EP_fnc_comms;
};

case "Comms_Belma_Success": {
    private _comms = [[[name leader player, leader player], "HQ, прием. БТР подбит. Жду указаний.", 4]];
    switch true do {
        case !(["Task_Nebratka"] call BIS_fnc_taskExists): {
            _comms pushBack ["HQ", "Отлично. Направляйтесь к Небратке на западе. Наша пехота вступила в контакт с противником. Необходимо поддержать их ПТ оружием. Конец связи.", 3]
        };
        case !(["Task_Airport"] call BIS_fnc_taskExists): {
            _comms pushBack ["HQ", "Хорошая работа. Продвигайтесь в сторону аэропорта. Вблизи обнаружены множественные единицы бронетехники. Поторопитесь! Конец связи.", 3]
        };
        default {_comms pushBack ["HQ", "Принято, ожидайте.", 3]};
    };

    [_comms] call EP_fnc_comms;
};

case "Comms_Belma_Fail": {
    [[
        ["HQ", "Коготь, HQ. Наш БТР вывели из строя. Немедленно уезжаейте из района пока он не добрался до вас!", 2]
    ]] call EP_fnc_comms;
};