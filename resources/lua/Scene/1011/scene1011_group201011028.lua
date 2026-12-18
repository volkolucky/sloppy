 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 250, gadget_id = 70360002, pos = { x = 754.7, y = 0.5, z = -44.5 }, rot = { x = 0.0, y = 270.5, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 81, shape = RegionShape.SPHERE, radius = 5, pos = { x = 750.8, y = 4.7, z = -45.1 } },
	{ config_id = 82, shape = RegionShape.SPHERE, radius = 5, pos = { x = 757.5, y = 0.5, z = -44.8 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_81", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_81", action = "action_EVENT_GADGET_CREATE_81" },
	{ name = "SELECT_OPTION_82", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_82", action = "action_EVENT_SELECT_OPTION_82", trigger_count = 0 }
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
		gadgets = { 250 },
		regions = { 81, 82 },
		triggers = { "GADGET_CREATE_81", "SELECT_OPTION_82" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_81(context, evt)
	if 250 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_81(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {151,166,167}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_82(context, evt)
	if 250 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_82(context, evt)
	 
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
