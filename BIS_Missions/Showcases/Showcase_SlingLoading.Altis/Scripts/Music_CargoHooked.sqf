// Random music track after the cargo is hooked

_musicPool = 
  [
    "LeadTrack02_F",
    "LeadTrack02_F_EPA",
    "AmbientTrack03_F",
    "BackgroundTrack02_F_EPC",
    "BackgroundTrack01_F",
    "BackgroundTrack04_F_EPC",
    "LeadTrack01_F_EPA",
    "LeadTrack01_F_EPB"
  ];

_music = _musicPool call BIS_fnc_selectRandom;

5 fadeMusic 0;

sleep 6;

playMusic _music;

2.5 fadeMusic 0.50;
