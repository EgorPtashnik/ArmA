while {GalatiPool >= 0} do
{
	waituntil {count (units Galati_DefGroup select {alive _x}) < 7 };

	for "_i" from 1 to (9 - count (units Galati_DefGroup select {alive _X})) do
	{
		if (count (units Galati_DefGroup select {alive _X}) <= 9 && GalatiPool > 0) then
		{
			_spawnPos = ["BIS_Galati_Spawn_0","BIS_Galati_Spawn_1","BIS_Galati_Spawn_2","BIS_Galati_Spawn_3","BIS_Galati_Spawn_4","BIS_Galati_Spawn_5","BIS_Galati_Spawn_6","BIS_Galati_Spawn_7","BIS_Galati_Spawn_8","BIS_Galati_Spawn_9"];
			_safePos = _spawnpos select {player distance markerpos _x > 50};
			_typeI = selectrandom ["I_G_Soldier_Officer_F","I_G_Soldier_M_F","I_G_Soldier_GL_F","I_G_Medic_F","I_G_Soldier_AR_F","I_G_Soldier_TL_F","I_G_Soldier_Lite_F","I_G_Soldier_LAT_F"];
			_patrolMember = Galati_DefGroup createUnit [_typeI, getmarkerpos selectrandom _safePos, [], 0, "FORM"];
			removeuniform _patrolMember;

			{_patrolMember removeMagazines _x;} forEach  ["SmokeShell","SmokeShellRed","SmokeShellGreen","SmokeShellYellow","SmokeShellPurple","SmokeShellBlue","SmokeShellOrange"];

			_patrolMember forceAddUniform selectrandom ["U_I_CombatUniform_shortsleeve","U_I_CombatUniform"];
			_patrolmember setbehaviour "COMBAT";
			GalatiPool = GalatiPool - 1;
		};
		sleep 8;
	};

	_wp1 = Galati_DefGroup addwaypoint [getmarkerpos "Galati_mrk_move_1",0];
	_wp1 setwaypointtype "SAD";
	_wp2 = Galati_DefGroup addwaypoint [getmarkerpos (selectrandom ["Galati_mrk_move_2","Galati_mrk_move_3","Galati_mrk_move_4"]) ,0];
	_wp2 setwaypointtype "SAD";
	_wp3 = Galati_DefGroup addwaypoint [waypointposition _wp1,0];
	_wp3 setwaypointtype "cycle";
};
