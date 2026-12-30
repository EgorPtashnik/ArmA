#define RADIO_ON \
   private _sound = playSound ["rf_radio_on", 1];  \
   waitUntil {isNull _sound}

#define RADIO_OFF \
   private _sound = playSound ["rf_radio_off", 1];  \
   waitUntil {isNull _sound}

#define PLAY_SENTENCE \
   private _sound = playSound ["rf_ac_" + x, 1];  \
   waitUntil {isNull _sound}
#define PLAY_SENTENCE_URGENT \
   private _sound = playSound ["rf_ac_" + x + "_urgent", 1];  \
   waitUntil {isNull _sound}

//--- Randomized beginning of call
#define RADIO_CROSSROADS_TO_GHOST1 \
   private _ranLine_in = selectrandom ["IN_Crossroads_Ghost1_01"]; \
   RADIO_HQ(_ranLine_in)

#define RADIO_CROSSROADS_TO_GHOST4 \
   private _ranLine_in = selectrandom ["IN_Crossroads_Ghost4_01","IN_Crossroads_Ghost4_02","IN_Crossroads_Ghost4_03","IN_Crossroads_Ghost4_04","IN_Crossroads_Ghost4_05"]; \
   RADIO_HQ(_ranLine_in)

#define RADIO_CROSSROADS_TO_REAPER1 \
   private _ranLine_in = selectrandom ["IN_Crossroads_Reaper1_01","IN_Crossroads_Reaper1_02","IN_Crossroads_Reaper1_03","IN_Crossroads_Reaper1_04"]; \
   RADIO_HQ(_ranLine_in)

#define RADIO_CROSSROADS_TO_GHOST1_URGENT \
   private _ranLine_in = selectrandom ["IN_Crossroads_Ghost1_01"]; \
   RADIO_HQ_URGENT(_ranLine_in)

#define RADIO_CROSSROADS_TO_GHOST4_URGENT \
   private _ranLine_in = selectrandom ["IN_Crossroads_Ghost4_01","IN_Crossroads_Ghost4_02","IN_Crossroads_Ghost4_03","IN_Crossroads_Ghost4_04","IN_Crossroads_Ghost4_05"]; \
   RADIO_HQ_URGENT(_ranLine_in)

#define RADIO_CROSSROADS_TO_REAPER1_URGENT \
   private _ranLine_in = selectrandom ["IN_Crossroads_Reaper1_01","IN_Crossroads_Reaper1_02","IN_Crossroads_Reaper1_03","IN_Crossroads_Reaper1_04"]; \
   RADIO_HQ_URGENT(_ranLine_in)

#define RADIO_GHOST1_TO_CROSSROADS \
   private _ranLine_in = selectrandom ["IN_Ghost1_Crossroads_01","IN_Ghost1_Crossroads_02","IN_Ghost1_Crossroads_03","IN_Ghost1_Crossroads_04"]; \
   RADIO_GHOST(_ranLine_in)

#define RADIO_REAPER2_TO_GHOST4 \
   private _ranLine_in = selectrandom ["IN_Reaper2_Ghost4_01","IN_Reaper2_Ghost4_02","IN_Reaper2_Ghost4_03"]; \
   RADIO_REAPER2(_ranLine_in)

#define RADIO_REAPER2_TO_REAPER1 \
   private _ranLine_in = selectrandom ["IN_Reaper2_Reaper1_01","IN_Reaper2_Reaper1_02","IN_Reaper2_Reaper1_03"]; \
   RADIO_REAPER2(_ranLine_in)

//--- Regular sentences
#define RADIO_HQ(x)        [localize "STR_LXRF_M_AC_HQ", localize ("STR_LXRF_M_AC_" + x)] call lxRF_fnc_showSubtitle; PLAY_SENTENCE
#define RADIO_HQ_URGENT(x) [localize "STR_LXRF_M_AC_HQ", localize ("STR_LXRF_M_AC_" + x)] call lxRF_fnc_showSubtitle; PLAY_SENTENCE_URGENT
#define RADIO_GHOST(x)     [localize "STR_LXRF_M_AC_GHOST1", localize ("STR_LXRF_M_AC_" + x)] call lxRF_fnc_showSubtitle;  PLAY_SENTENCE
#define RADIO_REAPER2(x)   [localize "STR_LXRF_M_AC_R2", localize ("STR_LXRF_M_AC_" + x)] call lxRF_fnc_showSubtitle; PLAY_SENTENCE



/*

   HOW TO USE:

      RADIO_HQ("MissionStart");
      or
      RADIO_HELI("HeliAtLZ1");

   The lines can be stacked.

*/

private ["_sound", "_ranLine"];

case "00_HQ_in": {  //["00_HQ_in"] remoteexec ["BIS_fnc_missionConversations",0];
    //["00_Camp", "EXP_m01", nil, "SIDE"] spawn BIS_fnc_kbTell;
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_CROSSROADS_TO_REAPER1;
    RADIO_HQ("Ghost_Insertion_A_02");
    RADIO_HQ("Ghost_Insertion_A_03");
    RADIO_HQ("Ghost_Insertion_A_04");
    RADIO_HQ("Ghost_Insertion_A_05");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "05_HQ_in": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_Insertion_B_01");
    RADIO_GHOST("Ghost_Insertion_B_02");
    RADIO_HQ("Ghost_Insertion_B_03");
    RADIO_GHOST("Ghost_Insertion_B_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "10_HQ_in": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_CROSSROADS_TO_REAPER1;
    RADIO_HQ("Ghost_Insertion_B2_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "15_HQ_in": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_Insertion_D_01");
    RADIO_GHOST("Ghost_Insertion_D_02");
    if !(ismultiplayer) then {RADIO_HQ("Ghost_Insertion_D_03");};
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "20_HQ_resuply": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_CROSSROADS_TO_REAPER1;
    RADIO_HQ("Ghost_Resuply_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "25_HQ_resuply": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_Resuply_Done_01");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "30_HQ_CAR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_GHOST("Ghost_Car_A_Alt_01");
        RADIO_GHOST("Ghost_Car_A_Alt_02");
        RADIO_HQ("Ghost_Car_A_Alt_03");
        RADIO_HQ("Ghost_Car_A_Alt_04");
        RADIO_HQ("Ghost_Car_A_Alt_05");
    } else {
        RADIO_GHOST("Ghost_Car_A_01");
        RADIO_GHOST("Ghost_Car_A_02");
        RADIO_HQ("Ghost_Car_A_03");
        RADIO_HQ("Ghost_Car_A_04");
        RADIO_HQ("Ghost_Car_A_05");
    };

    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "35_HQ_CAR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_Car_B_01");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "40_HQ_CAR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_Car_C_01");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "45_HQ_CAR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_HQ("Ghost_Car_D_01");
    RADIO_HQ("Ghost_Car_D_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "50_GHOST_MEDEVAC": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_MEDEVAC_A_01");
    RADIO_GHOST("Ghost_MEDEVAC_A_02");
    RADIO_HQ("Ghost_MEDEVAC_A_03");
    RADIO_GHOST("Ghost_MEDEVAC_A_04");
    RADIO_HQ("Ghost_MEDEVAC_A_05");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "55_GHOST_MEDEVAC": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_CROSSROADS_TO_GHOST1;
    RADIO_HQ("Ghost_MEDEVAC_B_02");
    RADIO_GHOST("Ghost_MEDEVAC_B_03");
    RADIO_HQ("Ghost_MEDEVAC_B_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "60_GHOST_MEDEVAC": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_MEDEVAC_C_01");
    RADIO_GHOST("Ghost_MEDEVAC_C_02");
    RADIO_GHOST("Ghost_MEDEVAC_C_03");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "65_GHOST_MEDEVAC": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_MEDEVAC_D_01");
    RADIO_HQ("Ghost_MEDEVAC_D_02");
    RADIO_GHOST("Ghost_MEDEVAC_D_03");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "70_GHOST_CAS": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST1_TO_CROSSROADS;
    RADIO_GHOST("Ghost_CAS_A_02");
    RADIO_GHOST("Ghost_CAS_A_03");
    RADIO_HQ("Ghost_CAS_A_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "75_GHOST_CAS": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST1_TO_CROSSROADS;
    RADIO_GHOST("Ghost_CAS_B_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "80_GHOST_CAS": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_HQ("Ghost_CAS_C_01");
    sleep 3;
    RADIO_HQ("Ghost_CAS_C_02");
    sleep 3;
    RADIO_HQ("Ghost_CAS_C_03");
    RADIO_HQ("Ghost_CAS_C_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "85_GHOST_HVT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST1_TO_CROSSROADS;
    RADIO_GHOST("Ghost_HVT_A_02");
    RADIO_HQ("Ghost_HVT_A_03");
     if (player iskindof "B_Helipilot_F") then
    {
        RADIO_HQ("GhostReaper_HVT_A_04");
    } else {
        RADIO_HQ("Ghost_HVT_A_04");
    };
    RADIO_GHOST("Ghost_HVT_A_05");
     if (player iskindof "B_Helipilot_F") then
    {
        RADIO_HQ("GhostReaper_HVT_A_06");
    } else {
        RADIO_HQ("Ghost_HVT_A_06");
    };
    RADIO_HQ("Ghost_HVT_A_07");
    RADIO_HQ("Ghost_HVT_A_08");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "90_GHOST_HVT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST1_TO_CROSSROADS;
    RADIO_GHOST("Ghost_HVT_B_02");
    RADIO_GHOST("Ghost_HVT_B_03");
    RADIO_GHOST("Ghost_HVT_B_04");
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_HQ("GhostReaper_HVT_B_05");
        RADIO_HQ("GhostReaper_HVT_B_06");
        RADIO_HQ("Ghost_HVT_B_07");
        RADIO_HQ("GhostReaper_HVT_B_08");
    } else {
        RADIO_HQ("Ghost_HVT_B_05");
        RADIO_HQ("Ghost_HVT_B_06");
        RADIO_HQ("Ghost_HVT_B_07");
        RADIO_HQ("Ghost_HVT_B_08");
    };

    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "95_GHOST_HVT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST1_TO_CROSSROADS;
    RADIO_GHOST("Ghost_HVT_C_02");
    RADIO_HQ("Ghost_HVT_C_03");
    RADIO_HQ("Ghost_HVT_C_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "100_GHOST_HVT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST1_TO_CROSSROADS;
    RADIO_GHOST("Ghost_HVT_D_02");
    RADIO_GHOST("Ghost_HVT_D_03");
    RADIO_HQ("Ghost_HVT_D_04");
    RADIO_HQ("Ghost_HVT_D_05");
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_HQ("GhostReaper_HVT_D_06");
    } else {
        RADIO_HQ("Ghost_HVT_D_06");
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "105_GHOST_AA": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["Ghost_AA_A_01","Ghost_AA_A2_01","Ghost_AA_A3_01"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "110_GHOST_AA": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST("Ghost_AA_B_01");
    RADIO_HQ("Ghost_AA_B_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "115_NO_GHOST_A": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["NoGhost_AA_A_02","NoGhost_AA_B_02"];

    RADIO_ON;
    RADIO_HQ(_ranLine);
    if (_ranLine == "NoGhost_AA_A_02") then
    {
        RADIO_HQ("NoGhost_AA_A_03");
        RADIO_HQ("NoGhost_AA_A_04");
    } else {
        RADIO_HQ("NoGhost_AA_B_03");
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};


case "120_GHOST_AA": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_GHOST1_TO_CROSSROADS;
    _ranLine = selectrandom ["Ghost_AA_D_02","Ghost_AA_D2_02","Ghost_AA_D3_02"];
    RADIO_GHOST(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "120_NO_GHOST_D": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_CROSSROADS_TO_GHOST4;
    _ranLine = selectrandom ["NoGhost_AA_D_A_02","NoGhost_AA_D_B_02"];
    RADIO_HQ(_ranLine);
    if (_ranLine == "NoGhost_AA_D_A_02") then
    {
        RADIO_HQ("NoGhost_AA_D_A_03");
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "125_DEBRIEF_GOOD": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/

    RADIO_HQ("Ghost_Debrief_Good_02");
    RADIO_HQ("Ghost_Debrief_Good_03");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "130_DEBRIEF_BAD": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("Ghost_Debrief_Bad_02");
    RADIO_HQ("Ghost_Debrief_Bad_03");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "135_RTB": {
   waituntil {isnil "lxRF_convoRunning"};
   lxRF_convoRunning = TRUE;

   RADIO_ON;
   private _ranLine = "";
   if (player iskindof "B_Helipilot_F") then
   {
      _ranLine = selectrandom ["HQReaper_RTB_A_01","HQReaper_RTB_B_01","HQReaper_RTB_C_01"];
   } else {
      _ranLine = selectrandom ["HQ_RTB_A_01","HQ_RTB_B_01","HQ_RTB_C_01"];
   };
   RADIO_HQ(_ranLine);
   RADIO_OFF;
   sleep 6;
   lxRF_convoRunning = nil;
};

case "140_RTB_DONE": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

     _ranLine = selectrandom ["HQ_RTB_Done_A_02","HQ_RTB_Done_B_02","HQ_RTB_Done_C_02"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};


case "150_R2_CAS": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_CAS_A_01","R2_CAS_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_REAPER2_TO_REAPER1;
    } else {
        RADIO_REAPER2_TO_GHOST4;
    };
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "150_R2_LAND": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_LAND_A_01","R2_LAND_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_REAPER2_TO_REAPER1;
    } else {
        RADIO_REAPER2_TO_GHOST4;
    };
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "155_R2_LZ": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_LZ_A_01","R2_LZ_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_REAPER2_TO_REAPER1;
    } else {
        RADIO_REAPER2_TO_GHOST4;
    };
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "160_R2_RTB": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_RTB_A_01","R2_RTB_B_01","R2_RTB_C_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_REAPER2_TO_REAPER1;
    } else {
        RADIO_REAPER2_TO_GHOST4;
    };
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "165_R2_FOLLOW": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_FOLLOW_A_01","R2_FOLLOW_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_REAPER2_TO_REAPER1;
    } else {
        RADIO_REAPER2_TO_GHOST4;
    };
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "170_R2_SPLIT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_SPLIT_A_01","R2_SPLIT_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_REAPER2_TO_REAPER1;
    } else {
        RADIO_REAPER2_TO_GHOST4;
    };
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "175_R2_DAMAGED": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_DAMAGED_01"];
    RADIO_ON;
   /* if (player iskindof "B_Helipilot_F") then
    {
        RADIO_REAPER2_TO_REAPER1;
    } else {
        RADIO_REAPER2_TO_GHOST4;
    };*/
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "180_R2_KILLED": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["R2_KILLED_01"];
    RADIO_ON;
    RADIO_REAPER2(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "175_FALCON_FOLLOW": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["FALCON_FOLLOW_A_01","FALCON_FOLLOW_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "180_FALCON_SPLIT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["FALCON_SPLIT_A_01","FALCON_SPLIT_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "185_FALCON_DESTROYED": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["FALCON_DESTROYED_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "190_FALCON_REMOTE": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["FALCON_REMOTE_01","FALCON_REMOTE_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "195_SCAN_REQUEST": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["UAV_REQUEST_A_01","UAV_REQUEST_B_01"];
    RADIO_ON;
    // I think this feels better without IN_ dialog
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "200_SCAN_REQUEST_M": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["UAV_REQUEST_MAP_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "205_SCAN_START": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["UAV_START_A_01","UAV_START_B_01"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "210_SCAN_REPORT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["UAV_REPORT_A_01","UAV_REPORT_B_01"];
    RADIO_ON;
   /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "215_SCAN_NO_TARGETS": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["UAV_NO_TARGETS_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "220_SCAN_REJECTED": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["UAV_REJECTED_A_01","UAV_REJECTED_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "225_ART_REQUEST": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["ARTILLERY_REQUEST_A_01","ARTILLERY_REQUEST_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "225_ART_DONE": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["ARTILLERY_DONE_A_01","ARTILLERY_DONE_B_01"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "230_ART_NO_AMMO": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["ARTILLERY_LOW_AMMO_A_01","ARTILLERY_LOW_AMMO_B_01","ARTILLERY_LOW_AMMO_C_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    if (_ranLine == "ARTILLERY_LOW_AMMO_C_01" ) then
    {
        RADIO_HQ("ARTILLERY_LOW_AMMO_C_02");
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "235_MED_DEAD": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLineR = selectrandom ["MEDEVACReaper_DEAD_A_01","MEDEVACReaper_DEAD_B_01"];
    _ranLineG = selectrandom ["MEDEVAC_DEAD_A_01","MEDEVAC_DEAD_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_HQ(_ranLineR);
    } else {
        RADIO_HQ(_ranLineG);
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "240_MED_DEAD_VEH": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_HQ("MEDEVACReaper_DEAD_VEH_01");
    } else {
        RADIO_HQ("MEDEVAC_DEAD_VEH_01");
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

/*
case "245_MED_DEAD_ALL": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["MEDEVAC_DEAD_ALL"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
*/

/*
case "245_MED_DEAD_REQ": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["MEDEVAC_REQUEST_A","MEDEVAC_REQUEST_B"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
*/

case "250_COPILOT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["COPILOT_READY_A_01","COPILOT_READY_B_01"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 2;
    lxRF_convoRunning = nil;
};

case "255_DAYSTARTS": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["DAYSTARTS_A","DAYSTARTS_B","DAYSTARTS_C"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "260_SUPPLY_REQ": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["SUPPLY_READY_A_01","SUPPLY_READY_B_01","SUPPLY_READY_C_01","SUPPLY_READY_D_01"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 2;
    lxRF_convoRunning = nil;
};

case "265_MED_REQ": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["SUPPLY_MEDICAL_A_01","SUPPLY_MEDICAL_B_01"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 2;
    lxRF_convoRunning = nil;
};

case "270_CAR_REQ": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["SUPPLY_VEHICLE_A_01","SUPPLY_VEHICLE_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 2;
    lxRF_convoRunning = nil;
};

case "275_ATTACK": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TSK_ATTACK_A","TSK_ATTACK_B"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "275_ATTACK_WON": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TSK_ATTACK_WON","TSK_ATTACK_WON_B"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "275_ATTACK_LOST": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TSK_ATTACK_LOST","TSK_ATTACK_LOST_B"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1_URGENT;
    } else {
        RADIO_CROSSROADS_TO_GHOST4_URGENT;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "280_DEFEND": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TSK_DEFEND_A","TSK_DEFEND_B"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1_URGENT;
    } else {
        RADIO_CROSSROADS_TO_GHOST4_URGENT;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "280_DEFEND_WON": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {
        RADIO_CROSSROADS_TO_GHOST4;
    };
    _ranLine = selectRandom ["TSK_DEFEND_WON","TSK_DEFEND_WON_B"];
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "280_DEFEND_LOST": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1_URGENT;
    } else {
        RADIO_CROSSROADS_TO_GHOST4_URGENT;
    };
    _ranLine = selectRandom ["TSK_DEFEND_LOST","TSK_DEFEND_LOST_B"];
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "285_OPERATION_FAILED": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("OPERATION_FAILED");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "290_OPERATION_LOOSING": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_HQ("OPERATION_LOOSING");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "295_OPERATION_HALF": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("OPERATION_HALF_DONE");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "300_OPERATION_PUSH": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("OPERATION_FINAL_PUSH");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "305_OPERATION_DONE": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["OPERATION_DONE_01","OPERATION_DONE_02"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "310_SM_CA": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["SM_CLEAR_AREA_01","SM_CLEAR_AREA_B_01","SM_CLEAR_AREA_C_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "315_SM_UGV": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_UGV_TEAM_01");
    RADIO_HQ("SM_UGV_TEAM_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "320_SAD_SUP": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_SAD_SUPPLY");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "325_SAD_ARM": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_SAD_ARMORED");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "325_SAD_MOTOR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_SAD_MOTORIZED");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "330_SAD_ART": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_SAD_ARTILLERY_01");
    RADIO_HQ("SM_SAD_ARTILLERY_02");
    RADIO_HQ("SM_SAD_ARTILLERY_03");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "330_SAD_ART_B": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1_URGENT;
    } else {

        RADIO_CROSSROADS_TO_GHOST4_URGENT;
    };
    RADIO_HQ("SM_SAD_ARTILLERY_FIRED");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "335_CAS": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

     _ranLineR = selectrandom ["SM_CAS","SM_CAS_B","SM_CAS_C"];
     _ranLineG = selectrandom ["SM_Ghost_CAS","SM_Ghost_CAS_B","SM_Ghost_CAS_C"];

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1_URGENT;
        RADIO_HQ(_ranLineR);
    } else {

        RADIO_CROSSROADS_TO_GHOST4_URGENT;
        RADIO_HQ(_ranLineG);
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
}; //
case "340_CONV_R": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_CONVOY_RESCUE");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "345_CONV": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

     _ranLine = selectrandom ["SM_CONVOY","SM_CONVOY_B"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
}; //
case "350_MINE": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_MINEFIELD_01");
    RADIO_HQ("SM_MINEFIELD_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};//
case "355_HOUSE": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
     _ranLine = selectrandom ["SM_DESTROY_HOUSE","SM_DESTROY_HOUSE_B"];

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "360_HOUSES": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
     _ranLine = selectrandom ["SM_DESTROY_STRUCTURES","SM_DESTROY_STRUCTURES_B"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
}; //
/*
case "365_TRANSPORT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
     _ranLine = selectrandom ["SM_EXTRACTION_A","SM_EXTRACTION_B"];

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
*/

/*case "370_TR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TR_A","TR_B","TR_C"];
    RADIO_ON;
     if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};*/

case "375_TR_DEPLOY": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TR_DEPLOY_A","TR_DEPLOY_B"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "380_TR_RF": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TR_RF_A","TR_RF_B"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "385_TR_MED": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TR_MED_A","TR_MED_B"];
    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "390_TR_HVT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("TR_HVT");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "395_TR_VIP": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("TR_VIP");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "400_GHOST_AMB_INTRO" : {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_HQ("Ambient_A_01");
    RADIO_GHOST("Ambient_A_02");
    RADIO_HQ("Ambient_A_03");
    RADIO_HQ("Ambient_A_04");
    RADIO_HQ("Ambient_A_05");
    RADIO_HQ("Ambient_A_06");
    RADIO_HQ("Ambient_A_07");
    RADIO_HQ("Ambient_A_08");
    RADIO_GHOST("Ambient_A_09");
    RADIO_HQ("Ambient_A_10");
    RADIO_HQ("Ambient_A_11");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "405_MED_REQ": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLineR= selectrandom ["MEDEVACReaper_REQUEST_A_02","MEDEVACReaper_REQUEST_B_02"];
    _ranLineG = selectrandom ["MEDEVAC_REQUEST_A_02","MEDEVAC_REQUEST_B_02"];

    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
        RADIO_HQ(_ranLineR);
    } else {

       RADIO_CROSSROADS_TO_GHOST4;
       RADIO_HQ(_ranLineG);
    };*/
    RADIO_HQ(_ranLineG);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "410_TR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["TR_REQ_A","TR_REQ_B","TR_REQ_C"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "415_VIP": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["SM_VIP_A","SM_VIP_B_01"];
    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ(_ranLine);
    if (_ranLine == "SM_VIP_B_01") then
    {
        RADIO_HQ("SM_VIP_B_02");
    };
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "420_RTB_INTRO": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    RADIO_CROSSROADS_TO_REAPER1;
    RADIO_HQ("PlayerRTB_Intro_02");
    RADIO_HQ("PlayerRTB_Intro_03");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};
case "425_EXT": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["SM_EXTRACTION_A","SM_EXTRACTION_B"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

//-- TODO: NEW EDIT
case "430_VEH_REQ": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["VEHICLE_REQUESTED_A","VEHICLE_REQUESTED_B","VEHICLE_REQUESTED_C"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 2;
    lxRF_convoRunning = nil;
};

case "435_RED_DONE": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    _ranLine = selectrandom ["RECRUIT_DONE_A","RECRUIT_DONE_B"];
    RADIO_ON;
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 2;
    lxRF_convoRunning = nil;
};

case "440_SM_CAS_SMG": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    _ranLine = selectrandom ["SM_CAS_SMOKE_G_01","SM_CAS_SMOKE_G_02","SM_CAS_SMOKE_G_03"];
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

/*case "445_SM_CAS_SMB": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_CAS_SMOKE_B");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "450_SM_CAS_SMY": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_CAS_SMOKE_Y");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};*/

case "455_SM_CAS_SMIR": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;

    RADIO_ON;
    if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };
    RADIO_HQ("SM_CAS_IR");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "460_TR_G": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    _ranLine = selectrandom ["TR_Generic_A","TR_Generic_B", "TR_Generic_C"];

    RADIO_ON;
    /*if (player iskindof "B_Helipilot_F") then
    {
        RADIO_CROSSROADS_TO_REAPER1;
    } else {

        RADIO_CROSSROADS_TO_GHOST4;
    };*/
    RADIO_HQ(_ranLine);
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "465_FAIL_RTB": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Ghost_Insertion_C_01");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};



