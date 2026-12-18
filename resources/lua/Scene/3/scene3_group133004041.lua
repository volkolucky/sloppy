 
 
 
 
 

 
monsters = {
	{ config_id = 98, monster_id = 20011201, pos = { x = 2455.5, y = 305.7, z = -333.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 14 },
	{ config_id = 99, monster_id = 20011301, pos = { x = 2450.5, y = 305.7, z = -334.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 14 },
	{ config_id = 100, monster_id = 20011201, pos = { x = 2453.2, y = 305.6, z = -338.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 14 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 165, gadget_id = 70900007, pos = { x = 2452.8, y = 305.7, z = -335.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, persistent = true },
	{ config_id = 166, gadget_id = 70210031, pos = { x = 2452.7, y = 305.8, z = -332.7 }, rot = { x = 0.0, y = 91.3, z = 355.8 }, level = 1, chest_drop_id = 403223, showcutscene = true, isOneoff = true }
}

 
regions = {
	{ config_id = 35, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2452.8, y = 305.7, z = -335.7 } },
	{ config_id = 36, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2453.0, y = 305.7, z = -335.6 } },
	{ config_id = 37, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2453.0, y = 305.7, z = -335.4 } },
	{ config_id = 102, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2453.0, y = 305.7, z = -335.8 } }
}

 
triggers = {
	{ name = "GADGET_STATE_CHANGE_35", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_35", action = "action_EVENT_GADGET_STATE_CHANGE_35" },
	{ name = "CHALLENGE_SUCCESS_36", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "41", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_36" },
	{ name = "CHALLENGE_FAIL_37", event = EventType.EVENT_CHALLENGE_FAIL, source = "41", condition = "", action = "action_EVENT_CHALLENGE_FAIL_37" },
	{ name = "CLIENT_EXECUTE_102", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_102", trigger_count = 0 }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = true,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 165 },
		regions = { 35, 36, 37, 102 },
		triggers = { "GADGET_STATE_CHANGE_35", "CHALLENGE_SUCCESS_36", "CHALLENGE_FAIL_37", "CLIENT_EXECUTE_102" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_STATE_CHANGE_35(context, evt)
	if 165 ~= evt.param2 or GadgetState.GearStart ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_STATE_CHANGE_35(context, evt)
	 
	if 0 ~= ScriptLib.ActiveChallenge(context, 41, 129, 30, 133004041, 3, 0) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 98, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 99, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 100, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_CHALLENGE_SUCCESS_36(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 166 }) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_CHALLENGE_FAIL_37(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133004041, suite = 1 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 165, GadgetState.Default) then
			return -1
		end 
	
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_102(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
