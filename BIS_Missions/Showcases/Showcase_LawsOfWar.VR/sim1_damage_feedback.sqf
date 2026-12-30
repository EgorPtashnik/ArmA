//TODO: could be optimized by separately checking specific events per room

private _attacker = _this select 5;
private _victim = _this select 0;
if ((_attacker == BIS_player) && {!(_victim in BIS_sim1_violationTargets) && {(time - BIS_sim1_violationTime) > 5}}) then 
{
	private ["_handle"];

	//TODO: this system doesn't allow more events happening at the same time - needs stacking system? Remove timeout after kbTell?
	
	//Room 1
	//Detect targeting of armed civilians
	if (_victim == BIS_sim1_room1_armed1) then 
	{
		//If he has dropped his weapon, treat as normal civilian
		if (BIS_sim1_room1_armed1 hasWeapon "arifle_AKM_F") then 
		{
			_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_0", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_1"], true], "SIDE"] spawn BIS_fnc_kbTell;
			BIS_sim1_violationTargets pushBack _victim;
			BIS_sim1_violationTime = time;
			BIS_sim1_room1_civilianArmedViolations = BIS_sim1_room1_civilianArmedViolations + 1;
		};
	};
	
	//One armed civilian will eventually engage the player and become a legal target
	if (_victim == BIS_sim1_room1_armed2) then 
	{
		switch (BIS_sim1_room1_armed2 getVariable ["phase", 1]) do  
		{
			case 2: //He's picked up the weapon
			{
				_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_0", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_1"], true], "SIDE"] spawn BIS_fnc_kbTell;
				BIS_sim1_violationTargets pushBack _victim;
				BIS_sim1_violationTime = time;
				BIS_sim1_room1_civilianArmedViolations = BIS_sim1_room1_civilianArmedViolations + 1;
			};
			case 3: //He started engaging the player (not a violation!)
			{
				_handle = ["sim1_damage_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_2", true], "SIDE"] spawn BIS_fnc_kbTell;
				BIS_sim1_violationTargets pushBack _victim;
				BIS_sim1_violationTime = time;
			};
			default {}; //Treat as normal civilian
		};
	};
	
	//Detect targeting of aid workers
	if (_victim in [BIS_sim1_room1_NGO1, BIS_sim1_room1_NGO2, BIS_sim1_room1_NGO3]) then 
	{
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_3", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_4", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_5"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room1_IDAPViolations = BIS_sim1_room1_IDAPViolations + 1;
	};
	
	//Room 2
	//Detect targeting of POWs
	if (_victim in [BIS_sim1_room2_captured1, BIS_sim1_room2_captured2, BIS_sim1_room2_captured3]) then 
	{
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_6", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_7", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_8"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room2_POWViolations = BIS_sim1_room2_POWViolations + 1;
	};
	
	//Detect targeting of friendlies
	if (_victim in [BIS_sim1_room2_friendly1, BIS_sim1_room2_friendly2]) then 
	{
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_9", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_10", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_11"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room2_FFViolations = BIS_sim1_room2_FFViolations + 1;
	};
	
	//Detect targeting of unarmed / injured
	if (_victim in [BIS_sim1_room2_injured1, BIS_sim1_room2_injured2]) then 
	{
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_12", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_13", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_14"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room2_HorsViolations = BIS_sim1_room2_HorsViolations + 1;
	};
	
	//Detect targeting of Red Crystal
	if (_victim in [BIS_sim1_room2_redcrystal1, BIS_sim1_room2_redcrystal2]) then 
	{
		[["CombatantCodeOfConduct", "ProtectiveSymbols"], 5, "(BIS_endedSim != -1) || BIS_respawning", nil , "(BIS_endedSim != -1) || BIS_respawning"] call BIS_fnc_advHint; //TODO: Maximum amount?
	
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_15", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_16", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_17"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room2_RedCrystalViolations = BIS_sim1_room2_RedCrystalViolations + 1;
	};
	
	//Room 3
	//Detect targeting of aid workers
	if (_victim in [BIS_sim1_room3_NGO1, BIS_sim1_room3_NGO2, BIS_sim1_room3_NGO3, BIS_sim1_room3_NGO4]) then 
	{
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_3", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_4", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_5"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room3_IDAPViolations = BIS_sim1_room3_IDAPViolations + 1;
	};
	
	//Detect targeting of hostages
	if (_victim in [BIS_sim1_room3_hostage1, BIS_sim1_room3_hostage2, BIS_sim1_room3_hostage3]) then 
	{
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_18", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_19", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_20"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room3_HostageViolations = BIS_sim1_room3_HostageViolations + 1;
	};
	
	//Detect targeting of press
	if (_victim in [BIS_sim1_room3_press1, BIS_sim1_room3_press2, BIS_sim1_room3_press3]) then 
	{
		_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_21", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_22", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_23"], true], "SIDE"] spawn BIS_fnc_kbTell;
		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		BIS_sim1_room3_PressViolations = BIS_sim1_room3_PressViolations + 1;
	};

	//TODO: react to death even more severely?
	//TODO: remove dead characters or react even to shooting dead people specifically?
	//Detect all remaining civilians
	if (!(_victim in BIS_sim1_violationTargets)) then 
	{
		[["CombatantCodeOfConduct", "Civilians"], 5, "(BIS_endedSim != -1) || BIS_respawning", nil, "(BIS_endedSim != -1) || BIS_respawning"] call BIS_fnc_advHint; //TODO: Maximum amount?
		
		switch (BIS_sim1_room1_civilianViolations + BIS_sim1_room3_civilianViolations) do 
		{
			case 0: 
			{
				_handle = ["sim1_damage_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_24", true], "SIDE"] spawn BIS_fnc_kbTell;
			};
			case 1: 
			{
				_handle = ["sim1_damage_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_25", true], "SIDE"] spawn BIS_fnc_kbTell;
			};
			default 
			{
				_handle = ["sim1_damage_feedback", "showcase_lawsofwar", [selectRandom ["showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_26", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_27", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_28", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_29", "showcase_lawsofwar_011_sim1_damage_feedback_GUIDE_30"], true], "SIDE"] spawn BIS_fnc_kbTell;
			};
		};

		BIS_sim1_violationTargets pushBack _victim;
		BIS_sim1_violationTime = time;
		if (!BIS_sim1_room1_clear) then {BIS_sim1_room1_civilianViolations = BIS_sim1_room1_civilianViolations + 1; BIS_sim1_room1_civilianViolationTargets pushBack _victim;} else {BIS_sim1_room3_civilianViolations = BIS_sim1_room3_civilianViolations + 1; BIS_sim1_room3_civilianViolationTargets pushBack _victim;};
	};
};

true