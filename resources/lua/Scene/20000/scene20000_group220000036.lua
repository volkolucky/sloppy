 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 91, gadget_id = 70800001, pos = { x = 143.2, y = 1.1, z = -2.4 }, rot = { x = 0.0, y = 215.0, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 56, shape = RegionShape.SPHERE, radius = 5, pos = { x = 142.8, y = 1.1, z = -2.8 } },
	{ config_id = 57, shape = RegionShape.SPHERE, radius = 5, pos = { x = 142.0, y = 1.1, z = -1.8 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_56", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_56", action = "action_EVENT_GADGET_CREATE_56", trigger_count = 0 },
	{ name = "SELECT_OPTION_57", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_57", action = "action_EVENT_SELECT_OPTION_57", trigger_count = 0 }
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
		gadgets = { 91 },
		regions = { 56, 57 },
		triggers = { "GADGET_CREATE_56", "SELECT_OPTION_57" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_56(context, evt)
	if 91 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_56(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {24}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_57(context, evt)
	 
	if 91 ~= evt.param1 then
		return false	
	end
	
	if 24 ~= evt.param2 then
		return false
	end
	
	
	return true
end

 
function action_EVENT_SELECT_OPTION_57(context, evt)
	 
	    if 24 == evt.param2 then
	        local ret = ScriptLib.StartSealBattle(context, {radius = 10, in_add = 1, out_sub = 2, fail_time = 5, max_progress = 60})
	         
	    end
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 220000037, suite = 1 }) then
			return -1
		end
	
	 
	if 0 ~= ScriptLib.DelWorktopOptionByGroupId(context, 220000036, 91, 24) then
		return -1
	end
	
	 
	if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 91, GadgetState.GearStart) then
			return -1
		end 
	
	return 0
end
