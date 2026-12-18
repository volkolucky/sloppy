 
 
 
 
 

 
monsters = {
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 897, gadget_id = 70900009, pos = { x = 1842.4, y = 242.2, z = -822.3 }, rot = { x = 1.0, y = 27.4, z = 1.0 }, level = 1, persistent = true }
}

 
regions = {
	{ config_id = 31, shape = RegionShape.SPHERE, radius = 5, pos = { x = 1923.6, y = 255.3, z = -839.4 } }
}

 
triggers = {
	{ name = "GADGET_STATE_CHANGE_31", event = EventType.EVENT_GADGET_STATE_CHANGE, source = "", condition = "condition_EVENT_GADGET_STATE_CHANGE_31", action = "action_EVENT_GADGET_STATE_CHANGE_31", trigger_count = 0 }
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
		gadgets = { 897 },
		regions = { 31 },
		triggers = { "GADGET_STATE_CHANGE_31" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_STATE_CHANGE_31(context, evt)
	if 897 ~= evt.param2 or GadgetState.GearStart ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_STATE_CHANGE_31(context, evt)
	 
		local pos = {x=1793, y=239, z=-913}
	    if 0 ~= ScriptLib.BeginCameraSceneLook(context, { look_pos = pos, duration = 3, is_force = true, is_broadcast = false }) then
					return -1
				end 
	
		 
		if 0 ~= ScriptLib.RefreshGroup(context, { group_id = 133002050, suite = 2 }) then
			return -1
		end
	
	return 0
end
