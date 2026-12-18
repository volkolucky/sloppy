 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 43, gadget_id = 70800001, pos = { x = 2859.0, y = 213.7, z = 291.6 }, rot = { x = 0.0, y = 48.4, z = 0.0 }, level = 1, state = GadgetState.GearStop, persistent = true },
	{ config_id = 138, gadget_id = 70620005, pos = { x = 2654.2, y = 195.7, z = 132.6 }, rot = { x = 0.0, y = 193.6, z = 0.0 }, level = 1 },
	{ config_id = 960, gadget_id = 70900202, pos = { x = 2859.0, y = 216.8, z = 291.6 }, rot = { x = 0.0, y = 137.1, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 1, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2746.7, y = 238.3, z = 378.0 } },
	{ config_id = 2, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2747.1, y = 238.3, z = 378.1 } },
	{ config_id = 3, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2831.6, y = 207.3, z = 259.8 } },
	{ config_id = 5, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2831.5, y = 207.3, z = 259.9 } },
	{ config_id = 6, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2831.7, y = 207.3, z = 259.7 } },
	{ config_id = 123, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2857.5, y = 213.6, z = 289.8 } },
	{ config_id = 170, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2859.9, y = 213.6, z = 293.6 } },
	{ config_id = 172, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2854.7, y = 213.6, z = 288.0 } },
	{ config_id = 173, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2854.7, y = 213.6, z = 287.2 } },
	{ config_id = 262, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2861.2, y = 213.7, z = 289.2 } },
	{ config_id = 280, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2832.8, y = 207.3, z = 260.2 } }
}

 
triggers = {
	{ name = "GADGET_STATE_CHANGE_1", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_1", action = "action_EVENT_GADGET_STATE_CHANGE_1", trigger_count = 0 },
	{ name = "SELECT_OPTION_2", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_2", action = "action_EVENT_SELECT_OPTION_2", trigger_count = 0, tlog_tag = "风龙_009_Q391封印战斗_开始" },
	{ name = "SEAL_BATTLE_END_3", event = EventType.EVENT_SEAL_BATTLE_END, source = "", condition = "condition_EVENT_SEAL_BATTLE_END_3", action = "action_EVENT_SEAL_BATTLE_END_3", trigger_count = 0, tlog_tag = "风龙_009_Q391封印战斗_失败" },
	{ name = "SEAL_BATTLE_END_5", event = EventType.EVENT_SEAL_BATTLE_END, source = "", condition = "condition_EVENT_SEAL_BATTLE_END_5", action = "action_EVENT_SEAL_BATTLE_END_5", trigger_count = 0, tlog_tag = "风龙_009_Q391封印战斗_成功" },
	{ name = "QUEST_FINISH_6", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_6", action = "action_EVENT_QUEST_FINISH_6", trigger_count = 0 },
	{ name = "QUEST_FINISH_123", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_123", action = "action_EVENT_QUEST_FINISH_123", trigger_count = 0, tlog_tag = "风龙_009_Q391线索_刷出" },
	{ name = "QUEST_FINISH_170", event = EventType.EVENT_QUEST_FINISH, source = "", condition = "condition_EVENT_QUEST_FINISH_170", action = "action_EVENT_QUEST_FINISH_170", trigger_count = 0 },
	{ name = "GADGET_CREATE_172", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_172", action = "action_EVENT_GADGET_CREATE_172", trigger_count = 0 },
	{ name = "GADGET_CREATE_173", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_173", action = "action_EVENT_GADGET_CREATE_173", trigger_count = 0 },
	{ name = "TIMER_EVENT_262", event = EventType.EVENT_TIMER_EVENT, source = "battle02_finished", condition = "", action = "action_EVENT_TIMER_EVENT_262" },
	{ name = "TIMER_EVENT_280", event = EventType.EVENT_TIMER_EVENT, source = "SEALBATTLE_FAILED", condition = "", action = "action_EVENT_TIMER_EVENT_280", trigger_count = 0 }
}

 
variables = {
	{ name = "OPTION_ALLOW", value = 1, persistent = true },
	{ name = "Q007_FINISHED", value = 0, persistent = true },
	{ name = "Q008_FINISHED", value = 0, persistent = true }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 43 },
		regions = { 1, 2, 3, 5, 6, 123, 170, 172, 173, 262, 280 },
		triggers = { "GADGET_STATE_CHANGE_1", "SELECT_OPTION_2", "SEAL_BATTLE_END_3", "SEAL_BATTLE_END_5", "QUEST_FINISH_6", "QUEST_FINISH_123", "QUEST_FINISH_170", "GADGET_CREATE_172", "GADGET_CREATE_173", "TIMER_EVENT_262", "TIMER_EVENT_280" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_STATE_CHANGE_1(context, evt)
	if 43 ~= evt.param2 or GadgetState.Default ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_STATE_CHANGE_1(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {24}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_2(context, evt)
	if 43 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_2(context, evt)
	 
	if 0 ~= ScriptLib.DelWorktopOptionByGroupId(context, 133007009, 43, 24) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 43, GadgetState.GearStart) then
			return -1
		end 
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133007113, suite = 1 }) then
			return -1
		end
	
	 
	    if 24 == evt.param2 then
	        local ret = ScriptLib.StartSealBattle(context, {radius = 15, kill_time = 120, monster_group_id = 133007113, max_progress = 8, battle_type = SealBattleType.KILL_MONSTER})
	         
	    end
	
	 
	if 0 ~= ScriptLib.ShowReminder(context, 1109001) then
		return -1
	end
	
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { config_id = 960 }) then
		    return -1
		end
		
	
	return 0
end

 
function condition_EVENT_SEAL_BATTLE_END_3(context, evt)
	 
	
	 
	if 43 ~= evt.param1 then
		return false
	end
	
	 
	if 0 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_SEAL_BATTLE_END_3(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133007113, suite = 2 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "OPTION_ALLOW", 1) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 133007009, "SEALBATTLE_FAILED", 3) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.ShowReminder(context, 1109004) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 960 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_SEAL_BATTLE_END_5(context, evt)
	 
	
	 
	if 43 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_SEAL_BATTLE_END_5(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133007113, suite = 2 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 43, GadgetState.GearAction2) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "OPTION_ALLOW", 0) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 133007009, "battle02_finished", 3) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_QUEST_FINISH_6(context, evt)
	 
	 
	
	 
	if 39107 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_6(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 43, GadgetState.Default) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetWorktopOptionsByGroupId(context, 133007009, 43, {24}) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "Q007_FINISHED", 1) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 960 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_QUEST_FINISH_123(context, evt)
	 
	 
	
	 
	if 39109 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_123(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133007161, suite = 2 }) then
			return -1
		end
	
	return 0
end

 
function condition_EVENT_QUEST_FINISH_170(context, evt)
	 
	 
	
	 
	if 39108 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_170(context, evt)
	 
	ScriptLib.SetGroupVariableValue(context, "OPTION_ALLOW", 0)
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "Q008_FINISHED", 1) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_GADGET_CREATE_172(context, evt)
	if 43 ~= evt.param1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "Q007_FINISHED") ~= 1 then
			return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "Q008_FINISHED") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_172(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptionsByGroupId(context, 133007009, 43, {24}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_GADGET_CREATE_173(context, evt)
	if 43 ~= evt.param1 then
		return false
	end
	
	 
	if ScriptLib.GetGroupVariableValue(context, "Q008_FINISHED") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_173(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 133007009, 43, GadgetState.GearAction2) then
			return -1
		end 
	
	return 0
end

 

 
function action_EVENT_TIMER_EVENT_262(context, evt)
	 
	if 0 ~= ScriptLib.AddQuestProgress(context, "133007113") then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_TIMER_EVENT_280(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 43, GadgetState.Default) then
			return -1
		end 
	
	return 0
end
