_timelineA =
[
	[ 		
		0,
		{
			[markerSize "BIS_g_zoom_1", markerpos "BIS_g_zoom_1", 0, nil, true] spawn BIS_fnc_zoomOnArea;

			["BIS_g_usaFlag", 0] spawn BIS_fnc_showMarker;
		}
	],
	[ 		
		1.2,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_0", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		}
	],
	[ 		
		2.4,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_1", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			[markerSize "BIS_g_zoom_2", markerpos "BIS_g_zoom_2", 6, nil, true] spawn BIS_fnc_zoomOnArea;

			sleep 1;

			["BIS_g_natoAirportRedCircle", 2] spawn BIS_fnc_showMarker;

			sleep 5;

			disableSerialization;

			_ctrlText =  (findDisplay 12) ctrlCreate ["RscStructuredText", -1]; 
			uiNamespace setVariable ["BIS_to_briefingYearsText", _ctrlText];

			_ctrlText ctrlSetPosition [0.763 * safezoneW + safezoneX,0.192067 * safezoneH + safezoneY, 2 * 0.0412412 * safezoneW,0.054988 * safezoneH]; 
					
			_ctrlText ctrlSetFade 0; 
			_ctrlText ctrlCommit 0;

			private _initialSleep = 0.2;

			for "_i" from 1985 to 2035 do 
			{
				_sleepTime = 0.00016 * (_i-2010) * (_i-2010) + 0.1;
				[_sleepTime] call bis_fnc_log;
				sleep _sleepTime;

				if(_i == 2023) then
				{
					["BIS_g_usaFlag", 2] spawn BIS_fnc_hideMarker;
					["BIS_g_csatFlag", 2] spawn BIS_fnc_showMarker;

					["BIS_g_natoAirportRedCircle", 2] spawn BIS_fnc_hideMarker;
					["BIS_g_airportRedCircle", 2] spawn BIS_fnc_showMarker;

					[] spawn
					{
						sleep 1;
						["BIS_g_airportRedCircleHighlight", 0.5] spawn BIS_fnc_showMarker;
						sleep 0.6;
						["BIS_g_airportRedCircleHighlight", 0.5] spawn BIS_fnc_hideMarker;
					}
				};

				_font = "PuristaBold"; 

				_skipText = format["<t font='%2'>%1</t>", _i, _font];
				_ctrlText ctrlSetStructuredText parseText _skipText; 
			};

			sleep 2;
			["BIS_g_csatFlag", 2] spawn BIS_fnc_hideMarker;
			_ctrlText ctrlSetFade 1; 
			_ctrlText ctrlCommit 2;
		}
	],
	[ 		
		7.5,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_2", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		}
	],
	[ 		
		16.5,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_3", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		
			sleep 2;
			["BIS_g_airportTroops_1", 1] spawn BIS_fnc_showMarker;
			["BIS_g_airportTroops_2", 1] spawn BIS_fnc_showMarker;
		}
	],
	[ 		
		22.9,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_4", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_g_csatJet_0", getMarkerPos "BIS_g_csatJet_0_move", 2.6, 0] spawn BIS_fnc_moveMarker;
			sleep 1.5;
			["BIS_g_csatJet_0", 0.1] spawn BIS_fnc_showMarker;

			sleep 2.2;

			["BIS_g_csatJet_0", 1] spawn BIS_fnc_hideMarker;

			_arrayTemp = ["BIS_g_csatJet_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 1, true] spawn BIS_fnc_showMarkerArray;


			["BIS_g_csatJet_1", getMarkerPos "BIS_g_csatJet_1_move", 0.7, 0] spawn BIS_fnc_moveMarker;
			["BIS_g_csatJet_2", getMarkerPos "BIS_g_csatJet_2_move", 0.7, 0] spawn BIS_fnc_moveMarker;
			["BIS_g_csatJet_3", getMarkerPos "BIS_g_csatJet_3_move", 0.7, 0] spawn BIS_fnc_moveMarker;
		}
	],
	[ 		
		27.3,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_5", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;	
		}
	],
	[ 		
		37.3,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_6", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;	
		}
	],
	[ 		
		41.7,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_7", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			sleep 1.5;

			["BIS_g_csatJet_1", 2] spawn BIS_fnc_hideMarker;
			["BIS_g_csatJet_2", 2] spawn BIS_fnc_hideMarker;
			["BIS_g_csatJet_3", 2] spawn BIS_fnc_hideMarker;

			["BIS_g_csatJet_1_final", 2] spawn BIS_fnc_showMarker;
			["BIS_g_csatJet_2_final", 2] spawn BIS_fnc_showMarker;
			["BIS_g_csatJet_3_final", 2] spawn BIS_fnc_showMarker;
		}
	],
	[ 		
		46.3,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_8", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;	
			//that's here

			["BIS_g_airportBlueCircle", 2] spawn BIS_fnc_showMarker;
			_arrayTemp = ["BIS_g_airportNato_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 1, true] spawn BIS_fnc_showMarkerArray;

			["BIS_g_airportBlueCircleHere", 1] spawn BIS_fnc_showMarker;
			sleep 1.1;
			["BIS_g_airportBlueCircleHere", 1] spawn BIS_fnc_hideMarker;
		}
	],
	[ 		
		47.7,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_9", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
		}
	],
	[ 		
		53.0,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_10", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			[markerSize "BIS_g_zoom_3", markerpos "BIS_g_zoom_3", 7, nil, true] spawn BIS_fnc_zoomOnArea;

			sleep 2;

			_arrayTemp = ["BIS_g_islandCsat_"] call BIS_fnc_getMarkers;
			[_arrayTemp, 3, true] spawn BIS_fnc_showMarkerArray;
		}
	],
	[ 		
		58.8,
		{
			["BIS_g_aaHere_2", 2] spawn BIS_fnc_showMarker;
		}
	],
	[ 		
		60.5,
		{
			["BIS_g_aaHere_1", 2] spawn BIS_fnc_showMarker;
		}
	],
	[ 		
		63.1,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_11", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			//lePort zoom
			[markerSize "BIS_g_zoom_4", markerpos "BIS_g_zoom_4", 7, nil, true] spawn BIS_fnc_zoomOnArea;
		}
	],
	[ 		
		69.5,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_12", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["BIS_g_natoBeachArrow", 1] spawn BIS_fnc_showMarker;

			//_arrayTemp = ["BIS_g_natoLePort_"] call BIS_fnc_getMarkers;
			//[_arrayTemp, 3, true] spawn BIS_fnc_showMarkerArray;	

			["BIS_g_natoLePort_1", 1] spawn BIS_fnc_showMarker;
			["BIS_g_natoLePort_2", 1] spawn BIS_fnc_showMarker;
			["BIS_g_natoLePort_3", 1] spawn BIS_fnc_showMarker;

			sleep 2;

			["BIS_g_natoLePort_1", getMarkerPos "BIS_g_natoLePort_1_b", 0.7, 0] spawn BIS_fnc_moveMarker;
			//sleep 0.8;

			["BIS_g_natoLePort_2", getMarkerPos "BIS_g_natoLePort_2_b", 0.7, 0] spawn BIS_fnc_moveMarker;
			//sleep 0.8;

			["BIS_g_natoLePort_3", getMarkerPos "BIS_g_natoLePort_3_b", 0.7, 0] spawn BIS_fnc_moveMarker;
			//sleep 0.8;
		}
	],
	[ 		
		73.1,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_13", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;
			
			sleep 1;

			["BIS_g_islandCsat_8",1,4] spawn BIS_fnc_cancelMarker;
			["BIS_g_islandCsat_9",1,4] spawn BIS_fnc_cancelMarker;

			["BIS_g_aaHere_1", 1] spawn BIS_fnc_hideMarker;
			["BIS_g_aaHere_2", 1] spawn BIS_fnc_hideMarker;

			sleep 1;

			["BIS_g_lePortCircle", 2] spawn BIS_fnc_showMarker;

			sleep 4;

			["BIS_g_islandCsat_8", 1] spawn BIS_fnc_hideMarker;
			["BIS_g_islandCsat_9", 1] spawn BIS_fnc_hideMarker;
		}
	],
	[ 		
		77.7,
		{
			["to_c02_m01_001_br_all_briefing_a_GUARDIAN_14", "GUARDIAN", BIS_fnc_AnimatedBriefing_speaker1] spawn BIS_fnc_TO_playSoundAndSubtitles;

			["Bis_g_natoArrow", getMarkerPos "Bis_g_natoArrowFinal", 1, 0] spawn BIS_fnc_moveMarker;
			["Bis_g_natoArrow", 2] spawn BIS_fnc_showMarker;

			sleep 2;

			[markerSize "BIS_g_zoom_5", markerpos "BIS_g_zoom_5", 2, nil, true] spawn BIS_fnc_zoomOnArea;	
		}
	],

	[ 85.0,	{} ]
];