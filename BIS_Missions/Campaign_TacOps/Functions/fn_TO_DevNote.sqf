/*
Autor: C.J.
["STRING"] call BIS_fnc_DevNote;
*/

private ["_DevNote","_warningIcon","_DevNoteTitle","_DevNoteText"];

_DevNote = _this select 0;
_warningIcon  = "<img image='A3\Ui_f\data\GUI\Rsc\RscDisplayMain\notification_ca.paa' align='center'/>";
_warningIcon  = _warningIcon;
_DevNoteTitle  = "<t color='#ff0000' size='1.2' shadow='1' shadowColor='#000000' align='center'>DEV NOTE:</t>";
_DevNoteText   = _DevNote;

parseText (_warningIcon + _DevNoteTitle + "<br/>" + _DevNoteText) remoteexec ["hint",0];

