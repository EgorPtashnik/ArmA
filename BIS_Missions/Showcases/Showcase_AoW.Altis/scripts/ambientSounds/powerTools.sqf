_sleepInterval = [40, 80, 130]; 
_sound = [ 
 
 "Ambient_Positional_Tools_01",
 "Ambient_Positional_Tools_02"

]; 
 
sleep selectRandom _sleepInterval; 
 
playSound selectRandom _sound; 

_powerTools = [] execVM "scripts\ambientSounds\powerTools.sqf";
