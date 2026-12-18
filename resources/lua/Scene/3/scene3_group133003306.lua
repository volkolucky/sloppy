 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 3253, gadget_id = 70210031, pos = { x = 2881.3, y = 270.6, z = -1846.3 }, rot = { x = 0.0, y = 170.9, z = 0.0 }, level = 1, chest_drop_id = 403124, isOneoff = true }
}

 
regions = {
	{ config_id = 382, shape = RegionShape.SPHERE, radius = 5, pos = { x = 2884.3, y = 256.4, z = -1819.3 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_382", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_382", trigger_count = 0 }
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
		gadgets = { 3253 },
		regions = { 382 },
		triggers = { "CLIENT_EXECUTE_382" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_382(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
