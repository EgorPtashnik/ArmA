addMissionEventHandler ["Map", {
	params ["_mapIsOpened", "_mapIsForced"];
	
	if ((_this select 0) && player distance BIS_prisonerAttachment < 20) then {
	
		// Map Opened
		
		["eve_prisoners_map_open", "showcase_future", nil, "DIRECT"] spawn BIS_fnc_KBTell;
		
		forceMap true;
		
		sleep 3;
		
		forceMap false;
	
	};
	
	removeMissionEventHandler ["Map", 0];
	
}];

waitUntil{ 

	!isNull findDisplay 12 

}; 
 
findDisplay 12 displayCtrl 51 ctrlAddEventHandler [ "MouseButtonDblClick", {
  
  params[ "_mapCtrl", "_button", "_mouseX", "_mouseY" ]; 
   
  if ( _button isEqualTo 0 ) then {
  
		player setVariable [ "markerPos", _mapCtrl ctrlMapScreenToWorld [ _mouseX, _mouseY ] ]; 
    
		_nul = [] spawn { 
     
			waitUntil{ 
			
				!isNull findDisplay 54 
				
			}; 
     
			_nul = findDisplay 54 displayAddEventHandler [ "Unload", { 
     
			_exitCode = param [ 1 ]; 
			
				_handleMarker = [_exitCode] spawn {
      
					if ( (_this select 0) isEqualTo 1 ) then { 
       
						if ( 
							( player getVariable "markerPos" ) inArea BIS_markerArea
						
						) then { 
						
							// Prisoners Marked
							
							["ta_prisoners_marked", "showcase_future", nil, "DIRECT"] call BIS_fnc_KBTell;
       
							["BIS_tskMarkPos", "SUCCEEDED"] call BIS_fnc_missionTasks;
						
							// Prevent Marker Deletion
						
							BIS_markers = allMapMarkers select {(getMarkerPos _x) inArea BIS_markerArea};
							BIS_lastMarker = BIS_markers select (count BIS_markers - 1);

							{ 
  
								_pos = getMarkerPos _x; 
								_color = getMarkerColor _x; 
								_icon = getMarkerType _x; 
								_text = markerText _x; 
								deleteMarker _x; 
 
								_numLocalMarkers = { _x select [ 0, 6 ] == "_local" }count allMapMarkers; 
								_mrk = createMarkerLocal [ format[ "_local_%1", _numLocalMarkers ], _pos ]; 
								_mrk setMarkerTypeLocal _icon; 
								_mrk setMarkerColorLocal _color; 
								_mrk setMarkerTextLocal _text; 

							} forEach [BIS_lastMarker]; 
      
						} else { 
						
							if !(BIS_wrongPosMarked) then {
							
								BIS_wrongPosMArked = true;
								
								["ex_prisoners_marked_wrong", "showcase_future", nil, "DIRECT"] call BIS_fnc_KBTell;
       
							}
      
						};
					};
				}; 
			}]; 
		};  
	}; 
}]; 


