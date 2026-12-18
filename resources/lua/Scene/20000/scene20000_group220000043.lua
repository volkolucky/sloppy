 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 144, gadget_id = 70900221, pos = { x = 105.2, y = 0.5, z = 35.1 }, rot = { x = 0.0, y = 90.0, z = 0.0 }, level = 1 },
	{ config_id = 145, gadget_id = 70900223, pos = { x = 111.2, y = 0.5, z = 35.3 }, rot = { x = 0.0, y = 90.0, z = 0.0 }, level = 1 },
	{ config_id = 146, gadget_id = 71000004, pos = { x = 114.0, y = 0.5, z = 32.4 }, rot = { x = 0.0, y = 301.5, z = 0.0 }, level = 1 },
	{ config_id = 147, gadget_id = 70220007, pos = { x = 108.3, y = 0.5, z = 34.7 }, rot = { x = 0.0, y = 92.1, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 77, shape = RegionShape.SPHERE, radius = 5, pos = { x = 111.3, y = 1.3, z = 36.2 } }
}

 
triggers = {
	{ name = "CLIENT_EXECUTE_77", event = EventType.EVENT_CLIENT_EXECUTE, source = "LaserSwitch_Hit", condition = "", action = "action_EVENT_CLIENT_EXECUTE_77" }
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
		gadgets = { 144, 145, 147 },
		regions = { 77 },
		triggers = { "CLIENT_EXECUTE_77" },
		rand_weight = 100
	}
}

 
 
 
 
 

 

 
function action_EVENT_CLIENT_EXECUTE_77(context, evt)
	 
	if 0 ~= ScriptLib.CreateGadget(context, { config_id = 146 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 144, GadgetState.GearStop) then
			return -1
		end 
	
	return 0
end
