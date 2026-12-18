 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 1773, gadget_id = 70900007, pos = { x = 1880.6, y = 246.2, z = -500.7 }, rot = { x = 0.0, y = 197.7, z = 0.0 }, level = 1, persistent = true }
}

 
regions = {
	{ config_id = 241, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1880.0, y = 246.2, z = -500.2 } }
}

 
triggers = {
	{ name = "GADGET_STATE_CHANGE_241", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_241", action = "action_EVENT_GADGET_STATE_CHANGE_241", trigger_count = 0 }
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
		gadgets = { 1773 },
		regions = { 241 },
		triggers = { "GADGET_STATE_CHANGE_241" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_STATE_CHANGE_241(context, evt)
	if 1773 ~= evt.param2 or GadgetState.GearStart ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_STATE_CHANGE_241(context, evt)
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002087, suite = 1 }) then
			return -1
		end
	
	return 0
end
