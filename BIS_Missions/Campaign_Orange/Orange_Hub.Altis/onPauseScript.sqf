if (is3DEN) exitwith {};
with missionnamespace do {
	BIS_minesRevealed = (detectedmines playerside) apply {[getposatl _x select 0,getposatl _x select 1]};

	//--- Save selected variables for this session
	_strID = str BIS_missionID;
	{
		uinamespace setvariable [_x + _strID,missionnamespace getvariable _x];
		savevar _x;
	} foreach [
		"BIS_minesRevealed",
		"BIS_nextMemoryFragment",
		"BIS_memoryFragmentsDone"
	];
};