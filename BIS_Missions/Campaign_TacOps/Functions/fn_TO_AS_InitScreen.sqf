#include "fn_TO_AnimatedOpening.inc"

//destroy previous animated screen, if any
[ MODE_DESTROY ] call bis_fnc_animatedScreen;

//setup new animated screen framework
[ MODE_INIT,[ SCREEN_NR_OF_PICTURE_LAYERS, SCREEN_NR_OF_TEXT_LAYERS, SCREEN_OVERSCALE ] ] call bis_fnc_animatedScreen;

//create black screen
[ MODE_BLACKOUT, 0, false ] call bis_fnc_animatedScreen;