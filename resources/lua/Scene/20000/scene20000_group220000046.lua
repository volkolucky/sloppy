 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 171, gadget_id = 70900223, pos = { x = 457.6, y = 5.6, z = 316.3 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 172, gadget_id = 70900221, pos = { x = 457.6, y = 5.6, z = 311.1 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 184, gadget_id = 70350004, pos = { x = 468.5, y = 5.7, z = 309.0 }, rot = { x = 0.0, y = 90.0, z = 0.0 }, level = 1, state = GadgetState.GearStart },
	{ config_id = 185, gadget_id = 70350004, pos = { x = 462.1, y = 5.7, z = 324.7 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 79, shape = RegionShape.SPHERE, radius = 5, pos = { x = 461.0, y = 5.6, z = 311.5 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_79", event = EventType.EVENT_CLIENT_EXECUTE, source = "LaserSwitch_Un_Hit", condition = "", action = "action_EVENT_CLIENT_EXECUTE_79" }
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
		gadgets = { 171, 172, 184, 185 },
		regions = { 79 },
		triggers = { "CLIENT_EXECUTE_79" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_79(context, evt)
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 185, GadgetState.GearStart) then
			return -1
		end 
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 184, GadgetState.GearStop) then
			return -1
		end 
	
	return 0
end
