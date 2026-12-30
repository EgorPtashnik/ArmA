player createDiaryRecord [
  "Diary",
  [
    localize "STR_A3_Diary_Signal_title",
    format [
      localize "STR_A3_TA_Showcase_TankDestroyers_Signals",
      "<br/>",
      "</marker>",
      "<marker name = 'BIS_markerCampBig'>",
      "<marker name = 'BIS_RhinoTaskPoz'>",
      "<marker name = 'BIS_YankeePoz'>",
      "<marker name = 'marker_41'>",
      "<marker name = 'BIS_ZuluPoz'>",
      "<marker name = 'BIS_NomadPoz'>",
      "<marker name = 'BIS_Support'>"
    ]
  ]
];

player createDiaryRecord [
  "Diary",
  [
    localize "STR_A3_Diary_Execution_title",
    format [
      localize "STR_A3_TA_Showcase_TankDestroyers_Execution",
      "<br/>",
      "</marker>",
      "<marker name = 'marker_41'>",
      "<marker name = 'BIS_YankeePoz'>",
      "<marker name = 'BIS_ZuluPoz'>",
      "<marker name = 'BIS_Brazos'>",
      "<br/>"
    ]
  ]
];

player createDiaryRecord [
  "Diary",
  [
    localize "STR_A3_Diary_Mission_title",
    format [
      localize "STR_A3_TA_Showcase_TankDestroyers_Title",
      "</marker>",
      "<marker name = 'BIS_Rooikat_task05Poz'>"
    ]
  ]
];


player createDiaryRecord [
  "Diary",
  [
    localize "STR_A3_diary_situation_title",
    format [
      localize "STR_A3_TA_Showcase_TankDestroyers_Situation",
      "</marker>",
      "<marker name='marker_12'>",                 // Eastern Penninsula
      "<marker name='BIS_Paros'>",                // Paros
      "<marker name='airf_4'>",                   // defensive line
      "<marker name='airf_1'>",                   // main airport
      "<marker name='BIS_Paros'>",                // here
      "<marker name='marker_17'>",                // radar station
      "<marker name='marker_16'>",                // military base
      "<marker name='BIS_ZuluPoz'>",              // Zulu
      "<marker name='BIS_highway'>",              // main higway
      "<marker name='marker_41'>",                // Charlie
      "<marker name='BIS_YankeePoz'>",            // Yankee
      "<marker name='BIS_RhinoTaskPoz'>",         // Victor
      "<marker name='BIS_Rooikat_task05Poz'>",    // Nidasos
      "<marker name='BIS_Yukon'>",                // Yukon
      "<marker name='BIS_Brazos'>",               // Brazos
      "<br/>",
      "<marker name='marker_7'>"                  // mine field
    ]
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
    "<img image = 'a3\Missions_F_Tank\data\img\Showcase_TankDestroyers_briefing_CA.paa' width = '370' align='center'/>" + (localize "STR_A3_ta_Showcase_tankdestroyers_overviewText")
  ]
];
