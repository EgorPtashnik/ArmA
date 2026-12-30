private ["_handle"];

sleep (10 + (random 20));

while {!BIS_exit && !BIS_startedOutro && (BIS_startedSim == -1) && !BIS_respawning && (((count BIS_ambientPool) > 0) || ((count BIS_hintPool) > 0))} do 
{
	//TODO: some fitting animations?
	
	if ((random 1) > 0.5) then 
	{
		if ((count BIS_ambientPool) > 0) then 
		{
			private _conversation = selectRandom BIS_ambientPool;
			
			//Due to shared actors we need to select the correct speakers
			switch (_conversation) do 
			{
				case "hub_ambient1": {BIS_attendee = BIS_attendee2;};
				case "hub_ambient2": {BIS_attendee = BIS_attendee3;};
				case "hub_ambient3": {BIS_attendee = BIS_attendee2;};
				case "hub_ambient4": {BIS_recruit = BIS_recruit1;};
				case "hub_ambient5": {BIS_recruit = BIS_recruit2;};
				case "hub_ambient6": {BIS_recruit = BIS_recruit3;};
			};
			
			_handle = [_conversation, "showcase_lawsofwar", nil, "DIRECT"] spawn BIS_fnc_kbTell;
			BIS_ambientPool = BIS_ambientPool - [_conversation];
			waitUntil {scriptDone _handle};
		};
	} 
	else 
	{
		if ((count BIS_hintPool) > 0) then 
		{
			private _hint = selectRandom BIS_hintPool;
			if (_hint == 9) then {BIS_ambientExit = true;};
			_handle = ["hub_hints", "showcase_lawsofwar", ["showcase_lawsofwar_013_hub_hints_INSTRUCTOR_" + (str _hint), true], "DIRECT"] spawn BIS_fnc_kbTell;
			BIS_hintPool = BIS_hintPool - [_hint];
			waitUntil {scriptDone _handle};
		};
	};
	
	sleep (10 + (random 20));
};

true