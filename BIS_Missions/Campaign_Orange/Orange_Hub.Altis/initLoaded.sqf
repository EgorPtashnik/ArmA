//--- Code executed on init and after game load

//--- Delete mines which can be picked up. Also disable reactivation and placing.
inGameUISetEventHandler [
	"action",
	"
		params ['_object','_caller','_index','_class','_text'];
		switch _class do {
			case 'DeactivateMine': {
				_this spawn {
					_time = time + 5;
					waituntil {count ((position player nearobjects ['GroundWeaponHolder',10]) select {count (getMagazineCargo _x select 0) > 0}) > 0 || time > _time};
					{deletevehicle _x;} foreach ((position player nearobjects ['GroundWeaponHolder',10]) select {count (getMagazineCargo _x select 0) > 0});
					{
						 _mines = (markerpos _x) nearobjects ['MineGeneric',1];
						if (count _mines == 0) then {deletemarker _x;};
					} foreach (missionnamespace getvariable ['bis_mineMarkers',[]]);
				};
				if (bis_previousMIssion == 'Orange_Cluster') then {
					[] spawn {
						sleep 1;
						if (!bis_kbUXODisabled && {!mineactive bis_stairsUXO}) then {
							['UXO_Disabled'] spawn bis_fnc_missionConversations;
							bis_kbUXODisabled = true;
							bis_kbMineDisabled = true;
						} else {
							if (!bis_kbMineDisabled) then {	
								['Mine_Disabled'] spawn bis_fnc_missionConversations;
								bis_kbMineDisabled = true;
							};
						};
					};
				};
				false
			};
			case 'UseMagazine': {true};
			case 'UseContainerMagazine': {true};
			default {false};
		};
	"
];

//--- Play memory music
//#define MUSIC	"Fallout"
#define MUSIC	"AmbientTrack01_F_Orange"
playmusic MUSIC;
addmusiceventhandler [
	"MusicStop",
	{
		if (isnull (uinamespace getvariable ["RscDisplayOrangeChoice",displaynull]) && bis_orange_enableSubtitles) then {playmusic MUSIC;};
	}
];