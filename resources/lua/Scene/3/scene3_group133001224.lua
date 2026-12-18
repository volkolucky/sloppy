 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2601, gadget_id = 70620002, pos = { x = 1616.5, y = 283.7, z = -1246.1 }, rot = { x = 0.0, y = 77.9, z = 0.0 }, level = 1 },
	{ config_id = 2602, gadget_id = 70210011, pos = { x = 1617.0, y = 283.6, z = -1245.4 }, rot = { x = 0.0, y = 191.9, z = 11.0 }, level = 1, chest_drop_id = 403302, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 242, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1617.5, y = 283.5, z = -1245.9 } },
	{ config_id = 312, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1617.0, y = 283.6, z = -1245.9 } }
}

 
triggers = {
	{ name = "GADGET_STATE_CHANGE_242", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_242", action = "action_EVENT_GADGET_STATE_CHANGE_242", tlog_tag = "小平原_斥力风场2_交接山区_结束" },
	{ name = "CLIENT_EXECUTE_312", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_312", trigger_count = 0 }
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
		gadgets = { 2601, 2602 },
		regions = { 242, 312 },
		triggers = { "GADGET_STATE_CHANGE_242", "CLIENT_EXECUTE_312" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_STATE_CHANGE_242(context, evt)
	if 2602 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_STATE_CHANGE_242(context, evt)
		 
		if 0 ~= ScriptLib.KillEntityByConfigId(context, { config_id = 2601 }) then
		    return -1
		end
		
	
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_312(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
