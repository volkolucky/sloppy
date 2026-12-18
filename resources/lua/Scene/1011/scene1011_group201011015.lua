 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 237, gadget_id = 70360002, pos = { x = 327.4, y = 1.1, z = -5.2 }, rot = { x = 0.0, y = 270.5, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 55, shape = RegionShape.SPHERE, radius = 5, pos = { x = 323.5, y = 5.4, z = -5.8 } },
	{ config_id = 56, shape = RegionShape.SPHERE, radius = 5, pos = { x = 330.1, y = 1.1, z = -5.5 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_55", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_55", action = "action_EVENT_GADGET_CREATE_55" },
	{ name = "SELECT_OPTION_56", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_56", action = "action_EVENT_SELECT_OPTION_56", trigger_count = 0 }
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
		gadgets = { 237 },
		regions = { 55, 56 },
		triggers = { "GADGET_CREATE_55", "SELECT_OPTION_56" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_55(context, evt)
	if 237 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_55(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {151,166,167}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_56(context, evt)
	if 237 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_56(context, evt)
	 
	if 151 == evt.param2 then
		 if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 201011010, refresh_level_revise = 1}) then
			return -1
		end
		return 0
	end
	
	if 166 == evt.param2 then
		 if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 201011010, refresh_level_revise = 7}) then
			return -1
		end
		return 0
	end
	
	if 167 == evt.param2 then
		 if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 201011010, refresh_level_revise = 16}) then
			return -1
		end
		return 0
	end
	
	
	return 0
end
