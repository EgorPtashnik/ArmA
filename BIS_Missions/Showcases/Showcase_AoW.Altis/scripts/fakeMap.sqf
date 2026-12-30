/*

disableserialization; 
 
_display = finddisplay 12; 
 
 
(_display displayctrl 510) ctrlsettextcolor [0.05,0.05,0.05,1]; 
 
(_display displayctrl 102) ctrlSetModelScale 0; 
  
 
_ctrlGroup = _display displayctrl 1101; 
_ctrlGroup ctrlenable false; 
ctrlposition _ctrlGroup params ["_posX","_posY","_posW","_posH"]; 
 
_ctrlMap = _display ctrlcreate ["RscPicture",-1,_ctrlGroup]; 
_ctrlMap ctrlsettext "\a3\Missions_F_Aow\Data\Img\Map\Gallery_Plan_co.paa"; 
_ctrlMap ctrlsetposition [-0.25,-0.485,1.5,2]; 
_ctrlMap ctrlcommit 0;

*/

// Position Map Behind Diary UI

_galleryMap = findDisplay 12 displayCtrl 1101; 
_galleryMap ctrlShow true; 
_galleryMap ctrlSetText "\a3\Missions_F_Aow\Data\Img\Map\Gallery_Plan_co.paa";