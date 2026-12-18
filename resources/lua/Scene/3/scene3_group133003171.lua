 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3548, gadget_id = 70290001, pos = { x = 2434.9, y = 268.1, z = -1508.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 3549, gadget_id = 70500000, pos = { x = 2434.9, y = 268.6, z = -1508.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 3002, owner = 3548 },
	{ config_id = 3550, gadget_id = 70500000, pos = { x = 2434.8, y = 268.9, z = -1508.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 3002, owner = 3548 },
	{ config_id = 3551, gadget_id = 70500000, pos = { x = 2435.1, y = 269.3, z = -1508.6 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1, point_type = 3002, owner = 3548 }
}

 
regions = {
	{ config_id = 331, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2375.1, y = 283.9, z = -1740.5 } },
	{ config_id = 427, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2375.1, y = 283.9, z = -1740.5 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_331", event = EventType.EVENT_CLIENT_EXECUTE, source = "FireSourceChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_331", trigger_count = 0 },
	{ name = "CLIENT_EXECUTE_427", event = EventType.EVENT_CLIENT_EXECUTE, source = "FireSourceChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_427", trigger_count = 0 }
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
		gadgets = { 3548, 3549, 3550, 3551 },
		regions = { 331, 427 },
		triggers = { "CLIENT_EXECUTE_331", "CLIENT_EXECUTE_427" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_331(context, evt)
	local this_gadget = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
	local this_group = ScriptLib.GetContextGroupId(context)
	if evt.param1 == 1 then
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_gadget, GadgetState.GearStart )
		return 0
	end
	if evt.param1 == 0 then
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_gadget, GadgetState.Defautl )
		return 0
	end
	return 0
end

 

 
function action_EVENT_CLIENT_EXECUTE_427(context, evt)
	local this_gadget = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
	local this_group = ScriptLib.GetContextGroupId(context)
	if evt.param1 == 1 then
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_gadget, GadgetState.GearStart )
		return 0
	end
	if evt.param1 == 0 then
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_gadget, GadgetState.Default )
		return 0
	end
	return 0
end
