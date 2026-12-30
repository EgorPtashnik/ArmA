
/*

	Diary entries

*/

player createDiaryRecord ["Diary", [localize "STR_A3_diary_signal_title", localize "STR_LXRF_M_QRF_Signal"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_execution_title", localize "STR_LXRF_M_QRF_Execution"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_mission_title", localize "STR_LXRF_M_QRF_Mission"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_situation_title", localize "STR_LXRF_M_QRF_Situation"]];

[] spawn {
	(findDisplay 37 displayCtrl 51) ctrlmapAnimAdd [1, 0.65, getMarkerPos "m_start"]; 
	ctrlmapAnimCommit (findDisplay 37 displayCtrl 51);
};
