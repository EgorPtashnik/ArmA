#define GET_EDITOR_PREVIEW(x) getText (configFile >> "CfgVehicles" >> x >> "editorPreview")

params ["_didJIP"] ;    // workaround to detect if it actually is an JIP join

lxRF_FriendlySide = side player;
lxRF_startPosts = (getMissionLayerEntities "StartPos_lxrf_FOB") select 0;

lxRF_FT_Cost = 100;

#include "initBriefing.sqf"

lxRF_RecruitSol = getArray (configFile >> "CfgSettings_RF" >> "mission_AC" >> "RecruitSoldier_List");
/*[
    ["B_QRF_Soldier_RF",100,"MP"],
    ["B_QRF_Soldier_AR_RF",150,"MP"],
    ["B_QRF_soldier_LAT2_RF",200,"MP"],
    ["B_QRF_Sharpshooter_RF",120,"MP"],
    ["B_Helipilot_F",100,"SP"]
];*/

if !(isMultiplayer) then
{
   lxRF_RecruitSol = lxRF_RecruitSol select {_x select 2 == "SP"};
};

"colorCorrections" ppEffectAdjust[ 0, 0, 0, [0, 0, 0, 0],[1.8, 1.8, 0.3, 0.7],[0.2, 0.59, 0.11, 0]];
"colorCorrections" ppEffectEnable TRUE;
"colorCorrections" ppEffectCommit 0;

enableSentences false;
0 fadeSound 0;

if (lxRF_loadEnded == 1) then {
	lxRF_startDate = systemTime ;
    //lxRF_StartTime = date ;
	lxRF_playTime = time ;
	lxRF_players = createHashMapFromArray ((call BIS_fnc_listPlayers) apply {[getPlayerUID _x,createHashMap]}) ;
    if (isMultiplayer && !_didJIP) then
    {
        private _intro = [] execVM "scene_intro.sqf";
    };
    if !(isMultiplayer) then {private _intro = [] execVM "scene_intro.sqf";};
} else {
    // failsafe - as this variable is important for save/load... just in case, actually!
    if (isNil "lxRF_startDate") then {
    	lxRF_startDate = systemTime ;
    } ;
    lxRF_IntroDone = true;
    player setvariable ["lxRF_introDone",true,true];
} ;

if (_didJIP) then
{
    10 fadesound 1;
    lxRF_IntroDone = true;
    "colorCorrections" ppEffectEnable FALSE;
    titleCut ["","black In",6];

    if (!isnil "lxRF_NoTsk") then
    {
        [] spawn fn_taskCheck;
    };

    if (!isnil "lxRF_RTB") then
    {
        [] spawn fn_FOBcheck;
    };
};

waituntil {!isnil "FnDone"};
waitUntil {!(isNil "lxRF_IntroDone")};

player enableSimulation true ;

if !(_didJIP) then {[] spawn fn_dateAnnouncement};

//--- create custom location
/*_location = createLocation ["NameVillage", markerpos "lxrf_FOB_A_Loc", 10, 10];
_location setText localize "STR_LXRF_M_AC_FOB_Name";
_location setType "Invisible";*/

[] spawn fn_3d_hints;

if (player iskindof "B_Helipilot_F") then {(group player) setGroupIdGlobal [localize "STR_LXRF_M_AC_Player"]} else {(group player) setGroupIdGlobal [localize "STR_LXRF_M_AC_PlayerInf"]};

if (isMultiplayer) then {[player] join GrpNull};

_indexWeaponDelivery = player createDiarySubject ["Daily_Report",localize "STR_LXRF_M_AC_DailyReport"];
player setDiarySubjectPicture ["Daily_Report", "\a3\ui_f\data\igui\cfg\simpletasks\types\Talk_ca.paa"];

//--- TIP SECTION
//--- SUPORTS
_string = localize "STR_LXRF_M_AC_ADVH_R2_Description";
_replaced = [_string,"3","2"] call fn_stringReplace;
_supportsDesc =
(format [localize "str_a3_cfgnotifications_communicationmenuitemadded_1",
 "-----"])
+ "<br/>" + "<br/>" +
 "<img image='\lxrf\data_rf\img\ui\communicationmenu\request_supply_ca.paa' width='35' height='35'/>" + "(0-8-1)"  + "<br/>" +
localize "STR_LXRF_M_AC_DiaryTip_Supplies" + "<br/>" +
format [localize "STR_LXRF_M_AC_DiaryTip_Supplies_Description","","","",""] + "<br/>" + "<br/>" +

"<img image='\a3\Ui_f\data\GUI\Cfg\CommunicationMenu\call_ca.paa' width='35' height='35'/>"+"(0-8-2)" + "<br/>" +
localize "STR_LXRF_M_AC_SUP_Heli" + "<br/>" +
format [_replaced,"","","",""] + "<br/>" +  "<br/>" +

"<img image='\a3\Ui_f\data\GUI\Cfg\CommunicationMenu\attack_ca.paa' width='35' height='35'/>" + "(0-8-3)"+ "<br/>" +
localize "STR_LXRF_M_AC_SUP_Supports" + "<br/>" +  "<br/>" +
toupper localize "STR_LXRF_M_AC_ADVH_UAVScan" + "<br/>" + format [localize "STR_LXRF_M_AC_ADVH_UAV_Description","","","",""] + "<br/>" +  "<br/>" +
toupper localize "STR_LXRF_M_AC_DiaryTip_Artillery" + "<br/>" + format [localize "STR_LXRF_M_AC_DiaryTip_Artillery_Description","","","",""] +  "<br/>" + "<br/>" +
localize "STR_LXRF_M_AC_3DH_Falcon" + "<br/>" + format [localize "STR_LXRF_M_AC_DiaryTip_Falcon_Description","","","",""] + "<br/>";

_sitrepDesc = format [localize "STR_LXRF_M_AC_ADVH_SITREP_Description","","","","","","","","","","",localize "str_disp_conf_mouse_button",""];

_saDesc = format [localize "STR_LXRF_M_AC_ADVH_Service_Description","","","",""];
_reqVehDesc = format [localize "STR_LXRF_M_AC_ADVH_ReqVeh_Description","","","",""];
_expDesc = format [localize "STR_LXRF_M_AC_ADVH_Exp_Description","","","",""];


_rulesAndTips =  player createDiarySubject ["lxRF_RaT",localize "str_a3_firingdrills_tips0"];
private _createdRecord = player createDiaryRecord ["lxRF_RaT", [localize "STR_LXRF_M_AC_SUP_Supports", _supportsDesc]];
private _createdRecord = player createDiaryRecord ["lxRF_RaT", [localize "STR_LXRF_M_AC_ADVH_BaseSITREP", _sitrepDesc]];
private _createdRecord = player createDiaryRecord ["lxRF_RaT", [localize "STR_LXRF_M_AC_ADVH_Service", _saDesc]];
private _createdRecord = player createDiaryRecord ["lxRF_RaT", [localize "STR_LXRF_M_AC_ADVH_ReqVeh", _reqVehDesc]];
private _createdRecord = player createDiaryRecord ["lxRF_RaT", [localize "STR_LXRF_M_AC_ADVH_Exp", _expDesc]];


//--- SITREP


//localize "str_a3_endgame_rulestips"

lxRFEH_InvOpen =
[
    "InventoryOpened",
    {
        params ["_unit","_container"];

        //--- Create control if doesnt exist
        if (isNull (uiNamespace getVariable ["BIS_InventoryItemsInfo", controlNull])) then
        {
            uiNamespace setVariable ["BIS_InventoryItemsInfo", (findDisplay 46) ctrlCreate ["RscStructuredText", 9989025]];
        };
        //--- Oldman's money visible in inventory carryload
        0 = [] spawn
        {
            waitUntil {!isNull (findDisplay 602)};
            _moneyInfo = uiNamespace getVariable "BIS_InventoryItemsInfo";
            //_moneyInfo ctrlSetPosition ctrlPosition (findDisplay 602 displayCtrl 1020);
            _moneyInfo ctrlSetPosition [(ctrlPosition (findDisplay 602 displayCtrl 1020))select 0,((ctrlPosition (findDisplay 602 displayCtrl 1020))select 1) - 0.1,(ctrlPosition (findDisplay 602 displayCtrl 1020))select 2,0.1]; //6308
            _moneyInfo ctrlCommit 0;
            _moneyInfo ctrlShow TRUE;
            //_color = '#61af64';

            //--- update additional UI elements
            while {ctrlShown _moneyInfo} do
            {
                sleep 0.2;
                _moneyInfo ctrlSetStructuredText parseText format ["<t align = 'RIGHT' size = '2'>" + localize "STR_LXRF_M_AC_Not_EXP" + ":"  + "</t><t align = 'RIGHT' color = '#BDB76C' size = '2'> %1</t>", (player getVariable ["EXP",0])];
            };
        };
    }
];

//61af64
lxRFEH_InvClose = ["InventoryClosed", {params ["_unit", "_container"];(uiNamespace getVariable "BIS_InventoryItemsInfo") ctrlShow FALSE;}];
//PublicVariable "lxRF_PickUpPoints";

player addEventHandler ["GetInMan",
{
    params ["_unit", "_role", "_vehicle", "_turret"];
    if !(_vehicle iskindof "AIR") exitWith {};
    if (_role == "Driver" && "lxRF_OnlyPilots" call BIS_fnc_getParamValue == 1 ) then
    {
        if (_unit isKindOf "B_Helipilot_F") exitwith {};
        _unit action ["GetOut",_vehicle];
    };

    if (_vehicle isKindOf "Plane") then
    {
        [_vehicle] execFSM "playLaunchAnims.fsm";
    };
}];

sleep 5;
[] spawn fn_servicesMrks;
[] spawn fn_saveLoadOut;
[] spawn fn_CatapultCheck;

//lxrf\missions_rf\data\img\Desktop\ac_laptop_desktop_nato_1_co.pa

lxRF_Armory setvariable ["text2",localize "STR_LXRF_M_AC_3DH_Armory_Subtitle"];
[lxRF_Armory,15,1.6,localize "STR_LXRF_M_AC_3DH_Armory",lxRF_Armory getvariable ["text2",""]] spawn fn_add3Dhint;

//[lxRF_Armory,15,1.6,localize "STR_LXRF_M_AC_3DH_Armory",lxRF_Armory getvariable ["text2",""]] remoteexec ["fn_add3Dhint",lxRF_FriendlySide];

if (isMultiplayer) then
{
    [player,"support_supply",nil,nil,""] call BIS_fnc_addCommMenuItem;
    //[player,"support_Transport",nil,nil,""] call BIS_fnc_addCommMenuItem;
    [player,"SupportHeli",nil,nil,""] call BIS_fnc_addCommMenuItem;
    [player,"RF_Supports",nil,nil,""] call BIS_fnc_addCommMenuItem;

    ["InitializePlayer", [player]] call BIS_fnc_dynamicGroups;

    _viewDistParam = "lxRF_ViewDistance" call BIS_fnc_getParamValue;
    setViewDistance _viewDistParam;

    //--- add some EXP to infantry in MP so they can buy own vehicle or fast travel to combat to catch tempo
    if (!(player iskindof "B_Helipilot_F") || _didJIP)  then
    {
        if (player getVariable ["EXP",0] <= 200) then {player setVariable ["EXP",200,true]};
    };
} else {
    0 = [] spawn
    {
        waituntil {!isnil "SP_Intro_Done"};
        [player,"support_supply",nil,nil,""] call BIS_fnc_addCommMenuItem;
        supportHeli = [player,"SupportHeli",nil,nil,""] call BIS_fnc_addCommMenuItem;
        [player,"RF_Supports",nil,nil,""] call BIS_fnc_addCommMenuItem;
    };

    // --- WHEN PLAYER LOADED SCENARIO RUN MAP MARKERS AND BASE ATRIBUTES AGAIN
    addMissionEventHandler
    ["Loaded",
        {
            params ["_saveType"];
            [] spawn fn_mapIcons_RF;
            ["Init",[true,false]] call lxRF_fnc_mapContextMenu;
        }
    ];
};

[] spawn fn_mapIcons_RF;
[] execFSM "AdvHintsLogic.FSM";
[] spawn fn_3D_credits;
//--- briefing stats (for JIPs)
if (_didJIP) then
{
    [] spawn fn_BrStats;
    player setvariable ["lxRF_introDone",true,true];
};

lxrf_3DCreditsLGC setvariable ["texta",""];
lxrf_3DCreditsLGC setvariable ["textb",""];
missionNamespace setVariable ["RF_3DCredits",
[
    [lxrf_3DCreditsLGC, 1000, 100, lxrf_3DCreditsLGC Getvariable ["textA",""], lxrf_3DCreditsLGC Getvariable ["textB",""]]
]];

// lxrf\data_rf\img\ui\map\artillery_ca.paa
_taskParent_CargoDes = "<img image = 'lxrf\missions_rf\data\img\Briefing\journal_ac_cargo_co.paa' width = '370' align='center'/><br/><br/>" + localize "STR_LXRF_M_AC_TaskParent_Cargo_Description" +  "<br/><br/>" +

"<img image='\a3\ui_f\data\igui\cfg\simpletasks\types\rearm_ca.paa' width='17' height='17'/> " + toupper localize "STR_3den_object_attribute_ammo_displayname" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Supplies" + localize "STR_LXRF_M_AC_Trans_Benifit_High" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Morale" + localize "STR_LXRF_M_AC_Trans_Benefit_Low"+ "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Vehicles" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_ArtilleryAmmo" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_ArtilleryCover" +  "<br/><br/>" +

"<img image='\a3\ui_f\data\igui\cfg\simpletasks\types\refuel_ca.paa' width='17' height='17'/> " + toupper localize "STR_3den_object_attribute_fuel_displayname" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Morale"  + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Supplies" + "<br/><br/>" +

"<img image='\a3\ui_f\data\igui\cfg\simpletasks\types\box_ca.paa' width='17' height='17'/> " + toupper localize "STR_A3_showcase_jets_bis_tskequipment_title" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Morale" + localize "STR_LXRF_M_AC_Trans_Benifit_High"+ "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Supplies" + "<br/><br/>" +

"<img image='\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa' width='17' height='17'/> " + toupper localize "STR_A3_POI_First_Aid_01_Task_name" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Meds" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Wounded" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Prevent_Morale_Drop" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Prevent_MEDEVAC" + "<br/><br/>" +

"<img image='\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa' width='17' height='17'/> " + toupper localize "STR_A3_showcase_vehicles_briefingname" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Car";

_cargoIcon = "slingload_RF";
if !(player isKindOf "B_Helipilot_F") then {_cargoIcon = "container"};
[lxRF_FriendlySide, "LxRF_Deliver_TaskList",
[
    _taskParent_CargoDes,//localize "STR_LXRF_M_AC_TaskParent_Cargo_Description",
    localize "STR_LXRF_M_AC_TaskParent_Cargo_Title",
    nil
], objnull ,false, -1, false,_cargoIcon,FALSE] call BIS_fnc_taskCreate; // //container

_taskParentTransportDes = "<img image = 'lxrf\missions_rf\data\img\Briefing\journal_ac_transport_co.paa' width = '370' align='center'/><br/><br/>" + localize "STR_LXRF_M_AC_TaskParent_Transport_Description" +  "<br/>" + "<br/>" +

"<img image='\a3\ui_f\data\igui\cfg\simpletasks\types\meet_ca.paa' width='17' height='17'/> " + toupper localize "STR_LXRF_M_AC_Rwrd_Transport" +   "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Morale"  +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Garrison"  +  "<br/><br/>" +
localize "STR_LXRF_M_AC_Trans_LZ" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_SpecArea" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_Reinf" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_Deploy" +  "<br/>" + "<br/>" +

"<img image='\a3\ui_f\data\igui\cfg\simpletasks\types\help_ca.paa' width='17' height='17'/> "+ localize "STR_LXRF_M_AC_TaskTitle_MEDEVAC" + "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_Prevent_Morale_Drop" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_Pros_WounedWillHeal" +  "<br/>" +
localize "STR_LXRF_M_AC_Trans_MEDEVAC_Destination";

[lxRF_FriendlySide, "LxRF_Transport_TaskList",
[
    _taskParentTransportDes,
    localize "STR_LXRF_M_AC_TaskParent_Transport_Title",
    nil
], objnull ,false, -1, false,"Heli",FALSE] call BIS_fnc_taskCreate;

player addEventHandler lxRFEH_InvOpen;
player addEventHandler lxRFEH_InvClose;

[] execfsm "ambJBX.fsm";

0 = [] spawn
{
    waituntil {time > 0};
            [ missionNamespace, "arsenalOpened", {
            disableSerialization;

            _display = _this select 0;

            {

                ( _display displayCtrl _x ) ctrlSetText "Disabled";

                ( _display displayCtrl _x ) ctrlSetTextColor [ 1, 0, 0, 0.5 ];

                ( _display displayCtrl _x ) ctrlRemoveAllEventHandlers "buttonclick";

            }forEach [ 44146, 44147 ,44150];
        } ] call BIS_fnc_addScriptedEventHandler;

    while {true} do
    {
        waituntil {!(isnull ( uinamespace getvariable ["RSCDisplayArsenal",displayNull]))};
        _display = ( uinamespace getvariable "RSCDisplayArsenal" );

        0 = _display spawn
        {
            if (isNull player) exitwith {};
            KEY_fnc_keyDown =
            {
                _ctrl = _this select 0;
                _dikCode = _this select 1;
                _shift = _this select 2;
                _ctrlKey = _this select 3;
                _alt = _this select 4;

                Bkeys=[];

                {Bkeys = Bkeys + [(actionKeys _x) select 0]} foreach [
                "watch","reloadMagazine","moveback"
                ];

                if (_dikCode in Bkeys) then
                {
                    //hint "Disabled input";
                    true
                };
            };

            waitUntil { !isNull _this };
            EHID = (_this) displayAddEventHandler ["keyDown","_this call KEY_fnc_keyDown"];
        };
        sleep 1;
        waituntil { isnull _display };
        _display displayRemoveEventHandler ["keyDown",EHID];
    };
};

