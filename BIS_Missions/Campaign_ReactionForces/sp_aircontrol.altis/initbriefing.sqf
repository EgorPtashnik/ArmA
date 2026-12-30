
/*

	Diary entries

*/

if (player iskindof "B_Helipilot_F") then {
   player createDiaryRecord ["Diary", [localize "STR_A3_diary_signal_title", localize "STR_LXRF_M_AC_Signal"]];
} else {
   player createDiaryRecord ["Diary", [localize "STR_A3_diary_signal_title", localize "STR_LXRF_M_AC_Signal_Infantry"]];
};

player createDiaryRecord ["Diary", [localize "STR_A3_diary_execution_title", localize "STR_LXRF_M_AC_Execution"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_mission_title", localize "STR_LXRF_M_AC_Mission"]];
player createDiaryRecord ["Diary", [localize "STR_A3_diary_situation_title", localize "STR_LXRF_M_AC_Situation"]];
