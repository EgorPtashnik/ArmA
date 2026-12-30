// Export of '000_MP_HeloCoop_SideMission_UAV_C.Altis' by Ta SleÄŤna! on v0.9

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

private _item0 = grpNull;
if (_layerRoot) then {
	_item0 = createGroup resistance;
	_this = _item0;
	_groups pushback _this;
	_groupIDs pushback 0;
};

private _item4 = grpNull;
if (_layerRoot) then {
	_item4 = createGroup resistance;
	_this = _item4;
	_groups pushback _this;
	_groupIDs pushback 4;
};

private _item11 = grpNull;
if (_layerRoot) then {
	_item11 = createGroup resistance;
	_this = _item11;
	_groups pushback _this;
	_groupIDs pushback 11;
};

private _item14 = grpNull;
if (_layerRoot) then {
	_item14 = createGroup resistance;
	_this = _item14;
	_groups pushback _this;
	_groupIDs pushback 14;
};

private _item15 = grpNull;
if (_layerRoot) then {
	_item15 = createGroup resistance;
	_this = _item15;
	_groups pushback _this;
	_groupIDs pushback 15;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item1 = objNull;
if (_layerRoot) then {
	_item1 = createVehicle ["I_UGV_01_rcws_F",[6635.33,20119.4,0.000335693],[],0,"CAN_COLLIDE"];
	createVehicleCrew _item1;
	private _crew = crew _item1;
	_crew joinsilent _item0;
	_objects append _crew;
	_objectIDs append (_crew apply {-1});
	_this = _item1;
	_objects pushback _this;
	_objectIDs pushback 1;
	_this setPosWorld [6635.35,20119.5,180.135];
	_this setVectorDirAndUp [[-0.00719599,-0.999219,0.0388575],[0.0306514,0.0386199,0.998784]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportOwnPosition true;
};

private _item7 = objNull;
if (_layerRoot) then {
	_item7 = createVehicle ["I_UGV_01_rcws_F",[6533.89,20012.6,1.52588e-005],[],0,"CAN_COLLIDE"];
	createVehicleCrew _item7;
	private _crew = crew _item7;
	_crew joinsilent _item4;
	_objects append _crew;
	_objectIDs append (_crew apply {-1});
	_this = _item7;
	_objects pushback _this;
	_objectIDs pushback 7;
	_this setPosWorld [6533.9,20012.7,173.478];
	_this setVectorDirAndUp [[0.508364,-0.861004,0.015447],[0.0080009,0.0226595,0.999711]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportOwnPosition true;
};

private _item8 = objNull;
if (_layerRoot) then {
	_item8 = createVehicle ["CargoNet_01_barrels_F",[6538.4,20020.2,0.000701904],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setPosWorld [6538.39,20020.2,171.675];
	_this setVectorDirAndUp [[-0.676727,0.736232,-0.00168642],[0.0452868,0.0439126,0.998008]];
};

private _item9 = objNull;
if (_layerRoot) then {
	_item9 = createVehicle ["Box_IND_AmmoOrd_F",[6540.92,20018.4,0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosWorld [6540.91,20018.5,171.42];
	_this setVectorDirAndUp [[-0.672734,0.73948,-0.0244561],[0.012,0.0439546,0.998961]];
	[_this,"[[[[],[]],[[""ATMine_Range_Mag"",""APERSMine_Range_Mag"",""APERSBoundingMine_Range_Mag"",""SLAMDirectionalMine_Wire_Mag"",""APERSTripMine_Wire_Mag"",""ClaymoreDirectionalMine_Remote_Mag"",""DemoCharge_Remote_Mag"",""SatchelCharge_Remote_Mag""],[5,5,5,5,5,5,5,5]],[[],[]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item12 = objNull;
if (_layerRoot) then {
	_item12 = _item11 createUnit ["I_Soldier_repair_F",[6535.3,20015.2,1.52588e-005],[],0,"CAN_COLLIDE"];
	_item11 selectLeader _item12;
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setPosWorld [6535.3,20015.2,171.32];
	_this setVectorDirAndUp [[-0.197538,-0.980295,0],[0,0,1]];
	_this setname "Panas Maras";;
	_this setface "GreekHead_A3_07";;
	_this setspeaker "Male03GRE";;
	_this setpitch 0.98;;
};

private _item13 = objNull;
if (_layerRoot) then {
	_item13 = _item14 createUnit ["I_soldier_UAV_F",[6529.86,20009.1,3.05176e-005],[],0,"CAN_COLLIDE"];
	_item14 selectLeader _item13;
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setPosWorld [6529.86,20009.2,171.491];
	_this setVectorDirAndUp [[0.841567,0.540152,0],[0,0,1]];
	_this setname "Anthis Oikonomopulu";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "Male05GRE";;
	_this setpitch 1;;
};

private _item16 = objNull;
if (_layerRoot) then {
	_item16 = _item15 createUnit ["I_Soldier_GL_F",[6569.32,19964.5,0],[],0,"CAN_COLLIDE"];
	_item15 selectLeader _item16;
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setPosWorld [6569.32,19964.5,176.916];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Dimitiros Ellinaki";;
	_this setface "GreekHead_A3_02";;
	_this setspeaker "Male06GRE";;
	_this setpitch 1.04;;
};

private _item17 = objNull;
if (_layerRoot) then {
	_item17 = _item15 createUnit ["I_Soldier_AR_F",[6567.51,19962.9,-0.00012207],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setPosWorld [6567.51,19962.9,177.349];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Giorgos Papadopoulos";;
	_this setface "GreekHead_A3_07";;
	_this setspeaker "male03gre";;
	_this setpitch 1.04258;;
};

private _item24 = objNull;
if (_layerRoot) then {
	_item24 = createVehicle ["Land_WoodenBox_F",[6527.88,20013.1,0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosWorld [6527.89,20013.1,171.45];
	_this setVectorDirAndUp [[0.714451,-0.699671,0.00456725],[0.00665923,0.0133269,0.999889]];
};

private _item25 = objNull;
if (_layerRoot) then {
	_item25 = createVehicle ["Oil_Spill_F",[6537.39,20019.1,3.05176e-005],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosWorld [6537.39,20019.1,171.206];
	_this setVectorDirAndUp [[0.40998,-0.912078,0.00547641],[0.0133272,0.011994,0.999839]];
};

private _item26 = objNull;
if (_layerRoot) then {
	_item26 = createVehicle ["Land_CanisterFuel_F",[6538.02,20018.7,3.05176e-005],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosWorld [6538.01,20018.7,171.475];
	_this setVectorDirAndUp [[0,0.999928,-0.011995],[0.0133272,0.011994,0.999839]];
};

private _item27 = objNull;
if (_layerRoot) then {
	_item27 = createVehicle ["Land_PaperBox_open_empty_F",[6539.72,20019,0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosWorld [6539.72,20019,171.744];
	_this setVectorDirAndUp [[-0.846496,0.532184,0.0149954],[0.0452868,0.0439126,0.998008]];
};


///////////////////////////////////////////////////////////////////////////////////////////
// Triggers
private _triggers = [];
private _triggerIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Group attributes (applied only once group units exist)
_this = _item0;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-1"];;
};
_this = _item4;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-2"];;
};
_this = _item11;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-3"];;
	_this enableDynamicSimulation true;
};
_this = _item14;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-4"];;
	_this enableDynamicSimulation true;
};
_this = _item15;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-5"];;
	_this setBehaviour "SAFE";
	_this setSpeedMode "LIMITED";
	_this enableDynamicSimulation true;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];

private _item18 = [];
if (_layerRoot) then {
	_item18 = _item15 addWaypoint [[6524.15,19948,0],50];
	_this = _item18;
	_waypoints pushback _this;
	_waypointIDs pushback 18;
	_this setWaypointType "MOVE";
};

private _item19 = [];
if (_layerRoot) then {
	_item19 = _item15 addWaypoint [[6479.58,20000,0],50];
	_this = _item19;
	_waypoints pushback _this;
	_waypointIDs pushback 19;
	_this setWaypointType "MOVE";
};

private _item20 = [];
if (_layerRoot) then {
	_item20 = _item15 addWaypoint [[6559.26,20058,0],100];
	_this = _item20;
	_waypoints pushback _this;
	_waypointIDs pushback 20;
	_this setWaypointType "MOVE";
};

private _item21 = [];
if (_layerRoot) then {
	_item21 = _item15 addWaypoint [[6588.1,19983.8,0],60];
	_this = _item21;
	_waypoints pushback _this;
	_waypointIDs pushback 21;
	_this setWaypointType "MOVE";
};

private _item22 = [];
if (_layerRoot) then {
	_item22 = _item15 addWaypoint [[6525.66,19951.9,9.15527e-005],0];
	_this = _item22;
	_waypoints pushback _this;
	_waypointIDs pushback 22;
	_this setWaypointType "CYCLE";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];

private _item23 = objNull;
if (_layerRoot) then {
	_item23 = (group (missionNamespace getvariable ["BIS_functions_mainscope",objnull])) createUnit ["Logic",[6530.29,19996.2,0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_logics pushback _this;
	_logicIDs pushback 23;
	_this setPosWorld [6530.29,19996.2,172.289];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
};


///////////////////////////////////////////////////////////////////////////////////////////
// Layers


///////////////////////////////////////////////////////////////////////////////////////////
// Crews


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections
if (!isNull _item1 && !isNull _item23) then {_item1 synchronizeObjectsAdd [_item23]; _item23 synchronizeObjectsAdd [_item1];};
if (!isNull _item7 && !isNull _item23) then {_item7 synchronizeObjectsAdd [_item23]; _item23 synchronizeObjectsAdd [_item7];};


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
	if !(isnull _item23) then {
		this = _item23;
		this setvariable ["Destroy",true,true];;
	};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
