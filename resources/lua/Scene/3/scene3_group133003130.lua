 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2601, gadget_id = 70500000, pos = { x = 2517.1, y = 271.0, z = -1473.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 3001 },
	{ config_id = 2602, gadget_id = 70900019, pos = { x = 2517.6, y = 265.6, z = -1473.1 }, rot = { x = 0.0, y = 88.1, z = 0.0 }, level = 1 },
	{ config_id = 2603, gadget_id = 70500000, pos = { x = 2505.7, y = 269.4, z = -1458.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 2007 },
	{ config_id = 2604, gadget_id = 70500000, pos = { x = 2529.3, y = 269.1, z = -1451.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 2007 },
	{ config_id = 2605, gadget_id = 70500000, pos = { x = 2534.2, y = 268.0, z = -1458.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 2007 },
	{ config_id = 2606, gadget_id = 70500000, pos = { x = 2517.5, y = 260.7, z = -1498.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 2007 },
	{ config_id = 2607, gadget_id = 70500000, pos = { x = 2544.8, y = 259.7, z = -1494.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 2007 },
	{ config_id = 2608, gadget_id = 70500000, pos = { x = 2553.0, y = 258.1, z = -1508.2 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 2007 },
	{ config_id = 2609, gadget_id = 70210021, pos = { x = 2518.5, y = 268.2, z = -1458.7 }, rot = { x = 0.0, y = 181.9, z = 0.0 }, level = 1, chest_drop_id = 403322, isOneoff = true }
}

 
regions = {
	{ config_id = 103, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2517.6, y = 265.7, z = -1472.6 } },
	{ config_id = 119, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2523.7, y = 266.3, z = -1466.4 } },
	{ config_id = 120, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2524.8, y = 264.8, z = -1473.2 } },
	{ config_id = 121, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2521.0, y = 263.9, z = -1478.3 } },
	{ config_id = 141, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2514.1, y = 266.7, z = -1469.0 } },
	{ config_id = 314, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2517.7, y = 265.7, z = -1472.5 } }
}

 
triggers = {
	{ name = "GATHER_103", event = EventType.EVENT_GATHER, source = "2601", condition = "condition_EVENT_GATHER_103", action = "action_EVENT_GATHER_103" },
	{ name = "GATHER_119", event = EventType.EVENT_GATHER, source = "2603", condition = "condition_EVENT_GATHER_119", action = "action_EVENT_GATHER_119", tag = "9" },
	{ name = "CHALLENGE_SUCCESS_120", event = EventType.EVENT_CHALLENGE_SUCCESS, source = "", condition = "condition_EVENT_CHALLENGE_SUCCESS_120", action = "action_EVENT_CHALLENGE_SUCCESS_120", tag = "9" },
	{ name = "CHALLENGE_FAIL_121", event = EventType.EVENT_CHALLENGE_FAIL, source = "", condition = "condition_EVENT_CHALLENGE_FAIL_121", action = "action_EVENT_CHALLENGE_FAIL_121", tag = "9" },
	{ name = "GATHER_141", event = EventType.EVENT_GATHER, source = "2601", condition = "", action = "action_EVENT_GATHER_141" },
	{ name = "CLIENT_EXECUTE_314", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_314", trigger_count = 0 }
}

 
variables = {
	{ name = "get1", value = 1, persistent = false }
}

 
 
 
 
 

 
init_config = {
	suite = 1,
	rand_suite = false,
	npcs = { }
}

 
 
 
 
 

suites = {
	{
		 
		 
		monsters = { },
		gadgets = { 2601, 2602 },
		regions = { 141, 314 },
		triggers = { "GATHER_141", "CLIENT_EXECUTE_314" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 2602, 2603, 2604, 2605, 2606, 2607, 2608 },
		regions = { 119, 120, 121 },
		triggers = { "GATHER_119", "CHALLENGE_SUCCESS_120", "CHALLENGE_FAIL_121" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 2602, 2603, 2604, 2605, 2606, 2607, 2608 },
		regions = { 103 },
		triggers = { "GATHER_103" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GATHER_103(context, evt)
	 
	if ScriptLib.GetGroupVariableValue(context, "get1") ~= 1 then
			return false
	end
	
	return true
end

 
function action_EVENT_GATHER_103(context, evt)
	 
	ScriptLib.PrintLog("Enter Trigger 103")
	if 0 ~= ScriptLib.ActiveChallenge(context, 2601, 128, 50, 20, 9, 5) then
	ScriptLib.PrintLog("Create fail")
		return -1
	end
	ScriptLib.PrintLog("Create Success")
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003130, suite = 2 }) then
	ScriptLib.PrintLog("refresh 133003130  fail")
			return -1
		end
	ScriptLib.PrintLog("refresh 133003130 Success")
	
	 
	ScriptLib.SetGroupVariableValue(context, "get1", 0)
	
	return 0
end

 
function condition_EVENT_GATHER_119(context, evt)
	 
	ScriptLib.PrintLog("Enter 119")
	if ScriptLib.GetGroupVariableValue(context, "get1") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_GATHER_119(context, evt)
	 
	ScriptLib.SetGroupVariableValue(context, "get1", 0)
	
	return 0
end

 
function condition_EVENT_CHALLENGE_SUCCESS_120(context, evt)
	 
	if ScriptLib.GetGroupVariableValue(context, "get1") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_CHALLENGE_SUCCESS_120(context, evt)
		 
	ScriptLib.PrintLog("challenge success")
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003130, suite = 3 }) then
			return -1
		end
	ScriptLib.PrintLog("refresh 133003130  to 3 suc")
	
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 2609 }) then
	  return -1
	end
	
	return 0
end

 
function condition_EVENT_CHALLENGE_FAIL_121(context, evt)
	 
	if ScriptLib.GetGroupVariableValue(context, "get1") ~= 0 then
			return false
	end
	
	return true
end

 
function action_EVENT_CHALLENGE_FAIL_121(context, evt)
		 
	ScriptLib.PrintLog("Challenge fail")
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133003130, suite = 3 }) then
			return -1
		end
	ScriptLib.PrintLog("challenge fail cause refresh to 3")
	
	return 0
end

 

 
function action_EVENT_GATHER_141(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 2609 }) then
	  return -1
	end
	
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_314(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
