class CfgCommunicationMenu
{

	class Marksman
	{
		text = $STR_A3_Showcase_Future_CommunicationsMenu_Reveal;
		expression = "_marksmanTarget = [BIS_player, BIS_marksman] execVM ""scripts\marksmanTarget.sqf""; BIS_sniperRevealed = true;";
		icon = "\a3\Ui_f\data\GUI\Cfg\CommunicationMenu\call_ca.paa";
		removeAfterExpressionCall = 1;
	};
};