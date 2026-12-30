//MS script for special unit commander role

//detection of knowing about tanks
[] spawn
{
	private _targets = [BIS_BMP2,BIS_T72,BIS_T72turret,BIS_T72_02]; // fill out targets you need to detect
	while {count _targets > 0} do {

		waitUntil {cursorObject in _targets};
		private _target = cursorObject;
		sleep 0.1;// wait before confirming detection
		if (cursorObject == _target) then {
			// here goes your code
			BIS_knowAboutWrecks = true;
			_targets = _targets - [_target];
		};

	};

};

