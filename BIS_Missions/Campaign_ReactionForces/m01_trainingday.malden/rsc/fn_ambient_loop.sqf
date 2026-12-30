/*

   Ambient helicopter flying around, dropping water
   
*/

while { (alive HELI_ENV && alive OBJ_ENV_BUCKET) && lxRF_ambientLoop < 2 } do {
   HELI_ENV setFuel 1;

   _wp = group HELI_ENV addwaypoint [getMarkerPos "m_wp_1", 0]; 
   _wp setWaypointType "MOVE"; 

   _wp = group HELI_ENV addwaypoint [getMarkerPos "m_wp_2", 0]; 
   _wp setWaypointType "MOVE"; 

   _wp = group HELI_ENV addwaypoint [getMarkerPos "m_wp_3", 0]; 
   _wp setWaypointType "MOVE"; 

   if !(alive OBJ_ENV_BUCKET) exitWith {};
   
   sleep 5;
   if (!(alive OBJ_ENV_BUCKET) || lxRF_ambientLoop >= 2) exitWith {};
   waitUntil { sleep 1; UnitReady HELI_ENV; (speed HELI_ENV) <= 10 };

   sleep 2;
   
   if !(alive OBJ_ENV_BUCKET) exitWith {};
   HELI_ENV flyInHeight [8, true];

   sleep 10;

   if !(alive OBJ_ENV_BUCKET) exitWith {};
   HELI_ENV flyInHeight [60, true];
   
   sleep 4;

   _wp = group HELI_ENV addwaypoint [getMarkerPos "m_wp_4", 0]; 
   _wp setWaypointType "MOVE"; 

   lxRF_ambientLoop = lxRF_ambientLoop + 1;
};

// Bucket has been destroyed for some reason. No point to keep flying, so just land.
if (alive OBJ_ENV_BUCKET) then 
{
   _wp = group HELI_ENV addwaypoint [position a_env_bucket, 0]; 
   _wp setWaypointType "UNHOOK"; 
};

waitUntil { !((getSlingLoad HELI_ENV) isKindOf "WaterBucket_Base_RF") };

   OBJ_ENV_BUCKET setFeatureType 0;
   
   while {count waypoints group HELI_ENV > 0} do {deleteWaypoint (waypoints group HELI_ENV select 0)};
   
	HELI_ENV move (getPos OBJ_HELIPAD);
	sleep 3;
   
	while { ((alive HELI_ENV) && !(unitReady HELI_ENV)) } do { sleep 1; };
	if (alive HELI_ENV) then { HELI_ENV land "LAND"; };
//};
