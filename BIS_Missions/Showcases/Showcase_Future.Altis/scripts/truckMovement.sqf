// Enable Movement and Damage

BIS_civilianTruck allowDamage true;
BIS_civilianTruck enableSimulation true;

// No Stopping

driver BIS_civilianTruck setBehaviour "CARELESS";

// Execute Movement

BIS_civilianTruck setDriveOnPath truckMovement01;

_soundHorn = [] spawn {

	waitUntil {

		BIS_civilianTruck distance player < 15

	};
	
	(driver BIS_civilianTruck) forceWeaponFire ["CarHorn","CarHorn"];
	
	sleep 1;
	
	(driver BIS_civilianTruck) forceWeaponFire ["CarHorn","CarHorn"];
	
};

