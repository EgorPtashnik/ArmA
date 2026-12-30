#define PLAY_LIMIT(TOPIC,MISSION,START,END)\
	if (_this) then {[TOPIC,MISSION,nil,KB_TIMEOUT_INSTANT,[START,END]] call BIS_orange_fnc_kbTell;} else {[TOPIC,MISSION,nil,0,[START,END]] call BIS_orange_fnc_kbLog;};

#define PLAY(TOPIC,MISSION)\
	PLAY_LIMIT(TOPIC,MISSION,0,100)

//--- Orange_Hiker
case "bis_fragment_aaf": {
	PLAY("mem_aaf","orange_hub_hiker_fragments")
};
case "bis_fragment_bodybags": {
	PLAY("mem_body_bags","orange_hub_hiker_fragments")
};
case "bis_fragment_hiker": {
	PLAY("mem_hiker","orange_hub_hiker_fragments")
};
case "bis_fragment_idaplogistics": {
	PLAY("mem_idap_logistics","orange_hub_hiker_fragments")
};
case "bis_fragment_tree": {
	PLAY("mem_tree","orange_hub_hiker_fragments")
};
case "bis_fragment_peacetalks": {
	PLAY("mem_peace_talks","orange_hub_hiker_fragments")
};
case "bis_fragment_townsign": {
	PLAY("mem_town_sign","orange_hub_hiker_fragments")
};

//--- Orange_AirDrop
case "bis_fragment_adams": {
	PLAY("mem_adams","orange_hub_airdrop_fragments")
};
case "bis_fragment_ambulance": {
	PLAY("mem_ambulance","orange_hub_airdrop_fragments")
};
case "bis_fragment_role": {
	PLAY("mem_role","orange_hub_minedispenser_fragments")
};
case "bis_fragment_familyhouse2": {
	PLAY("mem_large_family_house","orange_hub_escape_fragments")
};
case "bis_fragment_fiasupporters": {
	PLAY("mem_fia_supporters","orange_hub_escape_fragments")
};
case "bis_fragment_idaplocal": {
	PLAY("mem_idap_local","orange_hub_airdrop_fragments")
};
case "bis_fragment_nato": {
	PLAY("mem_nato","orange_hub_airdrop_fragments")
};

//--- Orange_Leaflets
case "bis_fragment_aafmassacre": {
	PLAY("loac_mem_aaf_massacre","orange_hub_leaflets_fragments")
};
case "bis_fragment_brotherhouse": {
	PLAY("mem_brother_house","orange_hub_leaflets_fragments")
};
case "bis_fragment_cafe": {
	PLAY("mem_cafe","orange_hub_leaflets_fragments")
};
case "bis_fragment_earthquake": {
	PLAY("mem_earthquake","orange_hub_leaflets_fragments")
};
case "bis_fragment_evacuation": {
	PLAY("mem_evacuation","orange_hub_leaflets_fragments")
};
case "bis_fragment_idapglobal": {
	PLAY("mem_idap_global","orange_hub_leaflets_fragments")
};
case "bis_fragment_siege1": {
	PLAY("mem_siege_1","orange_hub_leaflets_fragments")
};

//--- Orange_Cluster
case "bis_fragment_brothercar": {
	PLAY("mem_brother_car","orange_hub_cluster_fragments")
};
case "bis_fragment_castle": {
	PLAY("mem_castle","orange_hub_cluster_fragments")
};
case "bis_fragment_csat": {
	PLAY("mem_csat","orange_hub_cluster_fragments")
};
case "bis_fragment_gamification": {
	PLAY("mem_gamification","orange_hub_cluster_fragments")
};
case "bis_fragment_hikerhouse": {
	PLAY("mem_hiker_house","orange_hub_cluster_fragments")
};
case "bis_fragment_idapimpartiality": {
	PLAY("mem_idap_impartiality","orange_hub_cluster_fragments")
};
case "bis_fragment_siege2": {
	PLAY("mem_siege_2","orange_hub_cluster_fragments")
};

//--- Orange_Escape
case "bis_fragment_aan": {
	PLAY("mem_aan","orange_hub_escape_fragments")
};
case "bis_fragment_brother": {
	PLAY("mem_brother","orange_hub_escape_fragments")
};
case "bis_fragment_familyhouse1": {
	PLAY("mem_family_house","orange_hub_airdrop_fragments")
};
case "bis_fragment_fia": {
	PLAY("mem_fia","orange_hub_escape_fragments")
};
case "bis_fragment_away": {
	PLAY("mem_moved_away","orange_hub_escape_fragments")
};
case "bis_fragment_blockade": {
	PLAY("mem_blockade","orange_hub_airdrop_fragments")
};
case "bis_fragment_infrastructure": {
	PLAY("mem_infastructure","orange_hub_escape_fragments")
};

//--- Orange_MineDispenser
case "bis_fragment_hikerdead": {
	PLAY("mem_hiker_dead","orange_hub_minedispenser_fragments")
};
case "bis_fragment_dog": {
	PLAY("mem_dog","orange_hub_minedispenser_fragments")
};
case "bis_fragment_eastwind": {
	PLAY("mem_east_wind","orange_hub_minedispenser_fragments")
};
case "bis_fragment_history": {
	PLAY("mem_history","orange_hub_minedispenser_fragments")
};
case "bis_fragment_idapletters": {
	PLAY("mem_idap_letters","orange_hub_minedispenser_fragments")
};
case "bis_fragment_natoinvasion": {
	PLAY_LIMIT("mem_nato_invasion","orange_hub_minedispenser_fragments",1,7)
};
case "bis_fragment_pvtnelson": {
	PLAY("mem_pvt_nelson","orange_hub_minedispenser_fragments")
};

//--- Unlocked all
case "bis_fragment_all": {
	["eve_all_found","orange_hub_minedispenser_fragments"] call bis_orange_fnc_kbTell;
};