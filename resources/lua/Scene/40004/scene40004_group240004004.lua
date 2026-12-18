 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 13, gadget_id = 70360002, pos = { x = 343.3, y = -19.3, z = 349.8 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 41, shape = RegionShape.SPHERE, radius = 5, pos = { x = 337.8, y = -19.3, z = 353.7 } },
	{ config_id = 40, shape = RegionShape.SPHERE, radius = 5, pos = { x = 344.6, y = -19.3, z = 351.8 } }
}

 
triggers = {
	{ name = "SELECT_OPTION_41", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_41", action = "action_EVENT_SELECT_OPTION_41", trigger_count = 0 },
	{ name = "GADGET_CREATE_40", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_40", action = "action_EVENT_GADGET_CREATE_40" }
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
		gadgets = { 13 },
		regions = { 41, 40 },
		triggers = { "SELECT_OPTION_41", "GADGET_CREATE_40" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_SELECT_OPTION_41(context, evt)
	if 13 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_41(context, evt)
	 
	if 12 == evt.param2 then
		 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 13, GadgetState.GearStart) then
			return -1
		end 
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 240004007, suite = 1 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.DelWorktopOptionByGroupId(context, 240004004, 13, 12) then
		return -1
	end
	
		return 0
	end
	
	
	return 0
end

 
function condition_EVENT_GADGET_CREATE_40(context, evt)
	if 13 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_40(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {12}) then
		return -1
	end
	
	return 0
end
