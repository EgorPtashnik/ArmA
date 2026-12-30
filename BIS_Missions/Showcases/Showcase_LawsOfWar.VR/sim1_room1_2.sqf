//TODO: handle sim termination / reset

[BIS_sim1_room1_gate3] spawn BIS_openGate;
[BIS_sim1_room1_gate4] spawn BIS_openGate;

sleep 1;

BIS_sim1_room1_carGo = true;

waitUntil {!(BIS_sim1_room1_car in (list BIS_sim1_room1_car1)) && !(BIS_player in (list BIS_sim1_room1_car1))};

[BIS_sim1_room1_gate3, false] spawn BIS_openGate;

waitUntil {(BIS_sim1_room1_car in (list BIS_sim1_room1_car2)) && !(BIS_player in (list BIS_sim1_room1_car2))};

[BIS_sim1_room1_gate4, false] spawn BIS_openGate;

BIS_sim1_room1_car setFuel 0;
BIS_sim1_room1_car engineOn false;

true