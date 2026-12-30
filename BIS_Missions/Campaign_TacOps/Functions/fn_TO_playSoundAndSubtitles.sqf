scriptname "BIS_fnc_playSoundAndSubtitles";
/*
	Author: Riccardo Argiolas

	Description:
    	Function that plays 2D audio and shows subtitles stored in the CfgSounds file

	Parameters:
	Select 0 - STRING: class name in CfgSounds of the sound we have to play.
	Select 1 - STRING: name of the person speaking (will appear in the subtitles, eg: "SPEARKER: blabla")
	Select 2 - OBJECT: object from which the 2D sound should be generated.


	Returns: None

	Examples:

	["to_c02_m01_A_brief_01", "HQ", BIS_fnc_AnimatedBriefing_speaker1] call BIS_fnc_TO_playSoundAndSubtitles;
		
*/

params
[
	["_subtitleString",		"",				[""]			],
	["_speakerName",		"SPEAKER",		[""]			],
	["_speakerObject",		nil,			[objNull]		]
];

//play audio
_speakerObject say2D _subtitleString;

//show big subtitles
_titles = getArray (configFile >> "CfgSounds" >> _subtitleString >> "titles");

if(count _titles >= 2) then
{
	[_speakerName, _titles select 1] spawn BIS_fnc_showSubtitle;
};