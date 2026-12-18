 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 2581, gadget_id = 70210011, pos = { x = 2135.7, y = 217.3, z = -1262.4 }, rot = { x = 6.9, y = 328.7, z = 5.9 }, level = 1, chest_drop_id = 403302, isOneoff = true }
}

 
regions = {
	{ config_id = 316, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2133.0, y = 216.4, z = -1258.0 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_316", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_316", trigger_count = 0 }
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
		gadgets = { 2581 },
		regions = { 316 },
		triggers = { "CLIENT_EXECUTE_316" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_316(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
