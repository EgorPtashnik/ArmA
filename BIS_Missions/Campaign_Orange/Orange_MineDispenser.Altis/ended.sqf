//--- Save positions of mine dispenser mines
BIS_minesMineDispenser = (allmines select {typeof _x == "APERSMineDispenser_Mine_Ammo" && {(getposatl _x select 2) < 1 && {position _x inpolygon BIS_churchPolygon}}}) apply {getposatl _x};
savevar "BIS_minesMineDispenser";

//--- Save dead bodies
BIS_deadMineDispenser = ((bis_enemies + [bis_boss]) select {!alive _x && {vehicle _x == _x && {position _x inpolygon BIS_churchPolygon}}}) apply {[typeof _x,position _x,direction _x]};
savevar "BIS_deadMineDispenser";