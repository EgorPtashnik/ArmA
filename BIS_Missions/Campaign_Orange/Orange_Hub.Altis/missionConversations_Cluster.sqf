case "orange_cluster_blocked": {
	["ex_blocked","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_cluster_approach": {
	["ap_hub_intro","orange_cluster",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "orange_cluster_trigger": {
	["trg_hub_intro","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_cluster_in": {
	["hbo_hub_intro","orange_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "orange_cluster_out": {
	["ta_post_cluster","orange_hub_cluster"] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "Toolkit_Equipped": {
	["ta_toolkit_equipped","orange_hub_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	["ta_toolkit_info","orange_hub_cluster"] call BIS_orange_fnc_kbTell;
};
case "Mine_Disabled": {
	["eve_mine_disabled","orange_hub_cluster",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "UXO_Disabled": {
	["uxo_disabled","orange_hub_cluster",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};