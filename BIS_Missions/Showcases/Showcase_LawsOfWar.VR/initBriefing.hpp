player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Signal_title", localize "STR_A3_Orange_Showcase_LawsOfWar_diary_signal"
	]
];

player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Execution_title", localize "STR_A3_Orange_Showcase_LawsOfWar_diary_execution"
	]
];

player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Mission_title", localize "STR_A3_Orange_Showcase_LawsOfWar_diary_mission"
	]
];

player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Situation_title", localize "STR_A3_Orange_Showcase_LawsOfWar_diary_situation"
	]
];

player createDiarySubject 
[
	"Showcase",
	localize "STR_A3_diary_showcase_title"
];

player createDiaryRecord 
[
	"Showcase", 
	[
		localize "STR_A3_diary_summary_title",	
		"<img image = 'a3\missions_f_orange\data\img\showcase_LawsOfWar_briefing_ca.paa' width = '370' align='center'/>" + (localize "STR_A3_Orange_Showcase_LawsOfWar_overviewText")
	]
];

//Select the "Showcase" subject by default
[] spawn 
{
	disableSerialization;
	private _diary = findDisplay 37;
	private _diaryList = _diary displayCtrl 1001;
	waitUntil {(lbSize _diaryList) > 4};
	_diaryList lbSetCurSel 4;
};