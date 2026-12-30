// Variables

BIS_markerReveal = true;

// Show Icons

{

	sleep 2;
		
	_x setMarkerAlpha 1
	
} forEach [

	"BIS_mrkinvestigationZoneSymbol", 
	"BIS_mrkinvestigationZoneSymbol"

];

// Show Icon #1 on Map

_markerSymbolReveal1 = [] spawn {

	waitUntil {
	
		sleep 2;
		
		markerAlpha "BIS_mrk_investigationZone2" > 0.5
		
		OR
		
		BIS_investigate
	
	};
	
	if (markerAlpha "BIS_mrk_investigationZone2" > 0.5) then {
	
		"BIS_mrk_reveal1" setMarkerAlpha 1;
		
	};
	
};

// Show Icon #2 on Map

_markerSymbolReveal2 = [] spawn {

	waitUntil {
	
		sleep 2;
	
		markerAlpha "BIS_mrk_investigationZone3" > 0.5
		
		OR
		
		BIS_investigate
	
	};
	
	if (markerAlpha "BIS_mrk_investigationZone3" > 0.5) then {
	
		"BIS_mrk_reveal2" setMarkerAlpha 1;
		
	};
	
};

// Show Icon #3 on Map

_markerSymbolReveal3 = [] spawn {

	waitUntil {
	
		sleep 2;
	
		markerAlpha "BIS_mrk_investigationZone4" > 0.5
		
		OR
		
		BIS_investigate
	
	};
	
	if (markerAlpha "BIS_mrk_investigationZone4" > 0.5) then {
	
		"BIS_mrk_reveal3" setMarkerAlpha 1;
		
	};
	
};

// Show Icon #4 on Map

_markerSymbolReveal4 = [] spawn {

	waitUntil {
	
		sleep 2;
	
		markerAlpha "BIS_mrk_investigationZone5" > 0.5
		
		OR
		
		BIS_investigate
	
	};
	
	if (markerAlpha "BIS_mrk_investigationZone5" > 0.5) then {
	
		"BIS_mrk_reveal4" setMarkerAlpha 1;
		
	};
	
};

// Show Icon #5 on Map

_markerSymbolReveal5 = [] spawn {

	waitUntil {
	
		sleep 2;
	
		markerAlpha "BIS_mrk_investigationZone6" > 0.5
		
		OR
		
		BIS_investigate
	
	};
	
	if (markerAlpha "BIS_mrk_investigationZone6" > 0.5) then {
	
		"BIS_mrk_reveal5" setMarkerAlpha 1;
		
	};
	
};