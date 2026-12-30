params ["_display","_id","_class"];

//["[!] %1",_this] call bis_fnc_logFormat;

//--- Get list of current roles
private _roles = [];
private _keys = [];
private _campaignKeys = [];

if (_id < 0) then
{
	//--- Campaign - show roles of all scenarios
	{
		private _mission = configname _x;
		private _missionKeys = [];

		{
			private _role = tolower _x;

			_missionKeys pushBack (format[getText (campaignconfigfile >> "Roles" >> _role >> "key"),_mission]);

			private _roleID = _roles find _role;
			if (_roleID < 0) then
			{
				_roleID = _roles pushback _role;
				_keys pushback [];
			};
			(_keys select _roleID) pushback _mission;


		}
		foreach getarray (_x >> "roles");

		_campaignKeys pushBack _missionKeys;
	}
	foreach ("isclass _x" configclasses (campaignConfigFile >> "Campaign" >> "Missions"));
}
else
{
	//--- Scenario - show only its roles
	_roles = getarray (campaignconfigfile >> "Campaign" >> "Missions" >> _class >> "roles");
	_keys = _roles apply {[_class]};
};

//get info about overview text group
private _ctrlGrpText = _display displayctrl 2301;
(ctrlposition _ctrlGrpText) params ["_grpTextPosX","_grpTextPosY","_grpTextPosW","_grpTextPosH"];

//get info about overview picture group
private _ctrlGrpPicture = _display displayctrl 2300;
(ctrlposition _ctrlGrpPicture) params ["_grpPicturePosX","_grpPicturePosY","_grpPicturePosW","_grpPicturePosH"];

//add gradient overlay to overview picture
#define GRADIENT_HEIGHT			0.5
#define GRADIENT_COLOR			0,0,0
#define GRADIENT_ALPHA			0

if (GRADIENT_ALPHA > 0 && GRADIENT_HEIGHT > 0) then
{
	_ctrlGradient = _display ctrlcreate ["RscPicture",-1,_ctrlGrpPicture];
	_ctrlGradient ctrlSetPosition [0,_grpPicturePosH * (1-GRADIENT_HEIGHT),_grpPicturePosW,_grpPicturePosH * GRADIENT_HEIGHT];
	_ctrlGradient ctrlSetText "\A3\Missions_F_Tacops\data\img\overlayGradient_ca.paa";
	_ctrlGradient ctrlSetTextColor [GRADIENT_COLOR,GRADIENT_ALPHA];
	_ctrlGradient ctrlCommit 0;
};

private _roleCount = count _roles;

//do not change anything if there is only single role to play
//if (_roleCount < 2) exitWith {};

#define GAP_W				(2 * pixelW)
#define GAP_H				(2 * pixelH)

#define LABEL_X(index)		(index * _labelPosW + GAP_W)
#define LABEL_Y				GAP_H
#define LABEL_W				(_labelPosW - 2 * GAP_W)
#define LABEL_H				(_labelPosH - 2 * GAP_H)

private _labelPosH = _grpTextPosW * 0.06;
private _labelPosW = _grpTextPosW / _roleCount;

#define ICON_SIZE			0.25
#define ICON_POS_VERT		0.5
#define ICON_ALPHA			0.75

private _checkedIconW = _grpPicturePosW * ICON_SIZE;
private _checkedIconH = _checkedIconW * 4/3;

//get current 'menu' color, based on user profile settings
private _colorMenu = ["GUI","BCG_RGB"] call (uinamespace getvariable "bis_fnc_displayColorGet"); _colorMenu set [3,1];
private _colorMenuCheckedIcon = +_colorMenu; _colorMenuCheckedIcon set [3,ICON_ALPHA];

private _roleTooltipTemplateCompleted = localize (["str_a3_to_tooltiprole_missioncompleted","str_a3_to_tooltiprole_campaigncompleted"] select (_id == -1));
private _roleTooltipTemplateNotcompleted = localize (["str_a3_to_tooltiprole_missiontodo","str_a3_to_tooltiprole_campaigntodo"] select (_id == -1));

private _roleLabelCtrls = [];
private _roleLabelMaxHeight = LABEL_H;

{
	private _cfgRole = campaignconfigfile >> "Roles" >> _x;

	//--- Check if the role was played
	private _keyFormat = getText(_cfgRole >> "key");
	private _name = getText(_cfgRole >> "name");

	private _done = true;
	{_done = _done && isKeyActive format [_keyFormat,_x];} forEach (_keys select _forEachIndex);

	//--- Role labels
	private _ctrl = _display ctrlCreate ["RscStructuredText",-1,_ctrlGrpText];
	_roleLabelCtrls pushBack _ctrl;

	//adjustments to make the role labels aligned with the uneven split overview pictures
	private _xwFixes = ([[0,0],[[0,0.5],[-0.5,0.5]],[[0,0.5],[-0.5,1],[-0.5,0.5]]] param [_roleCount-1,[]]) param [_forEachIndex,[]];

	_xwFixes params
	[
		["_xFix",0],
		["_wFix",0]
	];

	private _colorBackground = [[1,1,1,0.1],_colorMenu] select _done;
	private _color = ["#ff5b5b5b","#ff000000"] select _done;

	_ctrl ctrlSetPosition [LABEL_X(_forEachIndex) + (_xFix * GAP_W),LABEL_Y,LABEL_W + (_wFix * GAP_W),LABEL_H];
	_ctrl ctrlSetStructuredText parseText format ["<t size='%2' align='center' shadow='0' font='PuristaMedium' color='%3'>%1</t>",toUpper _name,LABEL_H/0.04,_color];
	_ctrl ctrlSetBackgroundColor _colorBackground;
	if (_done) then
	{
		_ctrl ctrlSetTooltip format[_roleTooltipTemplateCompleted,_name];
	}
	else
	{
		_ctrl ctrlSetTooltip format[_roleTooltipTemplateNotcompleted,_name];
	};
	_ctrl ctrlSetTooltipColorBox [0,0,0,0];
	_ctrl ctrlSetTooltipColorShade [0,0,0,0.75];
	_ctrl ctrlSetFade 0;
	_ctrl ctrlCommit 0;

	_roleLabelMaxHeight = _roleLabelMaxHeight max (ctrlTextHeight _ctrl);

	//create checked icon for roles that are completed
	if (_done) then
	{
		private _ctrlCheckedIcon = _display ctrlcreate ["RscPicture",-1,_ctrlGrpPicture];

		//1: 1
		//2: 1,3
		//3: 1,3,5
		_ctrlCheckedIcon ctrlSetPosition
		[
			((_grpPicturePosW / 2 / _roleCount) * (_forEachIndex * 2 + 1)) - (_checkedIconW / 2),
			(_grpPicturePosH * ICON_POS_VERT) - (_checkedIconH / 2),
			_checkedIconW,
			_checkedIconH
		];

		_ctrlCheckedIcon ctrlSetText "\A3\Missions_F_Tacops\data\img\overlayIcon_ca.paa";
		_ctrlCheckedIcon ctrlSetTextColor _colorMenuCheckedIcon;
		_ctrlCheckedIcon ctrlCommit 0;
	};

	//create picture tooltips
	private _ctrlPictureTooltip = _display ctrlCreate ["RscText",-1,_ctrlGrpPicture];
	_ctrlPictureTooltip ctrlSetPosition [LABEL_X(_forEachIndex) + (_xFix * GAP_W),0,LABEL_W + (_wFix * GAP_W),_grpPicturePosH];
	if (_done) then
	{
		_ctrlPictureTooltip ctrlSetTooltip format[_roleTooltipTemplateCompleted,_name];
	}
	else
	{
		_ctrlPictureTooltip ctrlSetTooltip format[_roleTooltipTemplateNotcompleted,_name];
	};
	_ctrlPictureTooltip ctrlSetTooltipColorBox [0,0,0,0];
	_ctrlPictureTooltip ctrlSetTooltipColorShade [0,0,0,0.75];
	_ctrlPictureTooltip ctrlCommit 0;
}
foreach _roles;

//adjust role labels height
_labelPosH = _roleLabelMaxHeight + (2 * GAP_H);
{
	private _ctrlPos = ctrlPosition _x;
	_ctrlPos set [3,_roleLabelMaxHeight];
	_x ctrlSetPosition _ctrlPos;
	_x ctrlCommit 0;
}
forEach _roleLabelCtrls;

//campaign is selected
private _description = if (_id == -1) then
{
	getText(configfile >> "CfgMissions" >> "Campaigns" >> _class >> "Campaign" >> "overviewTextScripted")
}
else
{
	private _ctrlTree = _display displayctrl 101;
	private _campaign = _ctrlTree tvData [(tvCurSel _ctrlTree) param [0,0]];

	getText(configfile >> "CfgMissions" >> "Campaigns" >> _campaign >> "Campaign" >> "Missions" >> _class >> "overviewTextScripted")
};

//--- Mission / campaign description
private _ctrl = _display ctrlCreate ["RscStructuredText",-1,_ctrlGrpText];
_ctrl ctrlSetPosition [0,_labelPosH,_grpTextPosW,_grpTextPosH-_labelPosH];
_ctrl ctrlSetStructuredText parseText _description;
_ctrl ctrlCommit 0;

//show AAR button
private _done = true;

if (_id == -1) then
{
	{
		private _missionKeys = _x;
		_done = _done && ({isKeyActive _x} count _missionKeys > 0);
	}
	forEach _campaignKeys;

	private _colorHTML = ["#ff5b5b5b","#ffc7c7c7"] select _done;
	private _color = [[0.36,0.36,0.36,1],[1,1,1,1]] select _done;
	private _texture = ["\A3\Missions_F_Tacops\data\img\buttonPlayDisabled_ca.paa","\A3\Missions_F_Tacops\data\img\buttonPlayEnabled_ca.paa"] select _done;
	private _text = localize "str_a3_to_label_aar";
	private _tooltip = localize (["str_a3_to_tooltipaar_campaigntodo","str_a3_to_debfriefing1"] select _done);

	private _ctrlYoutubeIcon = if (_done) then {_display ctrlcreate ["RscActivePicture",-1,_ctrlGrpText]} else {_display ctrlcreate ["RscPicture",-1,_ctrlGrpText]};
	//private _ctrlYoutubeIcon = _display ctrlcreate ["RscActivePicture",-1,_ctrlGrpText];
	_display setVariable ["#ctrlYoutubeIcon",_ctrlYoutubeIcon];

	#define YOUTUBE_LOGO_SIZE			0.2
	#define YOUTUBE_LOGO_POSX			0.5
	#define YOUTUBE_LOGO_POSY			0.6
	#define YOUTUBE_TEXT_GAP			0.01

	private _youtubeIconW = _grpTextPosW * YOUTUBE_LOGO_SIZE;
	private _youtubeIconH = _youtubeIconW * 4/3;

	_ctrlYoutubeIcon ctrlSetPosition
	[
		(_grpTextPosW * YOUTUBE_LOGO_POSX) - (_youtubeIconW / 2),
		(_grpTextPosH * YOUTUBE_LOGO_POSY) - (_youtubeIconH / 2),
		_youtubeIconW,
		_youtubeIconH
	];

	_ctrlYoutubeIcon ctrlSetText _texture;
	_ctrlYoutubeIcon ctrlSetTextColor _color;
	_ctrlYoutubeIcon ctrlSetTooltip _tooltip;
	_ctrlYoutubeIcon ctrlSetTooltipColorBox [0,0,0,0];
	_ctrlYoutubeIcon ctrlEnable _done;
	_ctrlYoutubeIcon ctrlCommit 0;

	if (_done) then
	{
		_ctrlYoutubeIcon setVariable ["#appID",getNumber (configfile >> "CfgMissions" >> "Campaigns" >> _class >> "Campaign" >> "afterActionReport")];
		_ctrlYoutubeIcon ctrladdeventhandler
		[
			"buttonClick",
			{
				openSteamApp ((_this select 0) getvariable ["#appID",-1]);
			}
		];

		{

			private _var = format["#ctrlYoutubeIcon_%1",_x];

			if (_display getVariable [_var,-1] == -1) then
			{
				private _handle = _display displayaddeventhandler
				[
					_x,
					{
						_display = _this select 0;
						(_display getVariable ["#ctrlYoutubeIcon",controlNull]) ctrlsettextcolor [1,1,1,linearconversion [0,1,abs sin (diag_ticktime * 100),0.5,0.75]];
					}
				];

				_display setVariable [_var,_handle];
			};
		}
		foreach ["mousemoving","mouseholding"];
	}
	else
	{
		{

			private _var = format["#ctrlYoutubeIcon_%1",_x];
			private _handle = _display getVariable [_var,-1];

			if (_handle != -1) then
			{
				_display displayRemoveEventHandler [_x,_handle];
				_display setVariable [_var,-1];
				_display setVariable ["#ctrlYoutubeIcon",controlNull];
			};
		}
		foreach ["mousemoving","mouseholding"];
	};

	private _ctrlYoutubeText = _display ctrlCreate ["RscStructuredText",-1,_ctrlGrpText];
	_ctrlYoutubeText ctrlSetPosition [0,(_grpTextPosH * YOUTUBE_LOGO_POSY) + (_youtubeIconH / 2) + YOUTUBE_TEXT_GAP,_grpTextPosW,_grpTextPosH-((_grpTextPosH * YOUTUBE_LOGO_POSY) + (_youtubeIconH / 2)) - YOUTUBE_TEXT_GAP];
	_ctrlYoutubeText ctrlSetStructuredText parseText format ["<t size='%2' align='center' shadow='0' font='PuristaLight' color='%3'>%1</t>",_text,(_grpTextPosW * 0.08)/0.04,_colorHTML];
	_ctrlYoutubeText ctrlCommit 0;

};