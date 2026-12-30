// Export of '000_MP_HeloCoop_SideMission_UAV_A.Altis' by Ta SleÄŤna! on v0.9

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

private _item10 = grpNull;
if (_layerRoot) then {
	_item10 = createGroup resistance;
	_this = _item10;
	_groups pushback _this;
	_groupIDs pushback 10;
};

private _item12 = grpNull;
if (_layerRoot) then {
	_item12 = createGroup resistance;
	_this = _item12;
	_groups pushback _this;
	_groupIDs pushback 12;
};

private _item14 = grpNull;
if (_layerRoot) then {
	_item14 = createGroup resistance;
	_this = _item14;
	_groups pushback _this;
	_groupIDs pushback 14;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item3 = objNull;
if (_layerRoot) then {
	_item3 = createVehicle ["I_UGV_01_rcws_F",[6243.08,19400,0],[],0,"CAN_COLLIDE"];
	createVehicleCrew _item3;
	private _crew = crew _item3;
	_crew joinsilent _item0;
	_objects append _crew;
	_objectIDs append (_crew apply {-1});
	_this = _item3;
	_objects pushback _this;
	_objectIDs pushback 3;
	_this setPosWorld [6243.06,19399.8,175.255];
	_this setVectorDirAndUp [[0.318343,0.947907,0.0114283],[-0.0239912,-0.0039956,0.999704]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportOwnPosition true;
};

private _item7 = objNull;
if (_layerRoot) then {
	_item7 = createVehicle ["I_UGV_01_rcws_F",[6189.85,19305.9,0.000152588],[],0,"CAN_COLLIDE"];
	createVehicleCrew _item7;
	private _crew = crew _item7;
	_crew joinsilent _item4;
	_objects append _crew;
	_objectIDs append (_crew apply {-1});
	_this = _item7;
	_objects pushback _this;
	_objectIDs pushback 7;
	_this setPosWorld [6189.81,19305.4,172.676];
	_this setVectorDirAndUp [[0.789402,0.608032,-0.0845061],[0.0585666,0.0624364,0.996329]];
	[_this,"[[[[],[]],[[],[]],[[""FirstAidKit""],[4]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportOwnPosition true;
};

private _item8 = objNull;
if (_layerRoot) then {
	_item8 = createVehicle ["CargoNet_01_barrels_F",[6203.59,19308.8,1.52588e-005],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setPosWorld [6203.56,19308.8,170.457];
	_this setVectorDirAndUp [[-0.676984,0.733812,-0.0566818],[-0.0359766,0.0439279,0.998387]];
};

private _item9 = objNull;
if (_layerRoot) then {
	_item9 = createVehicle ["Box_IND_AmmoOrd_F",[6196.15,19302.3,0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosWorld [6196.13,19302.3,170.605];
	_this setVectorDirAndUp [[-0.672629,0.739195,0.0340655],[0.0213272,-0.026651,0.999417]];
	[_this,"[[[[],[]],[[""ATMine_Range_Mag"",""APERSMine_Range_Mag"",""APERSBoundingMine_Range_Mag"",""SLAMDirectionalMine_Wire_Mag"",""APERSTripMine_Wire_Mag"",""ClaymoreDirectionalMine_Remote_Mag"",""DemoCharge_Remote_Mag"",""SatchelCharge_Remote_Mag""],[5,5,5,5,5,5,5,5]],[[],[]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
};

private _item11 = objNull;
if (_layerRoot) then {
	_item11 = _item10 createUnit ["I_Soldier_repair_F",[6191.07,19302.1,0],[],0,"CAN_COLLIDE"];
	_item10 selectLeader _item11;
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setPosWorld [6191.07,19302.1,170.574];
	_this setVectorDirAndUp [[-0.0189358,0.999821,0],[0,0,1]];
	_this setUnitPos "MIDDLE";
	_this setname "Kostis Athanasiadis";;
	_this setface "GreekHead_A3_06";;
	_this setspeaker "Male03GRE";;
	_this setpitch 0.98;;
};

private _item13 = objNull;
if (_layerRoot) then {
	_item13 = _item12 createUnit ["I_soldier_UAV_F",[6200.18,19307.8,0.000137329],[],0,"CAN_COLLIDE"];
	_item12 selectLeader _item13;
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setPosWorld [6200.18,19307.9,169.971];
	_this setVectorDirAndUp [[-0.955194,0.295981,0],[0,0,1]];
	_this setname "Panagiotis Haikias";;
	_this setface "GreekHead_A3_08";;
	_this setspeaker "Male05GRE";;
	_this setpitch 1;;
};

private _item15 = objNull;
if (_layerRoot) then {
	_item15 = _item14 createUnit ["I_Soldier_GL_F",[6238.78,19272.1,0.000579834],[],0,"CAN_COLLIDE"];
	_item14 selectLeader _item15;
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setPosWorld [6238.78,19272.1,176.71];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Vasilis Cosmos";;
	_this setface "GreekHead_A3_06";;
	_this setspeaker "Male06GRE";;
	_this setpitch 1.04;;
};

private _item16 = objNull;
if (_layerRoot) then {
	_item16 = _item14 createUnit ["I_Soldier_AR_F",[6236.97,19270.4,0.000442505],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setPosWorld [6236.97,19270.5,177.242];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setname "Arion Costas";;
	_this setface "Mavros";;
	_this setspeaker "male05gre";;
	_this setpitch 1.0296;;
};

private _item23 = objNull;
if (_layerRoot) then {
	_item23 = createVehicle ["Land_WoodenBox_F",[6213.26,19319.9,0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosWorld [6213.27,19319.9,169.454];
	_this setVectorDirAndUp [[-0.577746,-0.813339,0.0684699],[-0.033315,0.107315,0.993667]];
};

private _item24 = objNull;
if (_layerRoot) then {
	_item24 = createVehicle ["Oil_Spill_F",[6201.96,19309.4,9.15527e-005],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosWorld [6201.96,19309.4,169.873];
	_this setVectorDirAndUp [[-0.806563,0.590979,-0.0141628],[0.0146643,0.043953,0.998926]];
};

private _item25 = objNull;
if (_layerRoot) then {
	_item25 = createVehicle ["Land_CanisterFuel_F",[6201.28,19310.3,0.000167847],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosWorld [6201.27,19310.3,170.116];
	_this setVectorDirAndUp [[0,0.999033,-0.0439577],[0.0146643,0.043953,0.998926]];
};

private _item26 = objNull;
if (_layerRoot) then {
	_item26 = createVehicle ["Land_PaperBox_open_empty_F",[6201.6,19306.7,0.000167847],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosWorld [6201.6,19306.7,170.604];
	_this setVectorDirAndUp [[-0.847274,0.531043,-0.010928],[0.0146643,0.043953,0.998926]];
};

private _item27 = objNull;
if (_layerRoot) then {
	_item27 = createVehicle ["Item_I_UavTerminal",[6194.28,19302,0.800842],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosWorld [6194.28,19302,171.844];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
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
_this = _item10;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-3"];;
	_this enableDynamicSimulation true;
};
_this = _item12;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupID ["Alpha 1-4"];;
	_this enableDynamicSimulation true;
};
_this = _item14;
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

private _item17 = [];
if (_layerRoot) then {
	_item17 = _item14 addWaypoint [[6193.61,19255.6,0.000564575],50];
	_this = _item17;
	_waypoints pushback _this;
	_waypointIDs pushback 17;
	_this setWaypointType "MOVE";
};

private _item18 = [];
if (_layerRoot) then {
	_item18 = _item14 addWaypoint [[6149.05,19307.6,0.000564575],50];
	_this = _item18;
	_waypoints pushback _this;
	_waypointIDs pushback 18;
	_this setWaypointType "MOVE";
};

private _item19 = [];
if (_layerRoot) then {
	_item19 = _item14 addWaypoint [[6228.72,19365.6,0.000564575],100];
	_this = _item19;
	_waypoints pushback _this;
	_waypointIDs pushback 19;
	_this setWaypointType "MOVE";
};

private _item20 = [];
if (_layerRoot) then {
	_item20 = _item14 addWaypoint [[6257.56,19291.4,0.000564575],60];
	_this = _item20;
	_waypoints pushback _this;
	_waypointIDs pushback 20;
	_this setWaypointType "MOVE";
};

private _item21 = [];
if (_layerRoot) then {
	_item21 = _item14 addWaypoint [[6195.12,19259.5,0.000656128],0];
	_this = _item21;
	_waypoints pushback _this;
	_waypointIDs pushback 21;
	_this setWaypointType "CYCLE";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];

private _item22 = objNull;
if (_layerRoot) then {
	_item22 = (group (missionNamespace getvariable ["BIS_functions_mainscope",objnull])) createUnit ["Logic",[6187.89,19313.2,0.000564575],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_logics pushback _this;
	_logicIDs pushback 22;
	_this setPosWorld [6187.89,19313.2,170.393];
	_this setVectorDirAndUp [[0,0.999147,0.0412979],[0.073137,-0.0411873,0.996471]];
};


///////////////////////////////////////////////////////////////////////////////////////////
// Layers


///////////////////////////////////////////////////////////////////////////////////////////
// Crews


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections
if (!isNull _item3 && !isNull _item22) then {_item3 synchronizeObjectsAdd [_item22]; _item22 synchronizeObjectsAdd [_item3];};
if (!isNull _item7 && !isNull _item22) then {_item7 synchronizeObjectsAdd [_item22]; _item22 synchronizeObjectsAdd [_item7];};


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
	if !(isnull _item22) then {
		this = _item22;
		this setvariable ["Destroy",true,true];;
	};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
