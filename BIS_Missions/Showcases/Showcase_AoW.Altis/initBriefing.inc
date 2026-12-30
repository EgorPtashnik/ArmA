player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Showcase_AoW_Diary_Contributor_Title", localize "STR_A3_Showcase_AoW_Diary_Contributor_Description"
	]
];

player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Signal_title", localize "STR_A3_Showcase_AoW_Diary_Signal_Description"
	]
];

player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Execution_title", localize "STR_A3_Showcase_AoW_Diary_Execution_Description"
	]
];

player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Mission_title", localize "STR_A3_Showcase_AoW_Diary_Mission_Description"
	]
];

player createDiaryRecord 
[
	"Diary", 
	[
		localize "STR_A3_Diary_Situation_title", localize "STR_A3_Showcase_AoW_Diary_Situation_Description"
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
		"<img image = 'a3\missions_f_aow\data\img\showcase_aow_briefing_ca.paa' width = '370' align='center'/>" + localize "STR_A3_Showcase_AoW_Mission_Desc"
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