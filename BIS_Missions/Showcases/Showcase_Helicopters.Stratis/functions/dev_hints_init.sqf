//advanced hints -----------------------------------------------------------------------------------

missionNamespace setVariable ["Vehicle|VehicGuided", ["Vehicle", "VehicGuided", -1, {vehicle player == Bis_Heli}]];
missionNamespace setVariable ["Vehicle|Countermeasures", ["Vehicle", "Countermeasures", -1, {vehicle player == Bis_Heli}]];
missionNamespace setVariable ["InfantryMovement|Death", ["InfantryMovement", "Death", 1, {!(alive player)}]];

Bis_ContextHints =
[
	"InfantryMovement|Death",
	"Vehicle|VehicGuided",
	"Vehicle|Countermeasures"
];