_sleepInterval = [45, 60, 120]; 
_sound = [ 
 
 "Ambient_Positional_Human_01", 
 "Ambient_Positional_Human_02", 
 "Ambient_Positional_Human_03", 
 "Ambient_Positional_Human_04",
 "Ambient_Positional_Human_05", 
 // "Ambient_Positional_Human_06", 
 "Ambient_Positional_Human_07", 
 // "Ambient_Positional_Human_08",
 "Ambient_Positional_Human_09", 
 // "Ambient_Positional_Human_10", 
 "Ambient_Positional_Human_11", 
 "Ambient_Positional_Human_12",
 // "Ambient_Positional_Human_13", 
 "Ambient_Positional_Human_14"
 
];

sleep selectRandom _sleepInterval; 

playSound selectRandom _sound; 
 
_voices = [] execVM "scripts\ambientSounds\voices.sqf";