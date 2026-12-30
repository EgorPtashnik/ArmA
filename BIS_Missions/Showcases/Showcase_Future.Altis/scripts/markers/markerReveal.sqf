// Variables

private ["_currentAlpha", "_step", "_size", "_oldSizeX","_oldSizeY","_newSizeX","_newSizeY","_stepX","_stepY", "_dt"];

_currentAlpha = markerAlpha (_this select 0);	
_step = (1 - _currentAlpha) / 650;
_size = [0.5,0.5];

_oldSizeX = (getMarkerSize (_this select 0) select 0);
_oldSizeY = (getMarkerSize (_this select 0) select 1);
_newSizeX = (_size select 0);
_newSizeY = (_size select 1);

_stepX = ((_newSizeX - _oldSizeX) / 650);
_stepY = ((_newSizeY - _oldSizeY) / 650);

_dt = (30 / 350);	
		
// Fade Marker and Resize if Player in Area

while { 

	_currentAlpha <= (1-_step) && player inArea (_this select 1)
		
} do {

	(_this select 0) setMarkerAlpha ( _currentAlpha + _step );
	_currentAlpha = markerAlpha (_this select 0);
			
	if !((getMarkerSize (_this select 0) select 0) < 5) then {
				
		(_this select 0) setMarkerSize [(getMarkerSize (_this select 0) select 0) + _stepX, (getMarkerSize (_this select 0) select 1) + _stepY];
				
	};
				
	sleep _dt;
	
	if !(player inArea (_this select 1)) exitWith {};
};

