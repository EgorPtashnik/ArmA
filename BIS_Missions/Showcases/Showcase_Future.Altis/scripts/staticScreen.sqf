// Static Effect

if ((_this select 0) distance (_this select 1) < 30) then {

	(_this select 1) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_01_co.paa"];
	(_this select 2) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_04_co.paa"];
	(_this select 2) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_01_co.paa"];
	(_this select 3) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_02_co.paa"];

	sleep 0.015;
	
	(_this select 1) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_02_co.paa"];
	(_this select 2) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_03_co.paa"];
	(_this select 2) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_02_co.paa"];
	(_this select 3) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_03_co.paa"];
		
	sleep 0.015;

	(_this select 1) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_03_co.paa"];
	(_this select 2) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_02_co.paa"];
	(_this select 2) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_03_co.paa"];
	(_this select 3) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_04_co.paa"];
	
	sleep 0.015;
	
	(_this select 1) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_04_co.paa"];
	(_this select 2) setObjectTexture [0, "a3\Missions_F_AoW\Data\Img\showcase_future_static_01_co.paa"];
	(_this select 2) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_04_co.paa"];
	(_this select 3) setObjectTexture [1, "a3\Missions_F_AoW\Data\Img\showcase_future_static_01_co.paa"];
	
	sleep 0.015;
		
};

if (BIS_static) then {

	[player, BIS_screen1, BIS_screen2, BIS_screen3] execVM "scripts\staticScreen.sqf";
	
};