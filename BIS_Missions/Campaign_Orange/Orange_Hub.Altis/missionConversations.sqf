#include "\A3\Missions_F_Orange\Campaign\defineKB.inc"

#define METHOD_SAY(WHO)		WHO setvariable ["bis_orange_fnc_kbTell_method","say"];
#define METHOD_AUTO(WHO)	WHO setvariable ["bis_orange_fnc_kbTell_method",""];

#include "missionConversations_Hiker.sqf"
#include "missionConversations_AirDrop.sqf"
#include "missionConversations_Leaflets.sqf"
#include "missionConversations_Cluster.sqf"
#include "missionConversations_Escape.sqf"
#include "missionConversations_MineDispenser.sqf"
#include "missionConversations_Fragments.sqf"

case "LeavingAO": {
};