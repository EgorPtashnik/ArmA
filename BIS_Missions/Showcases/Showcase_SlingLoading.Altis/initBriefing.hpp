"BIS_tskGetIn" call BIS_fnc_missionTasks;
"BIS_tskAmmoLoad" call BIS_fnc_missionTasks;
"BIS_tskAmmoDrop" call BIS_fnc_missionTasks;

["BIS_tskGetIn", "Current"] call BIS_fnc_missionTasks;

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Showcase_SlingLoading_Briefing_Intel_title",
		format [localize "STR_A3_Showcase_SlingLoading_Briefing_Intel_text" ,"</marker>", "<marker name = 'BIS_mrkStart'>", "<marker name = 'BIS_mrkAirfield'>"]
	]
];

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Signal_title",
		localize "STR_A3_Showcase_SlingLoading_Briefing_Signal_text"
	]
];

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Execution_title",
		format [localize "STR_A3_Showcase_SlingLoading_Briefing_Execution_text", "</marker>", "<marker name = 'BIS_mrkAmmo_Take'>", "<marker name = 'BIS_mrkAmmo_Drop'>", "<marker name = 'BIS_mrkStart'>"]
	]
];

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Mission_title",
		format [localize "STR_A3_Showcase_SlingLoading_Briefing_Mission_text", "</marker>", "<marker name = 'BIS_mrkAmmo_Take'>", "<marker name = 'BIS_mrkAirfield'>"]
	]
];

BIS_player createDiaryRecord [
	"Diary",
	[
		localize "STR_A3_Diary_Situation_title",
		localize "STR_A3_Showcase_SlingLoading_Briefing_Situation_text"
	]
];

BIS_player createDiarySubject [
  "Showcase",
  localize "STR_A3_Diary_Showcase_title"
 ];
 
 BIS_player createDiaryRecord [
  "Showcase",
  [
   localize "STR_A3_Diary_Summary_title",
   "<img image = 'a3\Missions_F_Heli\data\img\Showcase_SlingLoading_briefing_CA.paa' width = '370' align='center'/>" + localize "STR_A3_Showcase_SlingLoading_Showcase_Summary_text"
  ]
 ];

 //--- Select "Showcase" subject by default
 [] spawn {
 disableserialization;
 _diary = finddisplay 37;
 _diaryList = _diary displayctrl 1001;
 waituntil {lbsize _diaryList > 4};
 _diaryList lbsetcursel 4;
};

[] spawn {
	(findDisplay 37 displayCtrl 51) ctrlmapAnimAdd [1, 0.325, markerPos "BIS_mrk_BriefingCenter"];
	ctrlmapAnimCommit (findDisplay 37 displayCtrl 51);
};
