 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1505, gadget_id = 70210041, pos = { x = 1744.4, y = 271.9, z = -921.9 }, rot = { x = 358.5, y = 223.5, z = 0.0 }, level = 1, chest_drop_id = 946201, showcutscene = true }
}

 
regions = {
	{ config_id = 264, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1747.2, y = 272.1, z = -922.7 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_264", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_264", trigger_count = 0 }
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
		regions = { 264 },
		triggers = { "CLIENT_EXECUTE_264" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 1505 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_264(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
