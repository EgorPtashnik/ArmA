class CfgHints
{
	class Orange
	{
		displayName = $STR_A3_Orange_Campaign_briefingName;

		class MemoryFragment
		{
			logicalOrder = 1;
			displayName = $STR_A3_Orange_Hub_CfgHints_MemoryFragment_displayName;
			description = $STR_A3_Orange_Hub_CfgHints_MemoryFragment_description;
			tip = $STR_A3_Orange_Hub_CfgHints_MemoryFragment_tip;
			arguments[] = {{{Action}},{{Action}}};
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\cfgHint_memoryFragment_ca.paa";

			class Return
			{
				displayName = $STR_A3_Orange_Hub_CfgHints_MemoryFragment_displayName;
				description = $STR_A3_Orange_Hub_CfgHints_MemoryFragment_return_description;
				arguments[] = {{{Action}}};
				image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\cfgHint_memoryFragment_ca.paa";
			};
		};
		class MemorySwitch
		{
			logicalOrder = 2;
			displayName = $STR_A3_Orange_Hub_CfgHints_MemorySwitch_displayName;
			description = $STR_A3_Orange_Hub_CfgHints_MemorySwitch_description;
			tip = $STR_A3_Orange_Hub_CfgHints_MemorySwitch_tip;
			arguments[] = {{{Action}}};
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\cfgHint_memoryFragment_ca.paa";
		};
	};
	class Hidden
	{
		class apmine
		{
			displayName = "%11";
			description = "%12";
			tip = "";
			arguments[] = {{"str_a3_cfgmagazines_classicminerangemagazine0"},{"str_a3_cfgmagazines_classicminerangemagazine_library0"}};
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_ca.paa";
			dlc = -1;
		};
		class atmine
		{
			displayName = "%11";
			description = "%12";
			tip = "";
			arguments[] = {{"str_a3_cfgmagazines_mine0"},{"STR_A3_cfgMagazines_Mine_Library0"}};
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_at_ca.paa";
			dlc = -1;
		};
		class apboundingmine
		{
			displayName = "%11";
			description = "%12";
			tip = "";
			arguments[] = {{"str_a3_cfgmagazines_bouncingminerangemagazine0"},{"str_a3_cfgmagazines_bouncingminerangemagazine_library0"}};
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_apers_bounding_ca.paa";
			dlc = -1;
		};
		class uxo_west // ToDo: Use localized strings
		{
			displayName = "Unexploded Ordnance"; //TODO
			description = "There are many types of unexploded ordnance (UXO), also know as explosive remnants of war, which stay behind on battlefields for indefinite periods of time. These can have devastating effects on the local population long after a conflict has ended. It is the duty of armed forces to do all they can to catalog and remove UXO, but this often fails to happen. A common source of UXO is the use of cluster bombs, which are canisters that disperse smaller bomblets over a large area. Depending on factors such as dispersal height, a significant number of these bomblets fail to detonate."; //TODO
			tip = "";
			arguments[] = {}; //TODO
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_west_ca.paa";
			dlc = -1;
		};
		class uxo_east: uxo_west
		{
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_east_ca.paa";
		};
		class uxo_guer: uxo_west
		{
			image = "\a3\Missions_F_Orange\Data\Img\Orange_Hub\mine_uxo_guer_ca.paa";
		};
	};
};