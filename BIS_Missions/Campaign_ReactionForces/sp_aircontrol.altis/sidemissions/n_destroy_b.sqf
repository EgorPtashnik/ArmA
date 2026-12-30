// Export of '000_MP_HeloCoop_SideMission_UAV_B.Altis' by Ta SleÄŤna! on v0.9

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

private _item8 = grpNull;
if (_layerRoot) then {
	_item8 = createGroup resistance;
	_this = _item8;
	_groups pushback _this;
	_groupIDs pushback 8;
};

private _item13 = grpNull;
if (_layerRoot) then {
	_item13 = createGroup resistance;
	_this = _item13;
	_groups pushback _this;
	_groupIDs pushback 13;
};

private _item23 = grpNull;
if (_layerRoot) then {
	_item23 = createGroup resistance;
	_this = _item23;
	_groups pushback _this;
	_groupIDs pushback 23;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item1 = objNull;
if (_layerRoot) then {
	_item1 = createVehicle ["I_UGV_01_rcws_F",[5646.44,19548.3,0],[],0,"CAN_COLLIDE"];
	createVehicleCrew _item1;
	private _crew = crew _item1;
	_crew joinsilent _item0;
	_objects append _crew;
	_objectIDs append (_crew apply {-1});
	_this = _item1;
	_objects pushback _this;
	_objectIDs pushback 1;
	_this setPosWorld [5646.36,19548.2,206.88];
	_this setVectorDirAndUp [[0.984736,0.170583,0.0345881],[-0.0346439,-0.00265045,0.999396]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportOwnPosition true;
};

private _item5 = objNull;
if (_layerRoot) then {
	_item5 = createVehicle ["I_UGV_01_rcws_F",[5701.69,19569.3,0],[],0,"CAN_COLLIDE"];
	createVehicleCrew _item5;
	private _crew = crew _item5;
	_crew joinsilent _item4;
	_objects append _crew;
	_objectIDs append (_crew apply {-1});
	_this = _item5;
	_objects pushback _this;
	_objectIDs pushback 5;
	_this setPosWorld [5701.92,19569.4,206.058];
	_this setVectorDirAndUp [[0.540033,0.837506,-0.0833603],[0.00133721,0.0981907,0.995167]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportOwnPosition true;
};

private _item9 = objNull;
if (_layerRoot) then {
	_item9 = _item8 createUnit ["I_soldier_UAV_F",[5640.51,19550.4,0],[],0,"CAN_COLLIDE"];
	_item8 selectLeader _item9;
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosWorld [5640.51,19550.5,204.594];
	_this setVectorDirAndUp [[0.767378,-0.641195,0],[0,0,1]];
	_this setname "Leventis Dimitriadis";;
	_this setface "Ioannou";;
	_this setspeaker "Male01GRE";;
	_this setpitch 0.96;;
};

private _item11 = objNull;
if (_layerRoot) then {
	_item11 = createVehicle ["CargoNet_01_barrels_F",[5647.31,19552.9,1.52588e-005],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setPosWorld [5647.27,19552.9,205.359];
	_this setVectorDirAndUp [[0.990543,0.124595,0.0574561],[-0.0572399,-0.00531777,0.998346]];
};

private _item12 = objNull;
if (_layerRoot) then {
	_item12 = createVehicle ["Oil_Spill_F",[5645.13,19548,0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setPosWorld [5645.13,19548,204.746];
	_this setVectorDirAndUp [[0,0.999996,0.00265204],[-0.0346439,-0.00265045,0.999396]];
};

private _item14 = objNull;
if (_layerRoot) then {
	_item14 = _item13 createUnit ["I_Soldier_M_F",[5665.64,19536.3,0],[],0,"CAN_COLLIDE"];
	_item13 selectLeader _item14;
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setPosWorld [5665.64,19536.4,206.383];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Leventis Costas";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "Male03GRE";;
	_this setpitch 0.99;;
};

private _item15 = objNull;
if (_layerRoot) then {
	_item15 = _item13 createUnit ["I_soldier_F",[5662.68,19535.4,-9.15527e-005],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setPosWorld [5662.68,19535.4,206.205];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Nikas Maras";;
	_this setface "GreekHead_A3_07";;
	_this setspeaker "male06gre";;
	_this setpitch 1.01258;;
};

private _item22 = objNull;
if (_layerRoot) then {
	_item22 = createVehicle ["Box_IND_AmmoOrd_F",[5645.98,19552.9,0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosWorld [5645.97,19552.9,205.064];
	_this setVectorDirAndUp [[0,0.99985,-0.0173316],[-0.0346456,0.0173212,0.99925]];
	[_this,"[[[[],[]],[[""ATMine_Range_Mag"",""APERSMine_Range_Mag"",""APERSBoundingMine_Range_Mag"",""SLAMDirectionalMine_Wire_Mag"",""APERSTripMine_Wire_Mag"",""ClaymoreDirectionalMine_Remote_Mag"",""DemoCharge_Remote_Mag"",""SatchelCharge_Remote_Mag""],[5,5,5,5,5,5,5,5]],[[],[]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item25 = objNull;
if (_layerRoot) then {
	_item25 = _item23 createUnit ["I_Soldier_repair_F",[5644.11,19549.5,0],[],0,"CAN_COLLIDE"];
	_item23 selectLeader _item25;
	_this = _item25;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosWorld [5644.11,19549.6,204.716];
	_this setVectorDirAndUp [[0.693953,-0.71968,0.0221471],[-0.0346439,-0.00265045,0.999396]];
	_this setUnitPos "MIDDLE";
	_this setname "Dimitirou Costas";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "Male01GRE";;
	_this setpitch 0.96;;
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
_this = _item8;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-3"];;
};
_this = _item13;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-4"];;
	_this setBehaviour "SAFE";
	_this setSpeedMode "LIMITED";
	_this enableDynamicSimulation true;
};
_this = _item23;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-5"];;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];

private _item16 = [];
if (_layerRoot) then {
	_item16 = _item13 addWaypoint [[5684.08,19588.7,0],50];
	_this = _item16;
	_waypoints pushback _this;
	_waypointIDs pushback 16;
	_this setWaypointType "MOVE";
};

private _item17 = [];
if (_layerRoot) then {
	_item17 = _item13 addWaypoint [[5748.25,19543.5,0],50];
	_this = _item17;
	_waypoints pushback _this;
	_waypointIDs pushback 17;
	_this setWaypointType "MOVE";
};

private _item18 = [];
if (_layerRoot) then {
	_item18 = _item13 addWaypoint [[5634.24,19482.4,0],50];
	_this = _item18;
	_waypoints pushback _this;
	_waypointIDs pushback 18;
	_this setWaypointType "MOVE";
};

private _item19 = [];
if (_layerRoot) then {
	_item19 = _item13 addWaypoint [[5609.04,19548.1,0],50];
	_this = _item19;
	_waypoints pushback _this;
	_waypointIDs pushback 19;
	_this setWaypointType "MOVE";
};

private _item20 = [];
if (_layerRoot) then {
	_item20 = _item13 addWaypoint [[5677.97,19585.7,0],0];
	_this = _item20;
	_waypoints pushback _this;
	_waypointIDs pushback 20;
	_this setWaypointType "CYCLE";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];

private _item10 = objNull;
if (_layerRoot) then {
	_item10 = (group (missionNamespace getvariable ["BIS_functions_mainscope",objnull])) createUnit ["Logic",[5645.15,19543.8,0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_logics pushback _this;
	_logicIDs pushback 10;
	_this setPosWorld [5645.15,19543.8,204.83];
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
if (!isNull _item1 && !isNull _item10) then {_item1 synchronizeObjectsAdd [_item10]; _item10 synchronizeObjectsAdd [_item1];};
if (!isNull _item5 && !isNull _item10) then {_item5 synchronizeObjectsAdd [_item10]; _item10 synchronizeObjectsAdd [_item5];};


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
	if !(isnull _item10) then {
		this = _item10;
		this setvariable ["Destroy",true,true];;
	};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
