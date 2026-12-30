[] spawn
{
	//execFSM "HUB.FSM";
	sleep 1;
	[
		(findDisplay 46),
		57,
		1,
		{BIS_SkipCutscene = TRUE;}
	] spawn BIS_fnc_Holdkey;


	waituntil {!isnil "BIS_SkipCutscene"};

	titleCut ["","black out", 1];
	["remove"] call BIS_fnc_holdkey;

	{_x kbRemoveTopic "to_c01_m01_br_briefing_a"} foreach [BIS_mavros,BIS_olympos,BIS_hoplite,BIS_falcon,BIS_centaur];

	sleep 1;
	BIS_olympos setdir 0;
	BIS_camera CameraEffect ["Terminate", "Back"];
	CamDestroy BIS_camera;
	#include "AnimBriefing\initBriefing.sqf"
	execFSM "HUB.FSM";
};

BIS_camera = "camera" camCreate [0,0,0];
BIS_camera cameraEffect ["INTERNAL", "BACK"];

BIS_camera camPreparePos getpos player;
BIS_camera camPrepareDir getdir player;
BIS_camera camCommitPrepared 0;
BIS_camera camPreload 3;

0 setfog 1;
light = "#lightpoint" createVehicleLocal position stolek;
Light attachto [stolek,[0,0,1]];
light setLightBrightness 0.07;
light setLightAmbient [1, 0.5, 0.1];
light setLightColor [1, 0.5, 0.4];

//oprenec
BIS_falcon disableai "move";
BIS_falcon attachto [stolek,[1.05,0.3,-0.4]];//0.1
BIS_falcon setdir 270;
BIS_falcon disableAI "ANIM";
BIS_falcon switchmove "InBaseMoves_table1";

//miller
BIS_olympos disableai "move";
BIS_olympos attachto [stolek,[-0.9,0.1,-0.4]];
BIS_olympos setdir 90;
BIS_olympos disableAI "ANIM";
//BIS_olympos switchmove "Acts_millerCamp_A";
BIS_olympos switchmove "Acts_NATOCommanderArrival_Larkin_1";

//zveda zbran
borec3 switchmove "Acts_GetAttention_Loop";//"Acts_AidlPercMstpSloWWrflDnon_warmup_3_loop";
borec3 attachto [stolek,[0.2,1.5,-0.45]];
borec3 setdir 175;
// vedle zvedajici zbrane neni moc videt
BIS_sparrowHawk switchmove "Acts_AidlPercMstpSloWWrflDnon_warmup_3_loop";//"Acts_GetAttention_Loop";
BIS_sparrowHawk attachto [stolek,[1.1,1.05,-0.45]];
BIS_sparrowHawk setdir 250;

//u sloupu
borec5 disableai "anim";
borec5 switchmove "InBaseMoves_Lean1";
borec5 attachto [stolek,[0.95,-0.25,-0.45]];
borec5 setdir 280;

//radoby sef
BIS_centaur disableai "anim";
BIS_centaur switchmove "Acts_AidlPercMstpSnonWnonDnon_warmup_1_loop";
BIS_centaur attachto [stolek,[-0.1,-1.6,-0.45]];
BIS_centaur setdir 320;

BIS_hoplite disableai "anim";
BIS_hoplite switchmove "HubStandingUB_idle2";
BIS_hoplite attachto [stolek,[-0.45,-1.25,-0.39]];
BIS_hoplite setdir 20;

BIS_mavros setpos [9582.82,16033.7,0.00144196];

waitUntil {camPreloaded BIS_camera};
BIS_mavros switchmove "Acts_B_M02_briefing";

titleCut ["","BLACK In", 4];
//comment "14:27:50";
BIS_camera camPrepareTarget [59522.69,102596.96,3590.03];
BIS_camera camPreparePos [9581.13,16031.87,1.29];
BIS_camera camPrepareFOV 0.232;
BIS_camera camCommitPrepared 0;

["br_briefing_a"] spawn BIS_fnc_missionConversations;

//comment "14:28:06";
BIS_camera camPrepareTarget [64015.33,99845.55,3590.00];
BIS_camera camPreparePos [9580.71,16032.00,1.26];
BIS_camera camPrepareFOV 0.232;
BIS_camera camCommitPrepared 20;
sleep 9;//15;//10
BIS_hoplite switchmove "HubBriefing_think";

// muzeme ?
//comment "14:30:45";
BIS_camera camPrepareTarget [71961.14,94193.37,600.43];
BIS_camera camPreparePos [9583.23,16034.90,2.36];
BIS_camera camPrepareFOV 0.548;
BIS_camera camCommitPrepared 0;
sleep 6.8;//10;//5

//in this fog ?
//comment "12:35:22";
BIS_camera camPrepareTarget [-45570.12,99384.42,-3191.42];
BIS_camera camPreparePos [9583.78,16034.64,2.30];
BIS_camera camPrepareFOV 0.700;
BIS_camera camCommitPrepared 0;
sleep 2.5;

// zaber na olypose
//comment "12:53:29";
BIS_camera camPrepareTarget [79105.41,87797.48,-4004.16];
BIS_camera camPreparePos [9583.33,16035.03,2.42];
BIS_camera camPrepareFOV 0.175;
BIS_camera camCommitPrepared 0;
sleep 1;

// zaber na hoplite - nobody ask you
//comment "12:47:17";
BIS_camera camPrepareTarget [93318.27,69227.67,-12492.67];
BIS_camera camPreparePos [9581.06,16034.75,2.22];
BIS_camera camPrepareFOV 0.329;
BIS_camera camCommitPrepared 0;
sleep 3;

//najezd na mapu
//comment "15:04:21";
BIS_camera camPrepareTarget [-23742.93,94624.27,-51982.13];
BIS_camera camPreparePos [9583.76,16034.08,3.19];
BIS_camera camPrepareFOV 0.437;
BIS_camera camCommitPrepared 0;
//comment "15:04:59";
BIS_camera camPrepareTarget [-4795.48,31594.19,-97626.38];
BIS_camera camPreparePos [9583.54,16035.63,3.38];
BIS_camera camPrepareFOV 0.2;
BIS_camera camCommitPrepared 12;
sleep 5;

if (isnil "BIS_SkipCutscene") exitwith {BIS_SkipCutscene = TRUE};