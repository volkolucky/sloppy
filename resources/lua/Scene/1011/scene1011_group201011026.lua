 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 248, gadget_id = 70360002, pos = { x = 833.9, y = 0.8, z = -35.0 }, rot = { x = 0.0, y = 270.5, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 77, shape = RegionShape.SPHERE, radius = 5, pos = { x = 830.0, y = 5.0, z = -35.6 } },
	{ config_id = 78, shape = RegionShape.SPHERE, radius = 5, pos = { x = 836.7, y = 0.8, z = -35.3 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_77", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_77", action = "action_EVENT_GADGET_CREATE_77" },
	{ name = "SELECT_OPTION_78", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_78", action = "action_EVENT_SELECT_OPTION_78", trigger_count = 0 }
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
		gadgets = { 248 },
		regions = { 77, 78 },
		triggers = { "GADGET_CREATE_77", "SELECT_OPTION_78" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_77(context, evt)
	if 248 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_77(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {151,166,167}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_78(context, evt)
	if 248 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_78(context, evt)
	 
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
