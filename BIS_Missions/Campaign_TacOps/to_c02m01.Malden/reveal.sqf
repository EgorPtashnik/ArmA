bis_mortarOnTruck = (getmissionlayerentities "BIS_mortarLayer" select 0);


noob = addmissioneventhandler
[
	"EachFrame",
	{
		if (inputAction "RevealTarget" > 0) then
		{
			intersects = lineintersectssurfaces [
					agltoasl positionCameraToWorld [0,0,0],
					agltoasl positionCameraToWorld [0,0,1000],
					player
			];
			if (count intersects == 0) exitwith {};
			object = intersects select 0 select 3;

			switch true do
			{
				case (object in bis_mortarOnTruck):				{player reveal [BIS_CSAT_Mortar01, 4];};

			}
		} else {};
	}
];