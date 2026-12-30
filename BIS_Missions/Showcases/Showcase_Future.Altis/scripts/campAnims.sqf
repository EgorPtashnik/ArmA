// Variables

private _sentry = BIS_sentry1;

private _defender1 = BIS_campDefender1;
private _defender2 = BIS_campDefender2;
private _defender3 = BIS_campDefender3;
private _defender4 = BIS_campDefender4;
private _defender5 = BIS_campDefender5;
private _defender6 = BIS_campDefender6;

private _hostage = BIS_hostage;

private _campUnits = [

	_sentry,
	_defender1,
 	_defender2,
 	_defender3,
	_defender4,
	_defender5,
 	_defender6,
	_hostage

];

// Combat Shouts

private _contact1 = ["A3\dubbing_radio_f\data\gre\Male01GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_1.ogg", _defender1, false, getPosASL _defender1, 0.5];
private _hostiles1 = ["A3\dubbing_radio_f\data\gre\Male01GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_2.ogg", _defender1, false, getPosASL _defender1, 0.5];
private _enemy1 = ["A3\dubbing_radio_f\data\gre\Male01GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_3.ogg", _defender1, false, getPosASL _defender1, 0.5];

private _contact2 = ["A3\dubbing_radio_f\data\gre\Male02GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_1.ogg", _defender2, false, getPosASL _defender2, 0.5];
private _hostiles2 = ["A3\dubbing_radio_f\data\gre\Male02GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_2.ogg", _defender2, false, getPosASL _defender2, 0.5];
private _enemy2 = ["A3\dubbing_radio_f\data\gre\Male02GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_3.ogg", _defender2, false, getPosASL _defender2, 0.5];

private _contact3 = ["A3\dubbing_radio_f\data\gre\Male03GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_1.ogg", _defender3, false, getPosASL _defender3, 0.5];
private _hostiles3 = ["A3\dubbing_radio_f\data\gre\Male03GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_2.ogg", _defender3, false, getPosASL _defender3, 0.5];
private _enemy3 = ["A3\dubbing_radio_f\data\gre\Male03GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_3.ogg", _defender3, false, getPosASL _defender3, 0.5];

private _contact4 = ["A3\dubbing_radio_f\data\gre\Male04GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_1.ogg", _defender4, false, getPosASL _defender4, 0.5];
private _hostiles4 = ["A3\dubbing_radio_f\data\gre\Male04GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_2.ogg", _defender4, false, getPosASL _defender4, 0.5];
private _enemy4 = ["A3\dubbing_radio_f\data\gre\Male04GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_3.ogg", _defender4, false, getPosASL _defender4, 0.5];

private _contact5 = ["A3\dubbing_radio_f\data\gre\Male05GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_1.ogg", _defender5, false, getPosASL _defender5, 0.5];
private _hostiles5 = ["A3\dubbing_radio_f\data\gre\Male05GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_2.ogg", _defender5, false, getPosASL _defender5, 0.5];
private _enemy5 = ["A3\dubbing_radio_f\data\gre\Male05GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_3.ogg", _defender5, false, getPosASL _defender5, 0.5];

private _contact6 = ["A3\dubbing_radio_f\data\gre\Male06GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_1.ogg", _defender6, false, getPosASL _defender6, 0.5];
private _hostiles6 = ["A3\dubbing_radio_f\data\gre\Male06GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_2.ogg", _defender6, false, getPosASL _defender6, 0.5];
private _enemy6 = ["A3\dubbing_radio_f\data\gre\Male06GRE\radioProtocolGRE\combat\200_CombatShouts\ContactE_3.ogg", _defender6, false, getPosASL _defender6, 0.5];

private _go = ["A3\dubbing_radio_f\data\gre\Male03GRE\radioProtocolGRE\combat\200_CombatShouts\CoveringE_6.ogg", _defender3, false, getPosASL _defender3, 0.5];

private _swearing = ["A3\dubbing_radio_f\data\gre\Male03GRE\radioProtocolGRE\combat\200_CombatShouts\EndageredE_1.ogg", _defender4, false, getPosASL _defender4, 0.5];

private _coveringFire = ["A3\dubbing_radio_f\data\gre\Male03GRE\radioProtocolGRE\combat\200_CombatShouts\SuppressingE_4.ogg", _defender6, false, getPosASL _defender6, 0.5];

// Reveal Units

{

	_x enableSimulation true;
	_x hideObject false;
	_x setBehaviour "SAFE";

} forEach _campUnits;

// Handle Ambient Animations

_defender1Anim = [_defender1, _contact1, _hostiles1, _enemy1, _sentry] spawn {

	waitUntil {

		behaviour (_this select 0) != "SAFE";

	};

	(_this select 0) enableAI "ANIM";

	_randomShout = selectRandom [(_this select 1), (_this select 2), (_this select 3)];

	playSound3D _randomShout;

	(_this select 4) move [24599.46, 23790.225, 0];
	(_this select 4) setBehaviour "AWARE";

};

/*

// Handled In Mission

_defender2Anim = [_defender2, _go] spawn {

	// Short Pause

	sleep 1;

	// Jump Down from Sandbags 

	(_this select 0) disableAI "ANIM";

	(_this select 0) disableCollisionWith BIS_campSandbags;

	(_this select 0) attachTo [BIS_sittingAttachment, [0.455,1.1,-0.025]];

	(_this select 0) switchMove "HubSittingHighB_idle1";

	(_this select 0) setDir 250;

	waitUntil {

		behaviour (_this select 0) != "SAFE";

	};

	detach (_this select 0);

	(_this select 0) switchMove "HubSittingHighB_out";

	// Short Pause

	sleep 2;

	(_this select 0) enableAI "ANIM";

	(_this select 0) switchMove "amovpercmstpslowwrfldnon";

	// Combat Shout

	if (

		alive (_this select 0)

	) then {

		playSound3D (_this select 1);

	};

};
	
*/

_defender3Anim = [_defender3] spawn {

	(_this select 0) attachTo [BIS_sittingAttachment, [-2.55,-2.25,0.08]];

	 waitUntil {
	
		behaviour (_this select 0) != "SAFE";

	};

	(_this select 0) enableAI "ANIM"; 

	detach (_this select 0);

};

_defender4Anim = [_defender4, _hostage, _swearing] spawn {

	(_this select 0) setPos [24598.55,23768.4,0.00148249]; 
	
	(_this select 0) setDir 327.845;

	(_this select 0) switchMove "Acts_Helping_Wake_Up_2";

 	(_this select 0) disableAI "ANIM"; 

	(_this select 1) switchMove "Acts_AidlPsitMstpSsurWnonDnon01"; 

	(_this select 1) setPos [24598.33,23769.75,0.00139427]; 
	

	waitUntil {

		behaviour (_this select 0) != "SAFE"

	}; 

	(_this select 0) playMoveNow "Acts_Helping_Wake_Up_3"; 

	// Short Pause

	sleep 2; 

	(_this select 0) enableAI "ANIM";

	if (

		alive (_this select 0)

	) then {

		playSound3D (_this select 2);

	};

};

_defenderAnim5 = [_defender5] spawn {

	waitUntil {

		behaviour (_this select 0) != "SAFE"

	}; 

	(_this select 0) enableAI "ANIM";
	(_this select 0) playMoveNow "amovpercmstpslowwrfldnon";

};

_defenderAnim6 =[_defender6, _coveringFire] spawn {

	waitUntil {

		behaviour (_this select 0) != "SAFE";

	}; 

	(_this select 0) enableAI "ANIM";
	(_this select 0) playMoveNow "amovpercmstpslowwrfldnon";
			
	// Short Pause

	sleep 4;

	if (

		alive (_this select 0)

	) then {

		playSound3D (_this select 1);

	};

};





