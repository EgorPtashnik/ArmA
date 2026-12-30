_timelineA =
[
	[ 
		0, 	
		{
			[markerSize "BIS_zoom0", markerpos "BIS_zoom0", 0, nil, true] spawn BIS_fnc_zoomOnArea;
			[(getMissionLayerEntities "showAtStart") select 1, 0, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		1.506939, 	
		{
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_6", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		3,
		{	
			["marker_84"] spawn BIS_fnc_blinkMarker;
		} 
	],
	[ 
		4,
		{	
			["BIS_convoyHighlight", 0.7] spawn BIS_fnc_showMarker;
			sleep 1;
			["BIS_convoyHighlight", 0.7] spawn BIS_fnc_hideMarker;
		} 
	],
	[ 
		5.396168,
		{			
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_7", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		
			[markerSize "BIS_zoom3", markerpos "BIS_zoom3", 1, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],
	[ 
		6.686028,
		{		
			//hoplite here	
			["BIS_Lion_mrk", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;

			_arrayTemp = ["BIS_Lion_mov_A_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 1, true] spawn BIS_fnc_showMarkerArray;	
		} 
	],
	[ 
		9.481678,
		{			
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_8", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			
			["BIS_Cobra_mrk", 2] spawn BIS_fnc_showMarker;

			sleep 2;

			_arrayTemp = ["BIS_Cobra_mov_B_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			sleep 1;
			["BIS_independentMotorized", 1] spawn BIS_fnc_showMarker;	
			["BIS_independentWarning", 1] spawn BIS_fnc_showMarker;	
			sleep 1.2;

			["BIS_independentWarning", 1, 1] spawn BIS_fnc_blinkMarker;
		} 
	],
	[ 
		10.721168,
		{			
			//falcon here
		} 
	],
	[ 
		15.953061,
		{	
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_9", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;

			_arrayTemp = ["BIS_Cobra_mov_C_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			sleep 2;

			//show sight lines		
			["BIS_Cobra_sight_C_1", 1] spawn BIS_fnc_showMarker;	
			["BIS_Cobra_sight_C_2", 1] spawn BIS_fnc_showMarker;

			sleep 1.5;

			//hide sight lines		
			["BIS_Cobra_sight_C_1", 1] spawn BIS_fnc_hideMarker;	
			["BIS_Cobra_sight_C_2", 1] spawn BIS_fnc_hideMarker;
		} 
	],
	[ 
		20.772857,
		{	
			//sparrowhawk
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_10", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			[markerSize "BIS_zoom2", markerpos "BIS_zoom2", 1, nil, true] spawn BIS_fnc_zoomOnArea;

			sleep 1.1;
			
			["marker_162", 2] spawn BIS_fnc_showMarker;

			sleep 3;

			//show sight lines		
			["BIS_Hermes_sight1", 1] spawn BIS_fnc_showMarker;	
			["BIS_Hermes_sight2", 1] spawn BIS_fnc_showMarker;
			
			sleep 1.5;

			//hide sight lines		
			["BIS_Hermes_sight1", 1] spawn BIS_fnc_hideMarker;	
			["BIS_Hermes_sight2", 1] spawn BIS_fnc_hideMarker;		
		} 
	],
	[ 
		23.161342,
		{			
			//sparrowhawk here			
		} 
	],
	[ 
		26.490771,
		{			
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_11", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			[markerSize "BIS_zoom4", markerpos "BIS_zoom4", 1, nil, true] spawn BIS_fnc_zoomOnArea;

			sleep 1.1;

			["marker_102", 1] spawn BIS_fnc_showMarker;	
			sleep 1.1;

			["marker_102", 1, 3] spawn BIS_fnc_blinkMarker;
		} 
	],

	[ 
		34.574626,
		{	
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_12", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		36.144361,
		{		
			//armored units here	
			["BIS_Tiger_mrk", 1] spawn BIS_fnc_showMarker;	

			sleep 1;

			_arrayTemp2 = ["BIS_Tiger_mov_A_"] call BIS_fnc_getMarkers;
			[_arrayTemp2, 2, true] spawn BIS_fnc_showMarkerArray;

			sleep 2;

			["marker_52", 1] spawn BIS_fnc_hideMarker;	
		} 
	],
	[ 
		42.305669,
		{		
			//medusa
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_13", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			
			[markerSize "BIS_zoom1", markerpos "BIS_zoom1", 1, nil, true] spawn BIS_fnc_zoomOnArea;
			sleep 1.1;

			["BIS_wolf_mrk", 2] spawn BIS_fnc_showMarker;
			
			_arrayTemp = ["BIS_wolf_mov_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		47.842653,     
		{	
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_14", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		
			[markerSize "BIS_zoom6", markerpos "BIS_zoom6", 1, nil, true] spawn BIS_fnc_zoomOnArea;
			sleep 1.1;

			_arrayTemp = ["BIS_Lion_mov_B_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			["BIS_independentWarning", 0.5] spawn BIS_fnc_hideMarker;	
		} 
	],
	[ 
		51.520136,     
		{			
			["to_c01_m02_brief_001_am_briefing_OLYMPOS_15", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			
			[markerSize "BIS_zoom0", markerpos "BIS_zoom0", 2, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],

	[ 56.5, {} ]
];