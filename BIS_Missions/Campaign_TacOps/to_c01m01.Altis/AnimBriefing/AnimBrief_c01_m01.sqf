_timelineA =
[
	[ 
		0,
		{
			[markerSize "BIS_mrkh_Zoom_0", markerpos "BIS_mrkh_Zoom_0", 0, nil, true] spawn BIS_fnc_zoomOnArea;
			[(getMissionLayerEntities "showAtStart") select 1, 0, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		1.506236, 	
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_0", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		4.886106,
		{
			//here
			["BIS_Heron_mrk", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		6.452880,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_1", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			["BIS_HadesArea", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		7.953696,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_2", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_patrolArrow", getMarkerPos "BIS_patrolArrow_final", 1, 0] spawn BIS_fnc_moveMarker;
			sleep 0.5;
			["BIS_patrolArrow", 1] spawn BIS_fnc_showMarker;

			sleep 3;

			["BIS_patrolArrow", 1] spawn BIS_fnc_hideMarker;
		} 
	],
	[ 
		10.764150,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_3", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		12.931655,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_4", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		18.405556,
		{
			[markerSize "BIS_mrkh_Zoom_3", markerpos "BIS_mrkh_Zoom_3", 2, nil, true] spawn BIS_fnc_zoomOnArea;
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_5", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		24.320317,
		{
			//town's half-empty
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_6", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			["BIS_OrinoEnemies", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		28.434943,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_7", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			[markerSize "BIS_mrkh_Zoom_4", markerpos "BIS_mrkh_Zoom_4", 2, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],
	[ 
		32.768209,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_8", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		34.533379,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_9", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_Eagle_mrk1", 1] spawn BIS_fnc_showMarker;
			["BIS_playerCircle", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;

			["BIS_Eagle_mrk1", 1] spawn BIS_fnc_blinkMarker;
		} 
	],
	[ 
		37.729546,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_10", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			_arrayTemp = ["BIS_Deimos_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			sleep 3;

			_arrayTemp = ["BIS_problem_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		46.179229,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_11", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			_arrayTemp = ["BIS_problem_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_hideMarkerArray;
		} 
	],
	[ 
		50.734694,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_12", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		}
	],
	[ 
		53.416531,
		{
			//calsign falcon			
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_13", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		
			["BIS_Falcon_mrk1", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;

			["BIS_Falcon_mrk1", 1] spawn BIS_fnc_blinkMarker;
		} 
	],
	[ 
		56.612721,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_14", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		} 
	],
	[ 
		60.947732,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_15", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		
			_arrayTemp = ["BIS_Lion_mrk", "BIS_tiger_mrk"];
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			sleep 2;

			_arrayTemp = ["BIS_Ares_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			_arrayTemp = ["BIS_Phobos_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;

			sleep 2;

			_arrayTemp = ["BIS_Attack_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[ 
		66.862517,
		{
			//chimera will swoop in from the east
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_16", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		
			_arrayTemp = ["BIS_Chimera_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 2, true] spawn BIS_fnc_showMarkerArray;
		} 
	],
	[
		69.250454,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_17", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			[markerSize "BIS_mrkh_Zoom_4", markerpos "BIS_mrkh_Zoom_5", 2, nil, true] spawn BIS_fnc_zoomOnArea;
		}
	],
	[
		74.007975,
		{
			//here
			["BIS_qrf2", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;

			["BIS_qrf2", 1, 2] spawn BIS_fnc_blinkMarker;
		}
	],
	[
		75.100920,
		{
			//here
			["BIS_qrf1", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;

			["BIS_qrf1", 1, 2] spawn BIS_fnc_blinkMarker;
		}
	],
	[
		76.193878,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_18", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		}
	],
	[
		78.251179,
		{
			["to_c01_m01_brief_002_br_briefing_b_OLYMPOS_19", "OLYMPOS", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
			[markerSize "BIS_mrkh_Zoom_0", markerpos "BIS_mrkh_Zoom_0", 2, nil, true] spawn BIS_fnc_zoomOnArea;
		}
	],

	[ 83.2,	{} ]
];
