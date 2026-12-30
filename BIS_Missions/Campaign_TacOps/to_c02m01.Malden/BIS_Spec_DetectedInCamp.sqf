flrObj = "F_20mm_Red" createvehicle ((player) ModelToWorld [0,100,200]);
flrObj setVelocity [0,0,-10];

["12_Spec_detectedInBase"] spawn BIS_fnc_missionConversations;

sleep 10;

flrObj = "F_20mm_Red" createvehicle ((player) ModelToWorld [0,100,200]);
flrObj setVelocity [0,0,-10];

sleep 20;

flrObj = "F_20mm_Red" createvehicle ((player) ModelToWorld [0,100,200]);
flrObj setVelocity [0,0,-10];

BIS_CSAT_Hunters01 = [getMarkerPos "BIS_CSAT_SpecialHunters01", east, ["O_A_soldier_SL_F","O_A_medic_F","O_A_soldier_GL_F","O_A_soldier_AR_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_Hunters01;
{_x allowFleeing 0} forEach units BIS_CSAT_Hunters01;
BIS_CSAT_Hunters02 = [getMarkerPos "BIS_CSAT_SpecialHunters02", east, ["O_A_soldier_TL_F","O_A_soldier_LAT_F","O_A_soldier_F","O_A_soldier_F"]] call BIS_fnc_spawnGroup;
{_x removePrimaryWeaponItem "acc_flashlight"} foreach units BIS_CSAT_Hunters02;
{_x allowFleeing 0} forEach units BIS_CSAT_Hunters02;
[BIS_CSAT_Hunters01,group player,60,nil,{player distance BIS_CSAT_Mortar01 > 350},1] spawn BIS_fnc_stalk;
[BIS_CSAT_Hunters02,group player,60,nil,{player distance BIS_CSAT_Mortar01 > 350},1] spawn BIS_fnc_stalk;