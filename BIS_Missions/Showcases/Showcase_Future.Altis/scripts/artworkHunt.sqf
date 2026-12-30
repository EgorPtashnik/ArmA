// Track the Player Finding All Hidden Dutch Artworks for Achievement

// Only Award Achievement if Not Yet Unlocked

if ((getStatValue "AoWLostandFound") == 0) then {

	// What has the Player Found so Far?
	
	BIS_Showcase_AoW_artworkHunt = profileNamespace getVariable ["BIS_Showcase_AoW_artworkHunt", [false, false, false, false, false]];

	{
		//If Not Yet Found, Spawn Detection Mechanic
		
		if !(BIS_Showcase_AoW_artworkHunt select _forEachIndex) then {
		
			[_forEachIndex, _x] spawn {
			
				private _index = _this select 0;
				private _artwork = _this select 1;
				
				waitUntil {!(alive _artwork)}; // Trigger
				BIS_Showcase_AoW_artworkHunt set [_index, true];
				profileNamespace setVariable ["BIS_Showcase_AoW_artworkHunt", BIS_Showcase_AoW_artworkHunt];
				saveProfileNamespace;
			};
		};
	} forEach [BIS_flagPos1, BIS_flagPos2, BIS_flagPos3, BIS_flagPos4, BIS_flagPos5];

	waitUntil {({_x} count BIS_Showcase_AoW_artworkHunt) >= (count BIS_Showcase_AoW_artworkHunt)};
	setStatValue ["AoWLostandFound", 1];
};

true