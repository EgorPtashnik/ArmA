// Variables

private _pos1 = BIS_paintingAction;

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

// Assign Hold Action (Van)

[

	_pos1, 
	localize "STR_A3_Showcase_Future_HoldAction_Check",
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa", 
	"(player distance BIS_convoyVan < 5) && (BIS_convoyClear) && [position player, getDir player, 90, position BIS_convoyVan] call BIS_fnc_inAngleSector;", 
	"(player distance BIS_convoyVan < 5) && (BIS_convoyClear)", 
	{
		BIS_convoyVan animateDoor ['Door_3_source',1];
	}, 
	BIS_holdActionProgress, 
	{
	
		BIS_paintingSecured = true;
	
	}, 
	{}, 
	[], 
	1, 
	nil, 
	true, 
	false

] call BIS_fnc_holdActionAdd;
