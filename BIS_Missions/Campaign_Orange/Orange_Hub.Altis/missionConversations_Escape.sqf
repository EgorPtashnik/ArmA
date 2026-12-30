case "orange_escape_blocked": {
	["ex_blocked","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_escape_approach": {
	//["ap_hub_intro","orange_escape"] call BIS_orange_fnc_kbTell;
};
case "orange_escape_trigger": {
	["trg_hub_intro","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_escape_in": {
	["hbo_hub_intro","orange_escape",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "orange_escape_out": {
	["hbi_post_escape","orange_hub_escape"] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "orange_escape_church_open": {
	["eve_church_open","orange_hub_escape"] call BIS_orange_fnc_kbTell;
};