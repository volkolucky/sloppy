 
 
 
 
 

 
monsters = {
	{ config_id = 620, monster_id = 23040101, pos = { x = 2348.8, y = 283.9, z = -1730.7 }, rot = { x = 0.0, y = 10.0, z = 0.0 }, level = 15, drop_id = 303123, pose_id = 100 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2616, gadget_id = 70210041, pos = { x = 2357.8, y = 283.9, z = -1739.3 }, rot = { x = 0.0, y = 247.1, z = 0.0 }, level = 1, chest_drop_id = 403143, showcutscene = true, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 123, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2342.9, y = 283.9, z = -1738.2 } },
	{ config_id = 124, shape = RegionShape.SPHERE, radius = 5.3, pos = { x = 2336.8, y = 283.9, z = -1711.0 } },
	{ config_id = 127, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2349.8, y = 283.9, z = -1739.6 } },
	{ config_id = 326, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2338.7, y = 283.9, z = -1734.3 } },
	{ config_id = 464, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2333.7, y = 283.9, z = -1711.8 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_123", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_123", action = "action_EVENT_ANY_MONSTER_DIE_123" },
	{ name = "QUEST_FINISH_124", event = EventType.EVENT_QUEST_FINISH, source = "38001", condition = "condition_EVENT_QUEST_FINISH_124", action = "action_EVENT_QUEST_FINISH_124" },
	{ name = "ANY_MONSTER_DIE_127", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_127", action = "action_EVENT_ANY_MONSTER_DIE_127" },
	{ name = "CLIENT_EXECUTE_326", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_326", trigger_count = 0 },
	{ name = "QUEST_FINISH_464", event = EventType.EVENT_QUEST_FINISH, source = "38003", condition = "condition_EVENT_QUEST_FINISH_464", action = "action_EVENT_QUEST_FINISH_464" }
}

 
variables = {
	{ name = "isoff", value = 0, persistent = true },
	{ name = "isquest", value = 0, persistent = true }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 620 },
		gadgets = { },
		regions = { 124, 127, 326, 464 },
		triggers = { "QUEST_FINISH_124", "ANY_MONSTER_DIE_127", "CLIENT_EXECUTE_326", "QUEST_FINISH_464" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 2616 },
		regions = { 124 },
		triggers = { "QUEST_FINISH_124" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_123(context, evt)
	 
	if evt.param1 ~= 620 then
	    return false
	 end
	  
	
	 
	if ScriptLib.GetGroupVariableValue(context, "isquest") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_123(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003151, suite = 3 }) then
			return -1
		end
	
	return 0
end

 
function condition_EVENT_QUEST_FINISH_124(context, evt)
	 
	 
	
	 
	if 38001 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_124(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "isoff", 1) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "isquest", 1) then
	  return -1
	end
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003151, suite = 1 }) then
			return -1
		end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_127(context, evt)
	 
	if ScriptLib.GetGroupVariableValue(context, "isquest") ~= 0 then
			return false
	end
	
	 
	if evt.param1 ~= 620 then
	    return false
	 end
	  
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_127(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003151, suite = 4 }) then
			return -1
		end
	
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_326(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end

 
function condition_EVENT_QUEST_FINISH_464(context, evt)
	 
	 
	
	 
	if 38003 ~= evt.param1 then
		return false
	end
	
	 
	if 1 ~= evt.param2 then
		return false
	end
	
	return true
end

 
function action_EVENT_QUEST_FINISH_464(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupVariableValue(context, "isquest", 0) then
	  return -1
	end
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003424, suite = 2 }) then
			return -1
		end
	
	return 0
end
