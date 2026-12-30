fn_HeliDoors = compile PreProcessFileLineNumbers "rsc\fn_doors.sqf";
fn_HeliWaiting = compile PreProcessFileLineNumbers "rsc\fn_waiting.sqf";

lxRF_convoRunning = nil;
lxRF_MissionPhase = 0;
lxRF_hook_needed = true;
lxRF_BucketPos = getPos OBJ_BUCKET;



//--- Start the game black:
player enableSimulation false;
cutText ["", "BLACK FADED", 1024];

0 fadeSound 0;
enableSentences false;

//--- Setup friendlies
player setgroupid [localize "STR_LXRF_M_CIV02_Rainbird"];

player setidentity "ident_pilot2_rf";
player setName [localize "STR_LXRF_CfgIdentities_Pilot2_nameShort" + " " + localize "STR_LXRF_CfgIdentities_Pilot2_surname",localize "STR_LXRF_CfgIdentities_Pilot2_nameShort",localize "STR_LXRF_CfgIdentities_Pilot2_surname"];


//--- Setup dialog
player      kbAddTopic ["dialog", "gen_dialog.bikb", "", ""];
INSTRUCTOR  kbAddTopic ["dialog", "gen_dialog.bikb", "", ""];

//--- Hide helper arrows
{ hideObject _x } forEach allMissionObjects "Helper_Base_F";

"m_wildfireB" setMarkerAlpha 0;

//--- Bucket respawn logic
0 = [] spawn {
   while { (lxRF_MissionPhase < 10) } do {
      waitUntil { sleep 1; !(alive OBJ_BUCKET) }; 
      if (lxRF_MissionPhase >= 10) exitWith {};
      
      //if (difficulty <= 1) then {
         OBJ_BUCKET = "WaterBucket_1000L_Red_RF" createVehicle lxRF_BucketPos;
         OBJ_BUCKET setPos lxRF_BucketPos;
         OBJ_BUCKET allowDamage false;
         
         sleep 10;
         [localize "STR_LXRF_M_CIV02_TaskBucket", "ASSIGNED"] call BIS_fnc_taskSetState; 
         [localize "STR_LXRF_M_CIV02_TaskBucket", OBJ_BUCKET] call BIS_fnc_taskSetDestination;
         
         waitUntil { sleep 1; (getSlingLoad HELI) isKindOf "WaterBucket_Base_RF" };
         if (lxRF_MissionPhase >= 10) exitWith {};
         
         sleep 10;
         [localize "STR_LXRF_M_CIV02_TaskBucket", "SUCCEEDED"] call BIS_fnc_taskSetState; 
         OBJ_BUCKET allowDamage true;
      /*}
      else {
         jukeboxMusic = -10;

         sleep 5;

         if (alive HELI) then
         {
            ["LostBucket", false] call BIS_fnc_endMission;
         };
      };*/
   };
};

//--- Bucket water logic - if dropped into water, destroy the bucket.
0 = [] spawn {
   while { (lxRF_MissionPhase < 10) } do {
      waitUntil { sleep 1; (!((getSlingLoad HELI) isKindOf "WaterBucket_Base_RF") && (alive OBJ_BUCKET) && (underwater OBJ_BUCKET)) };
      OBJ_BUCKET setDamage 1;
      
      waitUntil { sleep 1; ((getSlingLoad HELI) isKindOf "WaterBucket_Base_RF") };
   };
};