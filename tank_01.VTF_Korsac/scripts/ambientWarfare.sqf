/* ----------------------------------------------------------------------------
Creates warfare 3D sounds arount the player
---------------------------------------------------------------------------- */
if !(isNil "EP_AmbientWarfareHandle" || {scriptDone EP_AmbientWarfareHandle}) exitWith {};

private _sounds = [
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight1.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight2.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight3.wss",
	"A3\Sounds_F\environment\ambient\battlefield\battlefield_firefight4.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions1.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions2.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions3.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions4.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_explosions5.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_Heli1.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_Heli2.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_Heli3.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_Jet1.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_Jet2.wss",
    "A3\Sounds_F\environment\ambient\battlefield\battlefield_Jet3.wss"
];

private _handle = _sounds spawn {
	private _target = player;
	private _soundObject = player;
	private _volume = 3;
	private _soundPitch = 1;
	private _soundDistance = 0;
	private _minDistance = 350;
	private _midDistance = 500;
	private _maxDistance = 800;
	private _maxSleep = 20;

	private ["_dir", "_dis", "_soundPos", "_sound", "_sleepRandom"];
	while { true } do {
		_dir = round random 360;  
		_dis = round random [_minDistance, _midDistance, _maxDistance]; 
		_soundPos = _target getRelPos [_dis, _dir]; 
		_sound = selectRandom _this; 
		playSound3D [_sound, _soundObject, false, _soundPos, _volume, _soundPitch, _soundDistance]; 
		_sleepRandom = round random _maxSleep; 
		sleep _sleepRandom; 
	};
};

missionNamespace setVariable ["EP_AmbientWarfareHandle", _handle];
 
