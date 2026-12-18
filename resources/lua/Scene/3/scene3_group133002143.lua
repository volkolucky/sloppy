 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1402, gadget_id = 70210031, pos = { x = 1791.3, y = 218.0, z = -375.6 }, rot = { x = 0.0, y = 328.7, z = 352.6 }, level = 1, chest_drop_id = 403243, showcutscene = true, isOneoff = true }
}

 
regions = {
	{ config_id = 261, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1780.9, y = 219.9, z = -379.1 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_261", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_261", trigger_count = 0 }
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
		regions = { 261 },
		triggers = { "CLIENT_EXECUTE_261" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 1402 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_261(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
