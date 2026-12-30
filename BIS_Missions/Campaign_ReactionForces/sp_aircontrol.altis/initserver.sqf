lxRF_FriendlySide = west;
lxRF_enSide = Independent;

0 fadesound 0;
enableSentences false;
_sideParam = "lxRF_EnFaction" call BIS_fnc_getParamValue;
switch (_sideParam) do
{
    case 0:
    {
        lxRF_enSide = Independent;
    };
    case 1:
    {
        lxRF_enSide = east;
    };
};

lxRF_bases = [loc_Abdera,loc_Galati,loc_koroni,loc_Oreo,loc_Frini,loc_Kore,loc_Ifestonia,loc_Orino,loc_Syrta,loc_Lakka,loc_Agios,loc_Gravia,loc_kavala,loc_Poliakko,loc_Panochori,loc_zaros,loc_Telos,loc_Charkia,loc_Rodopoli,loc_Pyrgos,loc_Dorida,loc_Paros,loc_MilBase,loc_MilHill,loc_Sofia,loc_Molos,loc_Chalkeia,loc_Panagia,loc_Selekano];

lxRF_AAareas = [AA_Area_1,AA_Area_2,AA_Area_3,AA_Area_4,AA_Area_5,AA_Area_6];
lxRF_PickUpPoints = [];//lxRF_regroup_0
lxRF_RegroupPoints =  [lxRF_regroup_0,lxRF_regroup_1];
lxRF_Hospitals = [lxRF_Hospital_1];
lxRF_SupplyPoints = [lxRF_SupplyPoint_0,lxRF_SupplyPoint_2];
lxRF_SupplyDrops = [lxRF_SupplyPoint_0];
lxRF_MedicPoints = [lxRF_SupplyPoint_2];
lxRF_FOBs = [lxRF_FOB,lxRF_Carrier];
lxRF_ArtilleryBases = [];

lxrf_BL_Areas = [BL_Pyrgos,BL_Zaros,BL_Panochori];

//--- define blacklist array (untis that cant be deleted)
lxRF_BL_Arr = [lxRF_VLS];

lxRF_CarPrice = 15;
lxRF_APCPrice = 50;
lxRF_TankPrice = 80;
if (isMultiplayer) then
{
    lxRF_CarPrice = 15;
    lxRF_APCPrice = 60;
    lxRF_TankPrice = 100;
};

lxrf_supLowPrice = 50;
lxrf_supHighPrice = 400;

lxRF_FT_Arr = [];
lxRF_FT_Cost = 100;
lxRF_armoryWeap = ["SMG_01_Holo_F"];
//--- stores actual object of current supplies into array so nightmare can slingload them
lxRF_curSup = [];

publicVariable "lxRF_FT_Arr";
PublicVariable "lxRF_FriendlySide";
publicVariable "lxRF_FOBs";
publicVariable "lxRF_bases";
PublicVariable "lxRF_PickUpPoints";
publicVariable "lxRF_RegroupPoints";
publicVariable "lxRF_SupplyPoints";
PublicVariable "lxRF_Hospitals";
PublicVariable "lxRF_MedicPoints";
PublicVariable "lxRF_SupplyDrops";
PublicVariable "lxRF_armoryWeap";
PublicVariable "lxRF_FT_Cost";
PublicVariable "lxrf_supLowPrice";
PublicVariable "lxrf_supHighPrice";

lxRF_startPosts = (getMissionLayerEntities "FOB_StartPos") select 0;
lxRF_AmbBatAreas = (getMissionLayerEntities "lxrf_AmbientBattles") select 0;//(synchronizedObjects AllAmbBattles);
// "SLAMDirectionalMine","APERSMine","APERSBoundingMine","ATMine"
lxRF_AC_WeaponPool = [];
lxRF_W_tier0 = [];
lxRF_W_tier1 = [];
lxRF_W_tier2 = [];
lxRF_W_tier3 = [];
lxRF_W_tier4 = [];
lxRF_W_tierRest = [];
lxRF_I_tier0 = ["ItemGPS"];
lxRF_I_tier1 = ["TIGoggles_RF"];
lxRF_I_tier2 = ["RangeFinder","NVGogglesB_blk_F"];
lxRF_I_tier3 = ["LaserDesignator","B_UAVterminal"];
lxRF_I_tier4 = [];
lxRF_I_tierRest = [];

if !(isMultiplayer) then
{ // Single Player - so only Pilot worthy weapons
    lxRF_W_tier0 = ["hgun_Glock19_RF","SMG_01_Holo_F","SMG_02_F","hgun_pistol_heavy_01_f","hgun_acpc2_f","SMG_03_Black"];
    lxRF_W_tier1 = ["hgun_pistol_heavy_02_f","hgun_p07_blk_f","SMG_05_F","arifle_mxc_black_f","arifle_aks_f","hgun_pdw2000_F"];
    lxRF_W_tier2 = ["hgun_rook40_f","hgun_Glock19_auto_RF","arifle_akm_f","srifle_ebr_F","arifle_spar_01_blk_f"];
    lxRF_W_tier3 = ["hgun_DEagle_RF","arifle_ak12u_f","srifle_dmr_03_f"];
    lxRF_W_tier4 = ["hgun_DEagle_gold_RF","arifle_katiba_C_f","arifle_ash12_LR_blk_RF"];
    lxRF_W_tierRest = ["arifle_ash12_LR_blk_RF"];
}
else
{ // MP - includes waepon even for infantry gameplay
    lxRF_W_tier0 = ["hgun_Glock19_RF","srifle_h6_oli_rf","srifle_h6_blk_rf","SMG_03_black","arifle_MX_SW_Black_F","SMG_01_Holo_F","SMG_02_F","LMG_MK200_F","arifle_Mk20_plain_F","arifle_TRG20_F"];
    lxRF_W_tier1 = ["hgun_Glock19_auto_RF","hgun_p07_blk_f","arifle_aks_f","arifle_mxc_black_f","hgun_pdw2000_F","srifle_dmr_06_olive_f","arifle_spar_01_blk_f","arifle_TRG21_F"];
    lxRF_W_tier2 = ["hgun_pistol_heavy_02_f","hgun_rook40_f","arifle_akm_f","srifle_ebr_F","launch_nlaw_f","srifle_dmr_03_f","lmg_03_f","arifle_spar_02_blk_f","arifle_TRG21_GL_F","arifle_Mk20_GL_plain_F"];
    lxRF_W_tier3 = ["hgun_DEagle_RF","LMG_Zadir_f","launch_b_titan_short_f","arifle_ak12_f","arifle_spar_01_gl_blk_f","arifle_spar_03_blk_f","arifle_rpk12_f"];
    lxRF_W_tier4 = ["hgun_DEagle_gold_RF","arifle_ash12_LR_blk_RF","arifle_ak12u_f","srifle_lrr_f","launch_b_titan_f","mmg_02_sand_f","srifle_dmr_02_f","arifle_ak12_gl_f"];
    lxRF_W_tierRest = ["arifle_ash12_LR_blk_RF","srifle_LRR_F"];
};

if (isClass (configfile >> "CfgPatches" >> "data_f_lxWS")) then
{
    lxRF_W_tier0 append ["arifle_Velko_lxWS"];
    lxRF_W_tier1 append ["arifle_VelkoR5_snake_lxWS","arifle_Galat_lxWS"];
    lxRF_W_tier2 append ["arifle_SLR_lxWS","srifle_EBR_snake_Hamr_Bipod_lxWS","arifle_VelkoR5_GL_lxWS"];
    lxRF_W_tier3 append ["arifle_SLR_V_lxWS","arifle_SLR_GL_lxWS","LMG_S77_Compact_lxWS"];
    lxRF_W_tier4 append ["arifle_SLR_V_GL_lxWS","arifle_XMS_Base_Sand_lxWS","arifle_XMS_Shot_lxWS"];
    lxRF_W_tierRest append ["glaunch_GLX_lxWS","LMG_S77_Compact_Snakeskin_Holosight_Pointer_lxWS"];
};

if !(isMultiplayer) then
{   //--- delete all playable AIs in SP and create copilot for player

    {deletevehicle _x} foreach (switchableUnits - [player]);
    deletevehicle lxRF_heli_B;
    _pos = getpos lxRF_heli_A;
    _dir = getdir lxRF_heli_A;
    deleteVehicle lxRF_heli_A;
    sleep 1;
    _SP_Helo = createVehicle ["B_Heli_EC_02_RF",_pos, [], 0, "NONE"];
    _SP_Helo setdir _dir;
    //--- REPOSITION TO LIBERTY BOAT
    _SP_Helo setposasl getposasl sp_heliStart;
    _SP_Helo setdir getdir sp_heliStart;
    _copilot = (group player) createUnit ["B_helipilot_F", getpos player, [], 0, "FORM"];
    _copilot assignasgunner _SP_Helo;
    _copilot moveInGunner  _SP_Helo;
    _copilot setskill ["spotDistance",1];
    _copilot setskill 1;
    [_copilot] orderGetIn true;
    [_copilot] joinSilent player;

    player setposasl getposasl SP_START;
    player setdir getdir SP_START;
};

//--- DEFINE 3D HINTS (EMPTY ARRAY - WILL BE FILLED IN fn_servicesCheck);
missionNamespace setVariable ["RF_3DHints",[],true];

//--- spawn FALCON and REAPER-2
["B_Heli_EC_02_RF",getpos LxRF_Reaper2_H, getdir LxRF_Reaper2_H,"Reaper2"] execfsm "HeloSupport.fsm";
//["B_T_UAV_03_dynamicLoadout_F",[9193.4,21622.5,0], 165.646,"lxRF_Falcon"] execfsm "HeloSupport.fsm";

fn_ACSaveLoad = compile preprocessFileLineNumbers "fn_ACSaveLoad.sqf";
fn_ACLoadScreen = compile preprocessFileLineNumbers "fn_ACLoadScreen.sqf";

// loading screen
private _failsafeEHDisconnect = -1 ;
private _failsafeEHConnect = -1 ;
if (
    !("[ OFFICIAL ] Arma 3 RF" in serverName) and             // check if it is an official server
    ["lxRF_EnableSave",0] call BIS_fnc_getParamValue == 1     // or save is enabled
) then {
    // todo: is this the correct format to name an official server? please verify
    if ((isMultiplayer and isServer) and !didJIP) then {
        private _target = call {
            private _return = objNull ;
            if (isServer and hasInterface) exitWith {player} ;
            {
                if (admin (owner _x) != 0) exitWith {_return = _x} ;
            } forEach call BIS_fnc_listPlayers ;
            if !(isNull _return) exitWith {_return} ;

            (call BIS_fnc_listPlayers)#0
        } ;

        // failsafe system so will start a game upon the loader's crash
        _failsafeEHDisconnect = addMissionEventHandler ["HandleDisconnect",{
            params ["_unit"] ;
            _thisArgs params ["_loaderPlayer"] ;

            if (_unit == _loaderPlayer) then {  // did the player who has the responsibility disconnected somehow?
                lxRF_loadEnded = 1 ;    // do the failsafe!
                publicVariable "lxRF_loadEnded" ;

                removeMissionEventHandler ["HandleDisconnect",_thisEventHandler] ;  // remove EH because it ended its job already
            } ;
        },[_target]] ;

        // failsafe upon JIP
        _failsafeEHConnect = addMissionEventHandler ["OnUserClientStateChanged",{
            params ["_networkId","_clientStateNumber"] ;
            _thisArgs params ["_loaderPlayer"] ;

            if (_clientStateNumber >= 10) then {
                [(getUserInfo _networkID)#1,{
                    [[lxRF_timeout - diag_tickTime,player],{
                        // todo: probably just don't run this part of the code if it isn't JIP
                        if !(didJIP) exitWith {} ;  // don't run if the client was there in the first moment
                        params ["_timeOut","_player"] ;
                        waitUntil {!isNull (call BIS_fnc_displayMission)} ;
                        lxRF_timeout = _timeOut + diag_tickTime ;
                        _player spawn fn_ACLoadScreen; // start please wait screen, since they cannot be a loader objNull should do
                    }] remoteExecCall ["spawn",_this] ;
                }] remoteExecCall ["call",_loaderPlayer] ; // send loader player's timeout progress to the joined player to sync the timer
            } ;
        },[_target]] ;

        // in case not everybody has ended function load, do this solution instead
        [_target,fn_ACLoadScreen] remoteExec ["spawn"] ;
    } else {
        lxRF_loadEnded = 1 ;
        publicVariable "lxRF_loadEnded" ;
    } ;
} else {
    // if is an official server just skip loading screen and proceed to new game anyways
    lxRF_loadEnded = 1 ;
    publicVariable "lxRF_loadEnded" ;
} ;

waitUntil {!isNil "lxRF_loadEnded"} ;

removeMissionEventHandler ["HandleDisconnect",_failsafeEHDisconnect] ;  // deinitialize failsafe system
removeMissionEventHandler ["OnUserClientStateChanged",_failsafeEHConnect] ;  // deinitialize failsafe system
"init" call fn_ACSaveLoad;

if !(isMultiplayer) then
{
    {_x setvariable ["lxRF_Hostile",false]} foreach [loc_Abdera,loc_Galati,loc_Oreo];

    //-- set random values to Bases (if not defined in load)
    {
        _base = _x;
        _base setVariable ["Morale",50 + selectrandom [-5,-2,0,1,2,3,4],true];
        _base setvariable ["garrison",30 + selectrandom [-5,-2,0,1,2,3,4],true];
        _base setvariable ["wounded",5 + selectrandom [-5,-3,-2,-1],true];
        _base setvariable ["supplies",40 + selectrandom [-10,-5,0,5,10],true];
        _base setVariable ["MedicSup",20 + selectrandom [-15,-10,-5,0,5,10,15],true];
        _arti = ((synchronizedObjects _base) select {_x getvariable ["Artillery",false]});
        if (count _arti > 0 ) then
        {
            _arti#0 setvariable ["ammo",25 + selectrandom [-5,0,5,7,9,12,15],true];
            [_arti#0] execFSM "Artillery.fsm";
        };
    } foreach lxRF_bases;
} else {
    if (lxRF_loadEnded == 1) then
    {
        lxRF_StartTime = date;
        lxRF_StartTime set [3,10];
        lxRF_StartTime set [4,0];
        lxRF_curday = 0;
        PublicVariable "lxRF_StartTime";

        //--- set 3 default bases
        _initialfrBases = [loc_Abdera,loc_Galati,loc_Oreo];
        {_x setvariable ["lxRF_Hostile",false,true]} foreach _initialfrBases;
        //--- get % param of additional starting bases
        _additionalPercentageOfBases = "lxRF_StartGameParam" call BIS_fnc_getParamValue;
        if (_additionalPercentageOfBases > 0) then
        {
            //--- how many bases left
            _remainingBaseCount = (count lxRF_bases) - (count _initialfrBases);
            //--- how many bases needs to be added to initial pool
            _countOfAddBases = floor (_remainingBaseCount*(_additionalPercentageOfBases/100));

            //--- change closet enemy bases to friendly
            for "_i" from 0 to _countOfAddBases do
            {
                {
                   _base = _x;
                   //--- check which enemy bases are connected
                   _enBases = (synchronizedObjects _base) select {_x getvariable ["lxRF_Hostile",true] && (_x in lxRF_bases)};
                   if (count _enBases > 0) exitwith
                   {
                        _enbase = selectRandom _enBases;
                        _enbase setvariable ["lxRF_Hostile",false,true];
                        _initialfrBases append [_enbase];
                       // [_enbase] spawn fn_servicesCheck;
                   };
                } foreach (lxrf_bases select {!(_x getvariable ["lxRF_hostile",true])});
            };
        };

        lxRF_CoW = 0;   //--- Causualities of War count (summary shown in daily report)
        lxRF_DeadFr = 0;
        lxRF_DeadC = 0;

        //-- set random values to Bases (if not defined in load)
        {
            _base = _x;
            _base setVariable ["Morale",50 + selectrandom [-5,-2,0,1,2,3,4],true];
            _base setvariable ["garrison",30 + selectrandom [-5,-2,0,1,2,3,4],true];
            _base setvariable ["wounded",5 + selectrandom [-5,-3,-2,-1],true];
            _base setvariable ["supplies",40 + selectrandom [-10,-5,0,5,10],true];
            _base setVariable ["MedicSup",20 + selectrandom [-15,-10,-5,0,5,10,15],true];
            _arti = ((synchronizedObjects _base) select {_x getvariable ["Artillery",false]});
            if (count _arti > 0 ) then
            {
                (_arti select 0) setvariable ["ammo",25 + selectrandom [-5,0,5,7,9,-10],true];
                [_arti select 0] execFSM "Artillery.fsm";
            };
        } foreach lxRF_bases;
    } else {
        //--- players loaded save
        //--- load vehicles
        _arrayOfVehcs = missionNamespace getVariable ["lxRF_Vehs",[]];
        _Fobs = missionNamespace getvariable ["lxRF_Fobs",[lxRF_FOB]];
        if (count _arrayOfVehcs > 0) then
        {
            for "_i" from 0 to ((count _arrayOfVehcs) - 1) do
            {
                _selFob = selectrandom _Fobs;

                _veh = _arrayOfVehcs select _i;
                [_veh,(getpos _selFob),objnull,0] call fn_ReqVeh;
            };
        };
        //--- load artilery
        {
            _base = _x;
            _arti = ((synchronizedObjects _base) select {_x getvariable ["Artillery",false]});
            if (count _arti > 0 ) then
            {
                (_arti select 0) setvariable ["ammo",25 + selectrandom [-5,0,5,7,9,10],true];
                [_arti select 0] execFSM "Artillery.fsm";
            };
        } foreach lxRF_bases;
        //--- setvariable for all players that they watched intro already
        {_x setVariable ["lxRF_introDone",true,true]} foreach (call BIS_fnc_listPlayers);
    };
};

sleep 2;

{ //--- BASE Marker initialization and population of enemy bases initialization
    [_x] spawn fn_createBaseMarkers;
    [_x] execFSM "EnemyBase.fsm";
} foreach lxRF_bases;

//waituntil {((call bis_fnc_listplayers) findif {_x getvariable ["lxRF_introDone",false]}) != -1};
[] execFSM "GhostTeamFlow.fsm";
_FailTimer = time + 180;
waitUntil {(count ((call bis_fnc_listplayers) select {_x getvariable ["lxRF_introDone",false]}) == count (call bis_fnc_listplayers)) || (time > _FailTimer)};

[] execFSM "mainFlow.fsm";
[] spawn fn_AA_areas;
[] execFSM "FOB_vehCheck.fsm";

//--- add some default weapons into armory crate
[lxrf_armoryBox, lxRF_armoryWeap] call BIS_fnc_addVirtualWeaponCargo;

addMissionEventHandler
["EntityKilled",
    {
        params ["_unit", "_killer", "_instigator", "_useEffects"];

        if (side group _unit == sideAmbientLife) exitwith {};
        missionNamespace setvariable ["lxRF_Cow",(missionNamespace getvariable ["lxRF_Cow",0]) + 1,true];
        if (side group _unit == civilian) then {missionNamespace setvariable ["lxRF_DeadC",(missionNamespace getvariable ["lxRF_DeadC",0]) + 1,true];};
        if (_unit isKindOf "HOUSE") then
        {
            missionNamespace setvariable ["lxRF_DeadC",(missionNamespace getvariable ["lxRF_DeadC",0]) + 2,true];
            if (_instigator in (call bis_fnc_listplayers)) then
            {
                 missionNamespace setvariable ["lxRF_DeadC",(missionNamespace getvariable ["lxRF_DeadC",0]) + 10,true];
            };
        };
        if (side group _unit == lxRF_FriendlySide) then {missionNamespace setvariable ["lxRF_DeadFr",(missionNamespace getvariable ["lxRF_DeadFr",0]) + 1,true];};
        if (side group _unit == lxRF_enSide) then {missionNamespace setvariable ["lxRF_DeadEn",(missionNamespace getvariable ["lxRF_DeadEn",0]) + 1,true];};

        //--- player is not killer . exit
        if !(_instigator in (call BIS_fnc_listPlayers)) exitWith {};

        if (isPlayer _instigator) then
        {
            if (side group _unit != side group _instigator) then
            {
                _instigator setvariable ["EXP",(_instigator getvariable ["exp",0]) + 10,true];
            } else {
                //--- friendly kill
                _instigator setvariable ["EXP",((_instigator getvariable ["exp",0]) - 10) max 0,true];
            };
        };
    }
];

//--- dynamic group initialization for MP
if (isMultiplayer) then
{
    ["Initialize"] call BIS_fnc_dynamicGroups;

    _positions = (getMissionLayerEntities "Ghost_SP_StartPoses") select 0;
    {deletevehicle _x} foreach  _positions;
    _objects = (getMissionLayerEntities "3DEN_SP_START") select 0;
    {deletevehicle _x} foreach  _objects;
};
//--------------------- TESTING AREA
//--- show services in initial FOB
[lxRF_DummyBase] spawn fn_servicesCheck;
[lxRF_DummyBase_1] spawn fn_servicesCheck;
[lxRF_DummyBase_1] execFSM "FOB_Carrier.fsm";
_allFrBases = lxRF_bases select {!(_x getVariable ["lxRF_Hostile",true])};
{[_x] spawn fn_servicesCheck} foreach _allFrBases;