//--- Save positions of mines
BIS_minesLeaflets = (BIS_minesPlaced select {!isonroad _x}) apply {getposatl _x};
savevar "BIS_minesLeaflets";

//--- Save barricade
if (bis_barricadeReady) then {
	bis_barricade = (bis_barricadeObjectsLocal select {_x iskindof "Car"}) apply {[typeof _x,getposworld _x,[vectordir _x,vectorup _x],_x call bis_fnc_getVehicleCustomization]};
	savevar "bis_barricade";
};