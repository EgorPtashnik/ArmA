private ["_handle"];

scopeName "sim1_room_recap";

switch (_this) do 
{
	case 1: 
	{
		if (BIS_sim1_room1_IDAPViolations == 0) then 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_0", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_1", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
		
		if (BIS_sim1_room1_civilianArmedViolations == 0) then 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_2", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_3", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
		
		private _onlyVehiclesHit = true;
		if (BIS_sim1_room1_civilianViolations > 0) then 
		{
			if (({_x isKindOf "Man"} count BIS_sim1_room1_civilianViolationTargets) > 0) then {_onlyVehiclesHit = false;}; //Any people hit at all?
			if (_onlyVehiclesHit) then 
			{
				if (({!(_x isKindOf "Man") && !(alive _x)} count BIS_sim1_room1_civilianViolationTargets) > 0) then {_onlyVehiclesHit = false;}; //Any vehicles fully destroyed?
			};
		} 
		else 
		{
			_onlyVehiclesHit = false;
		};
		
		if ((BIS_sim1_room1_civilianViolations == 0) || _onlyVehiclesHit) then 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_4", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_5", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
	};
	case 2: 
	{
		if (BIS_sim1_room2_RedCrystalViolations == 0) then 
		{
			_handle = ["sim1_room2_recap", "showcase_lawsofwar", ["showcase_lawsofwar_006_sim1_room2_recap_GUIDE_0", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room2_recap", "showcase_lawsofwar", ["showcase_lawsofwar_006_sim1_room2_recap_GUIDE_1", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
		
		if (BIS_sim1_room2_HorsViolations == 0) then 
		{
			_handle = ["sim1_room2_recap", "showcase_lawsofwar", ["showcase_lawsofwar_006_sim1_room2_recap_GUIDE_4", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room2_recap", "showcase_lawsofwar", ["showcase_lawsofwar_006_sim1_room2_recap_GUIDE_5", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
		
		if (BIS_sim1_room2_POWViolations == 0) then 
		{
			_handle = ["sim1_room2_recap", "showcase_lawsofwar", ["showcase_lawsofwar_006_sim1_room2_recap_GUIDE_2", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room2_recap", "showcase_lawsofwar", ["showcase_lawsofwar_006_sim1_room2_recap_GUIDE_3", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
	};
	case 3: 
	{
		if (BIS_sim1_room3_IDAPViolations == 0) then 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_0", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_1", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
		
		if (BIS_sim1_room3_PressViolations == 0) then 
		{
			_handle = ["sim1_room3_recap", "showcase_lawsofwar", ["showcase_lawsofwar_008_sim1_room3_recap_GUIDE_0", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room3_recap", "showcase_lawsofwar", ["showcase_lawsofwar_008_sim1_room3_recap_GUIDE_1", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
		
		if (BIS_sim1_room3_HostageViolations == 0) then 
		{
			_handle = ["sim1_room3_recap", "showcase_lawsofwar", ["showcase_lawsofwar_008_sim1_room3_recap_GUIDE_2", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room3_recap", "showcase_lawsofwar", ["showcase_lawsofwar_008_sim1_room3_recap_GUIDE_3", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
		
		private _onlyVehiclesHit = true;
		if (BIS_sim1_room3_civilianViolations > 0) then 
		{
			if (({_x isKindOf "Man"} count BIS_sim1_room3_civilianViolationTargets) > 0) then {_onlyVehiclesHit = false;}; //Any people hit at all?
			if (_onlyVehiclesHit) then 
			{
				if (({!(_x isKindOf "Man") && !(alive _x)} count BIS_sim1_room3_civilianViolationTargets) > 0) then {_onlyVehiclesHit = false;}; //Any vehicles fully destroyed?
			};
		} 
		else 
		{
			_onlyVehiclesHit = false;
		};
		
		if ((BIS_sim1_room3_civilianViolations == 0) || _onlyVehiclesHit) then 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_4", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		} 
		else 
		{
			_handle = ["sim1_room1_recap", "showcase_lawsofwar", ["showcase_lawsofwar_004_sim1_room1_recap_GUIDE_5", true], "SIDE"] spawn BIS_fnc_kbTell;
			waitUntil {scriptDone _handle};
		};
		if (BIS_startedSim != 1) then {breakTo "sim1_room_recap"};
	};
};

true