//Added because artillery vehicles turn their engines off and thus they are not visible for the IR sensors - mission is super difficult
//AIII-48949

{
	_x addEventHandler ["Engine",
	{
			params ["_vehicle", "_engineState"];
			if( !_engineState ) then
			{
					_vehicle engineOn true;
					['Engine event: %1, %2', _vehicle, _engineState] call BIS_fnc_logFormat;
			};
	}];
} forEach [BIS_Cheetah,BIS_Scorcher01, BIS_Scorcher02, BIS_Scorcher03, BIS_HEMTT_Ammo_01, BIS_HEMTT_Ammo_02, BIS_HEMTT_Ammo_03];
