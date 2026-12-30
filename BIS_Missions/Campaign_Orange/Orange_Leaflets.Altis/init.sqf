bis_dropLeaflets = false;
0 fadesound 0;
player switchmove "amovpercmstpslowwrfldnon";

bis_orange_draw append [ 
	//["\a3\Missions_F_Orange\Data\Img\Orange_Leaflets\minefield_ca.paa",[0,0,1,1],position bis_minefield,2,2,0,""], 
	["\a3\Missions_F_Orange\Data\Img\Orange_Leaflets\barricade_ca.paa",["Map","BLUFOR"] call bis_fnc_displayColorGet,position bis_car_1 vectoradd [0,-2,0],0.25,1,75,""]
	//["\a3\Missions_F_Orange\Data\Img\Orange_Leaflets\arrow_1_ca.paa",[0,0.5,0,1],[4406.1,20998.8,0],1.25,5,30,""], 
	//["\a3\Missions_F_Orange\Data\Img\Orange_Leaflets\arrow_2_ca.paa",[0,0.5,0,1],[4733.88,20940,0],1.25,5,-20,""] 
];

["AddUnits",[allunits - [player]]] call BIS_fnc_moduleFriendlyFire;

{
	_x setspeaker "NoVoice";
} foreach (allunits - [player]);

//--- Cutscene
waituntil {bis_orange_init};
[] execvm "intro.sqf";

sleep 1;
bis_n2 animatesource ["Door_3_sound_source",0,true];
bis_n2 setVariable ["bis_disabled_Door_3",1];

