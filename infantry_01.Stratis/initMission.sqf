// Deactivate units
{ _x call EP_fnc_deactivateUnits } forEach getMissionLayerEntities "Units_Camp_1_EAST" # 2;
{ _x call EP_fnc_deactivateUnits } forEach getMissionLayerEntities "Units_Camp_2_EAST" # 2;
{ _x call EP_fnc_deactivateUnits } forEach getMissionLayerEntities "Units_Camp_2_WEST" # 2;



//***********************
// Animations
//***********************
[EP_Actor_1, "RepairKneel"] call EF_fnc_ambientAnim;
[EP_Actor_2, "Lean"] call EF_fnc_ambientAnim;
[EP_Actor_3, "Watch"] call EF_fnc_ambientAnim;
[EP_Actor_4, "StandArmed"] call EF_fnc_ambientAnim;
[EP_Actor_5, "Briefing"] call EF_fnc_ambientAnim;
[EP_Actor_6, "BriefingTable"] call EF_fnc_ambientAnim;
[EP_Actor_7, "StandArmed"] call EF_fnc_ambientAnim;
[EP_Actor_8, "Watch"] call EF_fnc_ambientAnim;
[EP_Actor_9, "KneelArmed"] call EF_fnc_ambientAnim;

{if (_x != EP_Player) then { [_x, "StandArmed"] call EF_fnc_ambientAnim }} forEach units group EP_Player;

{ [_x, selectRandom ["StandArmed", "Watch"] ] call EF_fnc_ambientAnim } forEach (units EP_Guards_1_1 + units EP_Guards_1_2);

{ [_x, selectRandom ["StandArmed", "Watch"] ] call EF_fnc_ambientAnim } forEach units EP_Guards_2_1;





//***********************
// Event Handlers
//***********************
EP_Arsenal addEventHandler ["ContainerClosed", {
    params ["_container", "_unit"];

    if (isPlayer _unit) then {
        ["arsenal", "SUCCEEDED"] call BIS_fnc_taskSetState;
    };
}];



    // [[
    //     [name EP_Player, "Гранит, говорит Молот-3. Танк в боевой готовности. Готовы начинать движение. Прием.", 4],
    //     ["Гранит", "Принято, Молот-3. Вашей первой задачей будет поддержать штурм деревни к востоку от вашей позиции.", 1],
    //     ["Гранит", "Наша пехота практически выбила противника, но им не помешает что-то потяжелее. По выполнению - доложить. Конец связи.", 2]
    // ]] call EP_fnc_comms;