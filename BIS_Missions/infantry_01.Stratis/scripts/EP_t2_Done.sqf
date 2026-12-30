{_x call EP_fnc_activateUnits} forEach getMissionLayerEntities "Units_Camp_2_EAST" # 0;

sleep 2;

[[
    [[name leader EP_Player, leader EP_Player], "Браво, Альфа. Зачистили силы CSAT на посту. Готовимся ко второму этапу.", 4],
    ["Браво-1", "Вас понял, Альфа. Будем ждать сигнала. Сильный бум или выстрел сойдут. Прием.", 4],
    [[name leader EP_Player, leader EP_Player], "Принято. Ожидайте, нам надо некоторое время на подготовку.", 4]
]] call EP_fnc_comms;


[[
    [[name leader EP_Player, leader EP_Player], "Надо вернуться за машиной. В ней найдешь винтовку с оптикой.", 4],
    [[name leader EP_Player, leader EP_Player], "Сразу отправляйся на обговоренную на брифинге позицию для наблюдения. Мы пока проверим тут все.", 4]
], false] call EP_fnc_comms;


[EP_Alpha] call CBA_fnc_taskPatrol;
[EP_Player] join grpNull;

sleep 2;

savegame;

sleep 2;

EP_t5_Assign = true;
