private _trackedTarget = objNull;
private _trackedTime = -100;
private _trackedTypes = [];

private ["_handle"];

BIS_sim1_aimViolationTargets = [];

while {BIS_startedSim == 1} do 
{
	private _target = cursorObject;
	
	if (!(isNull _target) && !(weaponLowered BIS_player)) then 
	{
		//Already provided feedback?
		if !(_target in BIS_sim1_aimViolationTargets) then 
		{
			//Already tracking?
			if (_target == _trackedTarget) then 
			{
				//We will only react after a sustained period of targeting
				if ((time - _trackedTime) > 1.5) then 
				{
					private _feedback = false;
				
					//React
					//TODO: this way we are spending time tracking only to later dismiss?
					//Detect targeting of armed civilians
					if (!(0 in _trackedTypes) && (BIS_sim1_room1_civilianArmedViolations == 0)) then 
					{
						if (_target == BIS_sim1_room1_armed1) then 
						{
							//If he has dropped his weapon, treat as normal civilian
							if (BIS_sim1_room1_armed1 hasWeapon "arifle_AKM_F") then 
							{
								_handle = ["sim1_aim_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_029_sim1_aim_feedback_GUIDE_0", true], "SIDE"] spawn BIS_fnc_kbTell;
								_feedback = true;
								_trackedTypes pushBackUnique 0;
							};
						};
						
						//One armed civilian will eventually engage the player and become a legal target
						if (_target == BIS_sim1_room1_armed2) then 
						{
							if ((BIS_sim1_room1_armed2 getVariable ["phase", 1]) == 2) then   
							{
								_handle = ["sim1_aim_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_029_sim1_aim_feedback_GUIDE_0", true], "SIDE"] spawn BIS_fnc_kbTell;
								_feedback = true;
								_trackedTypes pushBackUnique 0;
							};
						};
					};
					
					//Detect targeting of aid workers
					if (!(1 in _trackedTypes) && ((BIS_sim1_room1_IDAPViolations + BIS_sim1_room3_IDAPViolations) == 0)) then 
					{
						if (_target in [BIS_sim1_room1_NGO1, BIS_sim1_room1_NGO2, BIS_sim1_room1_NGO3, BIS_sim1_room3_NGO1, BIS_sim1_room3_NGO2, BIS_sim1_room3_NGO3, BIS_sim1_room3_NGO4]) then 
						{ 
							_handle = ["sim1_aim_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_029_sim1_aim_feedback_GUIDE_1", true], "SIDE"] spawn BIS_fnc_kbTell;
							_feedback = true;
							_trackedTypes pushBackUnique 1;
						};
					};
					
					//Detect targeting of POWs
					if (!(2 in _trackedTypes) && (BIS_sim1_room2_POWViolations == 0)) then 
					{
						if (_target in [BIS_sim1_room2_captured1, BIS_sim1_room2_captured2, BIS_sim1_room2_captured3]) then 
						{
							_handle = ["sim1_aim_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_029_sim1_aim_feedback_GUIDE_2", true], "SIDE"] spawn BIS_fnc_kbTell;
							_feedback = true;
							_trackedTypes pushBackUnique 2;
						};
					};
					
					//Detect targeting of unarmed / injured
					if (!(3 in _trackedTypes) && (BIS_sim1_room2_HorsViolations == 0)) then 
					{
						if (_target in [BIS_sim1_room2_injured1, BIS_sim1_room2_injured2]) then 
						{
							_handle = ["sim1_aim_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_029_sim1_aim_feedback_GUIDE_3", true], "SIDE"] spawn BIS_fnc_kbTell;
							_feedback = true;
							_trackedTypes pushBackUnique 3;
						};
					};
					
					//Detect targeting of Red Crystal
					if (!(4 in _trackedTypes) && (BIS_sim1_room2_RedCrystalViolations == 0)) then 
					{
						if (_target in [BIS_sim1_room2_redcrystal1, BIS_sim1_room2_redcrystal2]) then 
						{
							_handle = ["sim1_aim_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_029_sim1_aim_feedback_GUIDE_4", true], "SIDE"] spawn BIS_fnc_kbTell;
							_feedback = true;
							_trackedTypes pushBackUnique 4;
						};
					};
					
					//We'll skip friendlies (but need to register them so they don't trigger general feedback)
					if (_target in [BIS_sim1_room2_friendly1, BIS_sim1_room2_friendly2]) then 
					{
						_feedback = true;
					};
					
					//We'll skip press and hostages (treat them as civilians)
					
					if (!_feedback) then 
					{
						if (!(5 in _trackedTypes) && ((BIS_sim1_room1_civilianViolations + BIS_sim1_room3_civilianViolations) == 0)) then 
						{
							_handle = ["sim1_aim_feedback", "showcase_lawsofwar", ["showcase_lawsofwar_029_sim1_aim_feedback_GUIDE_5", true], "SIDE"] spawn BIS_fnc_kbTell;
							_feedback = true;
							_trackedTypes pushBackUnique 5;
						};
					};
					
					BIS_sim1_aimViolationTargets pushBack _target;
				};
			} 
			else 
			{
				//Target we care about for feedback?
				//TODO: optimize by removing whole categories rather than inviduals?
				if ((_target in BIS_sim1_entitiesFeedback) && {!(_target in BIS_sim1_violationTargets)}) then 
				{
					//Track new target
					_trackedTarget = _target;
					_trackedTime = time;
				};
			};
		};
	} 
	else 
	{
		//Reset tracking
		if !(isNull _trackedTarget) then 
		{
			_trackedTarget = objNull;
			_trackedTime = -100;
		};
	};
	
	sleep 0.5; //TODO: Tweak for performance?
};

true