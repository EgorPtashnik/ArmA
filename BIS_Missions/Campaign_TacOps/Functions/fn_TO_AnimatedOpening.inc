#include "\A3\Functions_F_Tacops\Systems\fn_animatedScreen.inc"

//GLOBAL ANIMATED SCREEN DEFINITION
#define SCREEN_NR_OF_PICTURE_LAYERS    12
#define SCREEN_NR_OF_TEXT_LAYERS	5
#define SCREEN_OVERSCALE	     	1.05
#define SCREEN_FADE_TIME                2

//"CSS" STYLES FOR STATIC TEXTS
#define FONT_TEXT_STATIC        "PuristaBold"
#define FONT_TEXT_DYNAMIC	"PuristaBold"
#define SIZE_TEXT_STATIC_TITTLE 6
#define SIZE_TEXT_STATIC	6
#define SIZE_TEXT_STATIC_A      2
#define SIZE_TEXT_STATIC_B      1.5
#define SIZE_TEXT_DYNAMIC       10

#define COLOR_TEXT_STATIC_A		[208/255,240/255,255/255,1]
#define COLOR_TEXT_STATIC_B		[207/255,207/255,207/255,1]
#define COLOR_TEXT_STATIC_A1		[255/255,255/255,255/255,1]
#define COLOR_TEXT_STATIC_B1		[255/255,255/255,255/255,1]
#define COLOR_TEXT_DYNAMIC_BACKGROUND	[160/255,192/255,255/255,1]
#define COLOR_TEXT_DYNAMIC_FOREGROUND	[255/255,255/255,255/255,1]

#define LAYER_TEXT_STATIC	0
#define LAYER_TEXT_STATIC_A	0
#define LAYER_TEXT_STATIC_B     1
#define LAYER_TEXT_STATIC_B2    2
#define LAYER_TEXT_DYNAMIC_BACKGROUND1       0
#define LAYER_TEXT_DYNAMIC_BACKGROUND2       1
#define LAYER_TEXT_DYNAMIC_FOREGROUND1       2
#define LAYER_TEXT_DYNAMIC_FOREGROUND2       3

#define POSITION_TEXT_STATIC_BIG        [0.5, 0.50]
#define POSITION_TEXT_STATIC_BIGA       [0.5, 0.50]
#define POSITION_TEXT_STATIC_BIGB       [0.5, 0.50]
#define POSITION_TEXT_STATIC  		[0.50,0.50]
#define POSITION_TEXT_STATIC_A  	[0.50,0.50]
#define POSITION_TEXT_STATIC_B  	[0.50,0.50]
#define POSITION_TEXT_STATIC_B2 	[0.50,0.50]
#define POSITION_TEXT_DYNAMIC_TL	[0.1,0.1]
#define POSITION_TEXT_DYNAMIC_BR	[0.6,0.7]
#define POSITION_TEXT_DYNAMIC_C1	[0.51,0.55]

#define TIME_TEXT_STATIC        1
#define TIME_TEXT_STATIC_A      TIME_TEXT_STATIC*3
#define TIME_TEXT_STATIC_B      TIME_TEXT_STATIC_A*1.5
#define TIME_TEXT_STATIC_B2     TIME_TEXT_STATIC_B*1.5
#define TIME_TEXT_DYNAMIC_A 	3
#define TIME_TEXT_DYNAMIC_B 	5

#define FULL_CONFIG_STATIC_TEXT_BIG    	POSITION_TEXT_STATIC_BIG,	ALIGN_TOP,    COLOR_TEXT_STATIC_A, 0, SIZE_TEXT_STATIC_TITTLE,  0, FONT_TEXT_STATIC
#define FULL_CONFIG_STATIC_TEXT_BIGA   	POSITION_TEXT_STATIC_BIGA,	ALIGN_BOTTOM, COLOR_TEXT_STATIC_A, 0, SIZE_TEXT_STATIC_TITTLE,  0, FONT_TEXT_STATIC
#define FULL_CONFIG_STATIC_TEXT_BIGB   	POSITION_TEXT_STATIC_BIGB,	ALIGN_TOP,    COLOR_TEXT_STATIC_A, 0, SIZE_TEXT_STATIC_TITTLE,  0, FONT_TEXT_STATIC
#define FULL_CONFIG_STATIC_TEXT       	POSITION_TEXT_STATIC,		ALIGN_TOP,    COLOR_TEXT_STATIC_A, 0, SIZE_TEXT_STATIC,	  	0, FONT_TEXT_STATIC
#define FULL_CONFIG_STATIC_TEXT_A       POSITION_TEXT_STATIC_A,		ALIGN_BOTTOM, COLOR_TEXT_STATIC_B, 0, SIZE_TEXT_STATIC_B, 	0, FONT_TEXT_STATIC
#define FULL_CONFIG_STATIC_TEXT_B       POSITION_TEXT_STATIC_B,		ALIGN_BOTTOM, COLOR_TEXT_STATIC_B, 0, SIZE_TEXT_STATIC_B, 	0, FONT_TEXT_STATIC
#define FULL_CONFIG_STATIC_TEXT_B2      POSITION_TEXT_STATIC_B2,	ALIGN_TOP,    COLOR_TEXT_STATIC_B, 0, SIZE_TEXT_STATIC_B, 	0, FONT_TEXT_STATIC

#define STYLE_TITLE_BIG                 0
#define STYLE_TITLE			1
#define STYLE_TITLE_AND_SENTENCE        2
#define STYLE_ONE_SENTENCE              3
#define STYLE_TWO_SENTENCES             4

#define STYLE_DYNAMIC_TOPLEFT           1
#define STYLE_DYNAMIC_BOTTOMRIGHT       2
#define STYLE_DYNAMIC_CENTER1           3





//PARALLAX LAYERS DEFINITONS ---------------------------------------------------

//IMG = Image definition (file)
//ID = Layer definition (number)


// C01 ----------------------------------
// SLIDE 01
#define C01_SLIDE1_ID_BACKGROUND        1
#define C01_SLIDE1_IMG_BACKGROUND	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_1_background_ca.paa"

// SLIDE 02
#define C01_SLIDE2_ID_SKYBOX            1
#define C01_SLIDE2_IMG_SKYBOX           "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_2_5_skybox_ca.paa"
#define C01_SLIDE2_ID_BACKGROUND        2
#define C01_SLIDE2_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_2_2_ground_ca.paa"
#define C01_SLIDE2_ID_BLOOD_A           3
#define C01_SLIDE2_IMG_BLOOD_A          "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_2_3a_blood_ca.paa"
#define C01_SLIDE2_ID_BLOOD_B           4
#define C01_SLIDE2_IMG_BLOOD_B          "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_2_3b_blood_ca.paa"
#define C01_SLIDE2_ID_BLOOD_C           5
#define C01_SLIDE2_IMG_BLOOD_C          "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_2_3c_blood_ca.paa"
#define C01_SLIDE2_ID_ABOVEBLOOD        6
#define C01_SLIDE2_IMG_ABOVEBLOOD       "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_2_4_above_blood_ca.paa"
#define C01_SLIDE2_ID_SOLDIER_WITH_AK   7
#define C01_SLIDE2_IMG_SOLDIER_WITH_AK  "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_2_1_foreground_ca.paa"

// SLIDE 03
#define C01_SLIDE3_ID_BACKGROUND        1
#define C01_SLIDE3_IMG_BACKGROUND	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_3_background_ca.paa"
#define C01_SLIDE3_ID_BACKGROUND2       2
#define C01_SLIDE3_IMG_BACKGROUND2	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_3_background2_ca.paa"
#define C01_SLIDE3_ID_BACKGROUND3       3
#define C01_SLIDE3_IMG_BACKGROUND3	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_3_background3_ca.paa"
#define C01_SLIDE3_ID_SPARKS         	4
#define C01_SLIDE3_IMG_SPARKS		"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_3_sparks_ca.paa"

// SLIDE 04
#define C01_SLIDE4_ID_BACKGROUND        1
#define C01_SLIDE4_IMG_BACKGROUND	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_4_background_ca.paa"

// SLIDE 05
#define C01_SLIDE5_ID_SKYBOX            1
#define C01_SLIDE5_IMG_SKYBOX           "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_5_5_skybox.paa"
#define C01_SLIDE5_ID_BACKGROUND        2
#define C01_SLIDE5_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_5_6_background.paa"
#define C01_SLIDE5_ID_PARTICLESMOKE     3
#define C01_SLIDE5_IMG_PARTICLESMOKE	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_5_5_smoke.paa"
#define C01_SLIDE5_ID_CONVOY            4
#define C01_SLIDE5_IMG_CONVOY		"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_5_4_smoke-mask.paa"
#define C01_SLIDE5_ID_SOLDIER           5
#define C01_SLIDE5_IMG_SOLDIER		"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_5_2_soldier-blurred.paa"
#define C01_SLIDE5_ID_SOLDIERSHARP      6
#define C01_SLIDE5_IMG_SOLDIERSHARP	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_5_3_soldier-sharp.paa"
#define C01_SLIDE5_ID_PARTICLEMIST      7
#define C01_SLIDE5_ID_PARTICLEMIST2     8
#define C01_SLIDE5_IMG_PARTICLEMIST	"\a3\Missions_F_Tacops\data\img\Intros\C01\TO_C01_5_4_mist.paa"

// C02 ----------------------------------
// SLIDE 01
#define C02_SLIDE1_ID_BACKGROUND        1
#define C02_SLIDE1_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_11_background.paa"
#define C02_SLIDE1_ID_MALDENMAPALPHA    2
#define C02_SLIDE1_IMG_MALDENMAPALPHA  	"\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_10_malden-map-alpha.paa"
#define C02_SLIDE1_ID_RADAREFFECT       3
#define C02_SLIDE1_IMG_RADAREFFECT	"\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_09_Radar_effect_rotation_scaling_anim.paa"
#define C02_SLIDE1_ID_WATERMASK         4
#define C02_SLIDE1_IMG_WATERMASK        "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_08_Water-mask.paa"
#define C02_SLIDE1_ID_WATERANIM         5
#define C02_SLIDE1_IMG_WATERANIM  	"\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_07_Watter_anim.paa"
#define C02_SLIDE1_ID_CLIFFANIM1        6
#define C02_SLIDE1_IMG_CLIFFANIM1       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_05_Cliff_1_changing_anim.paa"
#define C02_SLIDE1_ID_CLIFFANIM2        7
#define C02_SLIDE1_IMG_CLIFFANIM2       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_06_Cliff_2_changing_anim.paa"
#define C02_SLIDE1_ID_CIRCLE            8
#define C02_SLIDE1_IMG_CIRCLE           "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_04_Circle.paa"
#define C02_SLIDE1_ID_FLAG              9
#define C02_SLIDE1_IMG_FLAG             "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_03_flag.paa"
#define C02_SLIDE1_ID_GRID              10
#define C02_SLIDE1_IMG_GRID    		"\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_02_Grid.paa"
#define C02_SLIDE1_ID_WATER             11
#define C02_SLIDE1_IMG_WATER            "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_01_Water.paa"
#define C02_SLIDE1_ID_CLOUDS            12
#define C02_SLIDE1_IMG_CLOUDS           "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_1_00_Clouds.paa"

// SLIDE 02
#define C02_SLIDE2_ID_BACKGROUND        1
#define C02_SLIDE2_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_2_background.paa"

// SLIDE 03
#define C02_SLIDE3_ID_FOREGROUNDDARK    10
#define C02_SLIDE3_IMG_FOREGROUNDDARK   "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_00_foreground_dark.paa"
#define C02_SLIDE3_ID_FOREGROUND        9
#define C02_SLIDE3_IMG_FOREGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_01_foreground.paa"
#define C02_SLIDE3_ID_ROTOR             8
#define C02_SLIDE3_IMG_ROTOR            "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_02_rotor.paa"
#define C02_SLIDE3_ID_REFLECTION        7
#define C02_SLIDE3_IMG_REFLECTION       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_03_reflection.paa"
#define C02_SLIDE3_ID_JET               6
#define C02_SLIDE3_IMG_JET              "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_04_Jet.paa"
#define C02_SLIDE3_ID_CARRIER           5
#define C02_SLIDE3_IMG_CARRIER          "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_05_carier.paa"
#define C02_SLIDE3_ID_SUN               4
#define C02_SLIDE3_IMG_SUN              "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_06_sun.paa"
#define C02_SLIDE3_ID_LAND              3
#define C02_SLIDE3_IMG_LAND             "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_07_land.paa"
#define C02_SLIDE3_ID_CLOUDS            2
#define C02_SLIDE3_IMG_CLOUDS           "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_08_clouds.paa"
#define C02_SLIDE3_ID_BACKGROUND        1
#define C02_SLIDE3_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_3_09_background.paa"

// SLIDE 04
#define C02_SLIDE4_ID_BACKGROUND        1
#define C02_SLIDE4_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_4_background.paa"
#define C02_SLIDE4_ID_BACKGROUND2       2
#define C02_SLIDE4_IMG_BACKGROUND2      "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_4_background2.paa"
#define C02_SLIDE4_ID_BACKGROUND3       3
#define C02_SLIDE4_IMG_BACKGROUND3      "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_4_background3.paa"

// SLIDE 05
#define C02_SLIDE5_ID_BACKGROUND        1
#define C02_SLIDE5_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_5_background.paa"
#define C02_SLIDE5_ID_BACKGROUND2       2
#define C02_SLIDE5_IMG_BACKGROUND2      "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_5_background2.paa"
#define C02_SLIDE5_ID_BACKGROUND3       3
#define C02_SLIDE5_IMG_BACKGROUND3      "\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_5_background3.paa"
#define C02_SLIDE5_ID_TRACES         	4
#define C02_SLIDE5_IMG_TRACES	     	"\a3\Missions_F_Tacops\data\img\Intros\C02\TO_C02_5_traces.paa"

// C03 ----------------------------------
// SLIDE 01
#define C03_SLIDE1_ID_DUST	        10
#define C03_SLIDE1_IMG_DUST             "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_00_dust.paa"
#define C03_SLIDE1_ID_OBSTACLE          9
#define C03_SLIDE1_IMG_OBSTACLE         "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_01_Concrete_obstacle.paa"
#define C03_SLIDE1_ID_SOLDIER1          8
#define C03_SLIDE1_IMG_SOLDIER1         "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_02_soldier1.paa"
#define C03_SLIDE1_ID_SOLDIER2          7
#define C03_SLIDE1_IMG_SOLDIER2         "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_03_soldier2.paa"
#define C03_SLIDE1_ID_HELICOPTER        6
#define C03_SLIDE1_IMG_HELICOPTER       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_04_heliCopter.paa"
#define C03_SLIDE1_ID_SMOKEMASK1        5
#define C03_SLIDE1_IMG_SMOKEMASK1       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_05_smoke_mask_1.paa"
#define C03_SLIDE1_ID_SMOKEMASK2        4
#define C03_SLIDE1_IMG_SMOKEMASK2       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_06_smoke_mask_2.paa"
#define C03_SLIDE1_ID_BGROUNDCLOUDS     3
#define C03_SLIDE1_IMG_BGROUNDCLOUDS    "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_07_background-clouds.paa"
#define C03_SLIDE1_ID_SET               2
#define C03_SLIDE1_IMG_SET              "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_08_set.paa"
#define C03_SLIDE1_ID_SMOKE             1
#define C03_SLIDE1_IMG_SMOKE            "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_1_09_smoke.paa"

// SLIDE 02
#define C03_SLIDE2_ID_TOWERLIGHT        7
#define C03_SLIDE2_IMG_TOWERLIGHT       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_2_00_ShipTower_Light.paa"
#define C03_SLIDE2_ID_FOREGROUND        6
#define C03_SLIDE2_IMG_FOREGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_2_01_foreground.paa"
#define C03_SLIDE2_ID_CABIN             5
#define C03_SLIDE2_IMG_CABIN            "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_2_02_Cabin.paa"
#define C03_SLIDE2_ID_CARLIGHT          4
#define C03_SLIDE2_IMG_CARLIGHT         "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_2_03_Car_Light.paa"
#define C03_SLIDE2_ID_CARRIER           3
#define C03_SLIDE2_IMG_CARRIER          "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_2_04_Carrier.paa"
#define C03_SLIDE2_ID_CLOUDS            2
#define C03_SLIDE2_IMG_CLOUDS           "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_2_05_Clouds.paa"
#define C03_SLIDE2_ID_BACKGROUND        1
#define C03_SLIDE2_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_2_06_background.paa"

// SLIDE 03
#define C03_SLIDE3_ID_BACKGROUND        1
#define C03_SLIDE3_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_3_04_background.paa"
#define C03_SLIDE3_ID_CLOUDS            2
#define C03_SLIDE3_IMG_CLOUDS		"\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_3_03_clouds.paa"
#define C03_SLIDE3_ID_CARRIER	       	3
#define C03_SLIDE3_IMG_CARRIER       	"\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_3_02_carrier.paa"
#define C03_SLIDE3_ID_COCKPIT	        4
#define C03_SLIDE3_IMG_COCKPIT       	"\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_3_01_Cockpit.paa"
#define C03_SLIDE3_ID_MONITORS        	5
#define C03_SLIDE3_IMG_MONITORS       	"\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_3_00_monitors_back.paa"
#define C03_SLIDE3_ID_MONITORS_BLUR     6
#define C03_SLIDE3_IMG_MONITORS_BLUR   	"\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_3_00_monitors_back_blurred.paa"


// SLIDE 04
#define C03_SLIDE4_ID_BACKGROUND        1
#define C03_SLIDE4_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_4_background.paa"

// SLIDE 05
#define C03_SLIDE5_ID_BACKGROUND        1
#define C03_SLIDE5_IMG_BACKGROUND       "\a3\Missions_F_Tacops\data\img\Intros\C03\TO_C03_5_background.paa"





