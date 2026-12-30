#include "initBriefing.hpp"
#include "initMission.hpp"

// Rebalance of enemy tank assault:
{
	_x removeWeaponTurret ["SmokeLauncher",[0,0]];
	//_x limitSpeed 10;
	{
		_x setSkill 0.2;
		_x setSkill ["aimingAccuracy",0.2];
	} forEach crew _x;
} forEach BIS_defVehicles;