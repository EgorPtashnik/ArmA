//----------------------------------------------------------------------------------
// NAMETAGS
//----------------------------------------------------------------------------------
fn_Nametags =
{
    if !(hasInterface) exitwith {};

    addMissionEventHandler ["Draw3D",
    {

        {
            _tagcolor = [0.77,0.51,0.08,1];
            _dist = (_x distance player) / 10;
            _tagcolor set [3, 1 - _dist];
            drawIcon3D ["", _tagcolor, [(visiblePositionasl _x select 0), (visiblePositionasl _x select 1), (ASLToATL (visiblePositionASL _x) select 2) + 2 ], 1.5, 1.5, 0, name _x, 2, 0.04, "PuristaBold" ];
        } foreach (allplayers - [player]);
    }];
};

fn_Guards =
{
    _guard = _this#0;
    _hvt = _this#1;
    private _grp = createGroup WEST;
    _guard = _grp createUnit [selectrandom lxRF_LS_Units, getposatl _guard, [], 0, "CAN_COLLIDE"];
    _guard setunitpos "Middle";
    _guard setdamage ((damage _guard) + random 0.4);
    _guard setformDir (([_guard, _hvt] call BIS_fnc_dirTo)-180);
};

fn_attackers =
{
    lxRF_UAVorbat = [];

    _guard = _this#0;
    _pos = _this#1;
    private _grp = createGroup  east;
    _guard = _grp createUnit [selectrandom lxRF_LS_enUnits, getpos _guard, [], 0, "CAN_COLLIDE"];
    _wp = group _guard addWaypoint [_pos,0];
    _wp setWaypointType "SAD";

    //systemchat str _guard;
    lxRF_UAVorbat  append [_guard];
    publicVariable "lxRF_UAVorbat";
    //_animation = selectRandom ["Acts_StaticDeath_01","Acts_StaticDeath_02","Acts_StaticDeath_03","Acts_StaticDeath_04","Acts_StaticDeath_05","Acts_StaticDeath_06","Acts_StaticDeath_07","Acts_StaticDeath_08"];
    //[_guard,_animation] remoteExec ["switchmove", 0, false];
    //_guard setdamage 1;
};
fn_destVeh =
{
    _car = _this#0;
    _hvt = _this#1;
    _carw = createVehicle [ selectrandom lxRF_LS_enCar,getpos _car, [], 0, "CAN_COLLIDE" ];
    _carw setDir ([_carw, _hvt] call BIS_fnc_dirTo);
    _carw setdamage 1;
};

fn_hvt =
{
    params ["_loc"];
    _hvtLogPos = ((synchronizedObjects _loc) select {_x getvariable ["hvt",false]}) select 0;
    _guardsPos = ((synchronizedObjects _loc) select {_x getvariable ["Guard",false]});
    _deadBodies = ((synchronizedObjects _loc) select {_x getvariable ["DeadBody",false]});
    _safeHouses = ((synchronizedObjects _loc) select {_x getvariable ["SafeHouse",false]});
    _cars = ((synchronizedObjects _loc) select {_x getvariable ["Car",false]});

    _startPos = ((synchronizedObjects _loc) select {_x getvariable ["StartPos",false]}) select 0;
    _car = ((synchronizedObjects _startPos) select {_x getvariable ["Car",false]}) select 0;

    _list = [];
    if (isMultiplayer) then {_list = (call BIS_fnc_listPlayers)} else {_list = [ap_0,ap_1,ap_2,ap_3,ap_4,ap_5]};
    {

        _pos = [getpos _startPos, 1, 10, 1, 0, 1, 0] call BIS_fnc_findSafePos;
        _x setpos _pos;
        _x setdir getdir _startPos;
    } foreach  _list;

    if !(isMultiplayer) then
    {
        {
            //--- player
            if (_foreachindex == 0) then {_x setpos getpos _startPos};
            //--- passanger
            if (_foreachindex == 1 || _foreachindex == 2) then {_x moveInCargo off_a;_x assignAsCargo off_a;[_x] orderGetIn true};
            //--- gunner
            if (_foreachindex == 3) then {_x moveInGunner off_a;_x assignAsGunner off_a;[_x] orderGetIn true};
        } foreach _list;
    };

    off_a setpos getpos _car;
    off_a setdir getdir _car;

    _hvtType = "";

    // --- CREATE TEMPORARY MARKER

    _marker1 = createMarker ["mrk_center", _loc];
    _marker1 setMarkerShape "ELLIPSE";
    _marker1 setMarkerBrush "DIAGGRID";
    _marker1 setMarkerAlpha 0.5;
    _marker1 setmarkersize [50,50];

    _taskText = "";

    switch (_loc getvariable ["MissionHvt","Officer"]) do
    {
        case "Officer":
        {
            _hvtType = "B_officer_F";
            _taskText = format [localize "STR_LXRF_M_QRF_TaskDescription_Officer","<marker name = 'mrk_center'>","</marker>"];
        };

        case "General":
        {
            _hvtType = "B_Officer_Parade_Veteran_F";
            _taskText = localize "STR_LXRF_M_QRF_TaskDescription_General";
        };
        case "Civil":
        {
            _hvtType = selectrandom ["C_Man_formal_1_F","C_Man_formal_2_F","C_Man_formal_3_F","C_Man_formal_4_F","C_Man_smart_casual_1_F","C_Man_smart_casual_2_F"];
            _taskText = Localize "STR_LXRF_M_QRF_TaskDescription_Civilian";
        };
        case "Journalist":
        {
            _hvtType = selectrandom ["C_journalist_F","C_Journalist_01_War_F"];
            _taskText = format [Localize "STR_LXRF_M_QRF_TaskDescription_Journalist","<marker name = 'mrk_center'>","</marker>"];
        };
        case "Pilot":
        {
            _hvtType = "B_helicrew_F";
            _taskText = format [Localize "STR_LXRF_M_QRF_TaskDescription_Pilot","<marker name = 'mrk_center'>","</marker>"];
        };

        default
        {
            /* STATEMENT */
        };
    };

    _grp = creategroup WEST;
    _hvt = _grp createUnit [_hvtType, getpos _hvtLogPos, [], 0, "CAN_COLLIDE"];
    removeallweapons _hvt;
    removeAllItems _hvt;
    _hvt setdamage 0.5;
    _hvt setFormDir getdir _hvtLogPos;
    _hvt disableAI "ANIM";
    _hvt setCaptive true;
    _hvt setvariable ["HVT_Target",true,true];
    missionnamespace setvariable ["HVT",_hvt,true];
    missionNamespace setVariable ["SafeHouses",_safeHouses,true];
    _animation = selectRandom ["Acts_SittingWounded_loop"]; //Acts_SittingWounded_wave
    [_hvt,_animation] remoteExec ["switchmove", 0, false];

    [west, "rf_moveTask", [_taskText,localize "STR_LXRF_M_QRF_TaskTitle_Secure", getpos _loc], _loc ,"AUTOASSIGNED", 2, false,"help",FALSE] call BIS_fnc_taskCreate;
    if (count _guardsPos > 0) then {{[_x,_hvt] spawn fn_Guards} foreach _guardsPos;};
    if (count _deadBodies > 0 ) then {{[_x,_loc] spawn fn_attackers} foreach _deadBodies;};
    if (count _cars > 0) then {{[_x,_hvt] spawn fn_destVeh} foreach _cars};

    [_hvt,_loc] spawn
    {
        params ["_hvt","_loc"];
        _side = side group _hvt;

        while {alive _hvt} do
        {
            sleep 5;
            if (allunits findif {_x distance _hvt < 50 && side group _x == _side} != -1) then {_hvt setcaptive true} else {_hvt setcaptive false};
        };
        //[_loc] spawn fn_QRF;
    };
    if !(isMultiplayer) then
    {
        0 = [_list,_startPos] spawn
        {
            params ["_list","_startPos"];
            _aP = ((call BIS_fnc_listPlayers) select 0);
            waituntil {!isnil "lxRF_UAVcompleted" || speed _aP  > 0 };
            {[_x] joinSilent _aP} foreach [ap_1,ap_2,ap_3];

            //--- make running AI join players group when enter pickup
            off_a addEventHandler ["GetIn",
                {
                    params ["_vehicle", "_role", "_unit", "_turret"];
                    if (_unit != ap_0) then {[_unit] joinsilent (group ap_0);};
                    if (count (crew _vehicle) == 6) then {off_a removeEventHandler [_thisEvent, _thisEventHandler];};
                }
            ];

            {
                //--- player
                //if (_foreachindex == 0) then {_x setpos getpos _startPos};
                //--- passanger
                //if (_foreachindex == 1 || _foreachindex == 2) then {_x moveInCargo off_a;_x assignAsCargo off_a;[_x] orderGetIn true};
                //--- gunner
                //if (_foreachindex == 3) then {_x moveInGunner off_a;_x assignAsGunner off_a;[_x] orderGetIn true};
                //--- running soldier into car
                if (_foreachindex >= 4) then
                {
                    _x assignAsCargo off_a;[_x] allowGetIn true;[_x] orderGetIn true;_x assignAsCargo off_a;
                };
            } foreach _list;
        };
    };
};

fn_spawnWave =
{
    params ["_center"];
    _spawnPositions = [];
    private _groupCount = 2;
    //private _unitCount = _this select 4;
    private _groups = [];
    _mxEn = 10;
    if !(isMultiplayer) then {_mxEn = 7};
    private _unitsCount = (missionNamespace getvariable ["wave_units",2]) min _mxEn;

    for "_i" from 0 to _groupCount do
    {
        _pos = [getpos _center, 550, 600, 20, 0, 1, 0] call BIS_fnc_findSafePos;
        _spawnPositions pushBack _pos;
    };

    if (lxRF_Waves == 2 || lxRF_Waves == 4 ) then
    {
        if (count lxRF_LS_enCar == 0 && count LxRF_LS_enAPC == 0) exitwith {};
        _offpos = [getpos _center, 1000, 1200, 20, 0, 0.1, 0] call BIS_fnc_findSafePos;
        _veh = selectrandom lxRF_LS_enCar;

        if (lxRF_Waves == 4) then
        {
            if (count LxRF_LS_enAPC > 0) then
            {
                _veh = selectrandom LxRF_LS_enAPC;
            };
        };
        _offroad = [_offpos, 180, _veh, east] call BIS_fnc_spawnVehicle;
        _gunner = gunner (_offroad select 0);
        _driver = driver (_offroad select 0);
        [(_offroad select 2), group (((call BIS_fnc_listPlayers) select {alive _x}) select 0), 20, 150, { !(alive _gunner) }, 2] spawn BIS_fnc_stalk;
        (missionnamespace getvariable "Atatckers") append (_offroad select 1);

        _gunner addMPEventHandler
        [
            "MPkilled",
            {
                _this spawn
                {
                    //params ["_driver","_offroad"];
                    _offr = vehicle (_this select 0);
                    _driver = driver _offr;
                    _driver leavevehicle _offr;
                    [_driver] orderGetIn FALSE;
                    _driver assignAsGunner _offr;
                    [_driver] orderGetIn TRUE;
                    _offr setfuel 0.05 + (random 0.03);
                };
            }
        ];
        if (!isnil "lxRF_Reinf") then
        {
            if (count LxRF_LS_enAPC == 0) exitwith {};
            _tankpos = [getpos _center, 1000, 1200, 20, 0, 0.1, 0] call BIS_fnc_findSafePos;
            _tank = [_tankpos, 180, selectrandom LxRF_LS_enAPC, east] call BIS_fnc_spawnVehicle;
            [(_tank select 2), group (((allPlayers) select {alive _x}) select 0), 20, 150,nil, 2] spawn BIS_fnc_stalk;
            (missionnamespace getvariable "Atatckers") append (_tank select 1);
        };
    };

    // Spawn groups
    {
        private _pos = _x;
        private _group = createGroup east;

        for "_i" from 0 to _unitsCount do {
            _soldier = _group createUnit [selectrandom lxRF_LS_enUnits, _x, [], 0, "CAN_COLLIDE"];
            _soldier setskill lxRF_DefaultSkill;
            _soldier setskill ((_soldier skill "aimingAccuracy") + (lxRF_Waves)*0.05);
            _soldier allowFleeing 0;
            _soldier spawn fn_setUp;
            _soldier disableAI "AUTOCOMBAT";
            (missionnamespace getvariable "Atatckers") append [_soldier];
            sleep 0.65;
        };
        // remove WPs
        while {(count (waypoints _group)) > 0} do
        {
            deleteWaypoint ((waypoints _group) select 0);
        };
        private _wp = _group addWaypoint [getpos _center, 0];
        _wp setwaypointtype "SAD";
        private _wp2 = _group addWaypoint [getpos _center, 1];
        _wp2 setwaypointtype "CYCLE";
        [_group] spawn fn_rf_unstuck;
    } forEach _spawnPositions;
};
fn_rf_unstuck =
{
    params ["_grp"];

    _origPos = getpos leader _grp;
    sleep 30;
    if (getpos leader _grp distance _origPos < 40) exitwith
    {//--- group is stucked - unstuck them (get them closer)
        _newPos = [getpos leader _grp, 10, 50, 10, 0, 0.1, 0] call BIS_fnc_findSafePos;
        for "_i" from 0 to 100 do
        {
            if (count _newPos != 0 && _newpos distance (leader _grp) < 100) exitwith {};
            _newPos = [getpos leader _grp, 10, 50, 10, 0, 0.1, 0] call BIS_fnc_findSafePos;
        };

        {
            _x setpos _newpos;
            //_pos = _newpos getRelPos [2 + (_foreachindex),0];
            //_x setpos _pos;
        } foreach units _grp;
        //systemchat "usntuck group";
    };
};
fn_wakingup =
{
    if !(hasInterface) exitwith {};

    if (time > 5) then
    {
        _animations = selectRandom ["Acts_Flashes_Recovery_1","Acts_Flashes_Recovery_2","Acts_Getting_Up_Player"];
        [_this,_animations] remoteExec ["switchmove", 0, false];
   };
    _safeHouses = missionnamespace getvariable ["SafeHouses",[]];
    _this setpos getposatl selectrandom _safeHouses;

    _pp_DynBlur = ppEffectCreate ["dynamicBlur",100];
    _pp_DynBlur ppEffectAdjust [3];
    _pp_DynBlur ppEffectCommit 0;
    _pp_DynBlur ppEffectEnable true;

    _pp_colorC = ppEffectCreate ["ColorCorrections",1500];
    _pp_colorC ppEffectAdjust [1,1, 0, [0,0, 0, 0.0], [0.5, 0.5, 0.5,0],  [0.1, 0.9, 0.9, 0]];
    _pp_colorC ppEffectCommit 0;
    _pp_colorC ppEffectEnable true;

    sleep 1;
    _pp_DynBlur ppEffectAdjust [0];
    _pp_DynBlur ppEffectCommit 5;

    _pp_colorC ppEffectAdjust [1,1, 0, [0,0, 0, 0.0], [0.5, 0.5, 0.5,1],  [0.1, 0.9, 0.9, 0]];
    _pp_colorC ppEffectCommit 5;

    sleep 7;
    _pp_DynBlur ppEffectEnable false;
    _pp_colorC ppEffectEnable false;
    ppEffectDestroy [_pp_DynBlur, _pp_colorC];
};

fn_setUp =
{
    params ["_soldier"];

    _weap = selectrandom  lxRF_Rescue_WeaponPool;
    if !(_weap == currentweapon _soldier) then
    {
        removeallweapons _soldier;
        [_soldier,_weap,3 + (floor random 2) max 1] call BIS_fnc_addWeapon;
        sleep 0.5;
        if (primaryWeapon _soldier == "") then {[player,_weap,3 + (floor random 2) max 1] call BIS_fnc_addWeapon; };
    };

    _class = selectRandom ["NONE","NONE","NONE","NONE","AT","MINE","SNIPER","SNIPER"];

    if (_soldier == leader (group _soldier) && sunOrMoon == 0) then
    {
        _soldier addItem "NVGoggles";
        _soldier assignItem "NVGoggles";
    };

    switch (_class) do
    {
        case "AT":
        {
            if (secondaryweapon _soldier == "") then
            {
                if (backpack _soldier == "") then {_soldier addBackpack "B_Carryall_khk"};
                _ran = selectrandom [0,0,1,1,1];
                if (_ran == 0) then {[_soldier,"launch_rpg7_f",2] call BIS_fnc_addWeapon;} else {[_soldier,"launch_rpg32_f",2] call BIS_fnc_addWeapon;};
            };
        };
        case "MINE":
        {
            if (backpack _soldier == "") then {_soldier addBackpack "B_Carryall_khk"};
            //add mines
            _ran = selectrandom [0,0,1];
            if (_ran == 0) then
            {
                _ran2 = selectRandom [0,1];
                if (_ran2 == 0) then {_soldier addItemToBackpack "SatchelCharge_Remote_Mag"} else {_soldier addItemToBackpack "APERSMine_Range_Mag";_soldier addItemToBackpack "APERSMine_Range_Mag"};
            } else {_soldier addItemToBackpack "ClaymoreDirectionalMine_Remote_Mag"};
        };
        case "NONE":
        {
            _ranOptioc = selectrandom ["","optic_ACO_grn","optic_ACO_grn","optic_mrco"];
            _soldier addprimaryweaponitem _ranOptioc;
            _soldier addItem "FirstAidKit";
            _soldier addMagazine "HandGrenade";
        };
        case "SNIPER":
        {
            _ranOptic = selectrandom ["optic_mrco","optic_hamr","optic_dms","optic_holosight"];
            _soldier addprimaryweaponitem _ranOptic;
            _soldier addWeapon "Binocular";
            _soldier addItem "FirstAidKit";
            _soldier addMagazine "HandGrenade";
        };
    };
};
fn_locationDone =
{
    params ["_prefix"];
    profilenamespace setvariable [_prefix,true];
};

fn_countdown =
{
    params ["_time"];
    _etaQRF = [date, _time] call BIS_fnc_calculateDateTime;
    _TTT = _time;
    _hvt = (allunits select {_x getvariable ["HVT_Target",false]}) select 0;

    while {_time > 30} do
    {
        sleep 5;
        _time = _time - 5;

        [
            "rf_moveDedend",
            [
                format [localize "STR_LXRF_M_QRF_TaskDescription_Defend"], //_etaQRF select 3,_etaQRF select 4
                format [localize "STR_LXRF_M_QRF_TaskTitle_Defend",floor (_time/60)],
                nil
            ]
        ] call BIS_fnc_taskSetDescription;

        if (_time < _TTT/1.1 && isnil "lxRF_reminderB") then {lxRF_reminderB =TRUE;["40_HQ_QRF_Reminder_A"] remoteexec ["BIS_fnc_missionConversations",0];};
        if (_time < _TTT/2 && isnil "lxRF_reminderB") then {lxRF_reminderB =TRUE;["45_HQ_QRF_Reminder_B"] remoteexec ["BIS_fnc_missionConversations",0];};
        if (_time < _TTT/4 && isnil "lxRF_reminderC") then {lxRF_reminderC =TRUE;["50_HQ_QRF_Reminder_C"] remoteexec ["BIS_fnc_missionConversations",0];};
        if (_time < 300 && isnil "lxRF_Remnider5") then {lxRF_Remnider5 = TRUE;["55_HQ_QRF_Reminder_D"] remoteexec ["BIS_fnc_missionConversations",0];};

    };
    // spawn reinforcements
    //systemchat "reinf";     //TODO: Remove
    lxRF_Reinf = TRUE;
    publicVariable "lxRF_Reinf";

    ["60_HQ_QRF_Reminder_Close"] remoteexec ["BIS_fnc_missionConversations",0];
    [west, "rf_moveSurvive", [localize "STR_LXRF_M_QRF_TaskDescription_Repel",localize "STR_LXRF_M_QRF_TaskTitle_Repel", NIL], NIL ,"created", 2, true,"Attack",FALSE] call BIS_fnc_taskCreate;

    [_hvt] spawn fn_QRF;

};

fn_QRF =
{
    params ["_loc"];

    //systemChat "qrf script executed";   //TODO: Remove
    if (count lxRF_LS_Heli > 0) then
    {
        //_helipos = [getpos _loc, 2000, 2500, 1, 1, 1, 0] call BIS_fnc_findSafePos;
        for "_i" from 0 to 1 do
        {
            //_type = selectrandom lxRF_LS_Heli;
            //if (_i == 1) then {type = "B_Heli_Attack_01_dynamicLoadout_F"};
            //_helipos2 = [_helipos, 100 + (50*_i), 300 + (25*_i), 1, 1, 1, 0] call BIS_fnc_findSafePos;
            _newpos = _loc getRelPos [2000 + (300*_i), 0];

            _helo = createVehicle [ lxRF_LS_Heli select _i,_newpos, [], 0, "FLY" ];
            createVehicleCrew _helo;
            _lead = leader  _helo;
            _wp = (group _lead) addWaypoint [getpos _loc,50];
            _wp setWaypointType "SAD";
        };
    };

    if (count lxRF_LS_APC > 0) then
    {
        _apcpos = [getpos _loc, 1000, 1100, 6, 0, 1, 0] call BIS_fnc_findSafePos;
        for "_i" from 1 to 2 do
        {
            //_apcpos = [getpos _loc, 1000, 1100, 6, 0, 1, 0] call BIS_fnc_findSafePos;
            _apcpos2 = [_apcpos, 10, 50, 8, 0, 1, 0] call BIS_fnc_findSafePos;
            _apc = createVehicle [ selectrandom lxRF_LS_APC,_apcpos2, [], 0, "NONE" ];
            createVehiclecrew _apc;

            _lead = leader _apc;
            (group _lead) addWaypoint [getpos _loc,20];
        };
    };
};

fn_missionIntro =
{
    "colorCorrections" ppEffectAdjust[ 0, 0, 0, [0, 0, 0, 0],[1.8, 1.8, 0.3, 0.7],[0.2, 0.59, 0.11, 0]];
    "colorCorrections" ppEffectEnable TRUE;
    "colorCorrections" ppEffectCommit 0;

    titleCut ["","BLACK in", 10e10];

    0 fadeSound 0;
    0 fademusic 0;
    if (isMultiplayer) then {0 fademusic 0.5};
    sleep 2;
    titleCut ["","black In",5];
    2 fadesound 0.5;
    [] spawn fn_VotingMenu;

    [["music_epic_full_RF"],0.6,0] remoteexec ["fn_MusicFade",0]; //AmbientTrack02_RF // //AmbientTrack02c_RF
};

fn_MusicFade =
{
    params ["_music","_fade","_sleep"];

    //--- store music array
    missionNamespace setvariable ["CurMusic",_music];
    if (count _music == 0) exitwith {};
    _music = selectrandom _music;
    //if (count _music)
    (_sleep - 1) fademusic 0;
    sleep _sleep;
    PlayMusic "";
    sleep 0.5;
    _sleep fadeMusic _fade;
    PlayMusic _music;
    _ehID = addMusicEventHandler ["MusicStop", {PlayMusic (selectrandom (missionNamespace getVariable "CurMusic"))}];
};

fn_VotingMenu =
{
    if !(hasInterface) exitwith {};
    if (didJIP) exitWith {};

    player enablesimulation false;

    cutrsc ["RscInterlacing","plain"];

    showhud [false,false,false,false,false,false,false,false];
    cutrsc ["RscStatic","plain"];

    //disableSerialization;

    _display = findDisplay 46 createDisplay "RscDisplayEmpty";

    _title = _display ctrlCreate ["RscStructuredText", 00];
    _confirm = _display ctrlCreate ["RscStructuredText", 01];
    _exit = _display ctrlCreate ["RscStructuredText", 11];
    cutrsc ["RscInterlacing","plain"];
    _title ctrlSetPosition [0.216406 * safezoneW + safezoneX,0.136986 * safezoneH + safezoneY,0.567187 * safezoneW,0.0990039 * safezoneH];
    _confirm ctrlSetPosition [0.288594 * safezoneW + safezoneX,0.852014 * safezoneH + safezoneY,0.417656 * safezoneW,0.0550022 * safezoneH];
    _title ctrlSetStructuredText parseText format
    ["<t color='#FFFFFF' font = 'PuristaMedium' size = '1.2' align = 'CENTER' shadow = '2'>%1</t>",localize "STR_LXRF_M_QRF_VM_SelectLocation_Base"];//TEST! #FFA500
    _confirm ctrlSetStructuredText parseText format
    ["<t color='#FFA500' font = 'PuristaMedium' size = '1' align = 'CENTER' shadow = '2'>%1</t>",localize "STR_LXRF_M_QRF_VM_SpaceConfirm"];//TEST! #FFA500
    _confirm ctrlsetfade 1;
    _exit ctrlSetPosition [0.857355 * safezoneW + safezoneX,0.892 * safezoneH + safezoneY,0.12398 * safezoneW,0.07 * safezoneH];
    _exit ctrlSetStructuredText parseText format ["<t color='#FFFFFF' font = 'PuristaMedium' size = '1.5' align = 'CENTER' shadow = '2'>%1</t>",localize "STR_LXRF_M_QRF_VM_Esc"];
    {_x ctrlCommit 0} foreach [_title,_exit,_confirm];

    #define HUD_POS_Y                0.247 * safezoneH + safezoneY
    #define HUD_WIDTH                0.180 * safezoneW
    #define HUD_HEIGHT               0.517 * safezoneH
    #define HUD_TEXT_HEIGHT          0.698 * safezoneH + safezoneY
    #define HUD_MEZISIRKA            0.016 * safezoneW
    #define ORIGINX                  ((safezoneW) - ((HUD_MEZISIRKA)*(count lxRF_Locs -1)) - (count lxRF_Locs)*(HUD_WIDTH))/2

    _menuArray = [];

    _locName = displayNull;
    _locText = displaynull;

    for "_i" from 0 to ((count lxRF_Locs)-1) do
    {
        (lxRF_Locs select _i) setvariable ["Voters",[],true];
        _locBck = _display ctrlCreate ["RscPicture", (01+_i)];

        _locName = _display ctrlCreate ["RscStructuredText", (02+_i)];
        _locInteractiveIcon = _display ctrlCreate ["RscStructuredText", (03+_i)];
        _locInteractiveIcon ctrlSetStructuredText parseText format ["<a size='1' align = 'CENTER' ><img image='a3\Ui_f\data\GUI\RscCommon\RscCheckBox\CheckBox_unchecked_ca.paa'/></a>"];
        _locInteractiveIcon ctrlSetTooltip (localize "STR_LXRF_M_QRF_VM_Tooltip");

        uiNamespace setVariable [format ["ctrlbck_%1",_locInteractiveIcon],_locBck];
        uiNamespace setvariable [format ["location_%1",_locInteractiveIcon],(lxRF_Locs select _i)];

        _menuArray append [_locBck,_locName,_locInteractiveIcon];

        //--- set picture
        _prefix = (lxRF_Locs select _i) getvariable ["prefix","placeholder"];
        _locBck ctrlSetText format ["lxRF\missions_rf\data\img\QRF\%1_bw.jpg",_prefix];
        _locBck setvariable ["DefaultPic",format ["lxRF\missions_rf\data\img\QRF\%1_bw.jpg",_prefix]];
        _locBck ctrlSetPosition [safeZoneX + (ORIGINX + (_i * (HUD_WIDTH+HUD_MEZISIRKA))),safezoneY + (safezoneH - HUD_HEIGHT)/2,HUD_WIDTH,HUD_HEIGHT];

        _locInteractiveIcon ctrlSetPosition [safeZoneX + (ORIGINX + (_i * (HUD_WIDTH+HUD_MEZISIRKA))),safezoneY + (safezoneH - HUD_HEIGHT)/2,HUD_WIDTH,HUD_HEIGHT];
        //_locInteractiveIcon ctrlCommit 0;

        //--- set name
        _locText = (lxRF_Locs select _i) getvariable ["LocName","UNKNOWN"];
        _locName ctrlSetPosition [safeZoneX + (ORIGINX + (_i * (HUD_WIDTH+HUD_MEZISIRKA))),HUD_TEXT_HEIGHT,HUD_WIDTH,HUD_HEIGHT];

        _locInteractiveIcon ctrlAddEventHandler
        ["MouseButtonClick",
            {
                if (player getVariable ["VoteConfirmed",false]) exitwith {};
                _loc = (uiNamespace getvariable (format ["location_%1",_this#0]));
                _prefix = _loc getvariable ["Prefix","placeholder"];
                //_bcks = uiNamespace getvariable ["backgrounds",_bcksArray];

                //systemchat "player changed his mind";
                if (player getVariable ["MyVote",objnull] != _loc) then
                {
                    //systemchat "through";
                    //player setVariable ["VoteConfirmed",false,true];
                    _previousVote = player getVariable ["MyVote",objNUll];
                    if !(_previousVote isEqualTo objnull) then
                    { //--remove obsolete vote
                        _previousVote setvariable ["Votes",(_previousVote getvariable ["Votes",0]) - 1,true];
                        uiNamespace getVariable (format ["ctrlbck_%1",(player getvariable ["VoteCtrl",controlNull])]) ctrlSetText format ["lxRF\missions_rf\data\img\QRF\%1_bw.jpg",_previousVote getvariable ["Prefix","placeholder"]];
                        (player getvariable ["VoteCtrl",controlNull]) ctrlSetStructuredText parseText format ["<a size='1' color='#FFFFFF' align = 'CENTER' ><img image='a3\Ui_f\data\GUI\RscCommon\RscCheckBox\CheckBox_unchecked_ca.paa'/></a>"];
                    };
                    player setvariable ["MyVote",_loc,true];
                    player setVariable ["VoteCtrl",_this#0];

                    uiNamespace getVariable (format ["ctrlbck_%1",_this#0]) ctrlSetText format ["lxRF\missions_rf\data\img\QRF\%1_selected.jpg",_prefix];
                    _this#0 ctrlSetStructuredText parseText format ["<a size='1' color='#FFFFFF' align = 'CENTER' ><img image='a3\Ui_f\data\GUI\RscCommon\RscCheckBox\CheckBox_checked_ca.paa'/></a>"]; //FFA500

                    _loc setvariable ["Votes",(_loc getVariable ["Votes",0]) + 1,true];
                    if (isMultiplayer) then
                    {
                        [format [localize "STR_LXRF_M_QRF_VM_VoteSystemChat",toupper (name player),(uiNamespace getvariable (format ["location_%1",_this#0])) getvariable ["LocName","UNKNOWN"]]] remoteexec ["systemchat",0];
                        //systemchat str format ["%1 WOULD LIKE TO PLAY %2",name player,(uiNamespace getvariable (format ["location_%1",_this#0])) getvariable ["LocName","UNKNOWN"]]
                    };
                    playsound "additemOK";
                };
            }
        ];

        // Space to confirm
        _display displayAddEventHandler ["KEYDOWN", {
            if (_this select 1 == 57 and !isNull (player getVariable ["MyVote",objnull])) then {
                player setVariable ["VoteConfirmed",true,true];playsound "TacticalPing2";
            }
        }];

        private _spawn = [_locName,_locText,_i,_confirm] spawn
        {
            params ["_locName","_locText","_i","_confirm"];
            while {isnil "Voting_Done"} do
            {
                if (player getVariable ["MyVote",objnull] isEqualTo objNull) then
                {
                    _confirm ctrlsetfade 1;
                }
                else
                {
                    _confirm ctrlsetfade 0;
                };

                if (player getVariable ["VoteConfirmed",false]) then
                {
                    _confirm ctrlSetStructuredText parseText format ["<t color='#FFA500' font = 'PuristaMedium' size = '1' align = 'CENTER' shadow = '2'>%1 %2</t>",(player getVariable "MyVote") getvariable ["LocName",""],localize "STR_LXRF_M_QRF_VM_Confirmed"];
                }
                else
                {
                    _confirm ctrlSetStructuredText parseText format ["<t color='#FFA500' font = 'PuristaMedium' size = '1' align = 'CENTER' shadow = '2'>%1</t>",localize "STR_LXRF_M_QRF_VM_SpaceConfirm"];
                };
                sleep 0.1;
                _locName ctrlSetStructuredText parseText format ["<t color='#FFFFFF' font = 'PuristaMedium' size = '1' align = 'CENTER' shadow = '1'>  %1 (%2)</t>",_locText,(lxRF_Locs select _i) getvariable ["Votes",0]];
                _locName ctrlCommit 0;
                _confirm ctrlCommit 0;
            };
        };
    };
    //cutrsc ["RscMissionEnd","plain"];
    //cutrsc ["RscNoise","black"];
    //cutrsc ["RscInterlacing","plain"];
    //cutrsc ["RscStatic","plain"];

    _smoke_texture_1 = _display ctrlCreate ["RscPicture", 369];
    _smoke_texture_1b = _display ctrlCreate ["RscPicture", 368];

    _smoke_texture_2 = _display ctrlCreate ["RscPicture", 367];
    _smoke_texture_3 = _display ctrlCreate ["RscPicture", 366];

    _smoke_texture_1 ctrlSetPosition [-0.25 * safezoneW + safezoneX,0.5 * safezoneH + safezoneY, safezoneW,safezoneH];
    _smoke_texture_1b ctrlSetPosition [0.314375 * safezoneW + safezoneX,0.4 * safezoneH + safezoneY,safezoneW,safezoneH];

    _smoke_texture_2 ctrlSetPosition [ -0.60 ,0.5 * safezoneH + safezoneY, safezoneW,safezoneH];
    _smoke_texture_3 ctrlSetPosition [-0.5 ,0.4 * safezoneH + safezoneY,safezoneW,safezoneH];

    _smoke_texture_1 ctrlSetText "lxRF\missions_rf\data\img\QRF\smoke_b.paa";
    _smoke_texture_1b ctrlSetText "lxRF\missions_rf\data\img\QRF\smoke_c.paa";
    _smoke_texture_2 ctrlSetText "lxRF\missions_rf\data\img\QRF\smoke_b.paa";
    _smoke_texture_3 ctrlSetText "lxRF\missions_rf\data\img\QRF\smoke_c.paa";

    _smoke_texture_1 ctrlSetTextColor [1, 1, 1, 0.25];
    _smoke_texture_1b ctrlSetTextColor [0.5, 0.5, 0.5, 0.35];
    _smoke_texture_2 ctrlSetTextColor [0.5, 0.5, 0.5, 0.25];
    _smoke_texture_3 ctrlSetTextColor [0.2, 0.2, 0.2, 0.35];

    {_x ctrlCommit 0} foreach [_smoke_texture_1,_smoke_texture_1b,_smoke_texture_2,_smoke_texture_3]; //_smoke_texture_2

    [_smoke_texture_1,_smoke_texture_1b,_smoke_texture_2,_smoke_texture_3] spawn //, ,_smoke_texture_2
    {
        _this select 0 ctrlSetPosition [0.634062 * safezoneW + safezoneX,0.24 * safezoneH + safezoneY,safezoneW*0.60,0.6 * safezoneH];
        _this select 1 ctrlSetPosition [-0.25 * safezoneW + safezoneX,0.34 * safezoneH + safezoneY, safezoneW*0.60,0.7 * safezoneH];
        _this select 2 ctrlSetPosition [-0.25 * safezoneW + safezoneX,0.34 * safezoneH + safezoneY, safezoneW*0.60,0.7 * safezoneH];
        _this select 3 ctrlSetPosition [0.634062 * safezoneW + safezoneX,0.24 * safezoneH + safezoneY,safezoneW*0.60,0.6 * safezoneH];

         {
            _x ctrlsetfade 0;
            _x ctrlCommit 120;
         } foreach _this;
         sleep 120;

        {_x ctrlsetfade 1;_x ctrlCommit 2} foreach _this;
    };

    {_x ctrlCommit 0} foreach _menuArray;
    if (isMultiplayer) then
    {
        _timer = 60;
        while {isnil "Voting_Done"} do
        {
            _timer = _timer - 1;
            sleep 1;
            _title ctrlSetStructuredText parseText format
            ["<t color='#FFFFFF' font = 'PuristaMedium' size = '1.2' align = 'CENTER' shadow = '2'>%1</t>",format [localize "STR_LXRF_M_QRF_VM_SelectLocation_Timer",_timer]];
            _title ctrlCommit 0;
        };
    } else {
        _title ctrlSetStructuredText parseText format ["<t color='#FFFFFF' font = 'PuristaMedium' size = '1.2' align = 'CENTER' shadow = '2'>%1</t>",localize "STR_LXRF_M_QRF_VM_SelectLocation"];
        _title ctrlCommit 0;
    };

    0 = [_display] spawn
    {
        params ["_display"];
        while {!(isNull _display)} do
        {

        };
        _display closeDisplay 1;
    };

    waitUntil { !isnil "Voting_Done" || (!ismultiplayer && isNull _display)}; // || (isMultiplayer && isNull _display)
    if (ismultiplayer && isnil "Voting_Done") exitwith {systemchat "sss"};
    if (!isMultiplayer && isnull _display) then {VS_Skipped_ESC = TRUE};
    player enablesimulation true;

    {_x ctrlsetfade 1;_x ctrlCommit 1} foreach _menuArray;
    {_x ctrlsetfade 1;_x ctrlCommit 1} foreach [_title,_exit,_confirm];
    sleep 1;
    cutrsc ["RscStatic","plain"];
    //clearRadio;
    _display closeDisplay 1;
    {ctrlDelete _x} foreach _menuArray;
    {ctrlDelete _x} foreach [_title,_exit,_confirm];
    Sleep 2;
    "colorCorrections" ppEffectEnable FALSE;
    titleCut ["","black In",5];
    showhud [true,true,true,true,true,true,true,true];
    5 fadeSound 1;
};
    //UI\GUI\RscCommon\RscBackgroundGUI\gradient_left_gs
    //UI\GUI\RscCommon\RscCheckBox\CheckBox_checked_ca
    //UI\GUI\RscCommon\RscCheckBox\CheckBox_unchecked_ca
    //ctrlParent(_this select 0) closeDisplay 1;
    // hint str (ctrlParent(_this select 0));
    //uiNamespace getVariable (format ["ctrlbck_%1",(player getvariable ["VoteCtrl",controlNull])]) ctrlSetTextColor [0, 0, 0, 0.5];