class CfgTaskDescriptions
{
	//--- General
	class BIS_findExplosives
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_findExplosives_title;
		description[] = {
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_findExplosives_description1,
                
			/* %1 */ $STR_dn_mines,
			/* %2 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_ca.paa' />",
			/* %3 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_bounding_ca.paa' /><img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_tripwire_ca.paa' />",
			/* %4 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_dispenser_ca.paa' />",
			/* %5 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_at_ca.paa' />",
                
			/* %6 */ $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_findExplosives_description2,
			/* %7 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_west_ca.paa' />",
			/* %8 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_east_ca.paa' />",
			/* %9 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_guer_ca.paa' />",
                
			/* %10 */ "marker name='bis_mines'",
			/* %11 */ "execute expression=""['Weapons','Minesweep'] call bis_fnc_openFieldManual;"""
		};
	};
	class BIS_clearExplosives
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_clearExplosives_title;
		description[] = {
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_clearExplosives_description,
                
			/* %1 */ $STR_dn_mines,
			/* %2 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_ca.paa' />",
			/* %3 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_bounding_ca.paa' /><img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_tripwire_ca.paa' />",
			/* %4 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_dispenser_ca.paa' />",
			/* %5 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_at_ca.paa' />",
                
			/* %6 */ $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_findExplosives_description2,
			/* %7 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_west_ca.paa' />",
			/* %8 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_east_ca.paa' />",
			/* %9 */ "<img width='72' height='72' image='\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_guer_ca.paa' />",
                
			/* %10 */ "marker name='bis_mines'",
			/* %11 */ "execute expression=""['Weapons','Minesweep'] call bis_fnc_openFieldManual;""",
			/* %12 */ "execute expression=""['Weapons','Disarm'] call bis_fnc_openFieldManual;"""
		};
	};
	class Orange_Investigate
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_Orange_Investigate_title;
		description = $STR_A3_Orange_Hub_CfgTaskDescriptions_Orange_Investigate_description;
	};
	class Orange_AirDrop
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_Orange_AirDrop_title;
		description[] = {""};
	};
	class Orange_AirDrop_Done: Orange_AirDrop
	{
		description[] = {
			"%1",
			"<img width='384' height='192' image='\a3\Missions_F_Orange\Data\Img\orange_airdrop_overview_ca.paa' />"
		};
	};
	class Orange_Leaflets
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_Orange_Leaflets_title;
		description[] = {""};
	};
	class Orange_Leaflets_Done: Orange_Leaflets
	{
		description[] = {
			"%1",
			"<img width='384' height='192' image='\a3\Missions_F_Orange\Data\Img\orange_leaflets_overview_ca.paa' />"
		};
	};
	class Orange_Cluster
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_Orange_Cluster_title;
		description[] = {""};
	};
	class Orange_Cluster_Done: Orange_Cluster
	{
		description[] = {
			"%1",
			"<img width='384' height='192' image='\a3\Missions_F_Orange\Data\Img\orange_cluster_overview_ca.paa' />"
		};
	};
	class Orange_Escape
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_Orange_Escape_title;
		description[] = {""};
	};
	class Orange_Escape_Done: Orange_Escape
	{
		description[] = {
			"%1",
			"<img width='384' height='192' image='\a3\Missions_F_Orange\Data\Img\orange_escape_overview_ca.paa' />"
		};
	};
	class Orange_MineDispenser
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_Orange_MineDispenser_title;
		description[] = {""};
	};
	class Orange_MineDispenser_Done: Orange_MineDispenser
	{
		description[] = {
			"%1",
			"<img width='384' height='192' image='\a3\Missions_F_Orange\Data\Img\orange_minedispenser_overview_ca.paa' />"
		};
	};

	//--- After Hiker
	class BIS_arrive
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_arrive_title;
		description = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_arrive_description;
	};
	class BIS_equip
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_equip_title;
		description = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_equip_description;
	};
	class BIS_road
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_road_title;
		description[] = {
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_road_description,
			/* %1 */ "marker name='bis_mines'",
			/* %2 */ "execute expression=""['Weapons','Minesweep'] call bis_fnc_openFieldManual;"""
		};
	};

	//--- After Leaflets
	class BIS_Orange_Leaflets_Terminal
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Terminal_title;
		description[] = {
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Terminal_description,
			/* %1 */ "execute expression=""['UAV','Terminal'] call bis_fnc_openFieldManual;"""
		};
	};
	class BIS_Orange_Leaflets_Control
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Control_title;
		description[] = {
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Control_description,
			/* %1 */ "execute expression=""['VehicleList','UAV_06_AntiMine'] call bis_fnc_openFieldManual;"""
		};
	};
	class BIS_Orange_Leaflets_Clear
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Clear_title;
		description[] = {
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Clear_description,
			/* %1 */ "marker name='bis_minefield'"
		};
	};
	class BIS_Orange_Leaflets_Rearm
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Rearm_title;
		description = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_Leaflets_Rearm_description;
	};

	//--- After Escape
	class BIS_toolkit
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_toolkit_title;
		description = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_toolkit_description;
	};

	//--- After MineDispenser
	class BIS_Orange_MineDispenser_End
	{
		title = $STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_MineDispenser_End_title;
		description[] = {
			"%1<br /><br /><img width='20' height='20' image='\a3\3DEN\Data\Displays\Display3DENMsgBox\picture_ca.paa' /> <font size='18'>%2</font><br />%3",
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_MineDispenser_End_description1,
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_MineDispenser_End_description2,
			$STR_A3_Orange_Hub_CfgTaskDescriptions_BIS_Orange_MineDispenser_End_description3
		};
	};
};