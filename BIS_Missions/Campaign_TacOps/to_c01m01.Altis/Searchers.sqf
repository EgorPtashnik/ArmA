_newPatrol = createGroup resistance;
_poziceN = selectrandom ["tent_spawnA_1","tent_spawnA_2","tent_spawnA_3"];
for "_i" from 1 to 5 do
{
	_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
	_patrolMember = _newPatrol createUnit [_typeI, getmarkerpos _poziceN, [], 0, "FORM"];
	"patrolmember created" call bis_fnc_log;
	_patrolMember addPrimaryWeaponItem "acc_flashlight";
	_patrolMember enablegunlights "forceOn";
	_patrolMember setskill ["aimingShake",0.3];
	_patrolMember setskill ["aimingAccuracy",0.3];
	BIS_Orino_Pool = BIS_Orino_Pool - 1;
	sleep 1;
};
[_newpatrol,group player,20,100,{ORIONO_ATTACKED},BIS_Orino_spawn] spawn BIS_fnc_stalk;

//execVM "searchers.sqf";
/*
0 = [] spawn
{
_wp1 = group cursortarget addwaypoint [getmarkerpos "Marker_0",0];
_wp2 = group cursortarget addwaypoint [getmarkerpos "Marker_1",0];
_wp3 = group cursortarget addwaypoint [waypointposition _wp1,0];
_wp3 setwaypointtype "CYCLE";
waituntil {!isnil "test1"};
deleteWaypoint _wp3;
_wp4 = group cursortarget addwaypoint [getmarkerpos "Marker_2",0];
_wp5 = group cursortarget addwaypoint [getmarkerpos "Marker_3",0];
_wp6 = group cursortarget addwaypoint [waypointposition _wp4,0];
_wp6 setwaypointtype "CYCLE";
waituntil {!isnil "test2"};
deleteWaypoint _wp6;
_wp7 = group cursortarget addwaypoint [getmarkerpos "Marker_4",0];
_wp7 setwaypointtype "MOVE";

};
