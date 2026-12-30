#define DEBUG false

if(!DEBUG) then
{
	//Disable environment sounds
	enableEnvironment false;

	//Disable player simulation during the briefing
	player enableSimulation false;

	//Wait 2 seconds. This is NEEDED else it won't work properly on restart (scripts take too much time to get initialized)
	titlecut ["","BLACK FADED"];
	waituntil {!isnil "bis_fnc_init"};

	//include both briefings and tools
	#include "AnimBrief_c02_m01_GLOBAL.sqf";

	//hide map controls (diary and so on)
	[false] call BIS_fnc_TO_showMapControls;

	// - First Briefing -
	private _clearYearsText =
	{
		disableSerialization;
		_ctrlYearsText = uiNamespace getVariable ["BIS_to_briefingYearsText", nil];

		if(!isNil{_ctrlYearsText}) then
		{
			_ctrlYearsText ctrlSetFade 0; 
			_ctrlYearsText ctrlCommit 0;

			waituntil {ctrlCommitted _ctrlYearsText};
			ctrlDelete _ctrlYearsText;
		};
	};

	[_timelineA, 0, nil, allMapMarkers, (getMissionLayerEntities "g_showAtEnd") select 1, "BIS_g_zoom_5", false, _clearYearsText] spawn BIS_fnc_animatedBriefing;

	//disable textures
	//ctrlActivate ( ( findDisplay 12 ) displayCtrl 107 );

	//Wait until timeline is over
	waitUntil{!(missionNamespace getVariable ["BIS_fnc_eventTimeline_playing", true]);};

	// - Second Briefing -
	disableSerialization;

	_listOfMissions =
	[
		[
			getmarkerPos "BIS_briefMarkerINF",
			localize "STR_A3_TO_c02m01_SelectInfantry",
			format
			[
				"%1<t size='0.2' color='#00000000'>-<br /></t><t size='0.5' color='#00000000'>-<br /></t><t size='0.8'>%2</t><br /><t size='0.5' color='#00000000'>-<br />",
				localize "STR_A3_TO_c02m01_SelectInfantry", 				// %1
				localize "STR_A3_TO_c02m01_SelectInfantryDescription" 		//%2
			],
			"a3\Missions_F_Tacops\data\img\campaign2_role_inf_ca.paa",
			{
				#include "AnimBrief_c02_m01_INF.sqf";
				private _borderMarkers = [] call BIS_fnc_getBorderMarkers;

				private _showAtEnd = ((getMissionLayerEntities "i_showAtEnd") select 1) + ((getMissionLayerEntities "g_common") select 1) + _borderMarkers;
				private _endCode =
				{
					{
						_x setMarkerColor "colorOPFOR";
					}
					forEach ["BIS_i_blackburn", "BIS_i_charleston", "BIS_i_crestone", "BIS_i_crillon", "BIS_i_elbert", "BIS_i_foraker", "BIS_i_massive", "BIS_i_mitchell", "BIS_i_palisade"];
				};

				[_timelineB, 0, nil, allMapMarkers, _showAtEnd, "BIS_i_zoom_2", true, _endCode] spawn BIS_fnc_animatedBriefing;
			}
		],

		[
			getmarkerPos "BIS_briefMarkerSF",
			localize "STR_A3_TO_c02m01_SelectSpecial",
			format
			[
				"%1<t size='0.2' color='#00000000'>-<br /></t><t size='0.5' color='#00000000'>-<br /></t><t size='0.8'>%2</t><br /><t size='0.5' color='#00000000'>-<br />",
				localize "STR_A3_TO_c02m01_SelectSpecial", 				// %1
				localize "STR_A3_TO_c02m01_SelectSpecialDescription"	// %2
			],
			"a3\Missions_F_Tacops\data\img\campaign2_role_spec_ca.paa",
			{
				#include "AnimBrief_c02_m01_SF.sqf";
				private _borderMarkers = [] call BIS_fnc_getBorderMarkers;

				_markersToShowAtEnd = ((getMissionLayerEntities "SF_showAtEnd") select 1)  + ((getMissionLayerEntities "g_common") select 1) + _borderMarkers;
				[_timelineC, 0, nil, allMapMarkers, _markersToShowAtEnd, "BIS_SF_zoom1"] spawn BIS_fnc_animatedBriefing;
			}
		]
	];

	//Launch new mission selector with animated icons
	private _missionChosen = [markerSize "BIS_g_zoom_5", getMarkerPos "BIS_g_zoom_5", _listOfMissions] call BIS_fnc_missionSelector;

	//Wait for timeline to initialize and set eventTime_playing to true
	Sleep 2;

	//Wait until timeline is over
	waitUntil{!(missionNamespace getVariable ["BIS_fnc_eventTimeline_playing", true]);};

	//show map controls (diary and so on)
	//map controls now shown in missionFlow FSM
	//[true] call BIS_fnc_TO_showMapControls;

	//enable player simulatiomn
	player enableSimulation true;

	//Disable environment sounds
	enableEnvironment true;

	//choose mission type depending on what icon we clicked on
	switch(_missionChosen) do
	{
		case 0:
		{
			BIS_infantry = true;
		};
		case 1:
		{
			BIS_Special = true;
		};
	};

	//Give the FSM time to teleport the player to its correct position
	sleep 1;
}
else
{
	waituntil {!isnil "bis_fnc_init"};

	if(true) then
	{
		#include "AnimBrief_c02_m01_INF.sqf";
		//private _hideAtStart = allMapMarkers - ((getMissionLayerEntities "i_showAtStart") select 1);
		private _showAtEnd = ((getMissionLayerEntities "i_showAtEnd") select 1) + ((getMissionLayerEntities "COMMON_showAtStart") select 1);
		private _endCode =
		{
			{
				_x setMarkerPos (getMarkerPos (_x + "_1"));
			}
			forEach ["BIS_i_alpha", "BIS_i_bravo", "BIS_i_charlie", "BIS_i_delta", "BIS_i_echo", "BIS_i_foxtrot"];

			{
				_x setMarkerColor "colorOPFOR";
			}
			forEach ["BIS_i_blackburn", "BIS_i_charleston", "BIS_i_crestone", "BIS_i_crillon", "BIS_i_elbert", "BIS_i_foraker", "BIS_i_massive", "BIS_i_mitchell", "BIS_i_palisade"];
		};

		[_timelineB, 0, nil, allMapMarkers, _showAtEnd, "BIS_i_zoom_2", true, _endCode] spawn BIS_fnc_animatedBriefing;
	}
	else
	{
		#include "AnimBrief_c02_m01_SF.sqf";
		_markersToShowAtEnd = ((getMissionLayerEntities "SF_showAtEnd") select 1) + ((getMissionLayerEntities "COMMON_showAtStart") select 1);
		[_timelineC, 0, nil, allMapMarkers, _markersToShowAtEnd, "BIS_SF_zoom1"] spawn BIS_fnc_animatedBriefing;
	};


	waitUntil{!(missionNamespace getVariable ["BIS_fnc_eventTimeline_playing", true]);};
};