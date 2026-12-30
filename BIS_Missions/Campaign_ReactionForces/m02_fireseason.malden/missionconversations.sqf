#define SAY_SENTENCE(TALKER,LISTENER,AUDIO) \
   [(name TALKER), localize ("STR_LXRF_M_CIV02_" + AUDIO)] call lxRF_fnc_showSubtitle; \
   TALKER kbTell [LISTENER, "dialog", AUDIO, "VEHICLE"]; \
   waitUntil { TALKER kbWasSaid [LISTENER, "dialog", AUDIO, 99] }
   
#define SAY_SENTENCE_DIRECT(TALKER,LISTENER,AUDIO) \
   [(name TALKER), localize ("STR_LXRF_M_CIV02_" + AUDIO)] call lxRF_fnc_showSubtitle; \
   TALKER kbTell [LISTENER, "dialog", AUDIO, "DIRECT"]; \
   waitUntil { TALKER kbWasSaid [LISTENER, "dialog", AUDIO, 99] }
   
case "SceneGenTalk":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE_DIRECT(INSTRUCTOR,player,"GenTalk_01");
   SAY_SENTENCE_DIRECT(player,INSTRUCTOR,"GenTalk_02");
   SAY_SENTENCE_DIRECT(INSTRUCTOR,player,"GenTalk_03");
   SAY_SENTENCE_DIRECT(player,INSTRUCTOR,"GenTalk_04");
   SAY_SENTENCE_DIRECT(INSTRUCTOR,player,"GenTalk_05");
   lxRF_convoRunning = nil;
};

case "SceneEquipment":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"Equipment_01");
   SAY_SENTENCE(player,INSTRUCTOR,"Equipment_02");
   SAY_SENTENCE(INSTRUCTOR,player,"Equipment_03");
   SAY_SENTENCE(INSTRUCTOR,player,"Equipment_04");
   SAY_SENTENCE(INSTRUCTOR,player,"Equipment_05");
   SAY_SENTENCE(player,INSTRUCTOR,"Equipment_06");
   SAY_SENTENCE(INSTRUCTOR,player,"Equipment_07");
   lxRF_convoRunning = nil;
};

case "SceneEquipmentDone":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"EquipmentDone_01");
   SAY_SENTENCE(INSTRUCTOR,player,"EquipmentDone_02");
   SAY_SENTENCE(INSTRUCTOR,player,"EquipmentDone_03");
   
   [localize "STR_LXRF_M_CIV02_TaskEquipment", "SUCCEEDED"] call BIS_fnc_taskSetState; 
   
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireA_02");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireA_03");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireA_04");
   lxRF_convoRunning = nil;
};

case "SceneEquipmentFailed":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"EquipmentFailed_01");
   SAY_SENTENCE(INSTRUCTOR,player,"EquipmentFailed_02");
   SAY_SENTENCE(player,INSTRUCTOR,"EquipmentFailed_03");
   SAY_SENTENCE(player,INSTRUCTOR,"EquipmentFailed_04");
   SAY_SENTENCE(INSTRUCTOR,player,"EquipmentFailed_05");
   
   [localize "STR_LXRF_M_CIV02_TaskEquipment", "FAILED"] call BIS_fnc_taskSetState; 
   
   sleep 1;
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireA_02");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireA_03");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireA_04");
   lxRF_convoRunning = nil;
};

case "SceneApproachingWildfireA":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"ApproachingWildfireA_01");
   SAY_SENTENCE(player,INSTRUCTOR,"ApproachingWildfireA_02");
   SAY_SENTENCE(INSTRUCTOR,player,"ApproachingWildfireA_03");
   SAY_SENTENCE(player,INSTRUCTOR,"ApproachingWildfireA_04");
   lxRF_convoRunning = nil;
   
   sleep 10;
   
   savegame;
};

case "SceneWildfireAProgress":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireAProgress_01");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireAProgress_02");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireAProgress_03");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireAProgress_04");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireAProgress_05");
   lxRF_convoRunning = nil;
};

case "SceneWildfireADone":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireADone_01");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireADone_02");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireADone_03");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireADone_04");
   lxRF_convoRunning = nil;
};

case "SceneWildfireB":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireB_01");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireB_02");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireB_03");
   lxRF_convoRunning = nil;
};

case "SceneWildfireBDone":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireBDone_01");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireBDone_02");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireBDone_03");
   SAY_SENTENCE(INSTRUCTOR,player,"WildfireBDone_04");
   SAY_SENTENCE(player,INSTRUCTOR,"WildfireBDone_05");
   lxRF_convoRunning = nil;
};

case "SceneLoadParamedics":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"LoadParamedics_01");
   SAY_SENTENCE(player,INSTRUCTOR,"LoadParamedics_02");
   SAY_SENTENCE(INSTRUCTOR,player,"LoadParamedics_03");
   SAY_SENTENCE(INSTRUCTOR,player,"LoadParamedics_04");
   lxRF_convoRunning = nil;
};

case "SceneLoadParamedicsDone":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"ParamedicsDone_01");
   [Heli, "close"] spawn fn_HeliDoors;
   //SAY_SENTENCE(player,INSTRUCTOR,"ParamedicsDone_02");
   lxRF_convoRunning = nil;
};

case "SceneLoadParamedicsUnloaded":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"ParamedicsUnloaded_01");
   SAY_SENTENCE(player,INSTRUCTOR,"ParamedicsUnloaded_02");
   SAY_SENTENCE(INSTRUCTOR,player,"ParamedicsUnloaded_03");
   lxRF_convoRunning = nil;
};

case "SceneTransport":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"Transport_01");
   SAY_SENTENCE(player,INSTRUCTOR,"Transport_02");
   lxRF_convoRunning = nil;
};

case "SceneRTB":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(INSTRUCTOR,player,"RTB_01");
   SAY_SENTENCE(INSTRUCTOR,player,"RTB_02");
   SAY_SENTENCE(INSTRUCTOR,player,"RTB_03");
   lxRF_convoRunning = nil;
};

case "SceneLowFuel":
{
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;
   SAY_SENTENCE(player,INSTRUCTOR,"LowFuel_01");
   SAY_SENTENCE(INSTRUCTOR,player,"LowFuel_02");
   lxRF_convoRunning = nil;
};
