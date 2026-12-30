//Special unit
_timelineC =
[
	[ 
		0, 	
		{
			[markerSize "BIS_SF_zoom0", markerpos "BIS_SF_zoom0", 0, nil, true] spawn BIS_fnc_zoomOnArea;
			[(getMissionLayerEntities "g_showAtEnd") select 1, 0, true] spawn BIS_fnc_showMarkerArray;	

			sleep 0.5;

			[markerSize "BIS_SF_zoom1", markerpos "BIS_SF_zoom1", 3, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],
	[ 
		1.5, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_0", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_SF_specialArea", 2] spawn BIS_fnc_showMarker;	
		} 
	],
	[ 
		8.2, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_1", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			_arrayTemp = ["BIS_SF_question_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 8, false] spawn BIS_fnc_showMarkerArray;	
		} 
	],
	[ 
		11.2, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_2", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		14.0, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_3", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		17.6, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_4", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_SF_start", 2] spawn BIS_fnc_showMarker;	
			["BIS_sf_unit", 2] spawn BIS_fnc_showMarker;
			["BIS_sf_player", 2] spawn BIS_fnc_showMarker;

			sleep 2;

			["BIS_SF_specialQuestion", 1] spawn BIS_fnc_showMarker;	
		} 
	],
	[ 
		21.5, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_5", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_SF_specialFarmhouse", 1] spawn BIS_fnc_showMarker;
			["BIS_SF_specialFarmhouseText", 1] spawn BIS_fnc_showMarker;

			sleep 1.5;

			["BIS_SF_specialFarmhouse"] spawn BIS_fnc_blinkMarker;	
		} 
	],
	[ 
		27.1, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_6", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_SF_start"] spawn BIS_fnc_blinkMarker;	
		} 
	],
	[ 
		31.7, 	
		{
			["to_c02_m01_003_br_sf_briefing_c_GUARDIAN_7", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],

	[ 36,	{} ]
];