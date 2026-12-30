case "orange_minedispenser_blocked": {
	["ex_blocked","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_minedispenser_approach": {
	["ap_hub_intro","orange_minedispenser",KB_PRIORITY_DEFAULT_LOC,KB_TIMEOUT_SHORT] call BIS_orange_fnc_kbTell;
};
case "orange_minedispenser_trigger": {
	["trg_hub_intro","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "orange_minedispenser_in": {
	["hbo_hub_intro","orange_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
	sleep 1;
};
case "orange_minedispenser_out": {
	["hbi_post_mine_dispenser","orange_hub_minedispenser",nil,nil,[0,4]] call BIS_orange_fnc_kbTell;
	(uinamespace getvariable "RscDisplayOrangeChoice") setvariable ["bis_showChoices",true];
};
case "ChoiceInit_NATO": {
	["hbi_post_mine_dispenser","orange_hub_minedispenser",nil,nil,[5,5]] call BIS_orange_fnc_kbTell;
};
case "ChoiceInit_FIA": {
	["hbi_post_mine_dispenser","orange_hub_minedispenser",nil,nil,[6,6]] call BIS_orange_fnc_kbTell;
};
case "ChoiceInit_CSAT": {
	["hbi_post_mine_dispenser","orange_hub_minedispenser",nil,nil,[7,7]] call BIS_orange_fnc_kbTell;
};
case "ChoiceInit_AAF": {
	["hbi_post_mine_dispenser","orange_hub_minedispenser",nil,nil,[8,8]] call BIS_orange_fnc_kbTell;
};
case "ChoiceInit_This_is_War": {
	["hbi_post_mine_dispenser","orange_hub_minedispenser",nil,nil,[9,9]] call BIS_orange_fnc_kbTell;
};
case "Choice_NATO": {
	["eve_choice_a_nato","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Choice_FIA": {
	["eve_choice_b_fia","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Choice_CSAT": {
	["eve_choice_c_csat","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Choice_AAF": {
	["eve_choice_d_aaf","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Choice_This_is_War": {
	["eve_choice_e_this_is_war","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
};
//case "News_Article_Finishing": {
//	["ta_before_article","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
//};
case "News_Article": {
	["ta_article","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Credits": {
	#define WAIT(DELAY)	_time = time + DELAY; waituntil {time > _time || bis_orange_cameraDone}; if (bis_orange_cameraDone) exitwith {};
	WAIT(5)
	["credits","orange_hub_minedispenser",nil,nil,[0,2],true] call BIS_orange_fnc_kbTell;
	WAIT(15)
	["credits","orange_hub_minedispenser",nil,nil,[3,5],true] call BIS_orange_fnc_kbTell;
	WAIT(17)
	["credits","orange_hub_minedispenser",nil,nil,[6,7],true] call BIS_orange_fnc_kbTell;
	WAIT(19)
	["credits","orange_hub_minedispenser",nil,nil,[8,8],true] call BIS_orange_fnc_kbTell;
	WAIT(22)
	["credits","orange_hub_minedispenser",nil,nil,[9,10],true] call BIS_orange_fnc_kbTell;
};
case "After_Credits": {
	["ta_after_credits","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;
};
case "Mines_Cleared": {
	["eve_outro_1","orange_hub_minedispenser",nil,KB_TIMEOUT_INSTANT] call BIS_orange_fnc_kbTell;
};
case "Outro": {
	["cc_outro_2","orange_hub_minedispenser"] call BIS_orange_fnc_kbTell;

	//--- Drop call
	sleep 0.5;
	"" call bis_fnc_showSubtitle;
	"RscPhoneCall" cuttext ["","plain"];
	playsound ["Orange_PhoneCall_Reject",true];
};