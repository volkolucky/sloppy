 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 256, gadget_id = 70360002, pos = { x = 481.2, y = 0.4, z = -44.7 }, rot = { x = 0.0, y = 270.5, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 93, shape = RegionShape.SPHERE, radius = 5, pos = { x = 477.3, y = 4.7, z = -45.3 } },
	{ config_id = 94, shape = RegionShape.SPHERE, radius = 5, pos = { x = 483.9, y = 0.4, z = -45.0 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_93", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_93", action = "action_EVENT_GADGET_CREATE_93" },
	{ name = "SELECT_OPTION_94", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_94", action = "action_EVENT_SELECT_OPTION_94", trigger_count = 0 }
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
		gadgets = { 256 },
		regions = { 93, 94 },
		triggers = { "GADGET_CREATE_93", "SELECT_OPTION_94" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_93(context, evt)
	if 256 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_93(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {151,166,167}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_94(context, evt)
	if 256 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_94(context, evt)
	 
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
