TitleCut ["","Black OUT",10e10];
sleep 1.5;
if !(alive player) exitwith {};
if (isnull BIS_SUPPLY_MECHANIZED_FAKE) exitwith
{
	0 fadesound 0;
	[
		"<t font='PuristaBold' size='0.75'>" + localize "STR_A3_to_c01m02_date" +"<br />" +"</t>" +
		"<t font='PuristaBold' size='1.25' color='#a49f95'>" + localize "STR_A3_to_c01m02_time_infantries" + "<br />" +
		"<t font='PuristaBold' size='0.55'color='#eeeeee'>" + localize "STR_A3_to_c01m02_Role_mecahnized" + "<br />"+ "</t>",
		0,0.4,3,0,0,3011
	] spawn bis_fnc_dynamicText;

	sleep 1;
	MECHANIZED_MISSION = TRUE;
	BIS_MECHANIZED_MISSION = TRUE;
	sleep 3;
	3 fadesound 1;
	["BIS_task_m01", "Canceled",false] call BIS_fnc_taskSetState;
	["BIS_task_m03", "Canceled",false] call BIS_fnc_taskSetState;
	["BIS_task_m00", "Succeeded",false] call BIS_fnc_taskSetState;
	TitleCut ["","Black IN",3]
};

if (isnull BIS_SUPPLY_INFANTRY_FAKE) exitwith
{
	[
		"<t font='PuristaBold' size='0.75'>" + localize "STR_A3_to_c01m02_date" +"<br />" +"</t>" +
		"<t font='PuristaBold' size='1.25' color='#a49f95'>" + localize "STR_A3_to_c01m02_time_infantries" + "<br />" +
		"<t font='PuristaBold' size='0.55'color='#eeeeee'>" + localize "STR_A3_to_c01m02_Role_infantry" + "<br />"+ "</t>",
		0,0.4,3,0,0,3011
	] spawn bis_fnc_dynamicText;
	BIS_INFANTRY_MISSION = TRUE;
	sleep 3;
	["BIS_task_m01", "Canceled",false] call BIS_fnc_taskSetState;
	["BIS_task_m02", "Canceled",false] call BIS_fnc_taskSetState;
	["BIS_task_m00", "Succeeded",false] call BIS_fnc_taskSetState;
	TitleCut ["","Black IN",3];
	sleep 3.5;
	SaveGame;
};

if (isnull BIS_SUPPLY_SNIPER_FAKE) exitwith
{
	BIS_SNIPER_MISSION = TRUE;
	[
		"<t font='PuristaBold' size='0.75'>" + localize "STR_A3_to_c01m02_date" +"<br />" +"</t>" +
		"<t font='PuristaBold' size='1.25' color='#a49f95'>" + localize "STR_A3_to_c01m02_time_sniper" + "<br />" +
		"<t font='PuristaBold' size='0.55'color='#eeeeee'>" + localize "STR_A3_to_c01m02_Role_sniper" + "<br />"+ "</t>",
		0,0.4,3,0,0,3011
	] spawn bis_fnc_dynamicText;

	sleep 3;
	["BIS_task_m03", "Canceled",false] call BIS_fnc_taskSetState;
	["BIS_task_m02", "Canceled",false] call BIS_fnc_taskSetState;
	["BIS_task_m00", "Succeeded",false] call BIS_fnc_taskSetState;

	["BIS_task_m00", "Succeeded",false] call BIS_fnc_taskSetState;
	TitleCut ["","Black IN",3];
	sleep 4.5;
	savegame;
};

[
	"<t font='PuristaBold' size='0.75'>" + localize "STR_A3_to_c01m02_date" +"<br />" +"</t>" +
	"<t font='PuristaBold' size='1.25' color='#a49f95'>" + localize "STR_A3_to_c01m02_time_infantries" + "<br />" +
	"<t font='PuristaBold' size='0.55'color='#eeeeee'>" + localize "STR_A3_to_c01m02_Role_infantry" + "<br />"+ "</t>",
	0,0.4,3,0,0,3011
] spawn bis_fnc_dynamicText;
BIS_INFANTRY_MISSION = TRUE;
sleep 3;
["BIS_task_m01", "Canceled",false] call BIS_fnc_taskSetState;
["BIS_task_m02", "Canceled",false] call BIS_fnc_taskSetState;
["BIS_task_m00", "Succeeded",false] call BIS_fnc_taskSetState;
TitleCut ["","Black IN",3];
sleep 3.5;
SaveGame;
