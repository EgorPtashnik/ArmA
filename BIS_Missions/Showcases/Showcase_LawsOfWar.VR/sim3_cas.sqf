BIS_sim3_supportProviders pushBack _this; 

private _type = typeOf _this;
BIS_sim3_supportTypes pushBackUnique _type;

//Remove pylon weapons other-than-cluster
switch _type do 
{
	case "I_Plane_Fighter_03_Cluster_F": 
	{
		_this setPylonLoadOut [1, ""];
		_this setPylonLoadOut [2, ""];
		_this setPylonLoadOut [6, ""];
		_this setPylonLoadOut [7, ""];
	};
	case "I_Plane_Fighter_04_Cluster_F": 
	{
		_this setPylonLoadOut [1, ""];
		_this setPylonLoadOut [2, ""];
		_this setPylonLoadOut [3, ""];
		_this setPylonLoadOut [4, ""];
	};
	default {};
};

//We only want to react to actually released cluster munitions
if (_type in ["I_Plane_Fighter_03_Cluster_F", "I_Plane_Fighter_04_Cluster_F"]) then 
{
	_this addEventHandler ["Fired", {if ((_this select 1) == "BombCluster_03_F") then {BIS_sim3_usedCluster = true;}}];
};

true