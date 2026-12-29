enableRadio false;
enableEnvironment false;
enableSentences false;
showChat false;

0 fadeSound 0;
0 fadeSpeech 0;
0 fadeMusic 0;

cutText ["", "BLACK IN", 999];

sleep 2;
0 cutText ["", "BLACK IN", 7];

enableRadio true;
enableEnvironment true;
enableSentences true;
showChat true;

7 fadeSound 1;
7 fadeSpeech 1;
7 fadeMusic 1;

sleep 3;

['ВПП "Фокстрот"', "Центральная Европа", 'ПТ Отряд быстрого реагирования "Коготь"'] spawn BIS_fnc_EXP_camp_SITREP;

waitUntil {player in EP_Car };
{_x moveInAny EP_Car} forEach units group player;

sleep 2;

savegame;

sleep 1;

playMusic "LeadTrack02a_F_EPA";

EP_Start = true;
