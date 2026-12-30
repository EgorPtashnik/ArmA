[] execFSM "mainflow.fsm";
lxRF_LS_enUnits = ["O_A_soldier_F","O_A_soldier_TL_F","O_A_scout_RF","O_A_scout_RF","O_A_scout_RF"];
lxRF_LS_Units = ["B_soldier_M_F","B_soldier_exp_F","B_soldier_AR_F","B_Soldier_GL_F","B_Soldier_F"];
lxRF_LS_enCar = ["O_LSV_02_armed_F"];
LxRF_LS_enAPC = ["O_APC_Wheeled_02_rcws_v2_F"];
lxRF_LS_APC = ["B_APC_Wheeled_01_cannon_F"];
lxRF_LS_Heli = ["B_Heli_Transport_01_F","B_Heli_Attack_01_dynamicLoadout_F"];
lxRF_Rescue_WeaponPool = ["arifle_Katiba_F","arifle_Katiba_C_F","arifle_Katiba_GL_F","srifle_DMR_01_F","LMG_Zafir_F","SMG_01_Black_RF","arifle_ash12_LR_desert_RF","arifle_ash12_LR_blk_RF","srifle_h6_oli_rf","srifle_h6_blk_rf"];

#define DLC_LOW      (571710)
#define DLC_APEX     (395180)
#define DLC_MARKSMAN (332350)
#define DLC_CONTACT  (1021790)
#define DLC_WSAHARA  (1681170)
#define OWNED        (1)

if !(isMultiplayer) then
{
	if (DLC_MARKSMAN in (getDLCs OWNED)) then
	{
		lxRF_Rescue_WeaponPool pushback "srifle_DMR_06_olive_F";
		lxRF_Rescue_WeaponPool pushback "srifle_DMR_04_F";
		lxRF_Rescue_WeaponPool pushback "srifle_DMR_05_blk_F";
		lxRF_Rescue_WeaponPool pushback "MMG_01_tan_F";
	};

	if (DLC_APEX in (getDLCs OWNED)) then
	{
		lxRF_Rescue_WeaponPool pushback "arifle_AKM_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AKS_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AKM_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AKS_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12_GL_F";
		lxRF_Rescue_WeaponPool pushback "LMG_03_F";
		lxRF_Rescue_WeaponPool pushback "arifle_ARX_blk_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12_GL_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12U_F";
		lxRF_Rescue_WeaponPool pushback "arifle_RPK12_F";
	};

	if (DLC_CONTACT in (getDLCs OWNED)) then
	{
		lxRF_Rescue_WeaponPool pushback "srifle_DMR_06_hunter_F";
		lxRF_Rescue_WeaponPool pushback "srifle_DMR_06_hunter_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12_GL_F";
		lxRF_Rescue_WeaponPool pushback "arifle_AK12U_F";
		lxRF_Rescue_WeaponPool pushback "arifle_RPK12_F";
	};

   // Check if WS is owned AND loaded on server
   // Thought: The check for ownership seems pointless, since players could also just use the
   // compatibility data to enable the weapons. There's no reason to prevent that from happening.
   if (/*DLC_WSAHARA in (getDLCs OWNED) &&*/ (isClass (configfile >> "CfgPatches" >> "data_f_lxWS"))) then
   {
		lxRF_Rescue_WeaponPool pushback "arifle_SLR_V_GL_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_SLR_V_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_SLR_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_Galat_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_Velko_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_galat_worn_lxWS";
		lxRF_Rescue_WeaponPool pushback "LMG_S77_lxWS";
		lxRF_Rescue_WeaponPool pushback "LMG_S77_Compact_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_VelkoR5_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_VelkoR5_GL_lxWS";
	};
};

_DLCweap = "lxRF_QRF_DLCweapons" call BIS_fnc_getParamValue;

if (isMultiplayer && _DLCweap == 0) then
{
	lxRF_Rescue_WeaponPool pushback "srifle_DMR_06_olive_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AKM_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AKS_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AKM_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AKS_F";
	lxRF_Rescue_WeaponPool pushback "srifle_DMR_06_hunter_F";
	lxRF_Rescue_WeaponPool pushback "srifle_DMR_06_hunter_F";
	lxRF_Rescue_WeaponPool pushback "srifle_DMR_04_F";
	lxRF_Rescue_WeaponPool pushback "srifle_DMR_05_blk_F";
	lxRF_Rescue_WeaponPool pushback "MMG_01_tan_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AK12_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AK12_GL_F";
	lxRF_Rescue_WeaponPool pushback "arifle_CTAR_blk_F";
	lxRF_Rescue_WeaponPool pushback "arifle_CTAR_blk_F";
	lxRF_Rescue_WeaponPool pushback "arifle_CTAR_GL_blk_F";
	lxRF_Rescue_WeaponPool pushback "srifle_DMR_07_blk_F";
	lxRF_Rescue_WeaponPool pushback "LMG_03_F";
	lxRF_Rescue_WeaponPool pushback "arifle_ARX_blk_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AK12_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AK12_GL_F";
	lxRF_Rescue_WeaponPool pushback "arifle_AK12U_F";
	lxRF_Rescue_WeaponPool pushback "arifle_RPK12_F";
	if (isClass (configfile >> "CfgPatches" >> "data_f_lxWS")) then
	{
		lxRF_Rescue_WeaponPool pushback "arifle_SLR_V_GL_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_SLR_V_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_SLR_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_Galat_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_Velko_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_galat_worn_lxWS";
		lxRF_Rescue_WeaponPool pushback "LMG_S77_lxWS";
		lxRF_Rescue_WeaponPool pushback "LMG_S77_Compact_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_VelkoR5_lxWS";
		lxRF_Rescue_WeaponPool pushback "arifle_VelkoR5_GL_lxWS";
	};
};
