//--- Save dead bodies
if (isnil "BIS_deadCluster") then {BIS_deadCluster = [];};
{
	if (!alive _x && vehicle _x == _x) then {
		BIS_deadCluster pushback [typeof _x,position _x,direction _x];
	};
} foreach [bis_IDAPWorker];
savevar "BIS_deadCluster";