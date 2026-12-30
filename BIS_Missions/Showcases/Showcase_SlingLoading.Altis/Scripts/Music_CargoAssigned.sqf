// Random music track after the cargo is delivered
// Not used...

_musicPool = 
  [
    "EventTrack02_F_EPA",
    "EventTrack03_F_EPA",
    "EventTrack02_F_EPB",
    "EventTrack02b_F_EPC",
    "EventTrack03_F_EPB"
  ];

_music = _musicPool call BIS_fnc_selectRandom;

5 fadeMusic 0;

sleep 6;

playMusic _music;

2.5 fadeMusic 0.5;
