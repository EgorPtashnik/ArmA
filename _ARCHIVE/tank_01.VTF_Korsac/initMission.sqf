//******************************
//Debriefing texts
//******************************

"TankKIA" setDebriefingText [
    "Миссия провалена",
    "Танк подбит.",
    "Танк подбит."
];

"Fail_Task0" setDebriefingText [
    "Миссия провалена",
    "Противник удержал деревню.",
    "Противник удержал деревню."
];

//******************************
//Units and groups
//******************************
//Start FOB
{_x disableAI "ALL"} forEach getMissionLayerEntities "Units_StartFOB" # 0;

//Tasks 1 units
{_x disableAI "MOVE"; _x disableAI "AUTOCOMBAT"} forEach units EP_t1a_grpRus;
{doStop _x} forEach units EP_t1c_grpAA;
EP_t1b_Tank allowCrewInImmobile true;

//Deactivate units
[
    "Units_Task0",
    "Units_Task1A",
    "Units_Task1B",
    "Units_Task1C",
    "Units_Task2",
    "Ambient_Combat_1"
] call EP_fnc_deactivateUnits;

//Hide markers
{_x setMarkerAlpha 0} forEach [
    "mrk_Task0",
    "mrk_Task1A",
    "mrk_Task1B",
    "mrk_Task1C",
    "mrk_Task2_1",
    "mrk_Task2_2",
    "mrk_Task2_3"
];


//******************************
//Ambient Setup
//******************************
//Draw AO
["AO"] call lxWS_fnc_CoverMap;
//Ambient warfare sounds
execVM "scripts\ambientWarfare.sqf";

//Player
EP_Player setIdentity "PlayerIdentity";
EP_Player setUnitTrait ["engineer", true];
group EP_Player setGroupId ["Молот-3"];
group EP_t1b_Tank setGroupId ["Молот-2"];

//Crew animations
{[_x, selectRandom ["KneelUnarmed", "StandUnarmed"]] call EF_fnc_ambientAnim} forEach units EP_grpCrew;
