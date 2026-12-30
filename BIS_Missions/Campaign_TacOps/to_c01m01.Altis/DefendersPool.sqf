ORINO_DefGroup = createGroup resistance;
_spawnPos = selectrandom ["tent_spawnA_1","tent_spawnA_2","tent_spawnA_3"];
for "_i" from 1 to 7 do
{
	_typeI = selectrandom ["I_G_Soldier_Officer_F","I_G_Soldier_M_F","I_G_Soldier_GL_F","I_G_Medic_F","I_G_Soldier_AR_F","I_G_Soldier_TL_F","I_G_Soldier_Lite_F"];
	//["I_Soldier_A_F","I_Soldier_AR_F","I_Soldier_SL_F","I_Soldier_F","I_Soldier_A_F","I_Medic_F","I_Soldier_M_F","I_Soldier_GL_F"];
	_patrolMember = ORINO_DefGroup createUnit [_typeI, getmarkerpos _spawnPos, [], 0, "FORM"];
	removeuniform _patrolMember;
	_patrolMember forceAddUniform selectrandom ["U_I_CombatUniform_shortsleeve","U_I_CombatUniform"];
	_patrolMember addPrimaryWeaponItem "acc_flashlight";
	_patrolMember enablegunlights "forceOn";
	_patrolMember disableAI "AUTOCOMBAT";
	_patrolMember setskill ["aimingShake",0.3];
	_patrolMember setskill ["aimingAccuracy",0.3];
	BIS_Orino_Pool = BIS_Orino_Pool - 1;
	sleep 1;
};

_wp0 = ORINO_DefGroup addwaypoint [getmarkerpos "BIS_Attack_point",0];
_wp0 setwaypointtype "GUARD";

while {BIS_Orino_Pool > 0} do
{
	if (count units ORINO_DefGroup < 6) then
	{
		_spawnPosB = selectrandom [civilian_spawner_1,civilian_spawner_2,civilian_spawner_3,civilian_spawner_4];
		for "_i" from 1 to 5 do
		{
			_typeI = selectrandom ["I_G_Soldier_Officer_F","I_G_Soldier_M_F","I_G_Soldier_GL_F","I_G_Medic_F","I_G_Soldier_AR_F","I_G_Soldier_TL_F","I_G_Soldier_Lite_F"];
			_patrolMember = ORINO_DefGroup createUnit [_typeI, getpos _spawnPosB, [], 0, "FORM"];
			removeuniform _patrolMember;
			_patrolMember forceAddUniform selectrandom ["U_I_CombatUniform_shortsleeve","U_I_CombatUniform"];
			_patrolMember disableAI "AUTOCOMBAT";
			_patrolMember setskill ["aimingShake",0.3];
			_patrolMember setskill ["aimingAccuracy",0.3];
			BIS_Orino_Pool = BIS_Orino_Pool - 1;
			sleep 1;
		};
	};
	sleep 2;
};

//execVM "searchers.sqf";

//if (count BIS_ORINO_TRIG < 15) then {};

//  ["I_G_Soldier_Officer_F","I_G_Soldier_M_F","I_G_Soldier_GL_F","I_G_Medic_F","I_G_Soldier_AR_F","I_G_Soldier_TL_F","I_G_Soldier_Lite_F"]