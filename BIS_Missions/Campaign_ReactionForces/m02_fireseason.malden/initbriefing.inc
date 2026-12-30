
/*

1. 

*/


player createDiaryRecord ["Diary", [localize "STR_A3_diary_signal_title", localize "STR_LXRF_M_CIV02_Signal"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_execution_title", localize "STR_LXRF_M_CIV02_Execution"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_mission_title", localize "STR_LXRF_M_CIV02_Mission"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_situation_title", format [localize "STR_LXRF_M_CIV02_Situation","<marker name = 'm_la_pessagne'>","</marker>","<marker name = 'm_la_pessagne_fire'>"]]];

[player, localize "STR_LXRF_M_CIV02_TaskBoard", [
   localize "STR_LXRF_M_CIV02_TaskBoard_Text",
   localize "STR_LXRF_M_CIV02_TaskBoard",
   localize "STR_LXRF_M_CIV02_TaskBoard"],
HELI,"CREATED",1,false,"GetIn"] call BIS_fnc_taskCreate;

[player, localize "STR_LXRF_M_CIV02_TaskEquipment", [
   format [localize "STR_LXRF_M_CIV02_TaskEquipment_Text","<marker name = 'm_la_trinite'>","</marker>"],
   localize "STR_LXRF_M_CIV02_TaskEquipment",
   localize "STR_LXRF_M_CIV02_TaskEquipment"],
OBJ_SUPPLIES,"CREATED",1,false,"container"] call BIS_fnc_taskCreate;

//[localize "STR_LXRF_M_CIV02_TaskBoard"] call BIS_fnc_taskSetCurrent;


[] spawn {
	(findDisplay 37 displayCtrl 51) ctrlmapAnimAdd [1, 0.5, getMarkerPos "m_start"]; 
	ctrlmapAnimCommit (findDisplay 37 displayCtrl 51);
};

