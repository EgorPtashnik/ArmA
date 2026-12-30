#define RADIO_ON \
   private _sound = playSound ["rf_radio_on", 1];  \
   waitUntil {isNull _sound}

#define RADIO_OFF \
   private _sound = playSound ["rf_radio_off", 1];  \
   waitUntil {isNull _sound}

#define PLAY_SENTENCE \
   private _sound = playSound ["rf_qrf_" + x, 1];  \
   waitUntil {isNull _sound}

#define RADIO_HQ(x) \
   [localize "STR_LXRF_M_QRF_Char_HQ", localize ("STR_LXRF_M_QRF_" + x)] call lxRF_fnc_showSubtitle; \
   PLAY_SENTENCE

/*

   HOW TO USE:

      RADIO_HQ("MissionStart");
      or
      RADIO_HELI("HeliAtLZ1");

   The lines can be stacked.

*/

private ["_sound", "_ranLine"];

case "00_HQ_in": {

    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    //((synchronizedObjects _loc) select {_x getvariable ["DeadBody",false]});
    //--- Sitrep
    private _colorEast = EAST call BIS_fnc_sideColor;
    private _colorWest = WEST call BIS_fnc_sideColor;
    {_x set [3, 0.73]} forEach [_colorWest, _colorEast];
    _allOrbat = [
        ["\a3\ui_f\data\map\markers\nato\b_unknown.paa", _colorWest, getMarkerPos "mrk_center", 1, 1, 0, localize "STR_LXRF_M_QRF_TaskTitle_Secure", 0]
    ];

    if (count lxRF_UAVorbat > 0) then
    {//--- uav enemy soldiers
    {
        _allOrbat pushback (["\a3\ui_f\data\map\markers\nato\o_inf.paa", _colorEast, group _x, 1, 1, 0, "", 0]);
    } foreach lxRF_UAVorbat;
    //systemchat str _allOrbat;
    };
    private _introUAV =
    [
        getMarkerPos "mrk_center", // Target position (replace MARKERNAME)
        localize "STR_LXRF_M_QRF_UAVIntro", // SITREP text
        400, // 400m altitude
        200, // 200m radius
        0, // 0 degrees viewing angle
        1, // Clockwise movement
        //[ // add Icon at player's position
        _allOrbat//["\a3\ui_f\data\map\markers\nato\b_unknown.paa", _colorWest, getMarkerPos "mrk_center", 1, 1, 0, localize "STR_LXRF_M_QRF_TaskTitle_Secure", 0]
         /* ["\a3\ui_f\data\map\markers\opfor\b_inf.paa", _colorEast, group FIA_ATTACK_1, 1, 1, 0, "", 0],
          ["\a3\ui_f\data\map\markers\opfor\b_inf.paa", _colorEast, group FIA_ATTACK_2, 1, 1, 0, "", 0],
          ["\a3\ui_f\data\map\markers\opfor\b_inf.paa", _colorEast, group FIA_ATTACK_3, 1, 1, 0, "", 0],
          ["\a3\ui_f\data\map\markers\opfor\b_motor_inf.paa", _colorEast, group FIA_GORGON1, 1, 1, 0, "", 0]*/
        //]
    ] spawn BIS_fnc_establishingShot;

    if (date select 3 > 19) then {camUseNVG true;};

    sleep 6;
    //hint str _allOrbat;
    RADIO_ON;
    private _ranLine = selectrandom ["Radio_Intro_A","Radio_Intro_B","Radio_Intro_C"];
    RADIO_HQ(_ranLine);
    RADIO_OFF;

    waitUntil { scriptDone _introUAV };
    lxRF_convoRunning = nil;
    lxRF_UAVcompleted = true;
    
    sleep 20;
    [['Multiplayer', 'Teamswitch'], 15] spawn BIS_fnc_advHint;
};

case "05_HQ_in_officer": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_Officer_01");
    RADIO_HQ("Radio_Officer_02");
    RADIO_HQ("Radio_Officer_03");
    RADIO_HQ("Radio_Officer_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "10_HQ_in_general": { //--- UNUSED
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_Officer_01");
    RADIO_HQ("Radio_Officer_02");
    RADIO_HQ("Radio_General_03");
    RADIO_HQ("Radio_Officer_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "15_HQ_in_journalist": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_Officer_01");
    RADIO_HQ("Radio_Officer_02");
    RADIO_HQ("Radio_Journalist_03");
    RADIO_HQ("Radio_Journalist_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "20_HQ_in_civil": { //--- UNUSED
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_Civilian");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "25_HQ_in_pilot": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_Pilot_01");
    RADIO_HQ("Radio_Pilot_02");
    RADIO_HQ("Radio_Pilot_03");
    RADIO_HQ("Radio_Pilot_04");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "30_HQ_out": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_Out");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "35_HQ_out_2": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_Out_2");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "40_HQ_QRF_Reminder_A": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_QRFReminder_A");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "45_HQ_QRF_Reminder_B": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_QRFReminder_B");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "50_HQ_QRF_Reminder_C": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_QRFReminder_C");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "55_HQ_QRF_Reminder_D": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_QRFReminder_D");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "60_HQ_QRF_Reminder_Close": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_QRF_Close");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "65_HQ_QRF_Extraction": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Radio_QRF_Extraction");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};

case "70_HQ_QRF_EnemyAttacking": {
    waituntil {isnil "lxRF_convoRunning"};
    lxRF_convoRunning = TRUE;
    RADIO_ON;
    RADIO_HQ("Enemy_Inbound_01");
    RADIO_HQ("Enemy_Inbound_02");
    RADIO_OFF;
    sleep 6;
    lxRF_convoRunning = nil;
};











