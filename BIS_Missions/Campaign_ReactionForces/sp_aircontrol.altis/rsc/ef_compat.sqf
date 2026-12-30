// Export of 'ef_ac_compat.Altis' by Lexx on v0.9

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

private _item20 = grpNull;
if (_layerRoot) then {
	_item20 = createGroup west;
	_this = _item20;
	_groups pushback _this;
	_groupIDs pushback 20;
};

private _item25 = grpNull;
if (_layerRoot) then {
	_item25 = createGroup west;
	_this = _item25;
	_groups pushback _this;
	_groupIDs pushback 25;
};

private _item30 = grpNull;
if (_layerRoot) then {
	_item30 = createGroup west;
	_this = _item30;
	_groups pushback _this;
	_groupIDs pushback 30;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item21 = objNull;
if (_layerRoot) then {
	_item21 = _item20 createUnit ["EF_B_Marine_BoatCrew_Des",[1412.83,27677.3,185.97],[],0,"CAN_COLLIDE"];
	_item20 selectLeader _item21;
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosWorld [5982.11,24119.6,1.72103];
	_this setVectorDirAndUp [[-0.653282,0.757115,0],[0,0,1]];
	EF_LCC_1D = _this;
	_this setVehicleVarName "EF_LCC_1D";
	_this setname "Charlie Jackson";;
	_this setface "WhiteHead_16";;
	_this setspeaker "male06eng";;
	_this setpitch 1.03392;;
};

private _item24 = objNull;
if (_layerRoot) then {
	_item24 = createVehicle ["EF_B_LCC_MJTF_Des",[5982.11,24119.6,145.09],[],0,"FLY"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosWorld [5982.11,24119.6,1.72103];
	_this setVectorDirAndUp [[-0.653282,0.757115,0],[0,0,1]];
	EF_LCC_1 = _this;
	_this setVehicleVarName "EF_LCC_1";
	[_this,"[[[[""ef_arifle_mxar_coy"",""launch_NLAW_F""],[3,1]],[[""EF_30Rnd_65x39_caseless_coy_mag"",""EF_100Rnd_65x39_caseless_coy_mag"",""HandGrenade"",""MiniGrenade"",""1Rnd_HE_Grenade_shell"",""1Rnd_Smoke_Grenade_shell"",""1Rnd_SmokeGreen_Grenade_shell"",""1Rnd_SmokeOrange_Grenade_shell"",""1Rnd_SmokeBlue_Grenade_shell"",""SmokeShell"",""SmokeShellGreen"",""SmokeShellOrange"",""SmokeShellBlue"",""NLAW_F"",""Titan_AT"",""Titan_AP"",""Titan_AA""],[24,12,6,6,6,3,3,3,3,8,8,8,8,5,2,2,2]],[[""FirstAidKit""],[10]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportRemoteTargets true;
	_this setVehicleReceiveRemoteTargets true;
	_this setVehicleReportOwnPosition true;
	_this animateDoor ["ramp_rear_source",0,true];;
	_this animateDoor ["ramp_front_source",0,true];;
	[_this, 1, 7] spawn ef_fnc_LCCInitHullNumbers;;
	[_this, 6, 8] spawn ef_fnc_LCCInitHullNumbers;;
};

private _item26 = objNull;
if (_layerRoot) then {
	_item26 = _item25 createUnit ["EF_B_Marine_BoatCrew_Des",[1254.35,27303.9,185.97],[],0,"CAN_COLLIDE"];
	_item25 selectLeader _item26;
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosWorld [5257.68,23977.6,1.72103];
	_this setVectorDirAndUp [[-0.644871,0.764291,0],[0,0,1]];
	EF_LCC_2D = _this;
	_this setVehicleVarName "EF_LCC_2D";
	_this setname "Michael Moore";;
	_this setface "GreekHead_A3_05";;
	_this setspeaker "male08eng";;
	_this setpitch 1.02819;;
};

private _item29 = objNull;
if (_layerRoot) then {
	_item29 = createVehicle ["EF_B_LCC_MJTF_Des",[5257.68,23977.6,178.23],[],0,"FLY"];
	_this = _item29;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosWorld [5257.68,23977.6,1.72103];
	_this setVectorDirAndUp [[-0.644871,0.764291,0],[0,0,1]];
	EF_LCC_2 = _this;
	_this setVehicleVarName "EF_LCC_2";
	[_this,"[[[[""ef_arifle_mxar_coy"",""launch_NLAW_F""],[3,1]],[[""EF_30Rnd_65x39_caseless_coy_mag"",""EF_100Rnd_65x39_caseless_coy_mag"",""HandGrenade"",""MiniGrenade"",""1Rnd_HE_Grenade_shell"",""1Rnd_Smoke_Grenade_shell"",""1Rnd_SmokeGreen_Grenade_shell"",""1Rnd_SmokeOrange_Grenade_shell"",""1Rnd_SmokeBlue_Grenade_shell"",""SmokeShell"",""SmokeShellGreen"",""SmokeShellOrange"",""SmokeShellBlue"",""NLAW_F"",""Titan_AT"",""Titan_AP"",""Titan_AA""],[24,12,6,6,6,3,3,3,3,8,8,8,8,5,2,2,2]],[[""FirstAidKit""],[10]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportRemoteTargets true;
	_this setVehicleReceiveRemoteTargets true;
	_this setVehicleReportOwnPosition true;
	_this animateDoor ["ramp_rear_source",0,true];;
	_this animateDoor ["ramp_front_source",0,true];;
	[_this, 1, 7] spawn ef_fnc_LCCInitHullNumbers;;
	[_this, 6, 8] spawn ef_fnc_LCCInitHullNumbers;;
};

private _item31 = objNull;
if (_layerRoot) then {
	_item31 = _item30 createUnit ["EF_B_Marine_BoatCrew_Des",[3356.34,28508.8,185.708],[],0,"CAN_COLLIDE"];
	_item30 selectLeader _item31;
	_this = _item31;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setPosWorld [6564.5,24758.8,12.7054];
	_this setVectorDirAndUp [[-0.82857,0.559886,0],[0,0,1]];
	EF_LCC_3D = _this;
	_this setVehicleVarName "EF_LCC_3D";
	_this setname "Ryan Price";;
	_this setface "GreekHead_A3_09";;
	_this setspeaker "Male08ENG";;
	_this setpitch 0.99;;
};

private _item34 = objNull;
if (_layerRoot) then {
	_item34 = createVehicle ["EF_B_LCC_MJTF_Des",[6564.5,24758.8,162.909],[],0,"FLY"];
	_this = _item34;
	_objects pushback _this;
	_objectIDs pushback 34;
	_this setPosWorld [6564.5,24758.8,12.7054];
	_this setVectorDirAndUp [[-0.82857,0.559886,0],[0,0,1]];
	EF_LCC_3 = _this;
	_this setVehicleVarName "EF_LCC_3";
	[_this,"[[[[""ef_arifle_mxar_coy"",""launch_NLAW_F""],[3,1]],[[""EF_30Rnd_65x39_caseless_coy_mag"",""EF_100Rnd_65x39_caseless_coy_mag"",""HandGrenade"",""MiniGrenade"",""1Rnd_HE_Grenade_shell"",""1Rnd_Smoke_Grenade_shell"",""1Rnd_SmokeGreen_Grenade_shell"",""1Rnd_SmokeOrange_Grenade_shell"",""1Rnd_SmokeBlue_Grenade_shell"",""SmokeShell"",""SmokeShellGreen"",""SmokeShellOrange"",""SmokeShellBlue"",""NLAW_F"",""Titan_AT"",""Titan_AP"",""Titan_AA""],[24,12,6,6,6,3,3,3,3,8,8,8,8,5,2,2,2]],[[""FirstAidKit""],[10]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	_this setVehicleReportRemoteTargets true;
	_this setVehicleReceiveRemoteTargets true;
	_this setVehicleReportOwnPosition true;
	_this animateDoor ["ramp_rear_source",0,true];;
	_this animateDoor ["ramp_front_source",0,true];;
	[_this, 1, 7] spawn ef_fnc_LCCInitHullNumbers;;
	[_this, 6, 8] spawn ef_fnc_LCCInitHullNumbers;;
};

private _item36 = objNull;
if (_layerRoot) then {
	_item36 = createSimpleObject ["B_SAM_System_01_F",[1423.25,27596.1,15.8852]];
	_this = _item36;
	_objects pushback _this;
	_objectIDs pushback 36;
	_this setPosWorld [1423.25,27596.1,17.6417];
	_this setVectorDirAndUp [[0.887112,-0.461555,0],[0,0,1]];
	_this enableSimulation false;
	_this setVehicleReportRemoteTargets true;
	_this setVehicleReceiveRemoteTargets true;
	_this setVehicleReportOwnPosition true;
	_this setVehicleRadar 1;
};

private _item37 = objNull;
if (_layerRoot) then {
	_item37 = createSimpleObject ["B_SAM_System_01_F",[1316.95,27625.4,20.7144]];
	_this = _item37;
	_objects pushback _this;
	_objectIDs pushback 37;
	_this setPosWorld [1316.95,27625.4,22.4708];
	_this setVectorDirAndUp [[-0.893432,0.449198,0],[0,0,1]];
	_this enableSimulation false;
	_this setVehicleReportRemoteTargets true;
	_this setVehicleReceiveRemoteTargets true;
	_this setVehicleReportOwnPosition true;
	_this setVehicleRadar 1;
};

private _item38 = objNull;
if (_layerRoot) then {
	_item38 = createSimpleObject ["EF_LPD_Turret_1_MJTF_Des",[1417.28,27588,20.1073]];
	_this = _item38;
	_objects pushback _this;
	_objectIDs pushback 38;
	_this setPosWorld [1417.28,27588,20.9244];
	_this setVectorDirAndUp [[0.904173,-0.427166,0],[0,0,1]];
	_this enableSimulation false;
	_this setVehicleReportRemoteTargets true;
	_this setVehicleReceiveRemoteTargets true;
	_this setVehicleReportOwnPosition true;
};

private _item39 = objNull;
if (_layerRoot) then {
	_item39 = createSimpleObject ["EF_LPD_Turret_1_MJTF_Des",[1328.75,27646.8,25.0574]];
	_this = _item39;
	_objects pushback _this;
	_objectIDs pushback 39;
	_this setPosWorld [1328.75,27646.8,25.8745];
	_this setVectorDirAndUp [[-0.874351,0.485294,0],[0,0,1]];
	_this enableSimulation false;
	_this setVehicleReportRemoteTargets true;
	_this setVehicleReceiveRemoteTargets true;
	_this setVehicleReportOwnPosition true;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Triggers
private _triggers = [];
private _triggerIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Group attributes (applied only once group units exist)
_this = _item20;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupIdGlobal ["Alpha 1-1"];;
};
_this = _item25;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupIdGlobal ["Alpha 1-2"];;
};
_this = _item30;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	_this setGroupIdGlobal ["Alpha 1-3"];;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];

private _item22 = [];
if (_layerRoot) then {
	_item22 = _item20 addWaypoint [[1848.16,27505,185.97],0];
	_this = _item22;
	_waypoints pushback _this;
	_waypointIDs pushback 22;
	_this setWaypointType "MOVE";
};

private _item23 = [];
if (_layerRoot) then {
	_item23 = _item20 addWaypoint [[1228.02,27829,185.97],0];
	_this = _item23;
	_waypoints pushback _this;
	_waypointIDs pushback 23;
	_this setWaypointStatements ["true","0 = [] spawn { 
   waitUntil { vehicle player distance2D EF_LCC_1 > 1000 }; 
   deleteVehicle EF_LCC_1D; 
   deleteVehicle EF_LCC_1; 
};"];
	_this setWaypointType "MOVE";
};

private _item27 = [];
if (_layerRoot) then {
	_item27 = _item25 addWaypoint [[1244.78,27203.3,185.97],0];
	_this = _item27;
	_waypoints pushback _this;
	_waypointIDs pushback 27;
	_this setWaypointType "MOVE";
};

private _item28 = [];
if (_layerRoot) then {
	_item28 = _item25 addWaypoint [[984.607,27818.1,185.97],0];
	_this = _item28;
	_waypoints pushback _this;
	_waypointIDs pushback 28;
	_this setWaypointStatements ["true","0 = [] spawn { 
   waitUntil { vehicle player distance2D EF_LCC_2 > 1000 }; 
   deleteVehicle EF_LCC_2D; 
   deleteVehicle EF_LCC_2; 
};"];
	_this setWaypointType "MOVE";
};

private _item32 = [];
if (_layerRoot) then {
	_item32 = _item30 addWaypoint [[2038.11,27633.5,188.45],0];
	_this = _item32;
	_waypoints pushback _this;
	_waypointIDs pushback 32;
	_this setWaypointType "MOVE";
};

private _item33 = [];
if (_layerRoot) then {
	_item33 = _item30 addWaypoint [[1078.97,28085.3,188.45],0];
	_this = _item33;
	_waypoints pushback _this;
	_waypointIDs pushback 33;
	_this setWaypointStatements ["true","0 = [] spawn { 
   waitUntil { vehicle player distance2D EF_LCC_3 > 1000 }; 
   deleteVehicle EF_LCC_3D; 
   deleteVehicle EF_LCC_3; 
};"];
	_this setWaypointType "MOVE";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Layers


///////////////////////////////////////////////////////////////////////////////////////////
// Crews
if (!isNull _item21 && !isNull _item24) then {_item21 moveInDriver _item24;};
if (!isNull _item26 && !isNull _item29) then {_item26 moveInDriver _item29;};
if (!isNull _item31 && !isNull _item34) then {_item31 moveInDriver _item34;};


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
