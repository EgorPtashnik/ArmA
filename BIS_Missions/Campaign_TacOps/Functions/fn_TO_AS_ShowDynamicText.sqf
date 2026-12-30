#include "fn_TO_AnimatedOpening.inc"

/*
	It supposes the Animated Screen framework is already initialized
	#define STYLE_DYNAMIC_TOPLEFT           1
	#define STYLE_DYNAMIC_BOTTOMRIGHT       2
 	#define STYLE_DYNAMIC_CENTER1           3
*/

params
[
 	["_text", "LOREM IPSUM", [""] ],
	["_cssStyle", STYLE_DYNAMIC_TOPLEFT, [1] ],
	["_layer", 0, [0] ],
	["_pos", [0.5,0.5], [[]] ]
];

//private _pos = POSITION_TEXT_DYNAMIC_TL;
private _align = ALIGN_TOPLEFT;

switch(_cssStyle) do
{
	case STYLE_DYNAMIC_TOPLEFT:
	{
		_pos = POSITION_TEXT_DYNAMIC_TL;
		_align = ALIGN_TOPLEFT;
	};
	case STYLE_DYNAMIC_BOTTOMRIGHT:
	{
		_pos = POSITION_TEXT_DYNAMIC_BR;
		_align = ALIGN_BOTTOMRIGHT;
	};
	case STYLE_DYNAMIC_CENTER1:
	{
		_pos = POSITION_TEXT_DYNAMIC_C1;
		_align = ALIGN_TOPLEFT;
	};
	case 999:
	{
  		_align = ALIGN_TOPLEFT;
	};
	default
	{
	};
};


//[MODE_TEXT_CREATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	_text,	_pos, _align, COLOR_TEXT_DYNAMIC_BACKGROUND,0,SIZE_TEXT_DYNAMIC,0, FONT_TEXT_DYNAMIC] call bis_fnc_animatedScreen;
[MODE_TEXT_CREATE,	_layer,	_text,	_pos, _align, COLOR_TEXT_DYNAMIC_FOREGROUND,0,SIZE_TEXT_DYNAMIC,0, FONT_TEXT_DYNAMIC] call bis_fnc_animatedScreen;
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	TIME_TEXT_DYNAMIC_A/7,	nil,0.7,0.2,nil,0.4,0] call bis_fnc_animatedScreen;
[MODE_TEXT_ANIMATE,	_layer,	TIME_TEXT_DYNAMIC_A,	nil,0.9,0.4,nil,0.7,0] call bis_fnc_animatedScreen;
uisleep (TIME_TEXT_DYNAMIC_A);
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	TIME_TEXT_DYNAMIC_A/2,	nil,0.75,1,nil,0.7,0.2] call bis_fnc_animatedScreen;
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_FOREGROUND,	TIME_TEXT_DYNAMIC_A/3,	nil,1.0,0.5] call bis_fnc_animatedScreen;
//uisleep (TIME_TEXT_DYNAMIC_A/3);
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	TIME_TEXT_DYNAMIC_A/2,  nil,0.83,0] call bis_fnc_animatedScreen;
[MODE_TEXT_ANIMATE,	_layer,	TIME_TEXT_DYNAMIC_A,  	nil,nil,nil] call bis_fnc_animatedScreen;


/*
[MODE_TEXT_CREATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	_text,	_pos, _align, COLOR_TEXT_DYNAMIC_BACKGROUND,0,SIZE_TEXT_DYNAMIC,0, FONT_TEXT_DYNAMIC] call bis_fnc_animatedScreen;
//[MODE_TEXT_CREATE,	LAYER_TEXT_DYNAMIC_FOREGROUND,	_text,	_pos, _align, COLOR_TEXT_DYNAMIC_FOREGROUND,0,SIZE_TEXT_DYNAMIC,0, FONT_TEXT_DYNAMIC] call bis_fnc_animatedScreen;
[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	TIME_TEXT_DYNAMIC_A/7,	nil,0.7,0.2,nil,0.4,0] call bis_fnc_animatedScreen;
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_FOREGROUND,	TIME_TEXT_DYNAMIC_A/7,	nil,0.7,0.2,nil,0.4,0] call bis_fnc_animatedScreen;
uisleep (TIME_TEXT_DYNAMIC_A/7);
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	TIME_TEXT_DYNAMIC_A/2,	nil,0.75,1,nil,0.7,0.2] call bis_fnc_animatedScreen;
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_FOREGROUND,	TIME_TEXT_DYNAMIC_A/3,	nil,0.75,0.5,nil,0.7,0.2] call bis_fnc_animatedScreen;
uisleep (TIME_TEXT_DYNAMIC_A/3);
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_BACKGROUND,	TIME_TEXT_DYNAMIC_A,  nil,0.83,0] call bis_fnc_animatedScreen;
//[MODE_TEXT_ANIMATE,	LAYER_TEXT_DYNAMIC_FOREGROUND,	TIME_TEXT_DYNAMIC_A,  nil,0.83,0] call bis_fnc_animatedScreen;
*/

