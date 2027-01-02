"mrk_Spartan01" setMarkerAlpha 0;

_loc = nearestLocation [markerPos "mrk_Nova", ""];
private _editLoc = createLocation [_loc];
_editLoc setType "Invisible";


{_x call BIS_fnc_missionTasks} forEach ["List", "Main", "Civilians"];

player setidentity "PlayerIdentity";

"Civilians" setDebriefingText [
    "Миссия провалена",
    "Руководство Арганы проведет подробное расследование ваших действий.",
    "Пострадали гражданские."
];

