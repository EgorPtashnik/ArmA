private _timeline =
[

	[ 0.000, 	{
       				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
 	[ 11.131, 	{
				0 = [true, [localize "STR_A3_TO_C01_Outro_text01a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
			}
	],
	[ 19.816988, 	{
				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
       			}
	],
	[ 22.343080, 	{
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C01_Outro_text02a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 25.925472, 	{
	  			0 = [true, [localize "STR_A3_TO_C01_Outro_text02a", localize "STR_A3_TO_C01_Outro_text02b"], STYLE_TWO_SENTENCES] spawn BIS_fnc_TO_AS_ShowStaticText;
			}
	],
	[ 31.002036, 	{
    				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 33.501111,  	{
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C01_Outro_text03a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 39.066618, 	{
    				0 = [true, [localize "STR_A3_TO_C01_Outro_text03a", localize "STR_A3_TO_C01_Outro_text03b"], STYLE_TWO_SENTENCES] spawn BIS_fnc_TO_AS_ShowStaticText;
			}
	],
	[ 45.173000, 	{
				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
			}
	],
	[ 47.672651, 	{
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C01_Outro_text04a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 51.241535, 	{
				0 = [true, [localize "STR_A3_TO_C01_Outro_text04a", localize "STR_A3_TO_C01_Outro_text04b"], STYLE_TWO_SENTENCES] spawn BIS_fnc_TO_AS_ShowStaticText;
			}
	],
	[ 56.385000, 	{
   				[MODE_BLACKOUT,2.5,false] call bis_fnc_animatedScreen;
    			}
	],
	[ 58.884716, 	{
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C01_Outro_text05a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 70.173611, 	{
   				0 = [true, [localize "STR_A3_TO_C01_Outro_text05a", localize "STR_A3_TO_C01_Outro_text05b"], STYLE_TWO_SENTENCES] spawn BIS_fnc_TO_AS_ShowStaticText;
			}
	],
	[ 78.319823, 	{
				[MODE_BLACKOUT,6.0,false] call bis_fnc_animatedScreen;
			}
	],
	[ 91, 	{}]
];