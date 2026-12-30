case "orange_airdrop_approach": {
	["ap_hub_intro","orange_airdrop",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "orange_airdrop_trigger": {
	["trg_hub_intro","orange_airdrop",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_airdrop_in": {
	["hbo_hub_intro","orange_airdrop",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "orange_airdrop_out": {
	["hbi_post_airdrop","orange_hub_airdrop"] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "Road_Cleared": {
	["fil_road_cleared","orange_hub_airdrop",KB_PRIORITY_DEFAULT_LOC] call BIS_orange_fnc_kbTell;
};
case "Door_Breached": {
	bis_soldier = bis_soldier_door;
	METHOD_SAY(bis_soldier)
	["eve_door_breached","orange_hub_airdrop",KB_PRIORITY_FILLER] call BIS_orange_fnc_kbTell;
};