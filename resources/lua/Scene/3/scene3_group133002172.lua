 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1499, gadget_id = 70210031, pos = { x = 1997.8, y = 243.2, z = -549.0 }, rot = { x = 0.0, y = 345.2, z = 351.9 }, level = 1, chest_drop_id = 403223, showcutscene = true, isOneoff = true, persistent = true }
}

 
regions = {
	{ config_id = 270, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1959.3, y = 241.1, z = -452.5 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_270", event = EventType.EVENT_CLIENT_EXECUTE, source = "ChestStateChange", condition = "", action = "action_EVENT_CLIENT_EXECUTE_270", trigger_count = 0 }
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
		regions = { 270 },
		triggers = { "CLIENT_EXECUTE_270" },
		rand_weight = 100
	},
	{
		 
		 
		monsters = { },
		gadgets = { 1499 },
		regions = { },
		triggers = { },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_270(context, evt)
	if evt.param1 == 0 then
		local this_chest = ScriptLib.GetGadgetConfigId(context, { gadget_eid = evt.source_eid })
		local this_group = ScriptLib.GetContextGroupId(context)
		ScriptLib.SetGroupGadgetStateByConfigId(context, this_group, this_chest, GadgetState.Default)
		return 0
	end
end
