EP_Player assignAsCargo EP_Car;
[EP_Player] orderGetIn true;

[[
    [[name leader EP_Player, leader EP_Player], "Отлично, прыгай в машину!", 2],
    [[name leader EP_Player, leader EP_Player], "Альфа, внимание! Выдвигаемся!", 4]
], false] call EP_fnc_comms;

terminate SCRIPT;