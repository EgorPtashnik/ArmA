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

	titleCut ["","black out", 0.5];
	["remove"] call BIS_fnc_holdkey;

	{_x kbRemoveTopic "to_c01_m02_am_briefing"} foreach [BIS_mavros,BIS_olympos,BIS_hoplite,BIS_falcon,BIS_centaur];

	sleep 0.6;
	BIS_olympos setdir 300;
	BIS_camera CameraEffect ["Terminate", "Back"];
	CamDestroy BIS_camera;
	BIS_Centaur switchmove "";
	BIS_Hoplite switchmove "";
	{_x enableAI "ALL";_X stop false;_x dowatch BIS_mavros;_x disableai "AUTOTARGET"} foreach [BIS_Centaur,BIS_Hoplite];

	// Special behavior for Falcon
	BIS_falcon enableAI "ALL";
	BIS_falcon disableai "AUTOTARGET";
	BIS_falcon stop false; 
	BIS_falcon setDir 130;

	BIS_Falcon setpos getpos BIS_COBRA_MISSION;
	BIS_Centaur setpos getpos BIS_TIGER_MISSION;
	BIS_Hoplite setpos getpos BIS_LION_MISSION;
	BIS_mavros setpos [10428.5,17265.4,0.00136566];
	BIS_olympos switchmove "Acts_millerCamp_A";
	#include "AnimBriefing\initBriefing.sqf"
	0 fademusic 0.4;
	Playmusic "AmbientTrack03b_F_Tacops";
	waituntil {!visibleMap};
	enableSentences true;
	["ta_introduction"] spawn BIS_fnc_missionConversations;
	//PlayMusic "AmbientTrack01_F_Orange";
};

BIS_camera = "camera" camCreate [0,0,0];
BIS_camera cameraEffect ["INTERNAL", "BACK"];
BIS_camera camPreparePos getpos player;
BIS_camera camPrepareDir getdir player;
BIS_camera camCommitPrepared 0;
BIS_camera camPreload 3;
waitUntil {camPreloaded BIS_camera};
1 fadesound 1;
//showHUD [false,false,false,false,false,false,false,false];
titleCut ["","BLACK In", 4];
//comment "13:31:19";
BIS_camera camPrepareTarget [101268.88,59045.93,-1255.05];
BIS_camera camPreparePos [10425.88,17263.65,1.58];
BIS_camera camPrepareFOV 0.542;
BIS_camera camCommitPrepared 0;
["am_briefing"] spawn BIS_fnc_missionConversations;
//;comment "13:31:44";
BIS_camera camPrepareTarget [104961.13,49850.92,1358.38];
BIS_camera camPreparePos [10428.54,17264.71,1.47];
BIS_camera camPrepareFOV 0.540;
BIS_camera camCommitPrepared 30;
sleep 22.5;//27

if (isnil "BIS_SkipCutscene") exitwith {BIS_SkipCutscene = TRUE};

//this switchmove "Acts_JetsShooterIdle" - pohov
//Acts_AidlPercMstpSloWWrflDnon_warmup_2_loop - genericke stani
//Acts_AidlPercMstpSloWWrflDnon_warmup_3_loop - zveda zbran nahoru
//Acts_AidlPercMstpSnonWnonDnon_warmup_1_loop - ruce v bok a kouká na hodinky
// Acts_B_M01_briefing - brifing prijde a opre se o stul
//Acts_B_M02_briefing - to same
//Acts_B_M03_briefing - ok jsme vsichni
// Acts_BootKoreShootingRange_Adams - zipper generic stani
// Acts_GetAttention_Loop - svesena zbran
// Acts_JetsCrewaidF_idle_m - stoji svesene ruce

//Acts_SittingJumpingSaluting_loop2 - sedi na hecku
//Acts_welcomeOnHUB01_PlayerWalk_6 - hrac prijde ke stolu
// HubBriefing_loop - ruce v bok
// HubBriefing_pointAtTable - ukazuje na stul (ruce v bok)

//HubStanding_idle1  2 3
// HubStandingUB_idle2 - ruce na opasku
//HubStandingUC_idle3 - leva ruka v bok
//InBaseMoves_Lean1 - oprenej o levej bok
//InBaseMoves_patrolling1 - patroluje
//HubBriefing_think
//HubBriefing_scratch

// KIA_driver_mantis  - mrtvej u stromu
// KIA_driver_ugv_01
//KIA_Patient_Van_02_Medevac_Back
//KIA_gunner_standup01
// KIA_Heli_Attack_02_Gunner
// KIA_passenger_injured_medevac_truck03 - mrtvej na bok

// Acts_Executioner_Squat drepi a vysvetluje
//Acts_Executioner_Forehand
//Acts_ExecutionVictim_Forehand
//Acts_ExecutionVictim_Loop

/* in this fog ? unlikely !
;comment "12:35:22";
_camera camPrepareTarget [-45570.12,99384.42,-3191.42];
_camera camPreparePos [9583.78,16034.64,2.30];
_camera camPrepareFOV 0.700;
_camera camCommitPrepared 0

// nobody asked you sergeant
;comment "12:37:21";
_camera camPrepareTarget [2699.08,115667.22,-4992.37];
_camera camPreparePos [9582.42,16034.57,2.19];
_camera camPrepareFOV 0.486;
_camera camCommitPrepared 0

// hoplite speaking
;comment "12:40:09";
_camera camPrepareTarget [-89098.84,32141.35,1512.10];
_camera camPreparePos [9585.46,16034.70,2.41];
_camera camPrepareFOV 0.179;
_camera camCommitPrepared 0
