//--- Save death pos
bis_hikerPos = position bis_player;
if (bis_hikerpos inpolygon bis_churchpolygon) then {savevar "bis_hikerPos";};