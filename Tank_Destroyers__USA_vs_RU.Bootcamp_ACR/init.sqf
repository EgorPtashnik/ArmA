#include "_src\functions.sqf";
#include "initBriefing.sqf";

{
	_x setSkill 0.5;
	_x setSkill ["aimingAccuracy", 0.2];
	_x setSkill ["aimingShake", 0.2];
	_x setSkill ["aimingSpeed", 0.2];
	_x setSkill ["spotDistance", 0.5];
	_x setSkill ["spotTime", 0.25];
	_x setSkill ["courage", 1];
	_x setSkill ["reloadSpeed", 0.5];
	_x setSkill ["commanding", 0.5];
	_x allowFleeing 0;
} forEach units BLUFOR;

{
	_x setSkill 0.5;
	_x setSkill ["aimingAccuracy", 0.2];
	_x setSkill ["aimingShake", 0.2];
	_x setSkill ["aimingSpeed", 0.2];
	_x setSkill ["spotDistance", 0.5];
	_x setSkill ["spotTime", 0.25];
	_x setSkill ["courage", 1];
	_x setSkill ["reloadSpeed", 0.5];
	_x setSkill ["commanding", 0.5];
	_x allowFleeing 0;
} forEach units OPFOR;

{_x deleteGroupWhenEmpty true} forEach allGroups;

//***************
// Debriefing
//***************
// "Compromised" setDebriefingText [
//     "Вас обнаружили",
//     "После обнаружения бандиты передислоцировали объект. Командованию ВСБ потребуется немало ресурсов для определения новой локации.",
//     "Дальнейшее выполнение операции невозможно."
// ];

//***************
// Player
//***************
EP_Player setIdentity "PlayerIdentity";

//***************
// Groups
//***************
group EP_Player setGroupId ["Cobra"];