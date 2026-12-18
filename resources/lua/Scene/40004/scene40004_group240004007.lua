 
 
 
 
 

 
monsters = {
	{ config_id = 9, monster_id = 21010201, pos = { x = 347.3, y = -19.3, z = 336.1 }, rot = { x = 0.0, y = 343.0, z = 0.0 }, level = 0 },
	{ config_id = 10, monster_id = 21010301, pos = { x = 343.3, y = -19.3, z = 336.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 11, monster_id = 21010201, pos = { x = 338.8, y = -19.3, z = 335.9 }, rot = { x = 0.0, y = 19.4, z = 0.0 }, level = 0 },
	{ config_id = 12, monster_id = 20011001, pos = { x = 349.9, y = -19.3, z = 341.1 }, rot = { x = 0.0, y = 278.2, z = 0.0 }, level = 0 },
	{ config_id = 15, monster_id = 20011001, pos = { x = 336.7, y = -19.3, z = 340.7 }, rot = { x = 0.0, y = 48.8, z = 0.0 }, level = 0 },
	{ config_id = 16, monster_id = 20011101, pos = { x = 342.9, y = -19.3, z = 337.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 17, monster_id = 20011201, pos = { x = 350.4, y = -19.3, z = 342.9 }, rot = { x = 0.0, y = 262.4, z = 0.0 }, level = 0 },
	{ config_id = 18, monster_id = 20011201, pos = { x = 336.7, y = -19.3, z = 342.9 }, rot = { x = 0.0, y = 76.6, z = 0.0 }, level = 0 },
	{ config_id = 19, monster_id = 20011301, pos = { x = 343.2, y = -19.3, z = 340.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 20, monster_id = 20011201, pos = { x = 343.3, y = -19.3, z = 347.7 }, rot = { x = 0.0, y = 206.1, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 14, gadget_id = 70220010, pos = { x = 348.1, y = -19.2, z = 338.8 }, rot = { x = 0.0, y = 98.5, z = 0.0 }, level = 1 },
	{ config_id = 15, gadget_id = 70220010, pos = { x = 338.4, y = -19.2, z = 339.0 }, rot = { x = 0.0, y = 174.3, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 39, shape = RegionShape.SPHERE, radius = 5, pos = { x = 330.8, y = -19.5, z = 333.9 } },
	{ config_id = 38, shape = RegionShape.SPHERE, radius = 5, pos = { x = 348.9, y = -19.3, z = 335.5 } },
	{ config_id = 12, shape = RegionShape.SPHERE, radius = 3.3, pos = { x = 342.5, y = -19.3, z = 345.3 } },
	{ config_id = 13, shape = RegionShape.SPHERE, radius = 5, pos = { x = 340.9, y = -19.3, z = 345.4 } },
	{ config_id = 14, shape = RegionShape.SPHERE, radius = 5, pos = { x = 351.8, y = -19.3, z = 343.2 } },
	{ config_id = 17, shape = RegionShape.SPHERE, radius = 5, pos = { x = 346.7, y = -19.2, z = 338.6 } },
	{ config_id = 18, shape = RegionShape.SPHERE, radius = 5, pos = { x = 335.1, y = -19.3, z = 338.6 } },
	{ config_id = 19, shape = RegionShape.SPHERE, radius = 5, pos = { x = 348.6, y = -19.3, z = 337.7 } },
	{ config_id = 20, shape = RegionShape.SPHERE, radius = 5, pos = { x = 334.1, y = -19.3, z = 339.4 } }
}

 
triggers = {
	{ name = "ANY_MONSTER_DIE_39", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_39", action = "action_EVENT_ANY_MONSTER_DIE_39" },
	{ name = "ANY_MONSTER_DIE_38", event = EventType.EVENT_ANY_MONSTER_DIE, source = "", condition = "condition_EVENT_ANY_MONSTER_DIE_38", action = "action_EVENT_ANY_MONSTER_DIE_38" },
	{ name = "ANY_MONSTER_LIVE_12", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_12", action = "action_EVENT_ANY_MONSTER_LIVE_12", trigger_count = 0 },
	{ name = "CHALLENGE_FAIL_13", event = EventType.EVENT_CHALLENGE_FAIL, source = "1002", condition = "", action = "action_EVENT_CHALLENGE_FAIL_13" },
	{ name = "CHALLENGE_SUCCESS_14", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "1002", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_14" },
	{ name = "ANY_GADGET_DIE_17", event = EventType.EVENT_ANY_GADGET_DIE, source = "", condition = "condition_EVENT_ANY_GADGET_DIE_17", action = "action_EVENT_ANY_GADGET_DIE_17", trigger_count = 0 },
	{ name = "ANY_GADGET_DIE_18", event = EventType.EVENT_ANY_GADGET_DIE, source = "", condition = "condition_EVENT_ANY_GADGET_DIE_18", action = "action_EVENT_ANY_GADGET_DIE_18", trigger_count = 0 },
	{ name = "TIMER_EVENT_19", event = EventType.EVENT_TIMER_EVENT, source = "create14", condition = "", action = "action_EVENT_TIMER_EVENT_19", trigger_count = 0 },
	{ name = "TIMER_EVENT_20", event = EventType.EVENT_TIMER_EVENT, source = "create15", condition = "", action = "action_EVENT_TIMER_EVENT_20", trigger_count = 0 }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 2,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { 9, 10, 11 },
		gadgets = { 14, 15 },
		regions = { 18, 17, 14, 13, 12, 39, 38, 19, 20 },
		triggers = { "ANY_GADGET_DIE_18", "ANY_GADGET_DIE_17", "CHALLENGE_SUCCESS_14", "CHALLENGE_FAIL_13", "ANY_MONSTER_LIVE_12", "ANY_MONSTER_DIE_39", "ANY_MONSTER_DIE_38", "TIMER_EVENT_19", "TIMER_EVENT_20" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_ANY_MONSTER_DIE_39(context, evt)
	 
	if ScriptLib.GetGroupMonsterCount(context) ~= 0 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_39(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 12, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 15, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 16, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_DIE_38(context, evt)
	if 16 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_DIE_38(context, evt)
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 17, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 18, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 19, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 20, delay_time = 0 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_LIVE_12(context, evt)
	if 10 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_LIVE_12(context, evt)
	 
	if 0 ~= ScriptLib.ActiveChallenge(context, 1002, 4, 240004007, 10, 30, 5) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 10, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 11, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 9, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 14 }) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 15 }) then
		return -1
	end
	
	return 0
end

 

 
function action_EVENT_CHALLENGE_FAIL_13(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptionsByGroupId(context, 240004004, 13, {12}) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 240004004, 13, GadgetState.Default) then
			return -1
		end 
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 240004007, suite = 2 }) then
			return -1
		end
	
	return 0
end

 

 
function action_EVENT_CHALLENGE_SUCCESS_14(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 240004008, suite = 1 }) then
			return -1
		end
	
	return 0
end

 
function condition_EVENT_ANY_GADGET_DIE_17(context, evt)
	if 14 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_GADGET_DIE_17(context, evt)
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 240004007, "create14", 20) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_ANY_GADGET_DIE_18(context, evt)
	if 15 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_GADGET_DIE_18(context, evt)
	 
	if 0 ~= ScriptLib.CreateGroupTimerEvent(context, 240004007, "create15", 20) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_TIMER_EVENT_19(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 14 }) then
		return -1
	end
	
	return 0
end

 

 
function action_EVENT_TIMER_EVENT_20(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 15 }) then
		return -1
	end
	
	return 0
end
