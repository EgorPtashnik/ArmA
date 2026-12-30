// Variables

private _site = BIS_explosionPos;
private _explosives = "IEDLandBig_Remote_Ammo";

private _intensity = 150;
private _rgbAmbient = [3.5,1.2,0.35];
private _rgbColour = [3.5,1.2,1];
private _attenuation = [0,40,10,3,5,55];

private _fade = BIS_timelineExplosion;

private _firePos1 = BIS_flamesPos1;
private _firePos2 = BIS_flamesPos2;
private _firePos3 = BIS_flamesPos3;

private _fuelBarrel = BIS_fuelBarrel;

// Create Effects

private _fireType1 = "MediumDestructionFire"; 
private _fuelFire1 = "#particlesource" createVehicleLocal [0,0,0];
_fuelFire1 setParticleClass _fireType1;

private _fireType2 = "BigDestructionFire"; 
private _fuelFire2 = "#particlesource" createVehicleLocal [0,0,0];
_fuelFire2 setParticleClass _fireType2;

private _smokeType1 = "SmallDestructionSmoke"; 
private _fuelSmoke1 = "#particlesource" createVehicleLocal [0,0,0];
_fuelSmoke1 setParticleClass _SmokeType1;

// Attach Effects

_fuelFire1 attachTo [_firePos1, [0,0,0]];

{

	_x attachTo [_firePos2, [0,0,0]];

} forEach [_fuelFire2, _fuelSmoke1];

// Fire Movement

[BIS_timelineFire] call BIS_fnc_timeline_play;

[BIS_timelineBigFire] call BIS_fnc_timeline_play;

// Fire SFX

private _flameSFX = createSoundSource ["Sound_Fire", position _fuelBarrel, [], 0]; 

// Delay

sleep 20;

// Increased Smoke

private _smokeType2 = "MediumDestructionSmoke"; 
private _fuelSmoke2 = "#particlesource" createVehicleLocal [0,0,0];
_fuelSmoke2 setParticleClass _smokeType2;

_fuelSmoke2 attachTo [_firePos2, [0,0,0]];

// Short Pause Before Explosion

sleep 5;

if ((alive BIS_ugv) OR (player distance BIS_ugv > 40)) then {

	// Camera Shake

	if (

		player distance _fuelBarrel < 60

	) then {

		addCamShake [0.5, 2.5, 100];

	};

	// Create Controlled Explosion

	private _explosion = _explosives createVehicle [25712.97, 21379.037, 0];  
	_explosion setDamage 1;

	// Create Explosion Glow

	_explosionGlow = "#lightpoint" createVehicle [0,0,0]; 
	_explosionGlow setLightBrightness _intensity; 
	_explosionGlow setLightAmbient _rgbAmbient; 
	_explosionGlow setLightColor _rgbColour; 
	_explosionGlow lightAttachObject [_site,[0,0,3]]; 
	_explosionGlow setLightAttenuation _attenuation; 
	_explosionGlow setLightDayLight true;

	[_fade] call BIS_fnc_timeline_play;

	// Clean Up

	sleep 0.5;

	_crater = nearestObject [_site, "#crater"];
	_crater setPos [0,0,0];

	{ _x hideObject false} forEach ((getMissionLayerEntities "barrels_exploded") select 0);
	{ _x hideObject true} forEach ((getMissionLayerEntities "barrels_unexploded") select 0);

	{
		deleteVehicle _x

	} forEach [

		_fuelFire1, _fuelFire2, _fuelSmoke1, _fuelSmoke2

	];

	private _fireType3 = "BigDestructionFire"; 
	private _fuelFire3 = "#particlesource" createVehicleLocal [0,0,0];
	_fuelFire3 setParticleClass _fireType3;

	private _fuelSmoke3 = "#particlesource" createVehicleLocal [0,0,0];
	_fuelSmoke3 setParticleClass _SmokeType1;

	{

		_x attachTo [_firePos3, [0,0,0]];

	} forEach [_fuelFire3, _fuelSmoke3];

	// Burn Out

	sleep (30 + (random 30));

	{

		deleteVehicle _x;

	} forEach [_fuelFire3, _fuelSmoke3, _flameSFX];

};