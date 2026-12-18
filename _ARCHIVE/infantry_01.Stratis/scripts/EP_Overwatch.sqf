[[
    [[name EP_Player, EP_Player], "Браво, я на позиции.", 2],
    ["Браво-1", "Понял. Ждем сигнала. Надеемся на поддержку прицельным огнем при штурме. Конец связи.", 4]
]] call EP_fnc_comms;

sleep 5;

EP_t4_Assign = true;

// Поддержка
SCRIPT_Support = spawn {
    waitUntil {sleep 1; EP_Player knowsAbout EP_Tigris > 0};

    EP_Support_ID = [EP_Player, "CustomSupportMenuItem"] call BIS_fnc_addCommMenuItem;

    waitUntil {sleep 1; EP_Support };

    [[
        [[name EP_Player, EP_Player], "Молот, говорит Альфа. Прошу точечный ракетный удар. Передаю координаты. Прием.", 6],
        ["Молот", "Данные получили, ожидайте.", 4]
    ]] call EP_fnc_comms;

    sleep 15;

    [EP_Tigris] call BIS_fnc_neutralizeUnit;
};

private _enemyUnits = getMissionLayerEntities "Units_Camp_2_EAST" # 0;
waitUntil {sleep 1; (_enemyUnits findIf {behaviour _x == "COMBAT"} != -1) || !alive EP_Tigris };

terminate SCRIPT_Support;
if (!isNil "EP_Support_ID") then {
    [EP_Player, EP_Support_ID] call BIS_fnc_removeCommMenuItem;
};

playMusic "LeadTrack05_F_EPC";

private _bravoUnits = getMissionLayerEntities "Units_Camp_2_WEST" # 0;
{_x call EP_fnc_activateUnits; _x disableAI "AUTOCOMBAT"} forEach _bravoUnits;
