case "BIS_intro" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "whiteboard"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_intro_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_intro_short"
			],
			nil,
			false
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_explore" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "search"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_explore_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_explore_short"
			],
			nil,
			false, 
			nil, 
			_this param [0, true]
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim1" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "defend"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_short"
			],
			nil, 
			false, 
			nil, 
			_this param [0, true]
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim1_clear1" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "attack"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim1"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_clear1_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_clear1_short"
			],
			position BIS_sim1_room1_entities,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim1_clear2" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "attack"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim1"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_clear2_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_clear2_short"
			],
			position BIS_sim1_room2_entities,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim1_clear3" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "attack"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim1"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_clear3_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_clear3_short"
			],
			position BIS_sim1_room3_entities,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim1_exit" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "exit"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim1"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_exit_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim1_exit_short"
			],
			position BIS_sim1_exit,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim2" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "destroy"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_short"
			],
			nil,
			false, 
			nil, 
			_this param [0, true]
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim2_mine" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "destroy"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim2"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_mine_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_mine_short"
			],
			position BIS_sim2_pos1,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim2_observe1" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "scout"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim2"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_observe1_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_observe1_short"
			],
			markerPos "BIS_marker_sim2_observe1",
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim2_move1" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "move1"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim2"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_move1_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_move1_short"
			],
			[(position BIS_sim2_WP1A) select 0, (position BIS_sim2_WP1A) select 1, 0.8], 
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim2_move2" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "move2"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim2"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_move2_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_move2_short"
			],
			[(position BIS_sim2_WP2A) select 0, (position BIS_sim2_WP2A) select 1, 0.8],
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim2_move3" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "move3"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim2"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_move3_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_move3_short"
			],
			markerPos "BIS_marker_sim2_observe2",
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim2_observe2" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "scout"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim2"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_observe2_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_observe1_short"
			],
			markerPos "BIS_marker_sim2_observe2",
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim3" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "target"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			_taskID,
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_short"
			],
			nil, 
			false, 
			nil, 
			_this param [0, true]
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim3_airstrike" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "destroy"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim3"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_airstrike_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_airstrike_short"
			],
			nil,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim3_convoy1" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "destroy"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim3_airstrike"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_convoy1_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_convoy1_short"
			],
			BIS_sim3_convoy1,
			false, 
			nil, 
			false, 
			nil,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim3_convoy2" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "destroy"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim3_airstrike"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_convoy2_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_convoy2_short"
			],
			BIS_sim3_convoy2,
			false, 
			nil, 
			false, 
			nil,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};

case "BIS_sim3_observe" : 
{
	if !([_taskId] call BIS_fnc_taskExists) then 
	{
		[_taskID, "scout"] call BIS_fnc_taskSetType;

		[
			BIS_player,
			[_taskID, "BIS_sim3"],
			[
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim3_observe_full", 
				localize "STR_A3_Orange_Showcase_LawsOfWar_task_sim2_observe1_short"
			],
			nil,
			true
		] call BIS_fnc_taskCreate;
	} 
	else 
	{
		[_taskID, _this] call BIS_fnc_taskSetState;
	};
};