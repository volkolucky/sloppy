 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1, gadget_id = 70350003, pos = { x = -35.0, y = -77.1, z = -174.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 2, gadget_id = 70360002, pos = { x = -35.0, y = -77.0, z = -107.8 }, rot = { x = 0.0, y = 180.0, z = 0.0 }, level = 1 },
	{ config_id = 3, gadget_id = 70690001, pos = { x = -46.1, y = -72.9, z = -52.1 }, rot = { x = 67.6, y = 251.1, z = 0.0 }, level = 1 },
	{ config_id = 4, gadget_id = 70690001, pos = { x = -3.6, y = -61.9, z = -23.1 }, rot = { x = 320.0, y = 309.0, z = 0.0 }, level = 1 },
	{ config_id = 5, gadget_id = 70220013, pos = { x = -47.3, y = -56.8, z = 0.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 6, gadget_id = 70220013, pos = { x = -47.3, y = -54.7, z = 0.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 7, gadget_id = 70220013, pos = { x = -47.2, y = -52.7, z = 0.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 8, gadget_id = 70220013, pos = { x = -47.2, y = -50.7, z = 0.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 },
	{ config_id = 9, gadget_id = 70220013, pos = { x = -47.4, y = -48.7, z = 0.5 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 1, shape = RegionShape.SPHERE, radius = 5, pos = { x = -34.4, y = -77.6, z = -111.9 } },
	{ config_id = 2, shape = RegionShape.SPHERE, radius = 5, pos = { x = -34.7, y = -77.7, z = -112.1 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_1", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_1", action = "action_EVENT_GADGET_CREATE_1" },
	{ name = "SELECT_OPTION_2", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_2", action = "action_EVENT_SELECT_OPTION_2", trigger_count = 0 }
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
		gadgets = { 1, 2, 3, 4, 5, 6, 7, 8, 9 },
		regions = { 1, 2 },
		triggers = { "GADGET_CREATE_1", "SELECT_OPTION_2" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_1(context, evt)
	if 2 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_1(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {2}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_2(context, evt)
	 
	if 2 ~= evt.param1 then
			return false
		end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_2(context, evt)
	 
	if 2 == evt.param2 then
		if 0 ~= ScriptLib.UnlockForce(context, 1) then
		   return -1
	    end
		
	end
	
	 
	if 2 == evt.param2 then
		if 0 ~= ScriptLib.UnlockForce(context, 2) then
		   return -1
	    end
		
	end
	
	 
	if 2 == evt.param2 then
		if 0 ~= ScriptLib.UnlockForce(context, 3) then
		   return -1
	    end
		
	end
	
	return 0
end
