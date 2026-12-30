#define SAY_SENTENCE(TALKER,LISTENER,AUDIO) \
   [(name TALKER), localize ("STR_LXRF_M_CIV01_" + AUDIO)] call lxRF_fnc_showSubtitle; \
   TALKER kbTell [LISTENER, "dialog", AUDIO, "VEHICLE"]; \
   waitUntil { TALKER kbWasSaid [LISTENER, "dialog", AUDIO, 99] }

case "SceneInHeli": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   if (dayTime < 9) then {
      SAY_SENTENCE(INSTRUCTOR,player,"inHeli_00");
      SAY_SENTENCE(player,INSTRUCTOR,"inHeli_01");
      SAY_SENTENCE(INSTRUCTOR,player,"inHeli_02");
      SAY_SENTENCE(player,INSTRUCTOR,"inHeli_03");
      SAY_SENTENCE(INSTRUCTOR,player,"inHeli_04");
   }
   else {
      SAY_SENTENCE(INSTRUCTOR,player,"InHeliTooLate_00");
      sleep 1;
   };
   SAY_SENTENCE(INSTRUCTOR,player,"inHeli_05");
   lxRF_convoRunning = nil;
};

case "SceneHasBucket": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"HasBucket_00");
   lxRF_convoRunning = nil;
};
case "SceneWetDrop": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"WetDrop_00");
   lxRF_convoRunning = nil;
};
case "SceneWetDropFailed": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"WetDropFailed_00");
   lxRF_convoRunning = nil;
};
case "SceneWetDropCompleted": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"WetDropCompleted_00");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"WetDropCompleted_01");
   lxRF_convoRunning = nil;
};
case "SceneSpotDrop": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"SpotDrop_00");
   
	//--- New task: Kill small fire!
	[player, localize "STR_LXRF_M_CIV01_TaskKillFire1", 
	[
		format [localize "STR_LXRF_M_CIV01_TaskKillFire1_Text",
         "<br/><br/><img image = 'lxRF\missions_rf\data\img\briefing\wildfire_SpotDrop_ca.paa' width = '360' align='center'/>"], 
		localize "STR_LXRF_M_CIV01_TaskKillFire1", 
		localize "STR_LXRF_M_CIV01_TaskKillFire1"], MODULE_FIRE_01, 1, 1, true, "Target"
	] call BIS_fnc_taskCreate;
   
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"SpotDrop_01");
   lxRF_convoRunning = nil;
};
case "SceneSpotDropCompleted": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"SpotDropCompleted_00");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"SpotDropCompleted_01");
   sleep 2;
   SAY_SENTENCE(INSTRUCTOR,player,"SpotDropCompleted_02");
   lxRF_convoRunning = nil;
};
case "SceneStitchDrop": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDrop_00");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDrop_01");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDrop_02");
   lxRF_convoRunning = nil;
};

case "SceneStitchDrop1": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDropCompleted_00");
   lxRF_convoRunning = nil;
};
case "SceneStitchDrop2": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDropCompleted_01");
   lxRF_convoRunning = nil;
};
case "SceneStitchDrop3": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDropCompleted_02");
   lxRF_convoRunning = nil;
};
case "SceneStitchDrop4": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDropCompleted_03");
   lxRF_convoRunning = nil;
};
case "SceneStitchDropCompleted": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDropCompleted_04");
   lxRF_convoRunning = nil;
};
case "SceneStitchDropCompletedAgain": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   
   if (isNil "lxRF_SceneStitchDropCompletedAgain") then {
      lxRF_SceneStitchDropCompletedAgain = true;
      SAY_SENTENCE(INSTRUCTOR,player,"StitchDropCompleted_05");
   }
   else {
      SAY_SENTENCE(INSTRUCTOR,player,"StitchDropCompleted_06");
      SAY_SENTENCE(player,INSTRUCTOR,"StitchDropCompleted_07");
      lxRF_SceneStitchDropCompletedAgain = nil;
   };
   
   lxRF_convoRunning = nil;
};

case "SceneStitchDropRepeat": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDropRepeat_00");
   lxRF_convoRunning = nil;
};
case "SceneStitchDropRepeatAgain": {
   // Play this only once
   if (lxRF_RepeatAgain == 0) then {
      lxRF_RepeatAgain = 1;
      
      waituntil {isnil "lxRF_convoRunning"};
      lxRF_convoRunning = TRUE;
      SAY_SENTENCE(INSTRUCTOR,player,"StitchDropRepeat_01");
      sleep 1;
      SAY_SENTENCE(INSTRUCTOR,player,"StitchDropRepeat_02");
      lxRF_convoRunning = nil;
   };
};

case "SceneStitchDropRestart": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"StitchDropRestart_00");
   lxRF_convoRunning = nil;
};

case "SceneRTB": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"RTB_00");
   lxRF_convoRunning = nil;
};

case "SceneBucketDestroyed": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   
   private _count = (count lxRF_AllBuckets);
   switch _count do {
      default {
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_00");
         sleep 1;
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_00A");
      };
      case 3: {
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_01");
         sleep 1;
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_01A");
      };
      case 2: {
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_02");
         sleep 1;
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_02A");
      };
      case 1: {
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_03");
         sleep 1;
         SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_03A");
      };
      case 0: { /*SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed04");*/ };
   };
   
   lxRF_convoRunning = nil;
};
case "SceneOutOfBuckets": {
   SAY_SENTENCE(INSTRUCTOR,player,"BucketDestroyed_04");
};

// Generic conversation that can happen at any time
case "SceneGenericConv1": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv1_00");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv1_01");
   sleep 2;
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv1_02");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv1_03");
   lxRF_convoRunning = nil;
};
// Conversation once the player is on his way to the spot drop task
case "SceneGenericConv2": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"GenericConv2_00");
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv2_01");
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv2_02");
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv2_03");
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv2_04");
   lxRF_convoRunning = nil;
};
// Conversation that can happen at any time (preferably after filling up a bucket)
case "SceneGenericConv3": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"GenericConv3_00");
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv3_01");
   sleep 2;
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv3_02");
   SAY_SENTENCE(player,INSTRUCTOR,"GenericConv3_03");
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv3_04");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"GenericConv3_05");
   lxRF_convoRunning = nil;
};

case "SceneFlotationBags": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"FlotationBags_00");
   SAY_SENTENCE(INSTRUCTOR,player,"FlotationBags_01");
   SAY_SENTENCE(INSTRUCTOR,player,"FlotationBags_02");
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"FlotationBags_03");   
   sleep 4;
   lxRF_convoRunning = nil;
};

case "SceneReckless": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"Reckless_00");
   SAY_SENTENCE(INSTRUCTOR,player,"Reckless_01");
   sleep 4;
   lxRF_convoRunning = nil;
};

case "SceneMissionEnd": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"MissionEnd_00");
   SAY_SENTENCE(INSTRUCTOR,player,"MissionEnd_01");
   sleep 4;
   lxRF_convoRunning = nil;
};
