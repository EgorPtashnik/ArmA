_sleepInterval = [6, 22, 38]; 
_sound = [ 
 
 "Ambient_Positional_Vehicle_PassBy_01", 
 "Ambient_Positional_Vehicle_PassBy_02", 
 "Ambient_Positional_Vehicle_PassBy_03", 
 "Ambient_Positional_Vehicle_PassBy_04" 
 
];

sleep selectRandom _sleepInterval; 

playSound selectRandom _sound; 
 
_traffic = [] execVM "scripts\ambientSounds\traffic.sqf";