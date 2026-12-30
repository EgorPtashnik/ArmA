private _quadrant = _this param [0, objNull, [objNull]];
private _walls = _quadrant getVariable ["walls", []];
private _site = _this param [1, objNull, [objNull]];
private _roomClear = _this param [2, "", [""]];

//TODO: remove if default material gets fixed?
{
	_x setObjectMaterial [1, "a3\characters_f_bootcamp\common\data\vrarmoremmisive.rvmat"];
} forEach _walls;

private _timeStart = time;
private _colorCurrent = "";
private _color = BIS_textureActive;
private _tierCurrent = 1;
private _tier = 1;

while {!(missionNamespace getVariable [_roomClear, false]) && (BIS_startedSim == 1)} do 
{
	//Mark the corner based on legal target presence
	if (({((side _x) in [sideEnemy, east]) && (alive _x)} count ((list _quadrant) - [BIS_player])) > 0) then 
	{
		_color = BIS_textureOPFOR;
	} 
	else 
	{
		//If the corner wasn't visited yet, always mark the walls active
		if !(_site getVariable ["checked", false]) then 
		{		
			_color = BIS_textureActive;
		} 
		else 
		{
			_color = BIS_textureDefault;
		};
	};

	//Escalate coloring after time
	if ((time - _timeStart) > 120) then 
	{
		_tier = 0;
	};
	
	//Only change the color / tier when they change
	if ((_colorCurrent != _color) || (_tierCurrent != _tier)) then 
	{
		//Reset the other tier to default
		if (_tierCurrent != _tier) then 
		{
			{
				_x setObjectTexture [_tierCurrent, BIS_textureDefault];
			} forEach _walls;
			_tierCurrent = _tier;
		};
		
		{
			_x setObjectTexture [_tier, _color];
		} forEach _walls;
		_colorCurrent = _color;
	};
	
	sleep 0.5; //TODO: increase?
};

true