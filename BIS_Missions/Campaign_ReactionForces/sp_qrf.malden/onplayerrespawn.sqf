 titleCut ["","black In",5];
 player allowdamage false;
if (didJIP) then
{
	player spawn fn_wakingup;
	if !(isnil "lxRF_VIPsecured") then {[["AmbientTrack01_RF"],0.6,7] spawn fn_MusicFade};
} ;
sleep 2;
player allowdamage true;