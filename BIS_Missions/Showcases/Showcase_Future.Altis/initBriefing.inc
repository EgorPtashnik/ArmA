BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Signal_title",
		format [localize "STR_A3_Showcase_Future_Diary_Signal_Desc", "<marker name = 'BIS_mrk_insertEcho'>", "</marker>", "<marker name = 'BIS_mrk_insertAlpha'>", "</marker>", "<marker name = 'BIS_mrk_insertBravo'>", "</marker>"]
	]
];

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Execution_title",
		localize "STR_A3_Showcase_Future_Diary_Execution_Desc"
	]
];

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Mission_title",
		localize "STR_A3_Showcase_Future_Diary_Mission_Desc"
	]
];

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Situation_title",
		localize "STR_A3_Showcase_Future_Diary_Situation_Desc"
	]
];

BIS_player createDiarySubject [
  "Showcase",
   localize "STR_A3_Diary_Showcase_title"
 ];
 
 BIS_player createDiaryRecord [
  "Showcase",
  [
   localize "STR_A3_Showcase_Future_Mission_Name",
   "<img image = 'a3\missions_f_aow\data\img\showcase_future_briefing_ca.paa' width = '370' align='center'/>" + localize "STR_A3_Showcase_Future_Mission_Desc"
  ]
 ];

 // Select "Showcase" Subject by Default
 
[] spawn {
	disableserialization;
	_diary = finddisplay 37;
	_diaryList = _diary displayctrl 1001;
	waituntil {lbsize _diaryList > 4};
	_diaryList lbsetcursel 4;
};

[] spawn {
	(findDisplay 37 displayCtrl 51) ctrlmapAnimAdd [1, 0.035, markerPos "BIS_mrk_BriefingCenter"];
	ctrlmapAnimCommit (findDisplay 37 displayCtrl 51);
};
