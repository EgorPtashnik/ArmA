#define DEBUG

_objects = [
	bis_car_1,
	bis_car_2,
	bis_car_3,
	bis_car_4,
	bis_car_IDAP,
	bis_block_1,
	BIS_barricadeBorder_1,
	BIS_barricadeBorder_2,
	BIS_barricadeBorder_3
];

{
	if (_x iskindof "EmptyDetector") then {
		_triggerArea = triggerarea _x;
		_x setvariable ["BIS_area",[[0,0,0],[_triggerArea select 0,_triggerArea select 1],[]]];
	} else {
		_bbox1 = _x selectionPosition "BBox_1_1_pos";
		_bbox2 = _x selectionPosition "BBox_1_2_pos";
		if (_bbox1 distance [0,0,0] == 0) then {
			_bbox = boundingboxreal _x;
			_bbox1 = _bbox select 0;
			_bbox2 = _bbox select 1;
		};
		_bboxSizeReal = _bbox2 vectordiff _bbox1;
		_bboxSize = (_bboxSizeReal apply {abs _x}) vectormultiply 0.55;
		_bboxCenter = _bbox1 vectoradd (_bboxSizeReal vectormultiply 0.5);

		_bboxSizeX = (_bboxSize select 0) / 1;
		_bboxSizeY = (_bboxSize select 1) / 1;
		_points = [];
		{
			_points append [_bboxCenter vectoradd _x];
		} foreach [
			[-_bboxSizeX,	+_bboxSizeY,	0],
			[0,		+_bboxSizeY,	0],
			[+_bboxSizeX,	+_bboxSizeY,	0],
			[-_bboxSizeX,	-_bboxSizeY,	0],
			[0,		-_bboxSizeY,	0],
			[+_bboxSizeX,	-_bboxSizeY,	0]
		];
		_x setvariable ["BIS_area",[_bboxCenter,_bboxSize,_points]];
		_x setvariable ["BIS_intersect",[]];
	};
} foreach _objects;

{deletemarker _x} foreach allMapMarkers;
{
	_obj = _x;
	_area = _obj getvariable "BIS_area";
	_pos = _obj modeltoworld (_area select 0);
	_size = _area select 1;
	_points = _area select 2;
	_intersect = [];
	{
		_point = _obj modeltoworld _x;
		_isIntersect = false;
		{
			_xarea = _x getvariable "BIS_area";
			_xpos = _obj modeltoworld (_xarea select 0);
			_xsize = _xarea select 1;
			_xdir = if (_x iskindof "EmptyDetector") then {triggerarea _x select 2} else {direction _x};
			_isIntersect = _isIntersect || _point inarea [position _x,_xsize select 0,_xsize select 1,_xdir,true];

			if (_point inarea [position _x,_xsize select 0,_xsize select 1,_xdir,true]) then {

				_intersect = _obj getvariable ["BIS_intersect",[]];
				_intersect pushbackunique _x;
				_obj setvariable ["BIS_intersect",_intersect];

				_xIntersect = _x getvariable ["BIS_intersect",[]];
				_xIntersect pushbackunique _obj;
				_x setvariable ["BIS_intersect",_xIntersect];
			};
		} foreach (_objects - [_obj]);

		#ifdef DEBUG
			_marker = createmarker [str _point,_point];
			_marker setmarkertype "mil_dot";
			_marker setmarkercolor "colorred";
			_marker setmarkersize [0.5,0.5];
			if (_isIntersect) then {_marker setmarkercolor "colorgreen";};
		#endif
	} foreach _points;

	#ifdef DEBUG
		_dir = if (_obj iskindof "EmptyDetector") then {triggerarea _obj select 2} else {direction _obj};
		_marker = createmarker [str _obj,_pos];
		_marker setmarkershape "rectangle";
		_marker setmarkerbrush "solid";
		_marker setmarkercolor "colorblack";
		_marker setmarkerdir _dir;
		_marker setmarkersize [_size select 0,_size select 1];
	#endif
} foreach _objects;


_fnc_getBarricadeConnection = {
	private _barricadeObjects = _this getvariable ["BIS_intersect",[]];
	{
		_allBarricadeObjects pushbackunique _x;
		_x call _fnc_getBarricadeConnection;
	} foreach (_barricadeObjects - _allBarricadeObjects);
};

_allBarricadeObjects = [];
BIS_barricadeBorder_1 call _fnc_getBarricadeConnection;
xxx = _allBarricadeObjects;