private _timeline =
[

	[ 0.000, 	{
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
				0 = [true, [localize "STR_A3_TO_C02_Opening_text01a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
			}
	],
	[ 4.7, 		{	[MODE_BLACKOUT,3,false] call bis_fnc_animatedScreen;	}],
	[ 7.741101, 	{//2
				// < Image 01 -
				playsound3D ["a3\Sounds_F_Tacops\SFX\Missions\c02_1.wss",player, false, getPosASL player, 0.55];
				private _defaultTime = 7.6;
				private _defaultZoom = 1.4;
				private _finalZoom = 1.0;
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
    				[MODE_BLACKOUT,	0.01, true											] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_BACKGROUND, 	C02_SLIDE1_IMG_BACKGROUND, 	nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_MALDENMAPALPHA, 	C02_SLIDE1_IMG_MALDENMAPALPHA, 	nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_RADAREFFECT, 	C02_SLIDE1_IMG_RADAREFFECT,	nil,0.6,0.1		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_WATERMASK, 	C02_SLIDE1_IMG_WATERMASK,	nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_WATERANIM, 	C02_SLIDE1_IMG_WATERANIM,	nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_CLIFFANIM1, 	C02_SLIDE1_IMG_CLIFFANIM1,	nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_CLIFFANIM2, 	C02_SLIDE1_IMG_CLIFFANIM2,	nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_CIRCLE, 		C02_SLIDE1_IMG_CIRCLE,		nil,0.5,_defaultZoom	] call bis_fnc_animatedScreen;
				//[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_FLAG, 		C02_SLIDE1_IMG_FLAG,		nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_GRID, 		C02_SLIDE1_IMG_GRID,		nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_WATER, 		C02_SLIDE1_IMG_WATER,		nil,nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE1_ID_CLOUDS, 		C02_SLIDE1_IMG_CLOUDS,		[0.4,0.6],0.75,_defaultZoom	] call bis_fnc_animatedScreen;



				[MODE_LAYER_ANIMATE, 	[

								C02_SLIDE1_ID_MALDENMAPALPHA,
								C02_SLIDE1_ID_WATERMASK,
        							C02_SLIDE1_ID_CLIFFANIM1,
								C02_SLIDE1_ID_CLIFFANIM2,
								C02_SLIDE1_ID_CIRCLE,
								C02_SLIDE1_ID_GRID


							],				_defaultTime,nil,_finalZoom		] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE, 	[

								C02_SLIDE1_ID_MALDENMAPALPHA,
								C02_SLIDE1_ID_WATERMASK,
								C02_SLIDE1_ID_WATERANIM,
								C02_SLIDE1_ID_CLIFFANIM1,
								C02_SLIDE1_ID_CLIFFANIM2,
								C02_SLIDE1_ID_CIRCLE,
								C02_SLIDE1_ID_GRID,
								C02_SLIDE1_ID_WATER

							],				_defaultTime,-10				] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	[

								C02_SLIDE1_ID_CLOUDS


							],				_defaultTime,[0.50,0.5],_finalZoom*0.7	] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE, 	[

								C02_SLIDE1_ID_CLOUDS

							],				_defaultTime,-15				] call bis_fnc_animatedScreen;

				[MODE_LAYER_ANIMATE, 	[
       								C02_SLIDE1_ID_WATER
							],				_defaultTime,[0.505,0.503],_finalZoom			] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	[
       								C02_SLIDE1_ID_WATERANIM
							],				_defaultTime,[0.50,0.503],_finalZoom			] call bis_fnc_animatedScreen;

				[MODE_LAYER_PULSE, C02_SLIDE1_ID_CLIFFANIM1, 3,0,1,4] call bis_fnc_animatedScreen;
				[MODE_LAYER_PULSE, C02_SLIDE1_ID_CLIFFANIM2, 3.5,0,1,4] call bis_fnc_animatedScreen;

				0 = []spawn
				{
					[MODE_LAYER_PULSE, C02_SLIDE1_ID_WATER, 3,0.15,1,4] call bis_fnc_animatedScreen;
					Sleep 2;
					[MODE_LAYER_PULSE, C02_SLIDE1_ID_WATERANIM, 3,0.3,1,4] call bis_fnc_animatedScreen;
				};

				[MODE_LAYER_ROTATE, 	C02_SLIDE1_ID_RADAREFFECT, 	_defaultTime,1440				] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	C02_SLIDE1_ID_RADAREFFECT, 	_defaultTime,nil,1.1			] call bis_fnc_animatedScreen;
                                [MODE_BLACKIN,		2,				false				] call bis_fnc_animatedScreen;
			}
	],
	[9.329725, 	{
    				//0 = [localize "STR_A3_TO_C02_Opening_text02a", STYLE_DYNAMIC_TOPLEFT, 0] spawn BIS_fnc_TO_AS_ShowDynamicText;
       			}
	],
	[11.120371, 	{
				//0 = [localize "STR_A3_TO_C02_Opening_text02b", STYLE_DYNAMIC_CENTER1, 1] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[13.388523, 	{
				//  Image 01 >
				//fade to black
				[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen;			}
	],
	[ 15.390373, 	{//6
				// < Text 01
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
    				0 = [true, [localize "STR_A3_TO_C02_Opening_text03a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
    			}
	],
	[ 21.230634,  	{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen;	}],
	[ 23.090151, 	{//8
				// < Image 02 -
				playsound3D ["a3\Sounds_F_Tacops\SFX\Missions\c02_2.wss",player, false, getPosASL player, 0.55];
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
                                [MODE_BLACKOUT,	0.01, true								] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE2_ID_BACKGROUND, 	C02_SLIDE2_IMG_BACKGROUND	] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE, 	C02_SLIDE2_ID_BACKGROUND, 	8,5				] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	C02_SLIDE2_ID_BACKGROUND, 	8,nil,1.1			] call bis_fnc_animatedScreen;
				[MODE_BLACKIN,		2,				false				] call bis_fnc_animatedScreen;
			}
	],
	[ 25.105776, {
   				 //0 = [localize "STR_A3_TO_C02_Opening_text04a", 999, 0,[0.5,0.45]] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 26.979067, 	{
    				 //0 = [localize "STR_A3_TO_C02_Opening_text04b", 999, 1,[0.15,0.75]] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 28.675478, 	{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen; }],
	[ 30.780746, 	{
				// < Text 02
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
       				0 = [true, [localize "STR_A3_TO_C02_Opening_text05a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
    			}
	],
	[ 36.014942, 	{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen; }],
	[ 38.457567, 	{//14
				// < Image 03 -
				playsound3D ["a3\Sounds_F_Tacops\SFX\Missions\c02_3.wss",player, false, getPosASL player, 0.55];
				private _defaultTime = 7.6;
				private _defaultZoom = 1.0;
				private _finalZoom = 1.3;
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
    				[MODE_BLACKOUT,	0.01, true												] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_FOREGROUNDDARK, 	C02_SLIDE3_IMG_FOREGROUNDDARK, 	nil,0.0,_defaultZoom		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_FOREGROUND, 	C02_SLIDE3_IMG_FOREGROUND, 	nil,nil,_defaultZoom		] call bis_fnc_animatedScreen;
				//[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_ROTOR, 		C02_SLIDE3_IMG_ROTOR,		nil,nil,_defaultZoom		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_REFLECTION, 	C02_SLIDE3_IMG_REFLECTION,	nil,0.5,_defaultZoom		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_JET, 		C02_SLIDE3_IMG_JET,		[0.4,0.55],nil,_defaultZoom	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_CARRIER, 		C02_SLIDE3_IMG_CARRIER,		nil,nil,_defaultZoom		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_SUN, 		C02_SLIDE3_IMG_SUN,		nil,nil,_defaultZoom		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_LAND, 		C02_SLIDE3_IMG_LAND,		nil,nil,_defaultZoom		] call bis_fnc_animatedScreen;
				[MODE_SKYBOX_CREATE, 	C02_SLIDE3_ID_CLOUDS, 		C02_SLIDE3_IMG_CLOUDS,		nil,30				] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE3_ID_BACKGROUND, 	C02_SLIDE3_IMG_BACKGROUND,	nil,nil,_defaultZoom		] call bis_fnc_animatedScreen;


				[MODE_LAYER_ANIMATE, 	[
								C02_SLIDE3_ID_LAND
							],				_defaultTime,nil,_finalZoom*0.9				] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE, 	[
								C02_SLIDE3_ID_LAND
							],				_defaultTime,5						] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	[
								C02_SLIDE3_ID_JET
        						],				_defaultTime,[0.48,0.465],_defaultZoom*0.55	] call bis_fnc_animatedScreen;

				[MODE_LAYER_ROTATE, 	[
								C02_SLIDE3_ID_JET
         						],				_defaultTime,-18						] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	[
								C02_SLIDE3_ID_FOREGROUNDDARK,
								C02_SLIDE3_ID_FOREGROUND,
        							C02_SLIDE3_ID_CARRIER,
								C02_SLIDE3_ID_BACKGROUND
							],				_defaultTime,nil,_finalZoom					] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE, 	[
								C02_SLIDE3_ID_FOREGROUNDDARK,
								C02_SLIDE3_ID_FOREGROUND,
        							C02_SLIDE3_ID_CARRIER,
								C02_SLIDE3_ID_BACKGROUND
							],				_defaultTime,5						] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	[
								C02_SLIDE3_ID_FOREGROUNDDARK,
								C02_SLIDE3_ID_FOREGROUND,
								C02_SLIDE3_ID_REFLECTION
							],				_defaultTime,nil,_finalZoom*1.3					] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE, 	[
								C02_SLIDE3_ID_FOREGROUNDDARK,
								C02_SLIDE3_ID_FOREGROUND,
								C02_SLIDE3_ID_REFLECTION
							],				_defaultTime,11							] call bis_fnc_animatedScreen;


				[MODE_LAYER_ROTATE, 	C02_SLIDE3_ID_ROTOR, 		_defaultTime,-180					] call bis_fnc_animatedScreen;




				[MODE_BLACKIN,		2,				false							] call bis_fnc_animatedScreen;
			}
	],
	[ 40.349224, 	{
    				//0 = [localize "STR_A3_TO_C02_Opening_text06a", STYLE_DYNAMIC_TOPLEFT] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 42.351075, 	{
    				//0 = [localize "STR_A3_TO_C02_Opening_text06b", STYLE_DYNAMIC_BOTTOMRIGHT] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 44.155495,  	{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen; }],
	[ 46.152754, 	{
				// < Text 03
    				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
       				0 = [true, [localize "STR_A3_TO_C02_Opening_text07a", localize "STR_A3_TO_C02_Opening_text07b"], STYLE_TITLE_AND_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
    			}
	],
	[ 51.827724,  	{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen; }],
	[ 53.829575, 	{//20
				// < Image 04 -
				playsound3D ["a3\Sounds_F_Tacops\SFX\Missions\c02_4.wss",player, false, getPosASL player, 0.35];
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
                                [MODE_BLACKOUT,	0.01, true									] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE4_ID_BACKGROUND, 	C02_SLIDE4_IMG_BACKGROUND		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE4_ID_BACKGROUND2, 	C02_SLIDE4_IMG_BACKGROUND2,nil,0	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE4_ID_BACKGROUND3, 	C02_SLIDE4_IMG_BACKGROUND3,nil,0	] call bis_fnc_animatedScreen;
    				[MODE_LAYER_ROTATE, 	[
								C02_SLIDE4_ID_BACKGROUND,
								C02_SLIDE4_ID_BACKGROUND2,
								C02_SLIDE4_ID_BACKGROUND3
							],			 	8,5				] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE, 	[
								C02_SLIDE4_ID_BACKGROUND,
								C02_SLIDE4_ID_BACKGROUND2,
								C02_SLIDE4_ID_BACKGROUND3
							],			 	8,nil,1.1			] call bis_fnc_animatedScreen;
				[MODE_BLACKIN,		2,				false				] call bis_fnc_animatedScreen;
				uisleep 2;
				[MODE_LAYER_FADE, 	C02_SLIDE4_ID_BACKGROUND2, 	2,1				] call bis_fnc_animatedScreen;
				uisleep 2;
				[MODE_LAYER_FADE, 	C02_SLIDE4_ID_BACKGROUND3, 	2,1				] call bis_fnc_animatedScreen;
			}
	],
	[ 55.757963, 	{
    				//0 = [localize "STR_A3_TO_C02_Opening_text08a", STYLE_DYNAMIC_TOPLEFT] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 57.723082, 	{
    				//0 = [localize "STR_A3_TO_C02_Opening_text08b", STYLE_DYNAMIC_BOTTOMRIGHT] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 59.504545, 		{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen;	}],
 	[ 61.488030, 	{
				// < Text 04
    				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
       				0 = [true, [localize "STR_A3_TO_C02_Opening_text09a"], STYLE_ONE_SENTENCE] spawn BIS_fnc_TO_AS_ShowStaticText;
    			}
	],
	[ 67.165000, 		{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen;	}],
	[ 69.164851, 	{       //key 26
				// < Image 05 -
				playsound3D ["a3\Sounds_F_Tacops\SFX\Missions\c02_5.wss",player, false, getPosASL player, 0.9];
				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
       				[MODE_BLACKOUT,	0.01, true									] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE5_ID_BACKGROUND, 	C02_SLIDE5_IMG_BACKGROUND		] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE5_ID_BACKGROUND2, 	C02_SLIDE5_IMG_BACKGROUND2,nil,0	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE5_ID_BACKGROUND3, 	C02_SLIDE5_IMG_BACKGROUND3,nil,0	] call bis_fnc_animatedScreen;
				[MODE_LAYER_CREATE, 	C02_SLIDE5_ID_TRACES,	 	C02_SLIDE5_IMG_TRACES			] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE,	C02_SLIDE5_ID_TRACES,           11.6,5                                  ] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE,	C02_SLIDE5_ID_TRACES, 		11.6,[0.52,0.48],1.3			] call bis_fnc_animatedScreen;
				[MODE_LAYER_ROTATE,
							[
								C02_SLIDE5_ID_BACKGROUND,
								C02_SLIDE5_ID_BACKGROUND2,
								C02_SLIDE5_ID_BACKGROUND3
        						],	11.6,5								] call bis_fnc_animatedScreen;
				[MODE_LAYER_ANIMATE,
							[
								C02_SLIDE5_ID_BACKGROUND,
								C02_SLIDE5_ID_BACKGROUND2,
								C02_SLIDE5_ID_BACKGROUND3
        						],  	11.6,nil,1.1							] call bis_fnc_animatedScreen;

				[MODE_BLACKIN,		2,				false				] call bis_fnc_animatedScreen;
				[MODE_LAYER_PULSE, 	C02_SLIDE5_ID_BACKGROUND2,       1.5,1,0,2                     	] call bis_fnc_animatedScreen;
				[MODE_LAYER_PULSE, 	C02_SLIDE5_ID_BACKGROUND3,       0.5,1,0,2                     	] call bis_fnc_animatedScreen;
				uisleep 3;
				[MODE_LAYER_PULSE, 	C02_SLIDE5_ID_BACKGROUND2,       0.1,0.4,0.1,2                 	] call bis_fnc_animatedScreen;
				[MODE_LAYER_PULSE, 	C02_SLIDE5_ID_BACKGROUND3,       2,0,1,4	           	] call bis_fnc_animatedScreen;
				uisleep 2;
    				[MODE_LAYER_PULSE, 	C02_SLIDE5_ID_BACKGROUND2,       1.5,1,0,2                     	] call bis_fnc_animatedScreen;
				[MODE_LAYER_PULSE, 	C02_SLIDE5_ID_BACKGROUND3,       1.3,0,0.5,3	           	] call bis_fnc_animatedScreen;
			}
	],
	[ 71.515648, 	{
				//0 = [localize "STR_A3_TO_C02_Opening_text08a", STYLE_DYNAMIC_TOPLEFT, 0] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 74.747994, 	{
   				//0 = [localize "STR_A3_TO_C02_Opening_text08b", STYLE_DYNAMIC_BOTTOMRIGHT, 1] spawn BIS_fnc_TO_AS_ShowDynamicText;
			}
	],
	[ 78.053802, 	{	[MODE_BLACKOUT,2,false] call bis_fnc_animatedScreen;	}],
	[ 80.735179,	{
    				[MODE_RESET,[true,true]] call bis_fnc_animatedScreen;
				[MODE_BLACKIN,0,false] call bis_fnc_animatedScreen;
	  			0 = [true, [ localize "str_a3_to_c02_briefingnameA", localize "str_a3_to_c02_briefingnameB"], STYLE_TITLE_BIG] spawn BIS_fnc_TO_AS_ShowStaticText;
			}
	],
	[ 87.310064,	{	[MODE_BLACKOUT,1.5,false] call bis_fnc_animatedScreen;	}],
 	[ 91.000,	{} ]
];