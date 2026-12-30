waituntil {bis_orange_init};
_mission = uinamespace getvariable ["Orange_Compositions_Mission","Orange_Hub_Pre"];
[getarray (missionconfigfile >> "CfgOrange" >> "Layers" >> _mission)] call bis_orange_fnc_showLayers;

while {true} do {
	_mission = switch true do {
		case cheat1: {cheat1 = false;	"Orange_Hub_Pre"};
		case cheat2: {cheat2 = false;	"Orange_AirDrop"};
		case cheat3: {cheat3 = false;	"Orange_Leaflets"};
		case cheat4: {cheat4 = false;	"Orange_Cluster"};
		case cheat5: {cheat5 = false;	"Orange_Escape"};
		case cheat6: {cheat6 = false;	"Orange_MineDispenser"};
		case cheat7: {cheat7 = false;	"Orange_Hiker"};
		case cheat8: {cheat8 = false;	"Orange_Hub_Post"};
		default {""};
	};
	if (_mission != "") then {
		uinamespace setvariable ["Orange_Compositions_Mission",_mission];
		startloadingscreen [""];
		[getarray (missionconfigfile >> "CfgOrange" >> "Layers" >> _mission)] call bis_orange_fnc_showLayers;
		endloadingscreen;
		titletext [_mission,"plain down"];
	};
	sleep 0.1;
};