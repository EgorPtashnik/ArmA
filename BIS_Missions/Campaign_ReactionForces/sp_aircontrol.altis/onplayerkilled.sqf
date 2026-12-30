params ["_oldUnit", "_killer", "_respawn", "_respawnDelay"];

missionNamespace setvariable ["lxrf_RESP",(missionNamespace getvariable ["lxrf_RESP",0])+1,true];
player setVariable ["KIA_pos",getpos _oldUnit];