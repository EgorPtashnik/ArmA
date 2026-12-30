#define ADD_TASK(TASKID,POS,ICON)\
	[\
		[TASKID,"BIS_cluster"],\
		[],\
		TASKID,\
		POS,\
		false,\
		nil,\
		true,\
		nil,\
		ICON,\
		true\
	] call bis_fnc_setTask;

bis_objectsGarrison = [BIS_S10];//(getmissionlayerentities "Recon Garrison" select 0);
bis_objectsTechnical = (getmissionlayerentities "Recon Technical" select 0);
bis_objectsSniper = (getmissionlayerentities "Recon Sniper" select 0);
bis_objectsBarricade = (getmissionlayerentities "Recon Barricade" select 0);
bis_objectsSniper = (getmissionlayerentities "Recon Sniper" select 0);
bis_objectsGunner = (getmissionlayerentities "Recon Gunner" select 0);
bis_objectsIDAP = (getmissionlayerentities "Recon IDAP" select 0);
bis_objectsIDAPWorker = (getmissionlayerentities "Recon IDAP Worker" select 0);

ADD_TASK("BIS_clusterGarrison",getposatl (bis_objectsGarrison select 0),"destroy")
ADD_TASK("BIS_clusterTechnical",getposatl (bis_objectsTechnical select 0),"destroy")
ADD_TASK("BIS_clusterSniper",getposatl (bis_objectsSniper select 0),"destroy")
ADD_TASK("BIS_clusterGunner",getposatl (bis_objectsGunner select 0),"destroy")
ADD_TASK("BIS_clusterBarricade",getposatl (bis_objectsBarricade select 0),"destroy")
ADD_TASK("BIS_clusterIDAP",getposatl (bis_objectsIDAP select 0),"danger")
_pos = [bis_IDAPWorker,true];
ADD_TASK("BIS_clusterIDAPWorker",_pos,"danger")

if (cheat3) exitwith {
	["BIS_clusterGarrison",true] call bis_fnc_setTask;
	["BIS_clusterTechnical",true] call bis_fnc_setTask;
	["BIS_clusterSniper",true] call bis_fnc_setTask;
	["BIS_clusterGunner",true] call bis_fnc_setTask;
	["BIS_clusterBarricade",true] call bis_fnc_setTask;
	["BIS_clusterIDAP",true] call bis_fnc_setTask;
	["BIS_clusterIDAPWorker",true] call bis_fnc_setTask;
	bis_revealEH = -1;
};

bis_reconGarrison = false;
bis_reconTechnical = false;
bis_reconSniper = false;
bis_reconGunner = false;
bis_reconBarricade = false;
bis_reconIDAP = false;
bis_reconIDAPWorker = false;
bis_reconTree = false;

bis_reconHintCounter = 0;
#define HINT\
	bis_reconHintCounter = bis_reconHintCounter + 1;\
	if (bis_reconHintCounter == 3) then {bis_reconHint = true; [["Tactics","Supports"]] call bis_fnc_advHint;};

bis_keyPressed = false;
bis_revealEH = addmissioneventhandler [
	"eachframe",
	{
		if (inputAction "RevealTarget" > 0) then {
			if !(bis_keyPressed) then {
				bis_keyPressed = true;

				//--- Detect object player is looking at
				//_object = cursorobject; //--- Unreliable, can return characters' weapons instead of characters themselves
				_intersects = lineintersectssurfaces [
					agltoasl positionCameraToWorld [0,0,0],
					agltoasl positionCameraToWorld [0,0,1000],
					player
				];
				if (count _intersects == 0) exitwith {};
				_object = _intersects select 0 select 3;

				switch true do {
					case (!bis_strikeCalled && !bis_reconGarrison && {_object in bis_objectsGarrison}): {
						bis_reconGarrison = true;
						["BIS_clusterGarrison",true] call bis_fnc_setTask;
						["FIA_HQ_Spotted"] spawn bis_fnc_missionConversations;
						HINT
					};
					case (!bis_strikeCalled && !bis_reconTechnical && {_object in bis_objectsTechnical}): {
						bis_reconTechnical = true;
						["BIS_clusterTechnical",true] call bis_fnc_setTask;
						["Technicals_Spotted"] spawn bis_fnc_missionConversations;
						HINT
					};
					case (!bis_strikeCalled && !bis_reconSniper && {_object in bis_objectsSniper}): {
						bis_reconSniper = true;
						["BIS_clusterSniper",true] call bis_fnc_setTask;
						["Sniper_Spotted"] spawn bis_fnc_missionConversations;
						HINT
					};
					case (!bis_strikeCalled && !bis_reconGunner && {_object in bis_objectsGunner}): {
						bis_reconGunner = true;
						["BIS_clusterGunner",true] call bis_fnc_setTask;
						["Gunner_Spotted"] spawn bis_fnc_missionConversations;
						HINT
					};
					case (!bis_strikeCalled && !bis_reconBarricade && {_object in (bis_objectsBarricade + bis_barricadeObjects)}): {
						bis_reconBarricade = true;
						["BIS_clusterBarricade",true] call bis_fnc_setTask;
						["Barricade_Spotted"] spawn bis_fnc_missionConversations;
						HINT
					};
					case (!bis_reconIDAP && {_object in bis_objectsIDAP}): {
						bis_reconIDAP = true;
						["BIS_clusterIDAP",true] call bis_fnc_setTask;
						[if (bis_strikeCalled) then {"NGO_Spotted_Late"} else {"NGO_Spotted"}] spawn bis_fnc_missionConversations;
					};
					case (!bis_reconIDAPWorker && {_object == bis_IDAPWorker && {isobjecthidden bis_c11_window || {!isobjecthidden bis_c11_window && currentVisionMode player != 2}}}): {
						bis_reconIDAPWorker = true;
						["BIS_clusterIDAPWorker",true] call bis_fnc_setTask;
						[if (bis_strikeCalled) then {"NGO_Worker_Spotted_Late"} else {"NGO_Worker_Spotted"}] spawn bis_fnc_missionConversations;
					};
					case (!bis_reconTree && {_object == bis_tree}): {
						bis_reconTree = true;
						["Tree_Spotted"] spawn bis_fnc_missionConversations;
					};
				};
			};
		} else {
			bis_keyPressed = false;
		};
	}
];