
	private _dasAuto1 = [getmarkerpos "SP_APC_1", 31, "B_APC_Wheeled_03_cannon_F",west] call BIS_fnc_spawnVehicle;
	private _dieGrupe1 = _dasAuto1 select 2;
	private _vehicle1 = _dasAuto1 select 0;
	private _unoNumbero = 0;
	for "_i" from 0 to 2 do
	{
		((units _dieGrupe1) select _unoNumbero) forceAddUniform selectrandom ["U_BG_Guerrilla_6_1","U_BG_Guerilla2_3","U_BG_Guerilla2_1"];
		_unoNumbero = _unoNumbero +1;
	};

	_vehicle1 addEventHandler
	[
		"handleDamage",
	 	{
	 	_damage = _this select 2;
	 	_parts = ["wheel_1_1_steering","wheel_1_2_steering","wheel_1_3_steering","wheel_1_4_steering","wheel_2_1_steering","wheel_2_2_steering","wheel_2_3_steering","wheel_2_4_steering"];
	 	if (_this select 1 in _parts) then { _damage = 0; };
	 	_damage;
	 	}
	];
	0 = [_vehicle1, "Guerilla_02", false, false] call bis_fnc_initVehicle;
	_vehicle1 setObjectMaterialGlobal [0,"A3\Armor_F_Gamma\APC_Wheeled_03\Data\APC_Wheeled_03_Ext_damage.rvmat"];
	_vehicle1 setObjectMaterialGlobal [1,"A3\Armor_F_Gamma\APC_Wheeled_03\Data\APC_Wheeled_03_Ext2_damage.rvmat"];
	_vehicle1 allowCrewInImmobile true;
	_wp0A = _dieGrupe1 addwaypoint [getmarkerpos "mrk_Assault_5",0];
	_wp1A = _dieGrupe1 addwaypoint [getmarkerpos "mrk_Assault_1",0];
	_wp2A = _dieGrupe1 addwaypoint [getmarkerpos "mrk_Assault_2" ,0];
	_wpCA = _dieGrupe1 addwaypoint [waypointposition _wp1A,0];
	_wpCA setwaypointtype "CYCLE";

	_dieGrupe1 setbehaviour "COMBAT";

	sleep 5;

	private _dasAuto2 = [getmarkerpos "SP_APC_2", 31, "B_APC_Wheeled_03_cannon_F",west] call BIS_fnc_spawnVehicle;
	BIS_dieGrupe2 = _dasAuto2 select 2;
	BIS_vehicle2 = _dasAuto2 select 0;
	private _unoNumbero = 0;
	for "_i" from 0 to 2 do
	{
		((units BIS_dieGrupe2) select _unoNumbero) forceAddUniform selectrandom ["U_BG_Guerrilla_6_1","U_BG_Guerilla2_3","U_BG_Guerilla2_1"];
		_unoNumbero = _unoNumbero +1;
	};


	BIS_vehicle2 addEventHandler
	[
		"handleDamage",
	 	{
	 	_damage = _this select 2;
	 	_parts = ["wheel_1_1_steering","wheel_1_2_steering","wheel_1_3_steering","wheel_1_4_steering","wheel_2_1_steering","wheel_2_2_steering","wheel_2_3_steering","wheel_2_4_steering"];
	 	if (_this select 1 in _parts) then { _damage = 0; };
	 	_damage;
	 	}
	];
	0 = [BIS_vehicle2, "Guerilla_01", false, false] call bis_fnc_initVehicle;
	BIS_vehicle2 setObjectMaterialGlobal [0,"A3\Armor_F_Gamma\APC_Wheeled_03\Data\APC_Wheeled_03_Ext_damage.rvmat"];
	BIS_vehicle2 setObjectMaterialGlobal [1,"A3\Armor_F_Gamma\APC_Wheeled_03\Data\APC_Wheeled_03_Ext2_damage.rvmat"];
	BIS_vehicle2 allowCrewInImmobile true;

	BIS_dieGrupe2 setbehaviour "COMBAT";
	_wp1B = BIS_dieGrupe2 addwaypoint [getmarkerpos "mrk_Assault_3",0];
	_wp2B = BIS_dieGrupe2 addwaypoint [getmarkerpos "mrk_Assault_4" ,0];
	_wpCB = BIS_dieGrupe2 addwaypoint [waypointposition _wp1B,0];
	_wpCB setwaypointtype "CYCLE";

	//{_x enableAI "ALL";_x hideobject false;_x additem "NVGoggles";_x assignItem "NVGoggles"} foreach units BIS_angelina1;
	// {_x additem "NVGoggles"; _x assignItem "NVGoggles"} foreach units BIS_Jolie;

	sleep 10;
	{_x reveal [_vehicle1,4]} foreach (units BIS_E_APC1) + units (BIS_E_APC2);
	{_x reveal [BIS_vehicle2,4]} foreach (units BIS_E_APC1) + units (BIS_E_APC2);

//Jolie group
[] spawn
{
	_wpAJ = BIS_grp_Jolie addwaypoint [getmarkerpos "BIS_patrolPoint_1",0];
	sleep 120;
	while {BIS_Attackers_Pool > 0} do
	{
		if (count units BIS_grp_Jolie < 5) then
		{
			_poziceN = getmarkerpos "BIS_JolieSpawn_mrk";
			for "_i" from 1 to 6 do
			{
				_typeI = selectrandom ["B_G_Soldier_A_F","B_G_Soldier_AR_F","B_G_Soldier_SL_F","B_G_Soldier_F","B_G_Soldier_A_F","B_G_Medic_F","B_G_Soldier_M_F","B_G_Soldier_GL_F","B_G_Sharpshooter_F","B_G_Soldier_LAT_F"];
				_attacker = BIS_grp_Jolie createUnit [_typeI, _poziceN, [], 0, "FORM"];
				_attacker setskill 1;
				_attacker allowfleeing 0;
				_attacker disableAI "AUTOCOMBAT";
				_attacker additem "NVGoggles";
				_attacker assignItem "NVGoggles";
				[_attacker] allowGetIn false;
				[_attacker] ordergetin false;
				BIS_Attackers_Pool = BIS_Attackers_Pool -1;
				sleep 0.2;
			};
		BIS_JolieReady = TRUE;
		};
	};
};

//Angelina group
[] spawn
{
	_wpAJ = BIS_grp_Angelina addwaypoint [getmarkerpos "BIS_Olympus_mrk_1",0];
	sleep 120;
	while {BIS_Attackers_Pool > 0} do
	{
		if (count units BIS_grp_Angelina < 5) then
		{
			_poziceN = getmarkerpos "BIS_AngelinaSpawn_mrk";
			for "_i" from 1 to 6 do
			{
				_typeI = selectrandom ["B_G_Soldier_A_F","B_G_Soldier_AR_F","B_G_Soldier_SL_F","B_G_Soldier_F","B_G_Soldier_A_F","B_G_Medic_F","B_G_Soldier_M_F","B_G_Soldier_GL_F","B_G_Sharpshooter_F","B_G_Soldier_LAT_F"];
				_attacker = BIS_grp_Angelina createUnit [_typeI, _poziceN, [], 0, "FORM"];
				_attacker setskill 1;
				_attacker allowfleeing 0;
				_attacker disableAI "AUTOCOMBAT";
				_attacker additem "NVGoggles";
				_attacker assignItem "NVGoggles";
				[_attacker] allowGetIn false;
				[_attacker] ordergetin false;
				BIS_Attackers_Pool = BIS_Attackers_Pool -1;
				sleep 0.2;
			};
		BIS_AngelinaReady = TRUE;
		};
	};
};