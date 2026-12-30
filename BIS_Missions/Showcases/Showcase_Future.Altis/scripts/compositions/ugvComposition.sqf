// Array

_casualties = [

	BIS_ugvKIA1,
	BIS_ugvKIA2,
	BIS_ugvKIA3,
	BIS_ugvKIA4,
	BIS_ugvKIA5,
	BIS_ugvKIA6,
	BIS_ugvKIA7,
	BIS_ugvKIA8,
	BIS_ugvKIA9,
	BIS_ugvKIA10

];

BIS_casualtyAttachment enableSimulation false;

// Casualty Composition

{

	_x #0 disableAI "ALL";
	_x #0 setMimic "DEAD";
	_x #0 enableSimulation false;
	_x #0 allowDamage false;
	_x #0 setHit ["BODY", 0.65];
	_x #0 attachTo [BIS_casualtyAttachment, _x #1];
	_x #0 switchMove _x #2;
	_x #0 setDir _x #3;
	_x #0 setVectorUp _x #4;
	_x #0 hideObject false;

} forEach [

	[BIS_ugvKIA1, [12.75,-4.25,0.075], "Acts_StaticDeath_12", 320, [0,0,1]],
	[BIS_ugvKIA2, [8.75,-4.25,0.075], "Acts_StaticDeath_02", 30, [0,0,1]],
	[BIS_ugvKIA3, [-28.95,-12.9,3.65], "Acts_StaticDeath_13", 342, [0,0,1]],
	[BIS_ugvKIA4, [-30.9,-14.95,0.425], "Acts_StaticDeath_05", 200, [0,-0.055,0.5]],
	[BIS_ugvKIA5, [-26.15,-16.05,3.6425], "Acts_StaticDeath_04", 70, [0,-0.02,1]],
	[BIS_ugvKIA6, [6.5,44.1,0.23], "Acts_StaticDeath_01", 200, [0,0,1]],
	[BIS_ugvKIA7, [-0.4,28.25,0.09], "KIA_passenger_boat_holdright", 210, [0,0,1]],
	[BIS_ugvKIA8, [29.75,7.45,4.3], "Acts_StaticDeath_03", 250, [-0.02,0.02,1]],
	[BIS_ugvKIA9, [-6,-18,-0.205],  "KIA_gunner_static_low01", 280, [-0.05,-0.015,1]],
	[BIS_ugvKIA10, [-6.75,-11.415,-0.1], "KIA_gunner_standup01", 0, [0,0,1]]

];

// Duplicate for Correct Vectors

{

	_x #0 disableAI "ALL";
	_x #0 setMimic "DEAD";
	_x #0 enableSimulation false;
	_x #0 allowDamage false;
	_x #0 setHit ["BODY", 0.65];
	_x #0 attachTo [BIS_casualtyAttachment, _x #1];
	_x #0 switchMove _x #2;
	_x #0 setDir _x #3;
	_x #0 setVectorUp _x #4;
	_x #0 hideObject false;

} forEach [

	[BIS_ugvKIA1, [12.75,-4.25,0.075], "Acts_StaticDeath_12", 320, [0,0,1]],
	[BIS_ugvKIA2, [8.75,-4.25,0.075], "Acts_StaticDeath_02", 30, [0,0,1]],
	[BIS_ugvKIA3, [-28.95,-12.9,3.65], "Acts_StaticDeath_13", 342, [0,0,1]],
	[BIS_ugvKIA4, [-30.9,-14.95,0.425], "Acts_StaticDeath_05", 200, [0,-0.055,0.5]],
	[BIS_ugvKIA5, [-26.15,-16.05,3.6425], "Acts_StaticDeath_04", 70, [0,-0.02,1]],
	[BIS_ugvKIA6, [6.5,44.1,0.23], "Acts_StaticDeath_01", 200, [0,0,1]],
	[BIS_ugvKIA7, [-0.4,28.25,0.09], "KIA_passenger_boat_holdright", 210, [0,0,1]],
	[BIS_ugvKIA8, [29.75,7.45,4.3], "Acts_StaticDeath_03", 250, [-0.02,0.02,1]],
	[BIS_ugvKIA9, [-6,-18,-0.205],  "KIA_gunner_static_low01", 280, [-0.05,-0.015,1]],
	[BIS_ugvKIA10, [-6.75,-11.415,-0.1], "KIA_gunner_standup01", 0, [0,0,1]]

];

sleep 1;

// Detach for Optimization

{

	detach _x
	
} forEach _casualties;

