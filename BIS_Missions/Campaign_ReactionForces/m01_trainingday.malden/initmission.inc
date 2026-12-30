fn_ambientHeli = compile PreProcessFileLineNumbers "rsc\fn_ambient_loop.sqf";
fn_spawnFire = compile PreProcessFileLineNumbers "rsc\fn_spawn_fire.sqf";

lxRF_convoRunning = nil;
lxRF_MissionPhase = 0;
lxRF_hook_needed = true;
lxRF_trackBucket = false;
lxRF_ambientLoop = 0;
lxRF_GenConv = 0;
lxRF_RepeatAgain = 0;
lxRF_NearRTB = 0;

//--- Start the game black:
player enableSimulation false;
cutText ["", "BLACK FADED", 1024];

0 fadeSound 0;
enableSentences false;


//--- Setup friendlies
player setgroupid [""];

player setidentity "ident_pilot2_rf";
player setName [localize "STR_LXRF_CfgIdentities_Pilot2_nameShort" + " " + localize "STR_LXRF_CfgIdentities_Pilot2_surname",localize "STR_LXRF_CfgIdentities_Pilot2_nameShort",localize "STR_LXRF_CfgIdentities_Pilot2_surname"];


//--- Setup dialog
player      kbAddTopic ["dialog", "gen_dialog.bikb", "", ""];
INSTRUCTOR  kbAddTopic ["dialog", "gen_dialog.bikb", "", ""];

//--- Hide helper arrows
{ hideObject _x } forEach allMissionObjects "Helper_Base_F";

lxRF_UpdateStichDropTask = {
   private _count = " (" + str(count (lxRF_Fireline select {(_x getvariable "lxRF_FireIntensity") < 0.1})) + "/" + str(count lxRF_Fireline) + ")";
   [
      "task_StitchDrop",
      [
         format [localize "STR_LXRF_M_CIV01_TaskKillFire2_Text",
            "<br/><br/><img image = 'lxRF\missions_rf\data\img\briefing\wildfire_StitchDrop_ca.paa' width = '360' align='center'/>"], 
         localize "STR_LXRF_M_CIV01_TaskKillFire2" + _count, 
         localize "STR_LXRF_M_CIV01_TaskKillFire2"
      ]
   ] call BIS_fnc_taskSetDescription;
};
