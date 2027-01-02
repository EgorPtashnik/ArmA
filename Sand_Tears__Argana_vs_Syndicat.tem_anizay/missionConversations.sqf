case "Start": {
    [[
        [[name leader EP_Player, leader EP_Player], "Всем внимание! Выступаем к краю деревни, за нами летит вертолет.", 2],
        [[name leader EP_Player, leader EP_Player], "Шагом марш!", 20],
        [[name leader EP_Player, leader EP_Player], "В секторе большая активность гражданского населения. Это значит, что поддержки с воздуха или техники нам не ждать.", 2],
        [[name leader EP_Player, leader EP_Player], "Нас перекинут на позицию Лемо, оттуда мы отправимся в точку Мино для обзора и разведки.", 5],
        [[name leader EP_Player, leader EP_Player], "Отряд Пегас уже должен был эвакуировать мирных с Мино, но они не выходят на связь. Это мне не нравится, но медлить нельзя.", 10]
    ], false] call EP_fnc_comms;
};

case "PegasusReport": {
    [[
        [[groupId EP_Scouts, leader EP_Scouts], "Спартанец-1, прием.", 5],
        [[groupId group EP_Player, leader EP_Player], "Ну наконец-то! Где вы пропадали, мы уже начали беспокоиться!", 5],
        [[groupId EP_Scouts, leader EP_Scouts], "Чертова рация совсем уже дохлая. Докладываю. Мы на позиции, гражданских увели в безопасное место.", 5],
        [[groupId group EP_Player, leader EP_Player], "Принято, Пегас. Мы на пол пути к точке Лемо. Ждите. Спартанец-1, конец связи.", 5]
    ]] call EP_fnc_comms;
};

case "HeloLanded": {
    [[
        [[name leader EP_Player, leader EP_Player], "Так, это за нами. Ускорить темп!", 2]
    ], false] call EP_fnc_comms;
};

case "TakeBino": {
    [[
        [[name leader EP_Player, leader EP_Player], "Так, бери бинокль со стола и пойдем посмотрим, с чем мы имеем дело.", 2]
    ], false] call EP_fnc_comms;
};

case "Scout": {
    [[
        [[name leader EP_Player, leader EP_Player], "Отлично, давай глянем с чем мы имеем дело. Бери бинокль.", 2]
    ], false] call EP_fnc_comms;
};

case "Scouting": {
    [[
        [[name leader EP_Player, leader EP_Player], "Наведи бинокль на деревню прямо за старым кладбищем техники.", 10],
        [[name leader EP_Player, leader EP_Player], "Так... вижу противника. Похоже, их там человек пятнадцать-двадцать, но техники не наблюдаю.", 4],
        [[name leader EP_Player, leader EP_Player], "Засек два патруля: один ходит вдоль центральной дороги, второй прикрывает периметр с востока.", 4],
        [[name leader EP_Player, leader EP_Player], "Не забывай, внутри удерживают гражданских в заложниках — работаем аккуратно.", 3],
        [[name leader EP_Player, leader EP_Player], "Маршрут построю через кладбище техники рядом с их позицией — там полно укрытий, так безопаснее.", 5],
        [[name leader EP_Player, leader EP_Player], "Отлично, ситуация стала ясной. Пойдем, время не ждет.", 2]
    ], false] call EP_fnc_comms;
};

case "BeforeAssault": {
    [[
        [[name leader EP_Player, leader EP_Player], "Всем приготовиться к бою! Огонь по своему усмотрению. Никого не жалеть!", 5],
        [[name leader EP_Player, leader EP_Player], "Напоминаю про гражданских! Смотрите, в кого стреляете! Чтобы ни один мирный не отправился на тот свет!", 2]
    ]] call EP_fnc_comms;
};

case "FoundCaptive": {
    [[
        [[name EP_Player, EP_Player], "Командир, нашел гражданского! Какие приказы? Прием.", 5],
        [[name leader EP_Player, leader EP_Player], "Надо срочно обезопасить их! Каков статус? Прием.", 2],
        [[name EP_Player, EP_Player], "Связан, не ранен.", 2],
        [[name leader EP_Player, leader EP_Player], "Так чего стоишь?! Немедленно освободи его! Конец связи.", 2]
    ]] call EP_fnc_comms;
};

case "MainCompleted": {
    [[
        [[groupId group EP_Player, leader EP_Player], "Зевс, говорит Спартанец-1. Задача выполнена. Повторяю! Бандиты выбиты из сектора!", 5]
    ]] call EP_fnc_comms;
};