_sleepInterval = [15, 20, 35]; 
_sound = [ 
 
 "Ambient_Positional_Footsteps_01", 
 "Ambient_Positional_Footsteps_02", 
 "Ambient_Positional_Footsteps_03", 
 "Ambient_Positional_Footsteps_04", 
 "Ambient_Positional_Footsteps_05", 
 "Ambient_Positional_Footsteps_06" 
 
];

sleep selectRandom _sleepInterval; 

playSound selectRandom _sound; 
 
_footsteps = [] execVM "scripts\ambientSounds\footsteps.sqf";