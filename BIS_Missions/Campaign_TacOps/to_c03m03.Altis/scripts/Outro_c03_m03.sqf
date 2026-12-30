/*
sentences:
GUARDIAN: () Guardian to all forces, we have control of the town.
GUARDIAN: () More importantly, higher's just sent word: the AAF are retreating from the airport and withdrawing to Pyrgos, the capital.
GUARDIAN: () Boys, you did it...
GUARDIAN: () Establish a defensive line and wait for reiforcements, out.
*/

private _timeline =
[

	[ 0.000, 	{
				0 fadeMusic 0.3;
      			}
	],
 	[ 22.620788, 	{
		 if (BIS_victory) then {
				["ta_chalkeia_captured","to_c03_m03",["to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_0","to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_0"],"SIDE"] call BIS_fnc_kbTell;
		 };
    	}
	],
	[ 26.437149, 	{
		 if (BIS_victory) then {
    				["ta_chalkeia_captured","to_c03_m03",["to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_1","to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_1"],"SIDE"] call BIS_fnc_kbTell;
		 };
			}
	],
	[ 34.927240, 	{
		 if (BIS_victory) then {
				["ta_chalkeia_captured","to_c03_m03",["to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_2","to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_2"],"SIDE"] call BIS_fnc_kbTell;
		 };
			}
	],
	[ 37.153972, 	{
		titleCut ["", "BLACK", 4.5];
		 if (BIS_victory) then {
				["ta_chalkeia_captured","to_c03_m03",["to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_3","to_c03_m03_032_ta_chalkeia_captured_GUARDIAN_3"],"SIDE"] call BIS_fnc_kbTell;
		 };
			}
	],
     	[ 42.081435, 	{       //6
				//str1
				{
					_x enableSimulation false;
				} forEach allUnits;
				{_x allowDamage false} forEach allUnits;
    				private _group = createGroup west;
				[player] joinSilent _group;
				player allowDamage false;
				enableEnvironment false;
				enableSentences false;
				5 fadeSound 0;
				//setup new animated screen framework
				[MODE_INIT,[15,5,1],1.05] call bis_fnc_animatedScreen;
                                private _ctrlOverlay = [MODE_OVERLAY_CREATE,0," ",[0.5,0.95],ALIGN_BOTTOM,nil,1,2,1,"PuristaBold"] call bis_fnc_animatedScreen;
				//create black screen
				[MODE_BLACKOUT,0,false] call bis_fnc_animatedScreen;
    				//setup holdkey function to make the opening skippable (2nd parameter is key to be pressed)
				[[] call BIS_fnc_displayMission, 57, 2, { missionNamespace setVariable ["BIS_fnc_eventTimeline_play", false] }, _ctrlOverlay] call BIS_fnc_holdKey;
				private _str1 =  format [localize "STR_A3_TO_C03m03_outroText02a", BIS_to_capturedTime, BIS_to_timeToCapture];
				if (!BIS_victory) then
				{
					_str1 = format [localize "STR_A3_TO_C03m03_outroText02b", BIS_to_capturedTime, BIS_to_timeToCapture];
				};
				0 = [true, [_str1], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 49.300000, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
 	[ 51.830866, 	{
				//str2
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				private _str2 = format [localize "STR_A3_TO_C03m03_outroText03", BIS_to_m3_nDead_AAF, BIS_to_m3_nDead_NATO];
				0 = [true, [_str2], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 59.000000, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 61.511105, 	{
				//str4
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C03m03_outroText04"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
      			}
	],
	[ 66.300000, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 69.191344, 	{
				//str5
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C03m03_outroText05"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 74.300000, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
 	[ 76.940774, 	{       //13
				//str6
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				private _str6 = localize "STR_A3_TO_C03m03_outroText06a";
				if ({alive _x} count units BIS_groupAlpha > 0) then
				{
					_str6 = localize "STR_A3_TO_C03m03_outroText06b";
				};
				0 = [true, [_str6], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 82.000000, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 84.525876, 	{       //16
				//str7
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				private _str7 = localize "STR_A3_TO_C03m03_outroText07b";
				if ({alive _x} count units BIS_groupAlpha > 2) then
				{
					_str7 = localize "STR_A3_TO_C03m03_outroText07a";
				};
				0 = [true, [_str7], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 91.742, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 94.242433, 	{       //18
				//str8
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
			    	private _str8 = format [localize "STR_A3_TO_C03m03_outroText08a", BIS_to_nInjured, floor (BIS_to_nInjured / 2)];
				if (!BIS_to_injuredCaptured) then
				{
					if (BIS_to_nInjured_2 > 1) then
					{
						_str8 = format [localize "STR_A3_TO_C03m03_outroText08b", BIS_to_nInjured_2];
					}
					else
					{
						_str8 = localize "STR_A3_TO_C03m03_outroText08c";
					};
				};
				0 = [true, [_str8], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 99.00000, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
 	[ 101.695237,  	{ 	//str9
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C03m03_outroText09"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
 	[ 108.975300, 	{
    				[MODE_BLACKOUT,6.1,false] call bis_fnc_animatedScreen;
				//[MODE_DESTROY] call bis_fnc_animatedScreen;
			}
	],
 	[ 115.272779, 	{
				//[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				titleCut ["", "BLACK FADED", 10e10];
				[MODE_DESTROY] call bis_fnc_animatedScreen;
			}
	],
	[ 120.272779, 	{}]
];