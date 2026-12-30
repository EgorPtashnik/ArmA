// Variables

private _pos1 = BIS_ugvKIA1;
private _pos2 = BIS_ugvKIA6;
private _pos3 = BIS_ugvKIA10;
private _pos4 = BIS_ugvKIA9;
private _pos5 = BIS_ugvKIA5;
private _pos6 = BIS_ugv;

BIN_dialogueResponse = false;

// Map Markers

_handleMarkers = [] execVM "scripts\markers\markerRevealSymbol.sqf";

// Move Specialist

BIS_specialist forceWalk true;
BIS_specialist setBehaviour "CARELESS";
BIS_specialist move position BIS_specialistMovepoint2;

// Hold Action SFX

BIS_holdActionSFX = (getArray (configFile >> "CfgSounds" >> "Orange_Action_Wheel" >> "sound")) param [0, ""]; 
BIS_holdActionSFX = BIS_holdActionSFX + ".wss";
BIS_holdActionProgress =  
 
{ 
 
	private _progressTick = _this select 4; 
  
	if ((_progressTick % 2) == 0) exitwith {};  
  
	private _coef = _progressTick / 24; 
  
	playSound3D [BIS_holdActionSFX, player, false, getPosASL player, 1, 0.9 + 0.2 * _coef]; 
 
};

// TO LOCALIZE

// Assign Hold Action (Dead Officer)

[

	_pos1, 
	localize "STR_A3_Showcase_Future_HoldAction_Inspect", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"((player distance BIS_ugvKIA1 < 5) && !([player] call BIS_fnc_KBIsSpeaking)&& ([position player, getDir player, 90, position BIS_ugvKIA1] call BIS_fnc_inAngleSector))", 
	"((player distance BIS_ugvKIA1 < 5) && !([player] call BIS_fnc_KBIsSpeaking)&& ([position player, getDir player, 90, position BIS_ugvKIA1] call BIS_fnc_inAngleSector))", 
	{}, 
	BIS_holdActionProgress, 
	{
	
		["eve_dead_officer", "showcase_future"] call BIS_fnc_KBTell;
		
		if (BIS_pos2Checked && BIS_pos3Checked && BIS_pos4Checked) then {
		
			["ta_investigation_done", "showcase_future", nil, "SIDE", nil, nil, 1, false] spawn BIS_fnc_kbTell;
			
			_completeTask = [] spawn {
			
				// Short Pause
			
				sleep 2; 
			
				BIS_pos1Checked = true;
				
			};
		
		} else {
		
			BIS_pos1Checked = true;
		
			if !(BIN_dialogueResponse) then {
			
				BIN_dialogueResponse = true;
				
				["eve_response_a", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
				
			} else {
			
				["eve_response_b", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
			
			};
		
		};
	
	}, 
	{}, 
	[], 
	1, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;

// Assign Hold Action (Dead Guerrilla)

[

	_pos2, 
	localize "STR_A3_Showcase_Future_HoldAction_Inspect",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"((player distance BIS_ugvKIA6 < 5) && !([player] call BIS_fnc_KBIsSpeaking)&& ([position player, getDir player, 90, position BIS_ugvKIA6] call BIS_fnc_inAngleSector))", 
	"((player distance BIS_ugvKIA6 < 5) && !([player] call BIS_fnc_KBIsSpeaking)&& ([position player, getDir player, 90, position BIS_ugvKIA6] call BIS_fnc_inAngleSector))", 
	{}, 
	BIS_holdActionProgress, 
	{
		
		["eve_dead_guerrilla", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
		
		if (BIS_pos1Checked && BIS_pos3Checked && BIS_pos4Checked) then {
		
			["ta_investigation_done", "showcase_future", nil, "SIDE", nil, nil, 1, false] spawn BIS_fnc_kbTell;
			
			_completeTask = [] spawn {
			
				// Short Pause
			
				sleep 2; 
			
				BIS_pos2Checked = true;
				
			};
		
		} else {
		
			if !(BIN_dialogueResponse) then {
			
				BIN_dialogueResponse = true;
				
				["eve_response_a", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
				
			} else {
			
				["eve_response_b", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
			
			};
			
			BIS_pos2Checked = true;
		
		};
	
	}, 
	{}, 
	[], 
	1, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;

// Assign Hold Action (Dead Civilian #1)

[

	_pos3, 
	localize "STR_A3_Showcase_Future_HoldAction_Inspect", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"((player distance BIS_ugvKIA10 < 5) && !([player] call BIS_fnc_KBIsSpeaking) && ([position player, getDir player, 90, position BIS_ugvKIA10] call BIS_fnc_inAngleSector))", 
	"((player distance BIS_ugvKIA10 < 5) && !([player] call BIS_fnc_KBIsSpeaking) && ([position player, getDir player, 90, position BIS_ugvKIA10] call BIS_fnc_inAngleSector))", 
	{}, 
	BIS_holdActionProgress, 
	{
	
		[BIS_ugvKIA9, 0 ] call BIS_fnc_holdActionRemove;
		
		if (BIS_pos1Checked && BIS_pos2Checked && BIS_pos4Checked) then {
		
			["eve_dead_civilians", "showcase_future", ["showcase_future_032_eve_dead_civilians_player_0", "showcase_future_032_eve_dead_civilians_squadleader_0"], "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
		
			["ta_investigation_done", "showcase_future", nil, "SIDE", nil, nil, 1, false] spawn BIS_fnc_kbTell;
			
			_completeTask = [] spawn {
			
				// Short Pause
			
				sleep 2; 
			
				BIS_pos3Checked = true;
				
			};
		
		} else {
		
			["eve_dead_civilians", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
			
			BIS_pos3Checked = true;
		
		};
		
	}, 
	{}, 
	[], 
	1, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;

// Assign Hold Action (Dead Civilian #2)

[

	_pos4, 
	localize "STR_A3_Showcase_Future_HoldAction_Inspect",  
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"((player distance BIS_ugvKIA9 < 5) && !([player] call BIS_fnc_KBIsSpeaking) && ([position player, getDir player, 90, position BIS_ugvKIA9] call BIS_fnc_inAngleSector))", 
	"((player distance BIS_ugvKIA9 < 5) && !([player] call BIS_fnc_KBIsSpeaking) && ([position player, getDir player, 90, position BIS_ugvKIA9] call BIS_fnc_inAngleSector))", 
	{}, 
	BIS_holdActionProgress, 
	{
	
		[BIS_ugvKIA10, 0 ] call BIS_fnc_holdActionRemove;
		
		if (BIS_pos1Checked && BIS_pos2Checked && BIS_pos4Checked) then {
		
			["eve_dead_civilians", "showcase_future", ["showcase_future_032_eve_dead_civilians_player_0", "showcase_future_032_eve_dead_civilians_squadleader_0"], "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
		
			["ta_investigation_done", "showcase_future", nil, "SIDE", nil, nil, 1, false] spawn BIS_fnc_kbTell;
			
			_completeTask = [] spawn {
			
				// Short Pause
			
				sleep 2; 
			
				BIS_pos3Checked = true;
				
			};
		
		} else {
		
			["eve_dead_civilians", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
			
			BIS_pos3Checked = true;
			
		};
	
	}, 
	{}, 
	[], 
	1, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;

// Assign Hold Action (Dead Operator)

[

	_pos5, 
	localize "STR_A3_Showcase_Future_HoldAction_Inspect", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"((player distance BIS_ugvKIA5 < 5) && !([player] call BIS_fnc_KBIsSpeaking) && (getPosATL player select 2 > 2.5) && ([position player, getDir player, 90, position BIS_ugvKIA5] call BIS_fnc_inAngleSector))", 
	"((player distance BIS_ugvKIA5 < 5) && !([player] call BIS_fnc_KBIsSpeaking) && (getPosATL player select 2 > 2.5) && ([position player, getDir player, 90, position BIS_ugvKIA5] call BIS_fnc_inAngleSector))", 
	{}, 
	BIS_holdActionProgress, 
	{
	
		["eve_dead_operator", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
		
		if (BIS_pos1Checked && BIS_pos2Checked && BIS_pos3Checked) then {
		
			["ta_investigation_done", "showcase_future", nil, "SIDE", nil, nil, 1, false] spawn BIS_fnc_kbTell;
			
			_completeTask = [] spawn {
			
				// Short Pause
			
				sleep 2; 
			
				BIS_pos4Checked = true;
				
			};
		
		} else {		
		
			if !(BIN_dialogueResponse) then {
			
				BIN_dialogueResponse = true;
				
				["eve_response_a", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
				
			} else {
			
				["eve_response_b", "showcase_future", nil, "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
			
			};
			
			BIS_pos4Checked = true;
			
		};
	
	}, 
	{}, 
	[], 
	1, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;

// Assign Optional Hold Action (UGV)

[

	_pos6, 
	localize "STR_A3_Showcase_Future_HoldAction_Inspect",  
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"((player distance BIS_ugv < 8) && !([player] call BIS_fnc_KBIsSpeaking) && ([position player, getDir player, 90, position BIS_inspectPos1] call BIS_fnc_inAngleSector))", 
	"((player distance BIS_ugv < 8) && !([player] call BIS_fnc_KBIsSpeaking) && ([position player, getDir player, 90, position BIS_inspectPos1] call BIS_fnc_inAngleSector))",
	{}, 
	BIS_holdActionProgress, 
	{
	
		["eve_ai_sentience", "showcase_future", ["showcase_future_034_eve_ai_sentience_PLAYER_0", "showcase_future_034_eve_ai_sentience_SQUADLEADER_0"], "SIDE", nil, nil, 1, false] call BIS_fnc_kbTell;
	
	}, 
	{}, 
	[], 
	1, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;

// Spawn Radio Chatter

_radioChatter = [BIS_radioChatter] spawn {

	sleep (10 + (random 15));
	
	// Wait Until Player is Close to Officer
	
	waitUntil {
	
		player distance BIS_radioChatter < 15 
		
	}; 
	
	// Play Radio SFX
	
	playSound3D ["A3\Dubbing_Radio_F\sfx\in2a.ogg", BIS_radioChatter, false, BIS_radioChatter, 0.5];
	
	sleep 0.25;
	
	// Play Dialogue
	
	playSound3d ["a3\dubbing_f_tank\ta_tanks_m02\023_eve_support_tank_destroyed\ta_tanks_m02_023_eve_support_tank_destroyed_ARHQ_0.ogg", BIS_radioChatter, false, BIS_radioChatter, 0.5];
	
	sleep 2.65;
	
	// Play Radio SFX
	
	playSound3D ["A3\Dubbing_Radio_F\sfx\out2a.ogg", BIS_radioChatter, false, BIS_radioChatter, 0.5];
	
	// Pause
	
	sleep 6;
	
	// Wait Until Player is Close to Officer
	
	waitUntil {
	
		player distance BIS_radioChatter < 6
		
	}; 
	
	// Play Radio SFX
	
	playSound3D ["A3\Dubbing_Radio_F\sfx\in2b.ogg", BIS_radioChatter, false, BIS_radioChatter, 0.5];
	
	sleep 0.25;
	
	// Play Dialogue
	
	playSound3d ["a3\dubbing_f_tank\ta_tanks_m02\023_eve_support_tank_destroyed\ta_tanks_m02_023_eve_support_tank_destroyed_ARHQ_1.ogg", BIS_radioChatter, false, BIS_radioChatter, 0.5];
	
	sleep 2.65;
	
	// Play Radio SFX
	
	playSound3D ["A3\Dubbing_Radio_F\sfx\out2b.ogg", BIS_radioChatter, false, BIS_radioChatter, 0.5];
	
};

 
waitUntil {

	BIS_pos1Checked && BIS_pos2Checked && BIS_pos3Checked && BIS_pos4Checked

};

// Remove Optional Talking Point

deleteVehicle BIS_inspectPos1;

// Release Specialist from Forced Walking

BIS_specialist forceWalk false;

BIS_investigate = true;

// Reveal Bravo Team Composition

_bravo = [] execVM "scripts\bravoTeam.sqf";