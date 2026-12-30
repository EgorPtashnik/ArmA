
/*

1. 

*/

//player createDiaryRecord ["Diary", [localize "STR_A3_diary_signal_title", localize "STR_LXRF_M_CIV01_Signal"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_execution_title", localize "STR_LXRF_M_CIV01_Execution"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_mission_title", localize "STR_LXRF_M_CIV01_Mission"]];
//player createDiaryRecord ["Diary", [localize "STR_A3_diary_situation_title", format [localize "STR_CM01_Situation", "<br/><br/>" + "<img image = 'rsc\CM_powerplant_photo_ca.paa' width = '370' align='center'/>"]]];
//player createDiaryRecord ["Diary", [localize "STR_A3_diary_situation_title", format [localize "STR_LXRF_M_CIV01_Situation", "<br/><br/>" + "<img image = 'rsc\CM_gorgon_photo_ca.paa' width = '370' align='center'/>"]]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_situation_title", localize "STR_LXRF_M_CIV01_Situation"]];

[player, localize "STR_LXRF_M_CIV01_TaskBoard", [
   localize "STR_LXRF_M_CIV01_TaskBoard_Text",
   localize "STR_LXRF_M_CIV01_TaskBoard",
   localize "STR_LXRF_M_CIV01_TaskBoard"],
HELI,"CREATED",1,true,"GetIn"] call BIS_fnc_taskCreate;

//[localize "CM01_tskTarget0"] call BIS_fnc_taskSetCurrent;

/*[] spawn {
	disableserialization;
	_diary = finddisplay 37;
	_diaryList = _diary displayctrl 1001;
	_diaryList lbsetcursel 4;
};*/

[] spawn {
	(findDisplay 37 displayCtrl 51) ctrlmapAnimAdd [1, 0.075, getMarkerPos "m_start"]; 
	ctrlmapAnimCommit (findDisplay 37 displayCtrl 51);
};