{ _x call EP_fnc_activateUnits } forEach getMissionLayerEntities "Units_Helicopters" # 2;

sleep 5;

[[
    [[name leader EP_Player, leader EP_Player], "Валькирия, говорит Альфа. ПВО противника нейтрализовано. Зеленый коридор. Повторяю, путь свободен. Как приняли? Прием.", 7],
    ["Валькирия", "Четко и ясно, Альфа. Прекрасная работа. Летим в направление конвоя. Конец связи.", 4]
]] call EP_fnc_comms;

playMusic "EventTrack01_F_Jets";

sleep 40;

"Win" call BIS_fnc_endMission;
