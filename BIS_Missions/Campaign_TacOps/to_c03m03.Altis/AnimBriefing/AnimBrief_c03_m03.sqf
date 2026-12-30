_timelineA =
[
	[ 
		0, 	
		{
			_xHandle = [markerSize "BIS_zoom0", markerpos "BIS_zoom0", 0, nil, true] spawn BIS_fnc_zoomOnArea;
			_xHandle = [BIS_mrkArray_A, 0] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		1.501950, 	
		{
			["to_c03_m03_brief_001_br_briefing_a_GUARDIAN_0", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		3.783787, 	
		{
			["to_c03_m03_brief_001_br_briefing_a_GUARDIAN_1", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		6.999410, 	
		{
			["to_c03_m03_brief_001_br_briefing_a_GUARDIAN_2", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		12.126, 	
		{
			["BIS_b_bravo", 2] spawn BIS_fnc_showMarker;
			["BIS_bravoHighlight", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;
			["BIS_bravoHighlight", 1] spawn BIS_fnc_hideMarker;
		} 
	],
	[ 
		12.853, 	
		{
			["BIS_b_charlie", 2] spawn BIS_fnc_showMarker;
			["BIS_charlieHighlight", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;
			["BIS_charlieHighlight", 1] spawn BIS_fnc_hideMarker;
		} 
	],
	[ 
		14.679637, 	
		{
			["to_c03_m03_brief_001_br_briefing_a_GUARDIAN_3", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		16.598594, 	
		{
			["to_c03_m03_brief_001_br_briefing_a_GUARDIAN_4", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		20.915, 	
		{
			["BIS_b_alpha", 2] spawn BIS_fnc_showMarker;
			["BIS_alphaHighlight", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;
			["BIS_alphaHighlight", 1] spawn BIS_fnc_hideMarker;
		} 
	],
	[ 
		21.586213, 	
		{
			//col0
			["to_c03_m03_brief_001_br_briefing_a_COLLINS_0", "COLLINS", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		22.182789, 	
		{
			["to_c03_m03_brief_001_br_briefing_a_GUARDIAN_5", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		27.072, 	
		{
			["BIS_b_sierra", 2] spawn BIS_fnc_showMarker;
			["BIS_sierraHighlight", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;
			["BIS_sierraHighlight", 1] spawn BIS_fnc_hideMarker;
		} 
	],
	[ 
		27.959569, 	
		{
			//bar0
			["to_c03_m03_brief_001_br_briefing_a_BARKLEM_0", "BARKLEM", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		30.264150, 	
		{
			["to_c03_m03_brief_001_br_briefing_a_GUARDIAN_6", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			[markerSize "BIS_zoom1", markerpos "BIS_zoom1", 2, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],
	[ 
		32.677, 	
		{
			["BIS_b_alpha", getMarkerPos "BIS_b_alpha_1", 1, 0] spawn BIS_fnc_moveMarker;
			["mrk_phoenix", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		33.668, 	
		{
			["BIS_b_sierra", getMarkerPos "BIS_b_sierra_1", 1, 0] spawn BIS_fnc_moveMarker;

			["BIS_playerCircle", 1] spawn BIS_fnc_showMarker;
			["BIS_playerCircle", getMarkerPos "BIS_b_sierra_1", 1, 0] spawn BIS_fnc_moveMarker;
		} 
	],
	
	//part B
	[ 
		36.331066, 	
		{
			["to_c03_m03_brief_003_br_briefing_b_GUARDIAN_0", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		38.955, 	
		{
			["BIS_b_bravo", getMarkerPos "BIS_b_bravo_1", 1, 0] spawn BIS_fnc_moveMarker;

			["mrk_phoenix_8", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		40.475, 	
		{
			["BIS_b_bravo", getMarkerPos "BIS_b_bravo_2", 1, 0] spawn BIS_fnc_moveMarker;

			["mrk_phoenix_7", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		42.490, 	
		{
			["BIS_b_charlie", getMarkerPos "BIS_b_charlie_1", 1, 0] spawn BIS_fnc_moveMarker;

			["mrk_phoenix_4", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		43.994, 	
		{
			["BIS_b_charlie", getMarkerPos "BIS_b_charlie_2", 1, 0] spawn BIS_fnc_moveMarker;

			["mrk_phoenix_6", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		45.020295, 	
		{
			["to_c03_m03_brief_003_br_briefing_b_GUARDIAN_1", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		46.785, 	
		{
			["BIS_b_alpha", getMarkerPos "BIS_b_alpha_2", 1, 0] spawn BIS_fnc_moveMarker;
			["mrk_phoenix_2", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		48.966, 	
		{
			["BIS_b_alpha", getMarkerPos "BIS_b_alpha_3", 1, 0] spawn BIS_fnc_moveMarker;
			["mrk_phoenix_3", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		50.651, 	
		{
			["BIS_b_alpha", getMarkerPos "BIS_b_alpha_4", 1, 0] spawn BIS_fnc_moveMarker;
			["mrk_phoenix_5", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		52.453061, 	
		{
			["to_c03_m03_brief_003_br_briefing_b_GUARDIAN_2", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		53.711746, 	
		{
			//ifPersistence bad
			if(false) then
			{
				["to_c03_m03_brief_006_br_briefing_numbers_badly_COLLINS_0", "COLLINS", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
			};
		} 
	],
	[ 
		54.013039, 	
		{
			//ifPersistence satisf
			if(false) then
			{
				["to_c03_m03_brief_005_br_briefing_numbers_satisfactory_COLLINS_0", "COLLINS", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
			};
		} 
	],
	[ 
		54.264218, 	
		{
			//ifPersistence good
			if(true) then
			{
				["to_c03_m03_brief_004_br_briefing_numbers_good_COLLINS_0", "COLLINS", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
			};
		} 
	],
	[ 
		55.730726, 	
		{
			//ifPersistence bad
			if(false) then
			{
				["to_c03_m03_brief_006_br_briefing_numbers_badly_COLLINS_1", "COLLINS", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
			};
		} 
	],

	//part C
	[ 
		57.820907, 	
		{
			["to_c03_m03_brief_007_br_briefing_c_GUARDIAN_0", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			[markerSize "BIS_zoom2", markerpos "BIS_zoom2", 1, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],
	[ 
		58.648005, 	
		{
			["to_c03_m03_brief_007_br_briefing_c_GUARDIAN_1", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			_arrayTemp = ["marker_12", "marker_13"];
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			sleep 1;

			_arrayTemp2 = ["marker_15", "marker_16", "marker_22"];
			[_arrayTemp2, 1, true] spawn BIS_fnc_showMarkerArray;

			sleep 1;

			_arrayTemp2 = ["marker_33", "marker_34", "marker_35"];
			[_arrayTemp2, 3, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		64.996553, 	
		{
			["to_c03_m03_brief_007_br_briefing_c_GUARDIAN_2", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		68.925125, 	
		{
			["to_c03_m03_brief_007_br_briefing_c_GUARDIAN_3", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
			
			[markerSize "BIS_mrkh_A_finalCenter", markerpos "BIS_mrkh_A_finalCenter", 4, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],
	[ 
		73.057370, 	
		{
			["to_c03_m03_brief_007_br_briefing_c_GUARDIAN_4", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		75.866304, 	
		{ 
			["to_c03_m03_brief_007_br_briefing_c_GUARDIAN_5", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		78.046485, 	
		{
			["to_c03_m03_brief_007_br_briefing_c_GUARDIAN_6", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],



	/*
	[ 
		10,     
		{
			_xHandle = [BIS_mrkArray_B, 10, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		20, 	
		{
			_xHandle = [BIS_mrkArray_C, 10, true] spawn BIS_fnc_showMarkerArray;
			_xHandle = [markerSize "BIS_mrkh_Zoom_A_2", markerpos "BIS_mrkh_Zoom_A_2", 8, nil, true] spawn BIS_fnc_zoomOnArea;

		} 
	],
	*/
	[ 83.046485,{}]
];

