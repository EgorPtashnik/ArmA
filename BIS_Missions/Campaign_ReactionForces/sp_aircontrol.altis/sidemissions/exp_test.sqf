// Export of 'Exp_test.Altis' by jance on v0.9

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


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item1 = objNull;
if (_layerRoot) then {
	_item1 = _item0 createUnit ["I_Soldier_TL_F",[9112.6,21454.7,0],[],0,"CAN_COLLIDE"];
	_item0 selectLeader _item1;
	_this = _item1;
	_objects pushback _this;
	_objectIDs pushback 1;
	_this setPosWorld [9112.6,21454.7,17.2091];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	selectPlayer _this;
	_this setRank "SERGEANT";
	_this setname "Janos Papadopoulos";;
	_this setface "GreekHead_A3_06";;
	_this setspeaker "Male05GRE";;
	_this setpitch 1.01;;
};

private _item2 = objNull;
if (_layerRoot) then {
	_item2 = _item0 createUnit ["I_Soldier_AR_F",[9117.6,21449.7,-1.90735e-006],[],0,"CAN_COLLIDE"];
	_this = _item2;
	_objects pushback _this;
	_objectIDs pushback 2;
	_this setPosWorld [9117.6,21449.7,17.232];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setSkill 0.45;
	_this setRank "CORPORAL";
	_this setname "Janos Spiros";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "male06gre";;
	_this setpitch 0.971567;;
};

private _item3 = objNull;
if (_layerRoot) then {
	_item3 = _item0 createUnit ["I_soldier_F",[9107.6,21449.7,-1.90735e-006],[],0,"CAN_COLLIDE"];
	_this = _item3;
	_objects pushback _this;
	_objectIDs pushback 3;
	_this setPosWorld [9107.6,21449.7,17.2092];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setSkill 0.4;
	_this setname "Gekas Petridis";;
	_this setface "GreekHead_A3_01";;
	_this setspeaker "male03gre";;
	_this setpitch 0.970136;;
};

private _item4 = objNull;
if (_layerRoot) then {
	_item4 = _item0 createUnit ["I_Soldier_LAT2_F",[9122.6,21444.7,0],[],0,"CAN_COLLIDE"];
	_this = _item4;
	_objects pushback _this;
	_objectIDs pushback 4;
	_this setPosWorld [9122.6,21444.7,17.2883];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	_this setSkill 0.4;
	_this setname "Giannis Floros";;
	_this setface "Ioannou";;
	_this setspeaker "male06gre";;
	_this setpitch 1.04912;;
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


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];

private _item5 = [];
if (_layerRoot) then {
	_item5 = _item0 addWaypoint [[9171.13,21588.2,1.05099],0];
	_this = _item5;
	_waypoints pushback _this;
	_waypointIDs pushback 5;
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
