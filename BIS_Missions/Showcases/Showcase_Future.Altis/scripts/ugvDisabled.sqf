// Variables

_pos1 = BIS_laptopGCS;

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

// Assign Hold Action (Disable UGV)

[

	_pos1, 
	localize "STR_A3_Showcase_Future_HoldAction_Disable", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"((player distance BIS_laptopGCS < 5) && !(BIS_ugvDisabled) && alive BIS_ugv && ([position player, getDir player, 90, position BIS_laptopGCS] call BIS_fnc_inAngleSector))", 
	"((player distance BIS_laptopGCS < 5) && !(BIS_ugvDisabled) && alive BIS_ugv && ([position player, getDir player, 90, position BIS_laptopGCS] call BIS_fnc_inAngleSector))", 
	{}, 
	BIS_holdActionProgress, 
	{
	
		BIS_ugvDisabled = true;
		
		BIS_ugv setCaptive true;
	
		_skipConversationFlow = [] spawn {
		
			if (alive player) then {
			
				["ta_ugv_attack_in", "showcase_future"] call BIS_fnc_KBSkip;
				["ta_ugv_attack_explosives", "showcase_future"] call BIS_fnc_KBSkip;
				["ta_ugv_attack_no_explosives", "showcase_future"] call BIS_fnc_KBSkip;
			
				// Short Pause for Dialogue Queue
			
				["ta_ugv_attack_explosives", "showcase_future"] call BIS_fnc_KBSkip;
				["ta_ugv_attack_no_explosives", "showcase_future"] call BIS_fnc_KBSkip;

				// Short Pause for Dialogue Queue
			
				sleep 1;
			
				["ta_ugv_attack_no_explosives", "showcase_future"] call BIS_fnc_KBSkip;
				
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