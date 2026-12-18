 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 11, gadget_id = 70360002, pos = { x = 343.2, y = -29.0, z = 436.9 }, rot = { x = 0.0, y = 359.0, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 7, shape = RegionShape.SPHERE, radius = 5, pos = { x = 342.7, y = -29.0, z = 437.5 } },
	{ config_id = 37, shape = RegionShape.SPHERE, radius = 5, pos = { x = 337.2, y = -29.0, z = 435.3 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_7", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_7", action = "action_EVENT_GADGET_CREATE_7" },
	{ name = "SELECT_OPTION_37", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_37", action = "action_EVENT_SELECT_OPTION_37", trigger_count = 0 }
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
		gadgets = { 11 },
		regions = { 7, 37 },
		triggers = { "GADGET_CREATE_7", "SELECT_OPTION_37" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_7(context, evt)
	if 11 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_7(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {10}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_37(context, evt)
	if 11 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_37(context, evt)
	 
	if 10 == evt.param2 then
		
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 240004005, suite = 1 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.DelWorktopOptionByGroupId(context, 240004003, 11, 10) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 11, GadgetState.GearStart) then
			return -1
		end 
	
		return 0
	end
	
	
	return 0
end
