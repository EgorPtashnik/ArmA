// Export of '000_MP_HeloCoop_SM_Destroy_B.Altis' by Ta SleÄŤna! on v0.9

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

private _item43 = grpNull;
if (_layerRoot) then {
	_item43 = createGroup resistance;
	_this = _item43;
	_groups pushback _this;
	_groupIDs pushback 43;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item21 = objNull;
if (_layerRoot) then {
	_item21 = createVehicle ["CamoNet_INDP_big_F",[12597.5,22450.6,0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosWorld [12597.5,22450.6,41.8794];
	_this setVectorDirAndUp [[-0.960128,0.276308,-0.042513],[-0.0346456,0.033295,0.998845]];
	_this enableSimulation false;
};

private _item22 = objNull;
if (_layerRoot) then {
	_item22 = createVehicle ["CamoNet_INDP_open_F",[12602.2,22522.8,0.645477],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosWorld [12602.2,22522.8,39.2701];
	_this setVectorDirAndUp [[-0.416544,0.909116,0],[0,0,1]];
	_this enableSimulation false;
};

private _item23 = objNull;
if (_layerRoot) then {
	_item23 = createVehicle ["CamoNet_INDP_big_F",[12584.6,22509.8,0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosWorld [12584.6,22509.8,38.1051];
	_this setVectorDirAndUp [[-0.848365,0.524903,-0.0689492],[-0.0744596,0.01064,0.997167]];
	_this enableSimulation false;
};

private _item24 = objNull;
if (_layerRoot) then {
	_item24 = createVehicle ["I_Truck_02_ammo_F",[12599.2,22447.9,0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosWorld [12599.1,22448,42.3367];
	_this setVectorDirAndUp [[0.989765,0.140201,0.0266451],[-0.031983,0.0359582,0.998841]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item28 = objNull;
if (_layerRoot) then {
	_item28 = createVehicle ["I_Truck_02_fuel_F",[12588.2,22509.4,0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosWorld [12588,22509.5,38.7046];
	_this setVectorDirAndUp [[0.859652,-0.505127,0.0764599],[-0.0823908,0.0106275,0.996543]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item29 = objNull;
if (_layerRoot) then {
	_item29 = createVehicle ["I_Truck_02_fuel_F",[12599.6,22520.9,0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosWorld [12599.4,22520.9,39.5981];
	_this setVectorDirAndUp [[0.513383,-0.856969,0.0451771],[-0.0876599,0,0.99615]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item30 = objNull;
if (_layerRoot) then {
	_item30 = createVehicle ["I_Truck_02_box_F",[12586.4,22505.9,0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setPosWorld [12586.2,22506,38.623];
	_this setVectorDirAndUp [[0.924773,-0.374635,0.0666668],[-0.0492681,0.0558407,0.997223]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item33 = objNull;
if (_layerRoot) then {
	_item33 = createVehicle ["Land_WoodenCrate_01_stack_x3_F",[12604.2,22522.5,0],[],0,"CAN_COLLIDE"];
	_this = _item33;
	_objects pushback _this;
	_objectIDs pushback 33;
	_this setPosWorld [12604.2,22522.5,38.3403];
	_this setVectorDirAndUp [[-0.601565,-0.796997,-0.054003],[-0.0876609,-0.00133173,0.996149]];
};

private _item34 = objNull;
if (_layerRoot) then {
	_item34 = createVehicle ["Land_WoodenCrate_01_F",[12606,22522.3,0],[],0,"CAN_COLLIDE"];
	_this = _item34;
	_objects pushback _this;
	_objectIDs pushback 34;
	_this setPosWorld [12606,22522.3,38.1351];
	_this setVectorDirAndUp [[0,0.999999,0.00133688],[-0.0876609,-0.00133173,0.996149]];
};

private _item38 = objNull;
if (_layerRoot) then {
	_item38 = createVehicle ["Campfire_burning_F",[12611.3,22496.7,0.000205994],[],0,"CAN_COLLIDE"];
	_this = _item38;
	_objects pushback _this;
	_objectIDs pushback 38;
	_this setPosWorld [12611.3,22496.7,38.5575];
	_this setVectorDirAndUp [[0,0.998913,-0.0466163],[-0.0876616,0.0464368,0.995067]];
};

private _item39 = objNull;
if (_layerRoot) then {
	_item39 = createVehicle ["Land_ClutterCutter_medium_F",[12611.2,22497.6,0.36787],[],0,"CAN_COLLIDE"];
	_this = _item39;
	_objects pushback _this;
	_objectIDs pushback 39;
	_this setPosWorld [12611.2,22497.6,38.6542];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
};

private _item40 = objNull;
if (_layerRoot) then {
	_item40 = createVehicle ["Box_IND_AmmoOrd_F",[12605.4,22520.7,0],[],0,"CAN_COLLIDE"];
	_this = _item40;
	_objects pushback _this;
	_objectIDs pushback 40;
	_this setPosWorld [12605.4,22520.7,38.0157];
	_this setVectorDirAndUp [[0.980219,-0.178245,0.0860207],[-0.0876609,-0.00133173,0.996149]];
	[_this,"[[[[],[]],[[""ATMine_Range_Mag"",""APERSMine_Range_Mag"",""APERSBoundingMine_Range_Mag"",""SLAMDirectionalMine_Wire_Mag"",""APERSTripMine_Wire_Mag"",""ClaymoreDirectionalMine_Remote_Mag"",""DemoCharge_Remote_Mag"",""SatchelCharge_Remote_Mag""],[5,5,5,5,5,5,5,5]],[[],[]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item42 = objNull;
if (_layerRoot) then {
	_item42 = _item41 createUnit ["I_soldier_F",[12610.1,22498.8,0],[],0,"CAN_COLLIDE"];
	_item41 selectLeader _item42;
	_this = _item42;
	_objects pushback _this;
	_objectIDs pushback 42;
	_this setPosWorld [12610.1,22498.8,38.1408];
	_this setVectorDirAndUp [[0.49098,-0.871171,0],[0,0,1]];
	_this setname "Andreas Haikias";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "Male01GRE";;
	_this setpitch 0.96;;
};

private _item44 = objNull;
if (_layerRoot) then {
	_item44 = _item43 createUnit ["I_Soldier_AR_F",[12613.4,22457.3,-5.72205e-005],[],0,"CAN_COLLIDE"];
	_item43 selectLeader _item44;
	_this = _item44;
	_objects pushback _this;
	_objectIDs pushback 44;
	_this setPosWorld [12613.4,22457.3,40.694];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Kostis Baros";;
	_this setface "Mavros";;
	_this setspeaker "male02gre";;
	_this setpitch 1.0011;;
};

private _item45 = objNull;
if (_layerRoot) then {
	_item45 = _item43 createUnit ["I_Soldier_LAT_F",[12614.9,22456.7,-2.67029e-005],[],0,"CAN_COLLIDE"];
	_this = _item45;
	_objects pushback _this;
	_objectIDs pushback 45;
	_this setPosWorld [12614.9,22456.8,40.8456];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Gerasimos Tavoularis";;
	_this setface "GreekHead_A3_02";;
	_this setspeaker "male01gre";;
	_this setpitch 1.0214;;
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
	_this enableDynamicSimulation true;
};
_this = _item43;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-2"];;
	_this setBehaviour "SAFE";
	_this setSpeedMode "LIMITED";
	_this enableDynamicSimulation true;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];

private _item46 = [];
if (_layerRoot) then {
	_item46 = _item43 addWaypoint [[12588,22535.2,0],50];
	_this = _item46;
	_waypoints pushback _this;
	_waypointIDs pushback 46;
	_this setWaypointType "MOVE";
};

private _item47 = [];
if (_layerRoot) then {
	_item47 = _item43 addWaypoint [[12664.6,22525.5,0],50];
	_this = _item47;
	_waypoints pushback _this;
	_waypointIDs pushback 47;
	_this setWaypointType "MOVE";
};

private _item48 = [];
if (_layerRoot) then {
	_item48 = _item43 addWaypoint [[12575.4,22447.2,0],50];
	_this = _item48;
	_waypoints pushback _this;
	_waypointIDs pushback 48;
	_this setWaypointType "MOVE";
};

private _item49 = [];
if (_layerRoot) then {
	_item49 = _item43 addWaypoint [[12649.8,22437.5,0],50];
	_this = _item49;
	_waypoints pushback _this;
	_waypointIDs pushback 49;
	_this setWaypointType "MOVE";
};

private _item50 = [];
if (_layerRoot) then {
	_item50 = _item43 addWaypoint [[12592.6,22525.9,0],0];
	_this = _item50;
	_waypoints pushback _this;
	_waypointIDs pushback 50;
	_this setWaypointType "CYCLE";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];

private _item31 = objNull;
if (_layerRoot) then {
	_item31 = (group (missionNamespace getvariable ["BIS_functions_mainscope",objnull])) createUnit ["Logic",[12590,22476,0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_logics pushback _this;
	_logicIDs pushback 31;
	_this setPosWorld [12590,22476,38.7709];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	N_SupplyDepot_B = _this;
	_this setVehicleVarName "N_SupplyDepot_B";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Layers


///////////////////////////////////////////////////////////////////////////////////////////
// Crews


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections
if (!isNull _item24 && !isNull _item31) then {_item24 synchronizeObjectsAdd [_item31]; _item31 synchronizeObjectsAdd [_item24];};
if (!isNull _item28 && !isNull _item31) then {_item28 synchronizeObjectsAdd [_item31]; _item31 synchronizeObjectsAdd [_item28];};
if (!isNull _item29 && !isNull _item31) then {_item29 synchronizeObjectsAdd [_item31]; _item31 synchronizeObjectsAdd [_item29];};
if (!isNull _item30 && !isNull _item31) then {_item30 synchronizeObjectsAdd [_item31]; _item31 synchronizeObjectsAdd [_item30];};


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
	if !(isnull _item31) then {
		this = _item31;
		this setVariable ["Destroy",true];missionNamespace setVariable["N_SupplyDepot_B", this, true];;
	};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
