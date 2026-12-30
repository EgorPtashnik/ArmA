//Infantry units 
_timelineB =
[
	[ 
		0, 	
		{
			[markerSize "BIS_i_zoom_2", markerpos "BIS_i_zoom_2", 0, nil, true] spawn BIS_fnc_zoomOnArea;	
			//[(getMissionLayerEntities "g_showAtEnd") select 1, 0, true] spawn BIS_fnc_showMarkerArray;	
			[(getMissionLayerEntities "i_showAtStart") select 1, 0, true] spawn BIS_fnc_showMarkerArray;	
			[(getMissionLayerEntities "i_startMarkers") select 1, 0, true] spawn BIS_fnc_showMarkerArray;	
			
			sleep 0.5;

			[markerSize "BIS_i_zoom_3", markerpos "BIS_i_zoom_2", 1, nil, true] spawn BIS_fnc_zoomOnArea;

			["BIS_i_player", 0] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		1.5,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_0", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_alpha", getMarkerPos "BIS_i_alpha_2", 1, 0] spawn BIS_fnc_moveMarker;
			["BIS_i_player", getMarkerPos "BIS_i_alpha_2", 1, 0] spawn BIS_fnc_moveMarker;

			sleep 2;

			["BIS_i_crestone","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	[ 
		7.2,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_1", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_alpha", getMarkerPos "BIS_i_alpha_3", 1, 0] spawn BIS_fnc_moveMarker;
			["BIS_i_player", getMarkerPos "BIS_i_alpha_3", 1, 0] spawn BIS_fnc_moveMarker;

			sleep 2;

			["BIS_i_blackburn","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	[ 
		13.5,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_2", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_bravo", getMarkerPos "BIS_i_bravo_2", 1, 0] spawn BIS_fnc_moveMarker;

			sleep 2;

			["BIS_i_mitchell","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	[ 
		16.9,    
		{
			["BIS_i_charlie", getMarkerPos "BIS_i_charlie_2", 1, 0] spawn BIS_fnc_moveMarker;
			["BIS_i_bravo", getMarkerPos "BIS_i_bravo_3", 1, 0] spawn BIS_fnc_moveMarker;

			//["BIS_i_bravo", getMarkerPos "BIS_i_bravo_3", 1, 0] spawn BIS_fnc_moveMarker;

			sleep 1.2;

			["BIS_i_foraker","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	[ 
		22.2,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_3", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			[markerSize "BIS_i_zoom_4", markerpos "BIS_i_zoom_4", 1, nil, true] spawn BIS_fnc_zoomOnArea;

			sleep 1;

			["BIS_i_echo", getMarkerPos "BIS_i_echo_2", 1, 0] spawn BIS_fnc_moveMarker;

			sleep 2;

			["BIS_i_elbert","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	[ 
		27.9,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_4", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_foxtrot", getMarkerPos "BIS_i_foxtrot_2", 1, 0] spawn BIS_fnc_moveMarker;
		} 
	],
	[ 
		30.6,    
		{
			[markerSize "BIS_i_zoom_3", markerpos "BIS_i_zoom_3", 1, nil, true] spawn BIS_fnc_zoomOnArea;

			sleep 1.2;

			["BIS_i_delta", getMarkerPos "BIS_i_delta_2", 1, 0] spawn BIS_fnc_moveMarker;
			["BIS_i_delta", 2] spawn BIS_fnc_showMarker;
		} 
	],
	[ 
		34.26,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_5", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_alpha", getMarkerPos "BIS_i_alpha_4", 1, 0] spawn BIS_fnc_moveMarker;
			["BIS_i_player", getMarkerPos "BIS_i_alpha_4", 1, 0] spawn BIS_fnc_moveMarker;

			["BIS_i_bravo", getMarkerPos "BIS_i_bravo_6", 1, 0] spawn BIS_fnc_moveMarker;
			["BIS_i_charlie", getMarkerPos "BIS_i_charlie_5", 1, 0] spawn BIS_fnc_moveMarker;

			sleep 2;

			["BIS_i_charleston","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	[ 
		40.133,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_6", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_charlie", getMarkerPos "BIS_i_charlie_6", 1, 0] spawn BIS_fnc_moveMarker;
			
			sleep 2;

			["BIS_i_palisade","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	[ 
		41.7,    
		{
			["BIS_i_delta", getMarkerPos "BIS_i_delta_3", 1, 0] spawn BIS_fnc_moveMarker;
			
			sleep 1;

			["BIS_i_massive","colorBLUFOR", 0.5] spawn BIS_fnc_changeColorMarker;
			sleep 1.5;
			["BIS_i_massive","colorOPFOR", 0.5] spawn BIS_fnc_changeColorMarker;
			sleep 1.5;
			["BIS_i_massive","colorBLUFOR", 0.5] spawn BIS_fnc_changeColorMarker;
			sleep 1.5;
			["BIS_i_massive","colorOPFOR", 0.5] spawn BIS_fnc_changeColorMarker;		
		} 
	],
	[ 
		45.1,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_7", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_csatCrillon", 2] spawn BIS_fnc_showMarker;	

			sleep 2;

			["BIS_i_csatCrillon", getMarkerPos "BIS_i_csatCrillon_2", 1, 0] spawn BIS_fnc_moveMarker;
		} 
	],
	[ 
		50.5,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_8", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_i_alpha", getMarkerPos "BIS_i_alpha_5", 1, 0] spawn BIS_fnc_moveMarker;
			["BIS_i_player", getMarkerPos "BIS_i_alpha_5", 1, 0] spawn BIS_fnc_moveMarker;

			sleep 2;
 
			["BIS_i_crillon","colorBLUFOR", 2] spawn BIS_fnc_colorMarker;
		} 
	],
	
	[ 
		54.5,    
		{
			["to_c02_m01_002_br_inf_briefing_b_GUARDIAN_9", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			[markerSize "BIS_i_zoom_2", markerpos "BIS_i_zoom_2", 2, nil, true] spawn BIS_fnc_zoomOnArea;
		} 
	],
	
	[ 62.0,	{} ]
];