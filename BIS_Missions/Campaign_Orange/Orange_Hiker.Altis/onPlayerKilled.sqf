//--- Delete narrators
enablesaving [false,false];

//--- Interrupt conversation
true call bis_orange_fnc_kbTell;
setacctime 1;
sleep 3;

//--- Deselect player to avoid showing death screen
//--- Move camera to player to preserve sounds
3 fadesound 0;
_cam = "camera" camcreate (positionCameraToWorld [0,0,0]);
_cam campreparetarget (positionCameraToWorld [0,0,1]);
_cam campreparefov 0.75;
_cam camcommitprepared 0;
_cam cameraeffect ["internal","back"];
showcinemaborder false;
selectNoPlayer;

//--- Opening title
sleep 4;
setviewdistance 1;
0 setfog [1,0,1];
[] call bis_orange_fnc_titleCard;
activateKey format ["BIS_%1.%2_done", missionName, worldName];
endmission "Orange_Hub"; //--- BIS_fnc_endMission doesn't work. ToDo: Investigate why