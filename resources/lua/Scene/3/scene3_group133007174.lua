 
 
 
 
 

 
monsters = {
	{ config_id = 256, monster_id = 20011201, pos = { x = 2541.4, y = 217.6, z = -98.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20 },
	{ config_id = 257, monster_id = 20011201, pos = { x = 2537.8, y = 217.6, z = -106.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20 },
	{ config_id = 258, monster_id = 20011201, pos = { x = 2533.0, y = 217.6, z = -100.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 20 }
}

 
npcs = {
}

 
gadgets = {
}

 
regions = {
	{ config_id = 48, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2534.4, y = 217.6, z = -96.6 } },
	{ config_id = 49, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2528.0, y = 217.6, z = -98.2 } },
	{ config_id = 54, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2538.0, y = 217.6, z = -103.1 } }
}

 
triggers = {
	{ name = "CHALLENGE_SUCCESS_48", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "99", condition = "", action = "action_EVENT_CHALLENGE_SUCCESS_48", tlog_tag = "风龙_174_火史莱姆挑战_成功" },
	{ name = "CHALLENGE_FAIL_49", event = EventType.EVENT_CHALLENGE_FAIL, source = "99", condition = "", action = "action_EVENT_CHALLENGE_FAIL_49", tlog_tag = "风龙_174_火史莱姆挑战_失败" },
	{ name = "ANY_MONSTER_LIVE_54", event = EventType.EVENT_ANY_MONSTER_LIVE, source = "", condition = "condition_EVENT_ANY_MONSTER_LIVE_54", action = "action_EVENT_ANY_MONSTER_LIVE_54", trigger_count = 0 }
}

 
variables = {
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { },
		regions = { },
		triggers = { },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { 256, 257, 258 },
		gadgets = { },
		regions = { 48, 49, 54 },
		triggers = { "CHALLENGE_SUCCESS_48", "CHALLENGE_FAIL_49", "ANY_MONSTER_LIVE_54" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CHALLENGE_SUCCESS_48(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133007175, suite = 2 }) then
			return -1
		end
	
	return 0
end

 

 
function action_EVENT_CHALLENGE_FAIL_49(context, evt)
	 
	if 0 ~= ScriptLib.SetGroupGadgetStateByConfigId(context, 133007099, 371, GadgetState.Default) then
			return -1
		end 
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133007174, suite = 1 }) then
			return -1
		end
	
	return 0
end

 
function condition_EVENT_ANY_MONSTER_LIVE_54(context, evt)
	if 256 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_ANY_MONSTER_LIVE_54(context, evt)
	 
	if 0 ~= ScriptLib.ActiveChallenge(context, 99, 151, 30, 133007174, 3, 0) then
		return -1
	end
	
	return 0
end
