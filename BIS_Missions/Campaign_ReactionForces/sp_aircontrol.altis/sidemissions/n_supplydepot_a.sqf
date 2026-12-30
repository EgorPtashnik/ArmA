// Export of '000_MP_HeloCoop_SM_Destroy_A.Altis' by Ta SleÄŤna! on v0.9

///////////////////////////////////////////////////////////////////////////////////////////
// Init
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layerRoot = (_allWhitelisted || {true in _layerWhiteList}) && {!(true in _layerBlackList)};


///////////////////////////////////////////////////////////////////////////////////////////
// Markers
private _markers = [];
private _markerIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Groups
private _groups = [];
private _groupIDs = [];

private _item41 = grpNull;
if (_layerRoot) then {
	_item41 = createGroup resistance;
	_this = _item41;
	_groups pushback _this;
	_groupIDs pushback 41;
};

private _item44 = grpNull;
if (_layerRoot) then {
	_item44 = createGroup resistance;
	_this = _item44;
	_groups pushback _this;
	_groupIDs pushback 44;
};

private _item56 = grpNull;
if (_layerRoot) then {
	_item56 = createGroup resistance;
	_this = _item56;
	_groups pushback _this;
	_groupIDs pushback 56;
};

private _item57 = grpNull;
if (_layerRoot) then {
	_item57 = createGroup resistance;
	_this = _item57;
	_groups pushback _this;
	_groupIDs pushback 57;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item0 = objNull;
if (_layerRoot) then {
	_item0 = createVehicle ["CamoNet_INDP_big_F",[11766.1,22673.6,0],[],0,"CAN_COLLIDE"];
	_this = _item0;
	_objects pushback _this;
	_objectIDs pushback 0;
	_this setPosWorld [11766.1,22673.6,17.3159];
	_this setVectorDirAndUp [[-0.630281,-0.776074,-0.0213369],[-0.0239937,-0.00799829,0.99968]];
	_this enableSimulation false;
	_this allowdamage false;;
};

private _item1 = objNull;
if (_layerRoot) then {
	_item1 = createVehicle ["CamoNet_INDP_big_F",[11756,22745,9.53674e-007],[],0,"CAN_COLLIDE"];
	_this = _item1;
	_objects pushback _this;
	_objectIDs pushback 1;
	_this setPosWorld [11756,22745,16.7434];
	_this setVectorDirAndUp [[-0.62207,0.782926,-0.00741275],[0.0266571,0.0306405,0.999175]];
	_this enableSimulation false;
	_this allowdamage false;;
};

private _item2 = objNull;
if (_layerRoot) then {
	_item2 = createVehicle ["CamoNet_INDP_F",[11763,22707.8,0],[],0,"CAN_COLLIDE"];
	_this = _item2;
	_objects pushback _this;
	_objectIDs pushback 2;
	_this setPosWorld [11763,22707.8,16.0262];
	_this setVectorDirAndUp [[-0.400149,-0.91645,-0.000634328],[0.031983,-0.0146564,0.999381]];
};

private _item3 = objNull;
if (_layerRoot) then {
	_item3 = createVehicle ["CamoNet_INDP_open_F",[11807.4,22685,0.686311],[],0,"CAN_COLLIDE"];
	_this = _item3;
	_objects pushback _this;
	_objectIDs pushback 3;
	_this setPosWorld [11807.4,22685,17.4378];
	_this setVectorDirAndUp [[-0.770374,0.637592,0],[0,0,1]];
	_this enableSimulation false;
	_this allowdamage false;;
};

private _item4 = objNull;
if (_layerRoot) then {
	_item4 = createVehicle ["Land_WoodenCrate_01_stack_x5_F",[11808.2,22682.3,0],[],0,"CAN_COLLIDE"];
	_this = _item4;
	_objects pushback _this;
	_objectIDs pushback 4;
	_this setPosWorld [11808.2,22682.3,16.7125];
	_this setVectorDirAndUp [[0.65034,0.75848,-0.0420379],[-0.0053265,0.0598908,0.998191]];
};

private _item5 = objNull;
if (_layerRoot) then {
	_item5 = createVehicle ["Land_WoodenCrate_01_stack_x3_F",[11809.5,22683.5,-9.53674e-007],[],0,"CAN_COLLIDE"];
	_this = _item5;
	_objects pushback _this;
	_objectIDs pushback 5;
	_this setPosWorld [11809.5,22683.5,16.3925];
	_this setVectorDirAndUp [[-0.603855,-0.796231,0.037077],[-0.0106641,0.0545811,0.998452]];
};

private _item6 = objNull;
if (_layerRoot) then {
	_item6 = createVehicle ["Land_WoodenCrate_01_stack_x5_F",[11807.2,22681.1,0],[],0,"CAN_COLLIDE"];
	_this = _item6;
	_objects pushback _this;
	_objectIDs pushback 6;
	_this setPosWorld [11807.2,22681.1,16.7784];
	_this setVectorDirAndUp [[0.731693,0.680633,-0.0369331],[-0.0053265,0.0598908,0.998191]];
};

private _item7 = objNull;
if (_layerRoot) then {
	_item7 = createVehicle ["Land_WoodenCrate_01_F",[11809,22685.5,-1.14441e-005],[],0,"CAN_COLLIDE"];
	_this = _item7;
	_objects pushback _this;
	_objectIDs pushback 7;
	_this setPosWorld [11809,22685.5,15.9216];
	_this setVectorDirAndUp [[0,0.998509,-0.0545842],[-0.0106641,0.0545811,0.998452]];
};

private _item8 = objNull;
if (_layerRoot) then {
	_item8 = createVehicle ["I_Truck_02_fuel_F",[11805.4,22684.8,-0.000805855],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setPosWorld [11805.3,22685,17.9581];
	_this setVectorDirAndUp [[-0.628955,-0.776239,0.0432176],[-0.0053265,0.0598908,0.998191]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item9 = objNull;
if (_layerRoot) then {
	_item9 = createVehicle ["I_Truck_02_ammo_F",[11769.1,22676.4,-0.000505447],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosWorld [11769.1,22676.4,17.5544];
	_this setVectorDirAndUp [[0.433071,0.901073,-0.0227312],[0.00532655,0.0226599,0.999729]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item10 = objNull;
if (_layerRoot) then {
	_item10 = createVehicle ["I_Truck_02_box_F",[11755.4,22741.4,-0.000478745],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setPosWorld [11755.5,22741.5,17.158];
	_this setVectorDirAndUp [[0.744702,-0.667396,0.0011206],[0.0199947,0.0239889,0.999512]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item12 = objNull;
if (_layerRoot) then {
	_item12 = createVehicle ["I_Truck_02_ammo_F",[11758.7,22743.9,9.53674e-007],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setPosWorld [11758.8,22744,17.0137];
	_this setVectorDirAndUp [[0.722,-0.69189,0.00195503],[0.0266571,0.0306405,0.999175]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item14 = objNull;
if (_layerRoot) then {
	_item14 = createVehicle ["Land_WoodenCrate_01_stack_x5_F",[11763.1,22709.2,0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setPosWorld [11763.1,22709.2,15.7527];
	_this setVectorDirAndUp [[-0.28668,-0.958014,-0.0048752],[0.031983,-0.0146564,0.999381]];
};

private _item16 = objNull;
if (_layerRoot) then {
	_item16 = createVehicle ["Land_WoodenCrate_01_stack_x3_F",[11763.4,22707.4,0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setPosWorld [11763.4,22707.4,15.4599];
	_this setVectorDirAndUp [[-0.603581,-0.797266,0.00762395],[0.031983,-0.0146564,0.999381]];
};

private _item32 = objNull;
if (_layerRoot) then {
	_item32 = createVehicle ["Box_IND_WpsLaunch_F",[11765.2,22707.5,0],[],0,"CAN_COLLIDE"];
	_this = _item32;
	_objects pushback _this;
	_objectIDs pushback 32;
	_this setPosWorld [11765.2,22707.5,14.8471];
	_this setVectorDirAndUp [[0.919274,0.392906,-0.0236572],[0.031983,-0.0146564,0.999381]];
	[_this,"[[[[""launch_I_Titan_F"",""launch_I_Titan_short_F"",""launch_NLAW_F"",""launch_MRAWS_olive_rail_F""],[1,1,1,1]],[[""Titan_AA"",""Titan_AT"",""Titan_AP"",""NLAW_F"",""MRAWS_HEAT_F"",""MRAWS_HE_F""],[3,3,3,3,3,3]],[[],[]],[[""B_FieldPack_oli""],[3]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item33 = objNull;
if (_layerRoot) then {
	_item33 = createVehicle ["Box_IND_AmmoOrd_F",[11764.3,22708.5,0],[],0,"CAN_COLLIDE"];
	_this = _item33;
	_objects pushback _this;
	_objectIDs pushback 33;
	_this setPosWorld [11764.3,22708.5,15.0245];
	_this setVectorDirAndUp [[0,0.999892,0.0146639],[0.031983,-0.0146564,0.999381]];
	[_this,"[[[[],[]],[[""ATMine_Range_Mag"",""APERSMine_Range_Mag"",""APERSBoundingMine_Range_Mag"",""SLAMDirectionalMine_Wire_Mag"",""APERSTripMine_Wire_Mag"",""ClaymoreDirectionalMine_Remote_Mag"",""DemoCharge_Remote_Mag"",""SatchelCharge_Remote_Mag""],[5,5,5,5,5,5,5,5]],[[],[]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item34 = objNull;
if (_layerRoot) then {
	_item34 = createVehicle ["CamoNet_INDP_open_F",[11743.1,22894.9,-0.348953],[],0,"CAN_COLLIDE"];
	_this = _item34;
	_objects pushback _this;
	_objectIDs pushback 34;
	_this setPosWorld [11743.1,22894.9,48.596];
	_this setVectorDirAndUp [[0.106751,-0.994286,0],[0,0,1]];
	_this enableSimulation false;
};

private _item35 = objNull;
if (_layerRoot) then {
	_item35 = createVehicle ["Land_SandbagBarricade_01_half_F",[11747.4,22891.8,-0.301773],[],0,"CAN_COLLIDE"];
	_this = _item35;
	_objects pushback _this;
	_objectIDs pushback 35;
	_this setPosWorld [11747.4,22891.8,47.6067];
	_this setVectorDirAndUp [[-0.403235,0.915097,0],[0,0,1]];
};

private _item36 = objNull;
if (_layerRoot) then {
	_item36 = createVehicle ["Land_SandbagBarricade_01_half_F",[11748.6,22892.9,-0.00276184],[],0,"CAN_COLLIDE"];
	_this = _item36;
	_objects pushback _this;
	_objectIDs pushback 36;
	_this setPosWorld [11748.6,22892.9,47.7759];
	_this setVectorDirAndUp [[0.964236,-0.265046,0],[0,0,1]];
};

private _item37 = objNull;
if (_layerRoot) then {
	_item37 = createVehicle ["Land_SandbagBarricade_01_half_F",[11745.7,22891,-0.5191],[],0,"CAN_COLLIDE"];
	_this = _item37;
	_objects pushback _this;
	_objectIDs pushback 37;
	_this setPosWorld [11745.7,22891,47.5844];
	_this setVectorDirAndUp [[0.192663,-0.981265,0],[0,0,1]];
};

private _item43 = objNull;
if (_layerRoot) then {
	_item43 = _item41 createUnit ["I_soldier_F",[11746,22893.3,0],[],0,"CAN_COLLIDE"];
	_item41 selectLeader _item43;
	_this = _item43;
	_objects pushback _this;
	_objectIDs pushback 43;
	_this setPosWorld [11746.3,22893.1,47.3742];
	_this setVectorDirAndUp [[0.0465534,-0.998859,-0.0106697],[0.11392,-0.00530277,0.993476]];
	_this setname "Biton Kanelloupou";;
	_this setface "Ioannou";;
	_this setspeaker "Male05GRE";;
	_this setpitch 1.05;;
};

private _item42 = objNull;
if (_layerRoot) then {
	_item42 = createVehicle ["I_HMG_01_high_F",[11746.1,22892.9,0.0143089],[],0,"CAN_COLLIDE"];
	_this = _item42;
	_objects pushback _this;
	_objectIDs pushback 42;
	_this setPosWorld [11746.2,22892.9,49.0675];
	_this setVectorDirAndUp [[0.0465534,-0.998859,-0.0106697],[0.11392,-0.00530277,0.993476]];
};

private _item45 = objNull;
if (_layerRoot) then {
	_item45 = _item44 createUnit ["I_Soldier_M_F",[11829.3,22690.6,0.000115395],[],0,"CAN_COLLIDE"];
	_item44 selectLeader _item45;
	_this = _item45;
	_objects pushback _this;
	_objectIDs pushback 45;
	_this setPosWorld [11829.3,22690.7,15.3135];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Gerasimos Tavoularis";;
	_this setface "GreekHead_A3_02";;
	_this setspeaker "male01gre";;
	_this setpitch 1.0214;;
};

private _item46 = objNull;
if (_layerRoot) then {
	_item46 = _item44 createUnit ["I_soldier_F",[11831.2,22692.5,8.58307e-005],[],0,"CAN_COLLIDE"];
	_this = _item46;
	_objects pushback _this;
	_objectIDs pushback 46;
	_this setPosWorld [11831.2,22692.6,15.1848];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Nicolo Cosmos";;
	_this setface "GreekHead_A3_05";;
	_this setspeaker "male03gre";;
	_this setpitch 1.03263;;
};

private _item52 = objNull;
if (_layerRoot) then {
	_item52 = createVehicle ["Campfire_burning_F",[11773.3,22715.4,0.00279427],[],0,"CAN_COLLIDE"];
	_this = _item52;
	_objects pushback _this;
	_objectIDs pushback 52;
	_this setPosWorld [11773.3,22715.4,14.8504];
	_this setVectorDirAndUp [[0,0.999872,-0.0159977],[-0.0306514,0.0159902,0.999402]];
};

private _item53 = objNull;
if (_layerRoot) then {
	_item53 = createVehicle ["Land_ChairWood_F",[11771.8,22714.9,-0.00150967],[],0,"CAN_COLLIDE"];
	_this = _item53;
	_objects pushback _this;
	_objectIDs pushback 53;
	_this setPosWorld [11771.9,22714.9,14.636];
	_this setVectorDirAndUp [[-0.967914,-0.251267,0.00265175],[0.000556294,0.00841025,0.999964]];
};

private _item55 = objNull;
if (_layerRoot) then {
	_item55 = _item56 createUnit ["I_engineer_F",[11800.7,22685.9,-0.0360556],[],0,"CAN_COLLIDE"];
	_item56 selectLeader _item55;
	_this = _item55;
	_objects pushback _this;
	_objectIDs pushback 55;
	_this setPosWorld [11800.7,22685.9,15.4146];
	_this setVectorDirAndUp [[-0.842284,0.539034,0],[0,0,1]];
	_this setname "Vega Gikas";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "male05gre";;
	_this setpitch 0.985154;;
};

private _item58 = objNull;
if (_layerRoot) then {
	_item58 = _item57 createUnit ["I_Soldier_AR_F",[11775.8,22706.5,0.0010004],[],0,"CAN_COLLIDE"];
	_item57 selectLeader _item58;
	_this = _item58;
	_objects pushback _this;
	_objectIDs pushback 58;
	_this setPosWorld [11775.8,22706.5,14.6152];
	_this setVectorDirAndUp [[0.993107,-0.117208,0],[0,0,1]];
	_this setname "Thanos Petridis";;
	_this setface "GreekHead_A3_09";;
	_this setspeaker "Male01GRE";;
	_this setpitch 1.01;;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Triggers
private _triggers = [];
private _triggerIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Group attributes (applied only once group units exist)
_this = _item41;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-1"];;
};
_this = _item44;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-2"];;
	_this setBehaviour "SAFE";
	_this setSpeedMode "LIMITED";
	_this enableDynamicSimulation true;
};
_this = _item56;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-3"];;
};
_this = _item57;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-4"];;
	_this setBehaviour "SAFE";
	_this setSpeedMode "LIMITED";
	_this enableDynamicSimulation true;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];

private _item47 = [];
if (_layerRoot) then {
	_item47 = _item44 addWaypoint [[11847,22733.9,0],50];
	_this = _item47;
	_waypoints pushback _this;
	_waypointIDs pushback 47;
	_this setWaypointType "MOVE";
};

private _item48 = [];
if (_layerRoot) then {
	_item48 = _item44 addWaypoint [[11798.1,22776.4,0],50];
	_this = _item48;
	_waypoints pushback _this;
	_waypointIDs pushback 48;
	_this setWaypointType "MOVE";
};

private _item49 = [];
if (_layerRoot) then {
	_item49 = _item44 addWaypoint [[11739.9,22715.2,0],50];
	_this = _item49;
	_waypoints pushback _this;
	_waypointIDs pushback 49;
	_this setWaypointType "MOVE";
};

private _item50 = [];
if (_layerRoot) then {
	_item50 = _item44 addWaypoint [[11786.9,22652.2,0.469225],50];
	_this = _item50;
	_waypoints pushback _this;
	_waypointIDs pushback 50;
	_this setWaypointType "MOVE";
};

private _item51 = [];
if (_layerRoot) then {
	_item51 = _item44 addWaypoint [[11846.4,22727.8,1.11252],0];
	_this = _item51;
	_waypoints pushback _this;
	_waypointIDs pushback 51;
	_this setWaypointType "CYCLE";
};

private _item60 = [];
if (_layerRoot) then {
	_item60 = _item57 addWaypoint [[11780.1,22715.6,-9.53674e-007],0];
	_this = _item60;
	_waypoints pushback _this;
	_waypointIDs pushback 60;
	_this setWaypointType "MOVE";
};

private _item61 = [];
if (_layerRoot) then {
	_item61 = _item57 addWaypoint [[11757,22731.4,0],0];
	_this = _item61;
	_waypoints pushback _this;
	_waypointIDs pushback 61;
	_this setWaypointType "MOVE";
};

private _item62 = [];
if (_layerRoot) then {
	_item62 = _item57 addWaypoint [[11767.9,22761.5,0],0];
	_this = _item62;
	_waypoints pushback _this;
	_waypointIDs pushback 62;
	_this setWaypointType "MOVE";
};

private _item63 = [];
if (_layerRoot) then {
	_item63 = _item57 addWaypoint [[11814.7,22740.3,0],0];
	_this = _item63;
	_waypoints pushback _this;
	_waypointIDs pushback 63;
	_this setWaypointType "MOVE";
};

private _item64 = [];
if (_layerRoot) then {
	_item64 = _item57 addWaypoint [[11817,22696.9,0],0];
	_this = _item64;
	_waypoints pushback _this;
	_waypointIDs pushback 64;
	_this setWaypointType "MOVE";
};

private _item65 = [];
if (_layerRoot) then {
	_item65 = _item57 addWaypoint [[11803.5,22655.7,0],0];
	_this = _item65;
	_waypoints pushback _this;
	_waypointIDs pushback 65;
	_this setWaypointType "MOVE";
};

private _item66 = [];
if (_layerRoot) then {
	_item66 = _item57 addWaypoint [[11771.9,22660.4,0],0];
	_this = _item66;
	_waypoints pushback _this;
	_waypointIDs pushback 66;
	_this setWaypointType "MOVE";
};

private _item67 = [];
if (_layerRoot) then {
	_item67 = _item57 addWaypoint [[11780.2,22714.1,0.0614834],0];
	_this = _item67;
	_waypoints pushback _this;
	_waypointIDs pushback 67;
	_this setWaypointType "CYCLE";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];

private _item13 = objNull;
if (_layerRoot) then {
	_item13 = (group (missionNamespace getvariable ["BIS_functions_mainscope",objnull])) createUnit ["Logic",[11802.1,22717,0.83],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_logics pushback _this;
	_logicIDs pushback 13;
	_this setPosWorld [11802.1,22717,15.529];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	N_SupplyDepot_A = _this;
	_this setVehicleVarName "N_SupplyDepot_A";
};

private _item38 = objNull;
if (_layerRoot) then {
	_item38 = (group (missionNamespace getvariable ["BIS_functions_mainscope",objnull])) createUnit ["Logic",[11746.2,22893.7,-0.00677872],[],0,"CAN_COLLIDE"];
	_this = _item38;
	_logics pushback _this;
	_logicIDs pushback 38;
	_this setPosWorld [11746.2,22893.7,47.3867];
	_this setVectorDirAndUp [[-0.0691487,-0.997606,0],[0,0,1]];
};


///////////////////////////////////////////////////////////////////////////////////////////
// Layers


///////////////////////////////////////////////////////////////////////////////////////////
// Crews
if (!isNull _item43 && !isNull _item42) then {_item43 moveInTurret [_item42,[0]];};


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections
if (!isNull _item8 && !isNull _item13) then {_item8 synchronizeObjectsAdd [_item13]; _item13 synchronizeObjectsAdd [_item8];};
if (!isNull _item9 && !isNull _item13) then {_item9 synchronizeObjectsAdd [_item13]; _item13 synchronizeObjectsAdd [_item9];};
if (!isNull _item10 && !isNull _item13) then {_item10 synchronizeObjectsAdd [_item13]; _item13 synchronizeObjectsAdd [_item10];};
if (!isNull _item12 && !isNull _item13) then {_item12 synchronizeObjectsAdd [_item13]; _item13 synchronizeObjectsAdd [_item12];};
if (!isNull _item13 && !isNull _item38) then {_item13 synchronizeObjectsAdd [_item38]; _item38 synchronizeObjectsAdd [_item13];};


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
	if !(isnull _item13) then {
		this = _item13;
		this setVariable ["Destroy",true];missionNamespace setVariable["N_SupplyDepot_A", this, true];;
	};
	if !(isnull _item38) then {
		this = _item38;
		this setVariable ["Strategic",true,true];;
	};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
