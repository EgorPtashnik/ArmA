// {[] execVM "Galati_QRF.sqf";};


[] spawn
{
	waituntil
	{
		sleep 1;
		(count (list Galati_secure_trig) - count BIS_crewInHouses) < 10 ||
		!isnil "BIS_MECHANIZED_MISSION"
	};

	//=========================================
	//				INFANTRY
	//=========================================

	/*if (isnil "BIS_MECHANIZED_MISSION") then
	{
		_QRFGalati = creategroup Resistance;

		for "_i" from 1 to 7 do
		{
			_typeI = selectrandom ["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
			_patrolMember = _QRFGalati createUnit [_typeI,  getMarkerPos "BIS_mrk_GalSpawn_1", [], 0, "FORM"];
			_patrolMember allowFleeing 0;
			_patrolMember disableAI "AUTOCOMBAT";
			sleep 0.2;
		};

		_wp2 = _QRFGalati addwaypoint [getmarkerpos "BIS_mrk_GalMove",0];
		_wp2 setwaypointtype "GUARD";
		_wp3 = _QRFGalati addwaypoint [getmarkerpos "BIS_mrk_GalMove",0];
		_wp3 setwaypointtype "MOVE";
		_wp3 setWaypointStatements  ["true","[group this,group player,35,100,nil,nil] spawn BIS_fnc_stalk;"];
	};
	*/
	//=========================================
	//				VEHICLES
	//=========================================

	if (isnil "BIS_MECHANIZED_MISSION") then
	{
		// PLAYER AS  Infantry //I_MRAP_03_HMG_F
		_QRFG_vhcl = [getmarkerpos "BIS_mrk_GalSpawn", 145, "I_G_Offroad_01_armed_F", resistance] call BIS_fnc_spawnVehicle;
		{
			_x setskill 1;
			_x setskill ["spotTime",1];
			_x setskill ["spotdistance",1];
			_x setskill ["aimingAccuracy",0.2];
			_x setskill ["aimingShake",0.1];
			_x disableAI "AUTOCOMBAT"
		} foreach units (_QRFG_vhcl select 2);

		_wp0 = (_QRFG_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_GalSpawn",0];
		_wp0 setwaypointtype "GUARD";
		/*
		_wp2 = (_QRFG_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_GalMove",0];
		_wp2 setwaypointtype "MOVE";
		_wp3 = (_QRFG_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_GalMove",0];
		_wp3 setwaypointtype "GUARD";
		_wp3 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];*/
	}
	else
	{
		// PLAYER AS Mechanized Infantry
		//IFRIT
		_QRFG_vhcl = [getmarkerpos "BIS_mrk_GalSpawn", 145, "I_MRAP_03_GMG_F", resistance] call BIS_fnc_spawnVehicle;
		gunner (_QRFG_vhcl select 0) setskill 0.5;
		_wp2 = (_QRFG_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_GalMove_1",0];
		_wp2 setwaypointtype "MOVE";
		_wp2 setWaypointStatements  ["true","(group this) reveal [BIS_panduro_5,4]"];
		_wp3 = (_QRFG_vhcl select 2) addwaypoint [getmarkerpos "BIS_mrk_GalMove",0];
		_wp3 setwaypointtype "GUARD";
		_wp3 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];

		sleep 30;
		//GORGON
		_QRF_vhcl2 = [getmarkerpos "BIS_mrk_GalSpawn", 145, "I_APC_Wheeled_03_cannon_F", resistance] call BIS_fnc_spawnVehicle;
		gunner (_QRF_vhcl2 select 0) setskill 0.5;
		_wp2 = (_QRF_vhcl2 select 2) addwaypoint [getmarkerpos "BIS_mrk_GalMove_1",0];
		_wp2 setwaypointtype "MOVE";
		_wp2 setWaypointStatements  ["true","(group this) reveal [BIS_panduro_5,4]"];
		_wp3 = (_QRF_vhcl2 select 2) addwaypoint [getmarkerpos "BIS_mrk_GalMove",0];
		_wp3 setwaypointtype "GUARD";
		_wp3 setWaypointStatements  ["true","[group this,group player,10,100,nil,nil] spawn BIS_fnc_stalk;"];
	};

};
