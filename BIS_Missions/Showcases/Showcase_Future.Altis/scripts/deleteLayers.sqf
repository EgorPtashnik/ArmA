// Remove All Superfluous Assets and Systems

{

	deleteVehicle _x;

} forEach

(getMissionLayerEntities "Barrels_Exploded" select 0) +
(getMissionLayerEntities "Barrels_Unexploded" select 0) +
(getMissionLayerEntities "LandingZone" select 0) +
(getMissionLayerEntities "Looter_Encounter" select 0) +
(getMissionLayerEntities "Looter_Composition" select 0) +
(getMissionLayerEntities "Chapel" select 0) +
(getMissionLayerEntities "Tank_Wreck" select 0) +
(getMissionLayerEntities "AAF_Prisoners" select 0) +
(getMissionLayerEntities "AAF_Compound" select 0) +
(getMissionLayerEntities "AAF_Base" select 0) +
(getMissionLayerEntities "Church" select 0) +
(getMissionLayerEntities "House_#1" select 0) +
(getMissionLayerEntities "Town_Center" select 0) +
(getMissionLayerEntities "Bravo_Team" select 0)