class CfgPatches {
    class EP_LIB {
        name = "EP_LIB";
        author = "EP";
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.00;
        requiredAddons[] = {"A3_Functions_F", "A3_Data_F", "A3_Characters_F", "A3_AddGis_Data_F_AddGis", "A3_athena_Data_F_athena", "A3_Atlas_Data_F_Atlas", "A3_Aegis_Data_F_Aegis", "data_f_lxWS", "EF_Data", "FA_UAF_Core", "ace_nametags", "A3_Data_F_Enoch", "A3_Opf_Data_F_Opf", "A3_Police_Data_F_Police", "qav_core", "QAV_T54", "vve_core", "A3_Revolucion_Data_F_Revolucion", "vtf_kf_main"};
    };
};

class CfgFunctions {
    class EP {
        class AI {
            file = "\EP_LIB\functions\ai";
            class activateUnits {};
            class addWaypoints {};
            class deactivateUnits {};
            class setInsidePosition {};
        };

        class Ambient {
            file = "\EP_LIB\functions\ambient";
            class ambientWarfare {};
            class ambientFlyBy {};
            class comms {};
        };

        class Utils {
            file = "\EP_LIB\functions\utils";
            class collectMarkers {};
            class collectUnits {};
            class collectVariables {};
            class getBuildingPositions {};
            class isFacingWall {};
        };
    };
};

class CfgFactionClasses {
    #include "factions.hpp"
};

class RscTitles {
    #include "rsc.hpp"
};

class CfgSounds {
    sounds[] = {epbeep, typeSound, morseCode, epclick, epin1, epin1b, epin1c, epin2, epin3, epin4, epout1, epout2, epout3, noise1_1, noise5_1, noise5_2, noise5_3};
    
    class epbeep {
        name = "epbeep";
        sound[] = {"\EP_LIB\sounds\beep.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class typeSound {
        name = "typeSound";
        sound[] = {"\EP_LIB\sounds\typeSound.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class morseCode {
        name = "morseCode";
        sound[] = {"\EP_LIB\sounds\morseCode.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epclick {
        name = "epclick";
        sound[] = {"\EP_LIB\sounds\click.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epin1 {
        name = "epin1";
        sound[] = {"\EP_LIB\sounds\in1.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epin1b {
        name = "epin1b";
        sound[] = {"\EP_LIB\sounds\in1b.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epin1c {
        name = "epin1c";
        sound[] = {"\EP_LIB\sounds\in1c.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epin2	{
        name = "epin2";
        sound[] = {"\EP_LIB\sounds\in2.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epin3	{
        name = "epin3";
        sound[] = {"\EP_LIB\sounds\in3.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epin4	{
        name = "epin4";
        sound[] = {"\EP_LIB\sounds\in4.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epout1	{
        name = "epout1";
        sound[] = {"\EP_LIB\sounds\out1.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epout2	{
        name = "epout2";
        sound[] = {"\EP_LIB\sounds\out2.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class epout3	{
        name = "epout3";
        sound[] = {"\EP_LIB\sounds\out3.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class noise1_1 {
        name = "mynoise4";
        sound[] = {"\EP_LIB\sounds\noise1_1.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class noise5_1 {
        name = "noise5_1";
        sound[] = {"\EP_LIB\sounds\noise5_1.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class noise5_2 {
        name = "mynoise2";
        sound[] = {"\EP_LIB\sounds\noise5_2.ogg", db+10, 1.0};
        titles[] = {0,""};
    };

    class noise5_3 {
        name = "mynoise3";
        sound[] = {"\EP_LIB\sounds\noise5_3.ogg", db+10, 1.0};
        titles[] = {0,""};
    };
};
