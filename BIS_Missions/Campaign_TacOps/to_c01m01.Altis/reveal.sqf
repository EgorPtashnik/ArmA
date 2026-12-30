bis_objectsNest1 = (getmissionlayerentities "Recon Nest1" select 0);
bis_objectsNest2 = (getmissionlayerentities "Recon Nest2" select 0);
bis_objectsNest3 = (getmissionlayerentities "Recon Nest3" select 0);
bis_objectsAPC3 = (getmissionlayerentities "Recon APC3" select 0);
bis_objectsRescue = (getmissionlayerentities "Recon Rescue" select 0);
bis_objectsMortarA = (getmissionlayerentities "MortarSite_A" select 0);
bis_objectsMortarB = (getmissionlayerentities "MortarSite_B" select 0);
bis_objectsMortarC = (getmissionlayerentities "MortarSite_C" select 0);

noob = addmissioneventhandler
[
	"EachFrame",
	{
		if (inputAction "RevealTarget" > 0) then
		{
			_intersects = lineintersectssurfaces [
					agltoasl positionCameraToWorld [0,0,0],
					agltoasl positionCameraToWorld [0,0,1000],
					player
			];
			if (count _intersects == 0) exitwith {};
			_object = _intersects select 0 select 3;

			switch true do
			{
				case (_object == BIS_APC1):				{APC1_detected = TRUE;};
				case (_object == BIS_APC2):				{APC2_detected = TRUE;};
				case (_object in bis_objectsAPC3):		{APC3_detected = TRUE;};
				case (_object in bis_objectsRescue):	{Captive_detected = TRUE;};
				case (_object in bis_objectsNest1):		{At_detected = TRUE;};
				case (_object in bis_objectsNest2):		{HMG_detected = TRUE;};
				case (_object in bis_objectsNest3):		{GMG_detected = TRUE;};
				case
				(
			      	_object in (bis_objectsMortarA select {_x iskindof "MAN"})
			      	||
			      	_object in (bis_objectsMortarB select {_x iskindof "MAN"})
			      	||
			      	_object in (bis_objectsMortarC select {_x iskindof "MAN"})
				):	{Mortars_detected = TRUE;};
			}
		} else {};
	}
];
