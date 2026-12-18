 
 
 
 
 

 
monsters = {
	{ config_id = 9, monster_id = 21020101, pos = { x = -67.1, y = 0.5, z = -37.4 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 10, monster_id = 20011001, pos = { x = -70.0, y = 0.5, z = -41.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 11, monster_id = 20011001, pos = { x = -69.5, y = 0.5, z = -33.9 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 },
	{ config_id = 12, monster_id = 21020201, pos = { x = -74.5, y = 0.5, z = -38.0 }, rot = { x = 0.0, y = 0.0, z = 0.0 }, level = 0 }
}

 
npcs = {
}

 
gadgets = {
	{ config_id = 9, gadget_id = 70350002, pos = { x = -42.4, y = 0.5, z = -37.5 }, rot = { x = 0.0, y = 90.0, z = 0.0 }, level = 1 },
	{ config_id = 10, gadget_id = 70360002, pos = { x = -39.9, y = 0.4, z = -33.8 }, rot = { x = 0.0, y = 108.3, z = 0.0 }, level = 1 }
}

 
regions = {
	{ config_id = 13, shape = RegionShape.SPHERE, radius = 5, pos = { x = -39.4, y = 0.4, z = -37.4 } },
	{ config_id = 14, shape = RegionShape.SPHERE, radius = 5, pos = { x = -42.0, y = 0.4, z = -37.4 } },
	{ config_id = 15, shape = RegionShape.SPHERE, radius = 5, pos = { x = -38.7, y = 0.4, z = -33.9 } }
}

 
triggers = {
	{ name = "GADGET_CREATE_13", event = EventType.EVENT_GADGET_CREATE, source = "", condition = "condition_EVENT_GADGET_CREATE_13", action = "action_EVENT_GADGET_CREATE_13" },
	{ name = "SELECT_OPTION_14", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_14", action = "action_EVENT_SELECT_OPTION_14" },
	{ name = "SELECT_OPTION_15", event = EventType.EVENT_SELECT_OPTION, source = "", condition = "condition_EVENT_SELECT_OPTION_15", action = "action_EVENT_SELECT_OPTION_15" }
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
		gadgets = { 9, 10 },
		regions = { 13, 14, 15 },
		triggers = { "GADGET_CREATE_13", "SELECT_OPTION_14", "SELECT_OPTION_15" },
		rand_weight = 100
	}
}

 
 
 
 
 

 
function condition_EVENT_GADGET_CREATE_13(context, evt)
	if 10 ~= evt.param1 then
		return false
	end
	
	return true
end

 
function action_EVENT_GADGET_CREATE_13(context, evt)
	 
	if 0 ~= ScriptLib.SetWorktopOptions(context, {120,121}) then
		return -1
	end
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_14(context, evt)
	 
	if 10 ~= evt.param1 then
			return false
		end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_14(context, evt)
	 
	if 120 == evt.param2 then
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 13, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 14, delay_time = 0 }) then
	  return -1
	end
	
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 15, delay_time = 0 }) then
	  return -1
	end
		if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 9, GadgetState.GearStart) then
			return -1
		end 
		return 0
	end
	
	
	return 0
end

 
function condition_EVENT_SELECT_OPTION_15(context, evt)
	 
	if 10 ~= evt.param1 then
			return false
		end
	
	return true
end

 
function action_EVENT_SELECT_OPTION_15(context, evt)
	 
	if 121 == evt.param2 then
	 
	if 0 ~= ScriptLib.CreateMonster(context, { config_id = 16, delay_time = 0 }) then
	  return -1
	end
		if 0 ~= ScriptLib.SetGadgetStateByConfigId(context, 9, GadgetState.Default) then
			return -1
		end 
		return 0
	end
	
	
	return 0
end
