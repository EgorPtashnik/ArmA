#include "fn_TO_AnimatedOpening.inc"

/*
	It supposes the Animated Screen framework is already initialized
*/

//create black screen
[MODE_BLACKOUT, SCREEN_FADE_TIME, true] call bis_fnc_animatedScreen;
//uisleep SCREEN_FADE_TIME;

//destroy previous animated screen
//[MODE_DESTROY] call bis_fnc_animatedScreen;